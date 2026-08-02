data:extend({
    {
        type = "technology",
        name = "wakawakanda-vibrum-processing",
        icon = "__space-age__/graphics/technology/advanced-asteroid-processing.png",
        tint = {r=0.5, g=0.5, b=1},
        icon_size = 256,
        prerequisites = {"planet-discovery-wakawakanda"},
        effects = {
            {type = "unlock-recipe", recipe = "wakawakanda-refined-vibrum"},
            {type = "unlock-recipe", recipe = "wakawakanda-vibrum-plate"},
            {type = "unlock-recipe", recipe = "wakawakanda-vibrum-tungsten-alloy"},
            {type = "unlock-recipe", recipe = "wakawakanda-vibe-accumulator"}
        },
        unit = {
            count = 500,
            ingredients = {
                {"automation-science-pack", 1},
                {"logistic-science-pack", 1},
                {"chemical-science-pack", 1}
            },
            time = 30
        },
        order = "c-b"
    }
})
