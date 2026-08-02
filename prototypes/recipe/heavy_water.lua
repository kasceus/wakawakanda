data:extend({
    {
        type = "recipe",
        name = "wakawakanda-heavy-water",
        icons = {
            {
                icon = "__base__/graphics/icons/fluid/water.png",
                icon_size = 64,
                tint = {r = 0.35, g = 0.45, b = 0.95, a = 0.95}
            }
        },
        categories ={ "centrifuging"},
        enabled = false,
        energy_required = 45,
        ingredients = {
            {type = "item", name = "uranium-fuel-cell", amount = 50},
            {type = "item", name = "uranium-238", amount = 100},
            {type = "item", name = "water-barrel", amount = 50}
        },
        results = {
            {type = "fluid", name = "wakawakanda-heavy-water", amount = 2500},
            {type = "item", name = "depleted-uranium-fuel-cell", amount = 50}
        },
        allow_decomposition = false
    }
})