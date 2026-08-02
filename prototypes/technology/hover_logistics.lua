data:extend({
    {
        type = "technology",
        name = "wakawakanda-hover-logistics",
        icon = "__base__/graphics/technology/railway.png",
        icon_size = 256,
        prerequisites = {"wakawakanda-vibrum-processing", "railway"},
        effects = {
            {type = "unlock-recipe", recipe = "wakawakanda-hover-rail"},
            {type = "unlock-recipe", recipe = "wakawakanda-hover-elevator"},
            {type = "unlock-recipe", recipe = "wakawakanda-hover-rail-support"},
            {type = "unlock-recipe", recipe = "wakawakanda-maglev-train-stop"}
        },
        unit = {
            count = 800,
            ingredients = {
                {"automation-science-pack", 1},
                {"logistic-science-pack", 1},
                {"chemical-science-pack", 1},
                {"production-science-pack", 1},
                {"wakawakanda-sonic-science-pack", 1}
            },
            time = 45
        },
        order = "c-c"
    }
})
