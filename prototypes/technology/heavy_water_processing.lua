data:extend({
     {
        type = "technology",
        name = "wakawakanda-heavy-water-processing",
        icon = "__base__/graphics/technology/kovarex-enrichment-process.png",
        icon_size = 256,
        prerequisites = {"wakawakanda-vibro-industry", "uranium-processing"},
        effects = {
            {type = "unlock-recipe", recipe = "wakawakanda-heavy-water"}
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
        order = "c-h"
    }
})