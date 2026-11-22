local helpers = require("prototypes.entity._helpers")
local rail_types = require("prototypes.entity.hover_rail_types")

for _, rail_type in ipairs(rail_types) do
    helpers.extend_if_valid(helpers.clone_entity(
        rail_type.prototype_type,
        rail_type.source_name,
        rail_type.name,
        "__Wakawakanda__/graphics/icons/rail.png",
        "wakawakanda-hover-rail",
        {"entity-name." .. rail_type.name}
    ))
end
