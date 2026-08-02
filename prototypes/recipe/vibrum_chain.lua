data:extend({
    {
        type = "recipe",
        name = "wakawakanda-refined-vibrum",
        enabled = false,
        energy_required = 5,
        ingredients = {
            {type = "item", name = "wakawakanda-vibrum", amount = 5}
        },
        results = {{type = "item", name = "wakawakanda-refined-vibrum", amount = 1}}
    },
    {
        type = "recipe",
        name = "wakawakanda-vibrum-plate",
        enabled = false,
        energy_required = 5,
        ingredients = {
            {type = "item", name = "wakawakanda-refined-vibrum", amount = 5}
        },
        results = {{type = "item", name = "wakawakanda-vibrum-plate", amount = 1}}
    },
    {
        type = "recipe",
        name = "wakawakanda-vibrum-tungsten-alloy",
        enabled = false,
        energy_required = 8,
        ingredients = {
            {type = "item", name = "tungsten-plate", amount = 5},
            {type = "item", name = "wakawakanda-vibrum-plate", amount = 2},
            {type = "item", name = "wakawakanda-refined-vibrum", amount = 20}
        },
        results = {{type = "item", name = "wakawakanda-vibrum-tungsten-alloy", amount = 2}}
    }
})
