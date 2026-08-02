local helpers = require("prototypes.entity._helpers")
local vibro_pump = helpers.clone_entity("mining-drill", "pumpjack", "wakawakanda-vibro-pump", "__Wakawakanda__/graphics/icons/pumpjack.png", "wakawakanda-vibro-pump")
if vibro_pump then
    vibro_pump.module_slots = 4
    vibro_pump.mining_speed = (vibro_pump.mining_speed or 1) * 1.5
end
helpers.extend_if_valid(vibro_pump)
