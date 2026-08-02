local SUPER_STOP_NAME = "wakawakanda-super-train-stop"
local MAGLEV_STOP_NAME = "wakawakanda-maglev-train-stop"
local VIBE_ACCUMULATOR_NAME = "wakawakanda-vibe-accumulator"

local TELEPORT_WARMUP_TICKS = 20 * 60
local TELEPORT_COOLDOWN_TICKS = 5 * 60 * 60
local BATTERY_SEARCH_RADIUS = 24

local UI_FRAME = "wakawakanda_super_stop_frame"
local UI_DEST_LIST = "wakawakanda_super_stop_destinations"
local UI_TOGGLE = "wakawakanda_super_stop_toggle"
local UI_STATUS = "wakawakanda_super_stop_status"
local UI_REFRESH = "wakawakanda_super_stop_refresh"
local UI_CLEAR = "wakawakanda_super_stop_clear"

local MAGLEV_ROLLING_STOCK = {
    ["wakawakanda-maglev-locomotive"] = true,
    ["wakawakanda-maglev-cargo-wagon"] = true,
    ["wakawakanda-maglev-fluid-wagon"] = true
}

local STATION_NAMES = {
    [SUPER_STOP_NAME] = true,
    [MAGLEV_STOP_NAME] = true,
    ["train-stop"] = true
}

local LISTED_STATION_NAMES = {
    SUPER_STOP_NAME,
    MAGLEV_STOP_NAME
}

local function store()
    storage.wakawakanda_super_stop = storage.wakawakanda_super_stop or {
        config_by_stop = {},
        jobs_by_train = {},
        destination_locks = {},
        stop_cooldowns = {},
        ui_by_player = {}
    }
    return storage.wakawakanda_super_stop
end

local function is_valid(entity)
    return entity and entity.valid
end

local function is_super_stop(entity)
    return is_valid(entity) and entity.name == SUPER_STOP_NAME
end

local function is_listed_station(entity)
    return is_valid(entity) and STATION_NAMES[entity.name] == true
end

local function get_stop_config(stop)
    local s = store()
    local unit = stop.unit_number
    if not unit then
        return nil
    end

    local cfg = s.config_by_stop[unit]
    if not cfg then
        cfg = {
            teleport_enabled = true,
            destination_unit = nil
        }
        s.config_by_stop[unit] = cfg
    end

    return cfg
end

local function get_player_ui(player_index)
    local s = store()
    local ui = s.ui_by_player[player_index]
    if not ui then
        ui = {
            selected_stop_unit = nil,
            listed_destination_units = {}
        }
        s.ui_by_player[player_index] = ui
    end
    return ui
end

local function find_station_by_unit(surface, force, unit)
    if not surface or not force or not unit then
        return nil
    end

    local stations = surface.find_entities_filtered({name = LISTED_STATION_NAMES, force = force})
    for _, station in pairs(stations) do
        if station.unit_number == unit then
            return station
        end
    end

    return nil
end

local function station_display_name(station)
    local name = station.backer_name
    if name and #name > 0 then
        return name
    end
    return station.name
end

local function destination_list_entry(station)
    local prefix = ""
    local suffix = ""

    if station.name == SUPER_STOP_NAME then
        prefix = "[color=80,190,255]"
        suffix = "[/color]"
    elseif station.name == MAGLEV_STOP_NAME then
        prefix = "[color=200,200,200]"
        suffix = "[/color]"
    end

    local state = ""
    if not station.connected_rail then
        state = " [disconnected]"
    end

    return prefix .. station_display_name(station) .. state .. suffix
end

local function sort_station_list(a, b)
    local an = a.backer_name or a.name
    local bn = b.backer_name or b.name
    return an < bn
end

local function destroy_ui(player)
    local root = player.gui.left[UI_FRAME]
    if root then
        root.destroy()
    end
end

local function count_required_batteries(train)
    local carriage_count = #train.carriages
    if carriage_count <= 1 then
        return 0
    end

    return (carriage_count - 1) * 2
end

local function collect_nearby_accumulators(stop)
    local area = {
        {stop.position.x - BATTERY_SEARCH_RADIUS, stop.position.y - BATTERY_SEARCH_RADIUS},
        {stop.position.x + BATTERY_SEARCH_RADIUS, stop.position.y + BATTERY_SEARCH_RADIUS}
    }

    return stop.surface.find_entities_filtered({
        area = area,
        force = stop.force,
        name = VIBE_ACCUMULATOR_NAME
    })
end

local function consume_accumulators(accumulators, required)
    local consumed = 0
    for _, entity in pairs(accumulators) do
        if consumed >= required then
            break
        end

        if is_valid(entity) then
            entity.energy = 0
            consumed = consumed + 1
        end
    end

    return consumed >= required
end

local function is_maglev_train(train)
    for _, carriage in pairs(train.carriages) do
        if MAGLEV_ROLLING_STOCK[carriage.name] then
            return true
        end
    end

    return false
end

local function is_train_inbound(destination, ignored_train_id)
    local trains = destination.surface.get_trains(destination.force)
    for _, train in pairs(trains) do
        if train.valid and train.id ~= ignored_train_id then
            local path_end = train.path_end_stop
            if is_valid(path_end) and path_end.unit_number == destination.unit_number then
                local already_at_stop = train.state == defines.train_state.wait_station
                    and is_valid(train.station)
                    and train.station.unit_number == destination.unit_number
                if not already_at_stop then
                    return true
                end
            end
        end
    end

    return false
end

local function destination_is_available(destination, ignored_train_id)
    local s = store()

    if destination.get_stopped_train() then
        return false, "Destination currently has a stopped train."
    end

    if is_train_inbound(destination, ignored_train_id) then
        return false, "Destination has inbound traffic."
    end

    local lock_train_id = s.destination_locks[destination.unit_number]
    if lock_train_id and lock_train_id ~= ignored_train_id then
        return false, "Destination is reserved by another teleport."
    end

    return true, "Destination is clear."
end

local function update_ui_status(player, stop)
    local root = player.gui.left[UI_FRAME]
    if not root then
        return
    end

    local status = root[UI_STATUS]
    if not status then
        return
    end

    local cfg = get_stop_config(stop)
    if not cfg then
        status.caption = "Unavailable"
        return
    end

    if not cfg.teleport_enabled then
        status.caption = "Teleport is disabled for this station."
        return
    end

    if not cfg.destination_unit then
        status.caption = "Select a destination station."
        return
    end

    local destination = find_station_by_unit(stop.surface, stop.force, cfg.destination_unit)
    if not is_valid(destination) then
        status.caption = "Selected destination no longer exists."
        return
    end

    if destination.name ~= SUPER_STOP_NAME then
        status.caption = "Selected station is travel-only. Pick a super station for teleportation."
        return
    end

    if not destination.connected_rail then
        status.caption = "Destination is disconnected from rail."
        return
    end

    local free, message = destination_is_available(destination, nil)
    if free then
        status.caption = "Ready: " .. message
    else
        status.caption = "Blocked: " .. message
    end
end

local function refresh_destination_list(player, stop)
    local root = player.gui.left[UI_FRAME]
    if not root then
        return
    end

    local list = root[UI_DEST_LIST]
    if not list then
        return
    end

    list.clear_items()

    local stations = stop.surface.find_entities_filtered({name = LISTED_STATION_NAMES, force = stop.force})
    table.sort(stations, sort_station_list)

    local ui = get_player_ui(player.index)
    ui.listed_destination_units = {}

    for _, station in pairs(stations) do
        if station.unit_number ~= stop.unit_number then
            list.add_item(destination_list_entry(station))
            ui.listed_destination_units[#ui.listed_destination_units + 1] = station.unit_number
        end
    end

    local cfg = get_stop_config(stop)
    list.selected_index = 0

    if cfg and cfg.destination_unit then
        for index, unit in ipairs(ui.listed_destination_units) do
            if unit == cfg.destination_unit then
                list.selected_index = index
                break
            end
        end
    end

    update_ui_status(player, stop)
end

local function build_ui(player, stop)
    destroy_ui(player)

    local frame = player.gui.left.add({
        type = "frame",
        name = UI_FRAME,
        direction = "vertical",
        caption = "Super Train Stop"
    })

    frame.add({
        type = "label",
        caption = "Configure teleport behavior for this station."
    })

    local cfg = get_stop_config(stop)

    frame.add({
        type = "checkbox",
        name = UI_TOGGLE,
        state = cfg.teleport_enabled,
        caption = "Enable teleport"
    })

    frame.add({
        type = "label",
        caption = "Available super and maglev stations:"
    })

    frame.add({
        type = "list-box",
        name = UI_DEST_LIST,
        items = {},
        selected_index = 0
    })

    local actions = frame.add({type = "flow", direction = "horizontal"})
    actions.add({type = "button", name = UI_REFRESH, caption = "Refresh"})
    actions.add({type = "button", name = UI_CLEAR, caption = "Clear destination"})

    frame.add({
        type = "label",
        name = UI_STATUS,
        caption = ""
    })

    local ui = get_player_ui(player.index)
    ui.selected_stop_unit = stop.unit_number

    refresh_destination_list(player, stop)
end

local function handle_selected_entity_changed(event)
    local player = game.get_player(event.player_index)
    if not player then
        return
    end

    local selected = player.selected
    if is_super_stop(selected) then
        build_ui(player, selected)
        return
    end

    destroy_ui(player)
end

local function handle_gui_checked(event)
    local element = event.element
    if not element or not element.valid or element.name ~= UI_TOGGLE then
        return
    end

    local player = game.get_player(event.player_index)
    if not player then
        return
    end

    local ui = get_player_ui(player.index)
    local selected_stop = find_station_by_unit(player.surface, player.force, ui.selected_stop_unit)
    if not is_super_stop(selected_stop) then
        return
    end

    local cfg = get_stop_config(selected_stop)
    if not cfg then
        return
    end

    cfg.teleport_enabled = element.state
    update_ui_status(player, selected_stop)
end

local function handle_gui_selection(event)
    local element = event.element
    if not element or not element.valid or element.name ~= UI_DEST_LIST then
        return
    end

    local player = game.get_player(event.player_index)
    if not player then
        return
    end

    local ui = get_player_ui(player.index)
    local selected_stop = find_station_by_unit(player.surface, player.force, ui.selected_stop_unit)
    if not is_super_stop(selected_stop) then
        return
    end

    local cfg = get_stop_config(selected_stop)
    if not cfg then
        return
    end

    local selected_index = element.selected_index
    if selected_index <= 0 then
        cfg.destination_unit = nil
    else
        cfg.destination_unit = ui.listed_destination_units[selected_index]
    end

    update_ui_status(player, selected_stop)
end

local function handle_gui_click(event)
    local element = event.element
    if not element or not element.valid then
        return
    end

    if element.name ~= UI_REFRESH and element.name ~= UI_CLEAR then
        return
    end

    local player = game.get_player(event.player_index)
    if not player then
        return
    end

    local ui = get_player_ui(player.index)
    local selected_stop = find_station_by_unit(player.surface, player.force, ui.selected_stop_unit)
    if not is_super_stop(selected_stop) then
        return
    end

    if element.name == UI_CLEAR then
        local cfg = get_stop_config(selected_stop)
        if cfg then
            cfg.destination_unit = nil
        end
    end

    refresh_destination_list(player, selected_stop)
end

local function get_train_by_id(train_id)
    if game.train_manager and game.train_manager.get_train_by_id then
        return game.train_manager.get_train_by_id(train_id)
    end

    for _, surface in pairs(game.surfaces) do
        local trains = surface.get_trains()
        for _, train in pairs(trains) do
            if train.id == train_id then
                return train
            end
        end
    end

    return nil
end

local function begin_teleport_job(train, source_stop, destination, required_batteries)
    local s = store()

    s.jobs_by_train[train.id] = {
        train_id = train.id,
        source_surface_index = source_stop.surface.index,
        source_force_name = source_stop.force.name,
        source_stop_unit = source_stop.unit_number,
        destination_unit = destination.unit_number,
        started_tick = game.tick,
        required_batteries = required_batteries
    }

    s.destination_locks[destination.unit_number] = train.id
end

local function clear_job(train_id, destination_unit)
    local s = store()
    s.jobs_by_train[train_id] = nil

    if destination_unit then
        local lock_train = s.destination_locks[destination_unit]
        if lock_train == train_id then
            s.destination_locks[destination_unit] = nil
        end
    end
end

local function can_start_teleport(train, source_stop)
    if not is_maglev_train(train) then
        return false, "Train has no maglev rolling stock.", nil, 0
    end

    local cfg = get_stop_config(source_stop)
    if not cfg or not cfg.teleport_enabled then
        return false, "Teleport is disabled at source station.", nil, 0
    end

    if not cfg.destination_unit then
        return false, "No teleport destination selected.", nil, 0
    end

    local destination = find_station_by_unit(source_stop.surface, source_stop.force, cfg.destination_unit)
    if not is_valid(destination) then
        return false, "Destination station not found.", nil, 0
    end

    if destination.name ~= SUPER_STOP_NAME then
        return false, "Destination is not a super train stop.", nil, 0
    end

    if not destination.connected_rail then
        return false, "Destination rail is disconnected.", nil, 0
    end

    local s = store()
    local cooldown_ends = s.stop_cooldowns[source_stop.unit_number] or 0
    if game.tick < cooldown_ends then
        return false, "Source station cooldown active.", destination, 0
    end

    local free, reason = destination_is_available(destination, train.id)
    if not free then
        return false, reason, destination, 0
    end

    local needed = count_required_batteries(train)
    if needed > 0 then
        local accumulators = collect_nearby_accumulators(source_stop)
        if #accumulators < needed then
            return false, "Not enough vibe accumulators near source.", destination, needed
        end
    end

    return true, "Ready", destination, needed
end

local function try_start_teleport(train)
    if not train.valid then
        return
    end

    local source_stop = train.station
    if not is_super_stop(source_stop) then
        return
    end

    local s = store()
    if s.jobs_by_train[train.id] then
        return
    end

    local ok, _, destination, needed = can_start_teleport(train, source_stop)
    if not ok then
        return
    end

    begin_teleport_job(train, source_stop, destination, needed)
end

local function teleport_train_front_stock(train, destination)
    local front = train.front_stock
    if not is_valid(front) then
        return false
    end

    return front.teleport(destination.position, destination.surface, true)
end

local function handle_finished_teleport(train, source_stop)
    local s = store()
    s.stop_cooldowns[source_stop.unit_number] = game.tick + TELEPORT_COOLDOWN_TICKS
end

local function process_teleport_jobs()
    local s = store()

    for train_id, job in pairs(s.jobs_by_train) do
        local train = get_train_by_id(train_id)
        if not train or not train.valid then
            clear_job(train_id, job.destination_unit)
            goto continue
        end

        if train.state ~= defines.train_state.wait_station then
            clear_job(train_id, job.destination_unit)
            goto continue
        end

        local source_surface = game.surfaces[job.source_surface_index]
        local source_force = game.forces[job.source_force_name]
        if not source_surface or not source_force then
            clear_job(train_id, job.destination_unit)
            goto continue
        end

        local source_stop = find_station_by_unit(source_surface, source_force, job.source_stop_unit)
        local destination = find_station_by_unit(source_surface, source_force, job.destination_unit)
        if not is_super_stop(source_stop) or not is_valid(destination) then
            clear_job(train_id, job.destination_unit)
            goto continue
        end

        if not is_valid(train.station) or train.station.unit_number ~= source_stop.unit_number then
            clear_job(train_id, job.destination_unit)
            goto continue
        end

        local destination_ok = destination_is_available(destination, train.id)
        if not destination_ok then
            goto continue
        end

        if game.tick - job.started_tick < TELEPORT_WARMUP_TICKS then
            goto continue
        end

        if job.required_batteries > 0 then
            local accumulators = collect_nearby_accumulators(source_stop)
            if #accumulators < job.required_batteries then
                goto continue
            end

            local consumed = consume_accumulators(accumulators, job.required_batteries)
            if not consumed then
                goto continue
            end
        end

        local moved = teleport_train_front_stock(train, destination)
        if not moved then
            clear_job(train_id, job.destination_unit)
            goto continue
        end

        train.recalculate_path(true)
        handle_finished_teleport(train, source_stop)
        clear_job(train_id, job.destination_unit)

        ::continue::
    end
end

local function cleanup_station_state(unit_number)
    local s = store()
    s.config_by_stop[unit_number] = nil
    s.stop_cooldowns[unit_number] = nil

    for _, cfg in pairs(s.config_by_stop) do
        if cfg.destination_unit == unit_number then
            cfg.destination_unit = nil
        end
    end

    for train_id, job in pairs(s.jobs_by_train) do
        if job.destination_unit == unit_number or job.source_stop_unit == unit_number then
            clear_job(train_id, job.destination_unit)
        end
    end
end

local function maybe_cleanup_station_from_entity(entity)
    if not is_valid(entity) then
        return
    end

    if not is_listed_station(entity) then
        return
    end

    if entity.unit_number then
        cleanup_station_state(entity.unit_number)
    end

    for _, player in pairs(game.players) do
        if player.valid then
            local ui = get_player_ui(player.index)
            if ui.selected_stop_unit == entity.unit_number then
                destroy_ui(player)
            end
        end
    end
end

local function on_train_changed_state(event)
    local train = event.train
    if not train or not train.valid then
        return
    end

    if train.state == defines.train_state.wait_station then
        try_start_teleport(train)
    end
end

local function ensure_initialized()
    store()
end

local SuperTrainStop = {}

function SuperTrainStop.on_init()
    ensure_initialized()
end

function SuperTrainStop.on_configuration_changed()
    ensure_initialized()
end

function SuperTrainStop.on_selected_entity_changed(event)
    handle_selected_entity_changed(event)
end

function SuperTrainStop.on_gui_checked_state_changed(event)
    handle_gui_checked(event)
end

function SuperTrainStop.on_gui_selection_state_changed(event)
    handle_gui_selection(event)
end

function SuperTrainStop.on_gui_click(event)
    handle_gui_click(event)
end

function SuperTrainStop.on_train_changed_state(event)
    on_train_changed_state(event)
end

function SuperTrainStop.on_nth_tick_30()
    process_teleport_jobs()
end

function SuperTrainStop.on_entity_died(event)
    maybe_cleanup_station_from_entity(event.entity)
end

function SuperTrainStop.on_pre_player_mined_item(event)
    maybe_cleanup_station_from_entity(event.entity)
end

function SuperTrainStop.on_robot_pre_mined(event)
    maybe_cleanup_station_from_entity(event.entity)
end

function SuperTrainStop.on_script_raised_destroy(event)
    maybe_cleanup_station_from_entity(event.entity)
end

return SuperTrainStop
