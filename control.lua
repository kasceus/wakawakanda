local runtime_modules = require("scripts.script_loader")
-- In control.lua (runtime stage)
if not script.active_mods["space-age"] then
  return
end
local function dispatch(handler_name, event)
	for _, module in pairs(runtime_modules) do
		local handler = module[handler_name]
		if handler then
			handler(event)
		end
	end
end

script.on_init(function()
	dispatch("on_init")
end)

script.on_configuration_changed(function(event)
	dispatch("on_configuration_changed", event)
end)

script.on_event(defines.events.on_selected_entity_changed, function(event)
	dispatch("on_selected_entity_changed", event)
end)

script.on_event(defines.events.on_gui_checked_state_changed, function(event)
	dispatch("on_gui_checked_state_changed", event)
end)

script.on_event(defines.events.on_gui_selection_state_changed, function(event)
	dispatch("on_gui_selection_state_changed", event)
end)

script.on_event(defines.events.on_gui_text_changed, function(event)
	dispatch("on_gui_text_changed", event)
end)

script.on_event(defines.events.on_gui_click, function(event)
	dispatch("on_gui_click", event)
end)

script.on_event(defines.events.on_train_changed_state, function(event)
	dispatch("on_train_changed_state", event)
end)

script.on_nth_tick(30, function()
	dispatch("on_nth_tick_30")
end)

script.on_event(defines.events.on_entity_died, function(event)
	dispatch("on_entity_died", event)
end)

script.on_event(defines.events.on_pre_player_mined_item, function(event)
	dispatch("on_pre_player_mined_item", event)
end)

script.on_event(defines.events.on_robot_pre_mined, function(event)
	dispatch("on_robot_pre_mined", event)
end)

script.on_event(defines.events.script_raised_destroy, function(event)
	dispatch("on_script_raised_destroy", event)
end)
