local base_rail_planner = data.raw["rail-planner"] and data.raw["rail-planner"]["rail"]
if not base_rail_planner then
	error("Wakawakanda could not find base rail-planner prototype 'rail'.")
end

local rail = table.deepcopy(base_rail_planner)
rail.name = "wakawakanda-hover-rail"
rail.icon = "__Wakawakanda__/graphics/icons/rail.png"
rail.icon_size = 64
rail.item_group = "logistics"
rail.subgroup = "wakawakanda-train-transport"
rail.order = "a[train-system]-z[hover-rail]"
rail.stack_size = 50

data:extend({rail})


  
    