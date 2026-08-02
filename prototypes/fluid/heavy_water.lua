local water = table.deepcopy(data.raw["fluid"]["water"])
water.name = "wakawakanda-heavy-water"
water.base_color = {r = 0.35, g = 0.45, b = 0.95}
water.flow_color = {r = 0.35, g = 0.45, b = 0.95}
water.internal_name = "wakawakanda-heavy-water"
water.item_group = "intermediate-products"
water.subgroup = "wakawakanda"
water.order = "a[fluid]-b[heavy-water]"
data:extend({water})

