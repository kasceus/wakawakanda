data:extend({
    {
        type = "recipe",
        name = "wakawakanda-space-teleporter-sender",
        enabled = false,
        energy_required = 8,
        ingredients = {
            {type = "item", name = "cargo-landing-pad", amount = 1},
            {type = "item", name = "processing-unit", amount = 20}
        },
        results = {{type = "item", name = "wakawakanda-space-teleporter-sender", amount = 1}}
    },
    {
        type = "recipe",
        name = "wakawakanda-space-teleporter-receiver",
        enabled = false,
        energy_required = 8,
        ingredients = {
            {type = "item", name = "steel-chest", amount = 1},
            {type = "item", name = "processing-unit", amount = 20}
        },
        results = {{type = "item", name = "wakawakanda-space-teleporter-receiver", amount = 1}}
    },
    {
        type = "recipe",
        name = "wakawakanda-planetary-teleporter",
        enabled = false,
        energy_required = 20,
        ingredients = {
            {type = "item", name = "wakawakanda-space-teleporter-sender", amount = 1},
            {type = "item", name = "wakawakanda-space-teleporter-receiver", amount = 1},
            {type = "item", name = "wakawakanda-vibe-accumulator", amount = 50},
            {type = "item", name = "quantum-processor", amount = 100}
        },
        results = {{type = "item", name = "wakawakanda-planetary-teleporter", amount = 1}}
    }
})
