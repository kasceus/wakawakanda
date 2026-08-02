local helpers = require("prototypes.entity._helpers")
local cargo_wagon = helpers.clone_entity("cargo-wagon", "cargo-wagon", "wakawakanda-maglev-cargo-wagon", "__Wakawakanda__/graphics/icons/cargo-wagon.png", "wakawakanda-maglev-cargo-wagon")
if cargo_wagon then
	-- High friction keeps unsupported/solo wagon behavior intentionally slower.
	cargo_wagon.friction_force = 3.0
	cargo_wagon.max_speed = 0.46
end
helpers.extend_if_valid(cargo_wagon)
