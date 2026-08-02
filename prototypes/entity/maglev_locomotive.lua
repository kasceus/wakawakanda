local helpers = require("prototypes.entity._helpers")
local locomotive = helpers.clone_entity("locomotive", "locomotive", "wakawakanda-maglev-locomotive", "__Wakawakanda__/graphics/icons/locomotive.png", "wakawakanda-maglev-locomotive")
if locomotive then
    -- Void energy source means this locomotive no longer consumes fuel items.
    locomotive.energy_source = {type = "void"}

    -- Keep drag close to zero so maglev consists can outrun vanilla trains.
    locomotive.max_speed = 4.0
    locomotive.max_power = "20MW"
    locomotive.friction_force = 0.000001
    locomotive.air_resistance = 0.00005
    locomotive.reversing_power_modifier = 1.0
end
helpers.extend_if_valid(locomotive)
