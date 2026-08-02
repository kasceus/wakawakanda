data:extend({
    {
        type = "technology",
        name = "wakawakanda-vibro-industry",
        icon = "__base__/graphics/technology/automation-3.png",
        icon_size = 256,
        prerequisites = {"wakawakanda-vibrum-processing", "automation-3"},
        effects = {
            {type = "unlock-recipe", recipe = "wakawakanda-assembling-machine-4"},
            {type = "unlock-recipe", recipe = "wakawakanda-vibro-pump"},
            {type = "unlock-recipe", recipe = "wakawakanda-vibroactor"},
            {type = "unlock-recipe", recipe = "wakawakanda-vibrum-roboport"}
        },
        unit = {
            count = 1400,
            ingredients = {
                {"automation-science-pack", 1},
                {"logistic-science-pack", 1},
                {"chemical-science-pack", 1},
                {"production-science-pack", 1},
                {"utility-science-pack", 1},
                {"wakawakanda-sonic-science-pack", 1}
            },
            time = 45
        },
        order = "c-e"
    }
})
