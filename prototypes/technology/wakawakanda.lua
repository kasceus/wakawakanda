data:extend(
    {
        {
            type="technology",
            name="planet-discovery-wakawakanda",
            icon = "__Wakawakanda__/graphics/technology/wakawakanda.png",
            icon_size = 256,
            prerequisites = {"planet-discovery-vulcanus"},  
            upgrade = false,
            effects = {
                {
                    type = "unlock-space-location",
                    space_location = "wakawakanda"
                }
            },
            unit={
                count = 1000,
                ingredients = {
                    {"automation-science-pack", 1},
                    {"logistic-science-pack", 1},
                    {"chemical-science-pack", 1},
                    {"production-science-pack", 1},
                    {"utility-science-pack", 1}
                },
                time = 30
            },
            order = "c-a"
        }
    }
)