data:extend({
    {
        type = "technology",
        name = "wakawakanda-teleportation",
        icon = "__base__/graphics/technology/logistic-system.png",
        icon_size = 256,
        prerequisites = {"wakawakanda-vibro-industry", "wakawakanda-maglev-systems"},
        effects = {
            {type = "unlock-recipe", recipe = "wakawakanda-space-teleporter-sender"},
            {type = "unlock-recipe", recipe = "wakawakanda-space-teleporter-receiver"},
        },
        unit = {
            count = 2000,
            ingredients = {
                {"automation-science-pack", 1},
                {"logistic-science-pack", 1},
                {"chemical-science-pack", 1},
                {"production-science-pack", 1},
                {"utility-science-pack", 1},
                {"space-science-pack", 1},
                {"wakawakanda-sonic-science-pack", 1}
            },
            time = 60
        },
        order = "c-f"
    },
    {
        type="technology",
        name="wakawakanda-teleportation-2",
        icon = "__base__/graphics/technology/logistic-system.png",
        icon_size = 256,
        prerequisites = {"wakawakanda-teleportation","quantum-processor" },
        effects = {
            {type = "unlock-recipe", recipe = "wakawakanda-planetary-teleporter"}
        },
        unit={
            count = 3000,
            ingredients = {
                {"automation-science-pack", 1},
                {"logistic-science-pack", 1},
                {"chemical-science-pack", 1},
                {"production-science-pack", 1},
                {"utility-science-pack", 1},
                {"space-science-pack", 1},
                {"wakawakanda-sonic-science-pack", 1}
            },
            time = 60
        },
          
    }
})
