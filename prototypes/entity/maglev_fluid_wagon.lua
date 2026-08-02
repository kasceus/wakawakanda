local helpers = require("prototypes.entity._helpers")
local fluid_wagon = helpers.clone_entity("fluid-wagon", "fluid-wagon", "wakawakanda-maglev-fluid-wagon", "__Wakawakanda__/graphics/icons/fluid-wagon.png", "wakawakanda-maglev-fluid-wagon")
if fluid_wagon then
	-- High friction keeps unsupported/solo wagon behavior intentionally slower.
	fluid_wagon.friction_force = 3.0
	fluid_wagon.max_speed = 0.46
end
helpers.extend_if_valid(fluid_wagon)
