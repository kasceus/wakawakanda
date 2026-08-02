local MAGLEV_CARGO_WAGON = "wakawakanda-maglev-cargo-wagon"
local MAGLEV_FLUID_WAGON = "wakawakanda-maglev-fluid-wagon"

local STATION_NAMES = {
    ["wakawakanda-super-train-stop"] = true,
    ["wakawakanda-maglev-train-stop"] = true,
    ["train-stop"] = true
}

local LISTED_STATION_NAMES = {
    "wakawakanda-super-train-stop",
    "wakawakanda-maglev-train-stop",
    "train-stop"
}

local UI_FRAME = "wakawakanda_maglev_pod_frame"
local UI_ENABLED = "wakawakanda_maglev_pod_enabled"
local UI_DEST_LIST = "wakawakanda_maglev_pod_destination"
local UI_SPEED = "wakawakanda_maglev_pod_speed"
local UI_STATUS = "wakawakanda_maglev_pod_status"
local UI_REFRESH = "wakawakanda_maglev_pod_refresh"
local UI_CLEAR = "wakawakanda_maglev_pod_clear"
local UI_START = "wakawakanda_maglev_pod_start"
local UI_STOP = "wakawakanda_maglev_pod_stop"

local DEFAULT_SPEED = 0.40
local MIN_SPEED = 0.05
local MAX_SPEED = 1.20

local function clamp(value, min_value, max_value)
    if value < min_value then
        return min_value
    end
    if value > max_value then
        return max_value
    end
    return value
end

local function is_valid(entity)
    return entity and entity.valid
end

local function is_maglev_pod(entity)
    return is_valid(entity) and (entity.name == MAGLEV_CARGO_WAGON or entity.name == MAGLEV_FLUID_WAGON)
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

local function store()
    storage.wakawakanda_autonomous_maglev = storage.wakawakanda_autonomous_maglev or {
        pod_config_by_unit = {},
        player_ui_by_index = {},
        active_jobs_by_train = {}
    }
    return storage.wakawakanda_autonomous_maglev
end

local function player_ui(player_index)
    local s = store()
    local ui = s.player_ui_by_index[player_index]
    if not ui then
        ui = {
            selected_pod_unit = nil,
            listed_destination_units = {}
        }
        s.player_ui_by_index[player_index] = ui
    end
    return ui
end

local function pod_config(entity)
    local s = store()
    local unit = entity.unit_number
    if not unit then
        return nil
    end

    local cfg = s.pod_config_by_unit[unit]
    if not cfg then
        cfg = {
            enabled = true,
            destination_unit = nil,
            cruise_speed = DEFAULT_SPEED
        }
        s.pod_config_by_unit[unit] = cfg
    end

    return cfg
end

local function station_display_name(station)
    local name = station.backer_name
    if name and #name > 0 then
        return name
    end
    return station.name
end

local function station_list_entry(station)
    local state = ""
    if not station.connected_rail then
        state = " [disconnected]"
    end
    return station_display_name(station) .. state
end

local function sort_station_list(a, b)
    local an = a.backer_name or a.name
    local bn = b.backer_name or b.name
    return an < bn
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

local function destroy_ui(player)
    local root = player.gui.left[UI_FRAME]
    if root then
        root.destroy()
    end
end

local function update_status(player, pod, message)
    local root = player.gui.left[UI_FRAME]
    if not root then
        return
    end

    local status = root[UI_STATUS]
    if not status then
        return
    end

    if message then
        status.caption = message
        return
    end

    local cfg = pod_config(pod)
    if not cfg then
        status.caption = "Unavailable"
        return
    end

    if not cfg.enabled then
        status.caption = "Autonomous mode disabled."
        return
    end

    if not cfg.destination_unit then
        status.caption = "Select a destination station."
        return
    end

    local destination = find_station_by_unit(pod.surface, pod.force, cfg.destination_unit)
    if not is_valid(destination) then
        status.caption = "Selected destination no longer exists."
        return
    end

    if not STATION_NAMES[destination.name] then
        status.caption = "Selected entity is not a valid station."
        return
    end

    if not destination.connected_rail then
        status.caption = "Destination rail is disconnected."
        return
    end

    status.caption = "Ready to dispatch to: " .. station_display_name(destination)
end

local function refresh_destinations(player, pod)
    local root = player.gui.left[UI_FRAME]
    if not root then
        return
    end

    local list = root[UI_DEST_LIST]
    if not list then
        return
    end

    list.clear_items()

    local stations = pod.surface.find_entities_filtered({name = LISTED_STATION_NAMES, force = pod.force})
    table.sort(stations, sort_station_list)

    local ui = player_ui(player.index)
    ui.listed_destination_units = {}

    for _, station in pairs(stations) do
        list.add_item(station_list_entry(station))
        ui.listed_destination_units[#ui.listed_destination_units + 1] = station.unit_number
    end

    local cfg = pod_config(pod)
    list.selected_index = 0
    if cfg and cfg.destination_unit then
        for index, unit in ipairs(ui.listed_destination_units) do
            if unit == cfg.destination_unit then
                list.selected_index = index
                break
            end
        end
    end

    update_status(player, pod)
end

local function find_selected_pod(player)
    local ui = player_ui(player.index)
    if not ui.selected_pod_unit then
        return nil
    end

    local candidates = player.surface.find_entities_filtered({
        force = player.force,
        name = {MAGLEV_CARGO_WAGON, MAGLEV_FLUID_WAGON}
    })

    for _, entity in pairs(candidates) do
        if entity.unit_number == ui.selected_pod_unit then
            return entity
        end
    end

    return nil
end

local function parse_speed(text)
    local parsed = tonumber(text)
    if not parsed then
        return nil
    end
    return clamp(parsed, MIN_SPEED, MAX_SPEED)
end

local function train_has_locomotive(train)
    return #train.locomotives.front_movers > 0 or #train.locomotives.back_movers > 0
end

local function apply_train_schedule(train, station)
    local station_name = station.backer_name
    if not station_name or #station_name == 0 then
        return false, "Destination station needs a custom name."
    end

    train.schedule = {
        current = 1,
        records = {
            {
                station = station_name,
                wait_conditions = {
                    {type = "time", compare_type = "and", ticks = 600}
                }
            }
        }
    }

    train.manual_mode = false
    train.recalculate_path(true)

    return true, "Schedule set to " .. station_name
end

local function dispatch_pod(player, pod)
    if not is_maglev_pod(pod) then
        return "Selected entity is not a maglev pod."
    end

    local cfg = pod_config(pod)
    if not cfg or not cfg.enabled then
        return "Autonomous mode is disabled."
    end

    if not cfg.destination_unit then
        return "Pick a destination station first."
    end

    local destination = find_station_by_unit(pod.surface, pod.force, cfg.destination_unit)
    if not is_valid(destination) then
        return "Destination station is missing."
    end

    if not destination.connected_rail then
        return "Destination is not connected to rail."
    end

    local train = pod.train
    if not train or not train.valid then
        return "Pod must be placed on a rail."
    end

    if train_has_locomotive(train) then
        return "This train already has a locomotive; use vanilla controls for that consist."
    end

    local ok, schedule_message = apply_train_schedule(train, destination)
    if not ok then
        return schedule_message
    end

    local s = store()
    s.active_jobs_by_train[train.id] = {
        train_id = train.id,
        pod_unit = pod.unit_number,
        destination_unit = destination.unit_number,
        cruise_speed = cfg.cruise_speed
    }

    return "Dispatched. " .. schedule_message
end

local function stop_pod(pod)
    if not is_maglev_pod(pod) then
        return "Selected entity is not a maglev pod."
    end

    local train = pod.train
    if not train or not train.valid then
        return "Pod is not currently on rail."
    end

    local s = store()
    s.active_jobs_by_train[train.id] = nil

    train.manual_mode = true
    train.speed = 0

    return "Autonomous drive stopped."
end

local function build_ui(player, pod)
    destroy_ui(player)

    local frame = player.gui.left.add({
        type = "frame",
        name = UI_FRAME,
        direction = "vertical",
        caption = "Maglev Pod Control"
    })

    frame.add({
        type = "label",
        caption = "Locomotive-style control for autonomous maglev wagons."
    })

    local cfg = pod_config(pod)

    frame.add({
        type = "checkbox",
        name = UI_ENABLED,
        state = cfg.enabled,
        caption = "Enable autonomous drive"
    })

    frame.add({
        type = "label",
        caption = "Cruise speed (tiles/tick, 0.05 to 1.20):"
    })

    frame.add({
        type = "textfield",
        name = UI_SPEED,
        text = string.format("%.2f", cfg.cruise_speed)
    })

    frame.add({
        type = "label",
        caption = "Destination station:"
    })

    frame.add({
        type = "list-box",
        name = UI_DEST_LIST,
        items = {},
        selected_index = 0
    })

    local controls = frame.add({type = "flow", direction = "horizontal"})
    controls.add({type = "button", name = UI_REFRESH, caption = "Refresh"})
    controls.add({type = "button", name = UI_CLEAR, caption = "Clear"})

    local actions = frame.add({type = "flow", direction = "horizontal"})
    actions.add({type = "button", name = UI_START, caption = "Dispatch"})
    actions.add({type = "button", name = UI_STOP, caption = "Stop"})

    frame.add({
        type = "label",
        name = UI_STATUS,
        caption = ""
    })

    local ui = player_ui(player.index)
    ui.selected_pod_unit = pod.unit_number

    refresh_destinations(player, pod)
end

local function on_selected_entity_changed(event)
    local player = game.get_player(event.player_index)
    if not player then
        return
    end

    local selected = player.selected
    if is_maglev_pod(selected) then
        build_ui(player, selected)
        return
    end

    destroy_ui(player)
end

local function on_gui_checked_state_changed(event)
    local element = event.element
    if not element or not element.valid or element.name ~= UI_ENABLED then
        return
    end

    local player = game.get_player(event.player_index)
    if not player then
        return
    end

    local pod = find_selected_pod(player)
    if not is_maglev_pod(pod) then
        return
    end

    local cfg = pod_config(pod)
    if not cfg then
        return
    end

    cfg.enabled = element.state
    update_status(player, pod)
end

local function on_gui_selection_state_changed(event)
    local element = event.element
    if not element or not element.valid or element.name ~= UI_DEST_LIST then
        return
    end

    local player = game.get_player(event.player_index)
    if not player then
        return
    end

    local pod = find_selected_pod(player)
    if not is_maglev_pod(pod) then
        return
    end

    local cfg = pod_config(pod)
    if not cfg then
        return
    end

    local ui = player_ui(player.index)
    local selected_index = element.selected_index
    if selected_index <= 0 then
        cfg.destination_unit = nil
    else
        cfg.destination_unit = ui.listed_destination_units[selected_index]
    end

    update_status(player, pod)
end

local function on_gui_text_changed(event)
    local element = event.element
    if not element or not element.valid or element.name ~= UI_SPEED then
        return
    end

    local player = game.get_player(event.player_index)
    if not player then
        return
    end

    local pod = find_selected_pod(player)
    if not is_maglev_pod(pod) then
        return
    end

    local cfg = pod_config(pod)
    if not cfg then
        return
    end

    local speed = parse_speed(element.text)
    if speed then
        cfg.cruise_speed = speed
        update_status(player, pod, "Cruise speed set to " .. string.format("%.2f", speed))
    else
        update_status(player, pod, "Cruise speed must be a number.")
    end
end

local function on_gui_click(event)
    local element = event.element
    if not element or not element.valid then
        return
    end

    if element.name ~= UI_REFRESH and element.name ~= UI_CLEAR and element.name ~= UI_START and element.name ~= UI_STOP then
        return
    end

    local player = game.get_player(event.player_index)
    if not player then
        return
    end

    local pod = find_selected_pod(player)
    if not is_maglev_pod(pod) then
        return
    end

    if element.name == UI_REFRESH then
        refresh_destinations(player, pod)
        return
    end

    if element.name == UI_CLEAR then
        local cfg = pod_config(pod)
        if cfg then
            cfg.destination_unit = nil
        end
        refresh_destinations(player, pod)
        return
    end

    if element.name == UI_START then
        local status = dispatch_pod(player, pod)
        update_status(player, pod, status)
        return
    end

    if element.name == UI_STOP then
        local status = stop_pod(pod)
        update_status(player, pod, status)
    end
end

local function should_drive(train)
    if train.state == defines.train_state.wait_signal then
        return false
    end

    if train.state == defines.train_state.wait_station then
        return false
    end

    return true
end

local function maintain_autonomous_motion(job)
    local train = get_train_by_id(job.train_id)
    if not train or not train.valid then
        return false
    end

    local pod = nil
    for _, carriage in pairs(train.carriages) do
        if is_maglev_pod(carriage) and carriage.unit_number == job.pod_unit then
            pod = carriage
            break
        end
    end

    if not is_maglev_pod(pod) then
        return false
    end

    if train_has_locomotive(train) then
        return false
    end

    local destination = find_station_by_unit(pod.surface, pod.force, job.destination_unit)
    if not is_valid(destination) then
        return false
    end

    if train.state == defines.train_state.wait_station and is_valid(train.station) then
        if train.station.unit_number == destination.unit_number then
            train.speed = 0
            return false
        end
    end

    if should_drive(train) then
        local target_speed = clamp(job.cruise_speed or DEFAULT_SPEED, MIN_SPEED, MAX_SPEED)
        if train.speed < 0 then
            train.speed = -target_speed
        else
            train.speed = target_speed
        end
    end

    return true
end

local function process_jobs()
    local s = store()
    for train_id, job in pairs(s.active_jobs_by_train) do
        local alive = maintain_autonomous_motion(job)
        if not alive then
            s.active_jobs_by_train[train_id] = nil
        end
    end
end

local function cleanup_entity(entity)
    if not is_valid(entity) then
        return
    end

    local s = store()

    if is_maglev_pod(entity) and entity.unit_number then
        s.pod_config_by_unit[entity.unit_number] = nil

        for train_id, job in pairs(s.active_jobs_by_train) do
            if job.pod_unit == entity.unit_number then
                s.active_jobs_by_train[train_id] = nil
            end
        end

        for _, player in pairs(game.players) do
            if player.valid then
                local ui = player_ui(player.index)
                if ui.selected_pod_unit == entity.unit_number then
                    destroy_ui(player)
                    ui.selected_pod_unit = nil
                end
            end
        end

        return
    end

    if entity.unit_number and STATION_NAMES[entity.name] then
        for _, cfg in pairs(s.pod_config_by_unit) do
            if cfg.destination_unit == entity.unit_number then
                cfg.destination_unit = nil
            end
        end

        for train_id, job in pairs(s.active_jobs_by_train) do
            if job.destination_unit == entity.unit_number then
                s.active_jobs_by_train[train_id] = nil
            end
        end
    end
end

local function ensure_initialized()
    store()
end

local AutonomousMaglev = {}

function AutonomousMaglev.on_init()
    ensure_initialized()
end

function AutonomousMaglev.on_configuration_changed()
    ensure_initialized()
end

function AutonomousMaglev.on_selected_entity_changed(event)
    on_selected_entity_changed(event)
end

function AutonomousMaglev.on_gui_checked_state_changed(event)
    on_gui_checked_state_changed(event)
end

function AutonomousMaglev.on_gui_selection_state_changed(event)
    on_gui_selection_state_changed(event)
end

function AutonomousMaglev.on_gui_text_changed(event)
    on_gui_text_changed(event)
end

function AutonomousMaglev.on_gui_click(event)
    on_gui_click(event)
end

function AutonomousMaglev.on_nth_tick_30()
    process_jobs()
end

function AutonomousMaglev.on_entity_died(event)
    cleanup_entity(event.entity)
end

function AutonomousMaglev.on_pre_player_mined_item(event)
    cleanup_entity(event.entity)
end

function AutonomousMaglev.on_robot_pre_mined(event)
    cleanup_entity(event.entity)
end

function AutonomousMaglev.on_script_raised_destroy(event)
    cleanup_entity(event.entity)
end

return AutonomousMaglev
