data:extend({
    {
        type = "capsule",
        name = "wakawakanda-sonic-herb",
        icon = "__Wakawakanda__/graphics/icons/sonic_herb.png",
        icon_size = 64,
        item_group = "intermediate-products",
        subgroup = "wakawakanda-intermediate-product",
        order = "k[sonic-herb]",
        stack_size = 50,
        capsule_action = {
            type = "use-on-self",
            attack_parameters = {
                type = "projectile",
                ammo_category = "capsule",
                cooldown = 30,
                range = 0,
                ammo_type = {
                    category = "capsule",
                    target_type = "position",
                    action = {
                        type = "direct",
                        action_delivery = {
                            type = "instant",
                            target_effects = {
                                {
                                    type = "damage",
                                    damage = {amount = 50, type = "poison"}
                                }
                            }
                        }
                    }
                }
            }
        }
    }
})
