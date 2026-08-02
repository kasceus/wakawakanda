local helpers = require("prototypes.entity._helpers")
local accumulator = helpers.clone_entity("accumulator", "accumulator", "wakawakanda-vibe-accumulator", "__Wakawakanda__/graphics/icons/accumulator.png", "wakawakanda-vibe-accumulator")
if accumulator then
    accumulator.energy_source = accumulator.energy_source or {}
    accumulator.energy_source.buffer_capacity = "10MJ"
end
helpers.extend_if_valid(accumulator)
