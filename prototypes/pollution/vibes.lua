local base_pollution = data.raw["airborne-pollutant"] and data.raw["airborne-pollutant"]["pollution"]
if not base_pollution then
    return
end

local vibes = table.deepcopy(base_pollution)
vibes.name = "wakawakanda-vibes"
vibes.localised_name = {"airborne-pollutant-name.wakawakanda-vibes"}
vibes.localised_name_with_amount = "airborne-pollutant-name-with-amount.wakawakanda-vibes"
vibes.chart_color = {r = 0.37, g = 0.55, b = 0.95}

data:extend({vibes})