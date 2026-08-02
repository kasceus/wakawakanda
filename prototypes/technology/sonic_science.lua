data:extend({
    {
        type = "technology",
        name = "wakawakanda-sonic-science",
        icon = "__space-age__/graphics/technology/metallurgic-science-pack.png",
        tint = {r=0.5, g=0.5, b=1},
        icon_size = 256,
        prerequisites = {"wakawakanda-vibrum-processing"},
        effects = {
            {type = "unlock-recipe", recipe = "wakawakanda-sonic-science-pack"},
            {type = "unlock-recipe", recipe = "wakawakanda-vibrum-enriched-soil"}
        },
        unit = {
            count = 1000,
            ingredients = {
                {"automation-science-pack", 1},
                {"logistic-science-pack", 1},
                {"chemical-science-pack", 1},
                {"production-science-pack", 1}
            },
            time = 45
        },
        order = "c-g"
    }
})
