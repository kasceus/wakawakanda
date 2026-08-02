local helpers = require("prototypes.entity._helpers")
local roboport = helpers.clone_entity("roboport", "roboport", "wakawakanda-vibrum-roboport", "__Wakawakanda__/graphics/icons/roboport.png", "wakawakanda-vibrum-roboport")
if roboport then
    roboport.logistics_radius = (roboport.logistics_radius or 25) + 10
    roboport.construction_radius = (roboport.construction_radius or 55) + 10
end
helpers.extend_if_valid(roboport)
