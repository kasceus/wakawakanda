local helpers = require("prototypes.entity._helpers")
local assembling = helpers.clone_entity("assembling-machine", "assembling-machine-3", "wakawakanda-assembling-machine-4", "__Wakawakanda__/graphics/icons/assembling-machine-3.png", "wakawakanda-assembling-machine-4")
if assembling then
    assembling.crafting_speed = 2.25
    assembling.module_slots = 6
    assembling.energy_usage = "500kW"
end
helpers.extend_if_valid(assembling)
