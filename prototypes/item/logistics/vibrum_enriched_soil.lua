data:extend({
    {
        type = "item",
        name = "wakawakanda-vibrum-enriched-soil",
        icon = "__Wakawakanda__/graphics/icons/artificial-yumako-soil.png",
        icon_size = 64,
        subgroup = "terrain",
        order = "m[vibrum-enriched-soil]",
        stack_size = 100,
        place_as_tile = {
            result = "artificial-yumako-soil",
            condition_size = 1,
            condition = {layers = {water_tile = true}}
        }
    }
})
