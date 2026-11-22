local rail_types = require("prototypes.entity.hover_rail_types")
local base_rail_planner = data.raw["rail-planner"] and data.raw["rail-planner"]["rail"]
if not base_rail_planner then
	error("Wakawakanda could not find base rail-planner prototype 'rail'.")
end

local custom_rail_names = {}
for _, rail_type in ipairs(rail_types) do
	custom_rail_names[rail_type.source_name] = rail_type.name
end
custom_rail_names["rail-ramp"] = "wakawakanda-hover-elevator"

local rail = table.deepcopy(base_rail_planner)
rail.name = "wakawakanda-hover-rail"
rail.place_result = "wakawakanda-hover-rail"
rail.icon = "__Wakawakanda__/graphics/icons/rail.png"
rail.icon_size = 64
rail.item_group = "logistics"
rail.subgroup = "wakawakanda-train-transport"
rail.order = "a[train-system]-z[hover-rail]"
rail.stack_size = 50
rail.support = "wakawakanda-hover-rail-support"
rail.rails = {}

for _, source_name in ipairs(base_rail_planner.rails) do
	local custom_name = custom_rail_names[source_name]
	if not custom_name then
		error("Wakawakanda has no custom rail entity for rail-planner entry '" .. source_name .. "'.")
	end
	rail.rails[#rail.rails + 1] = custom_name
end

data:extend({rail})


  
    