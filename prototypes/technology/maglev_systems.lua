data:extend({
    {
        type = "technology",
        name = "wakawakanda-maglev-systems",
        icon = "__base__/graphics/technology/braking-force.png",
        icon_size = 256,
        prerequisites = {"wakawakanda-hover-logistics"},
        effects = {
            {type = "unlock-recipe", recipe = "wakawakanda-maglev-cargo-wagon"},
            {type = "unlock-recipe", recipe = "wakawakanda-maglev-fluid-wagon"},
            {type = "unlock-recipe", recipe = "wakawakanda-maglev-locomotive"},
            {type = "unlock-recipe", recipe = "wakawakanda-super-train-stop"}
        },
        unit = {
            count = 1200,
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
        order = "c-d"
    }
})
