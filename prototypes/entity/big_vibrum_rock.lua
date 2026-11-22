local helpers = require("prototypes.entity._helpers")
local rock = helpers.clone_entity("simple-entity", "big-rock", "wakawakanda-big-vibrum-rock", "__Wakawakanda__/graphics/icons/big-vibrum-rock.png", "wakawakanda-big-vibrum-rock")
if rock then
    rock.max_health = 5000
end
helpers.extend_if_valid(rock)
