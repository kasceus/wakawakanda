local base_ore = data.raw.resource and data.raw.resource["uranium-ore"]
if not base_ore then
    return
end

local vibrum = table.deepcopy(base_ore)
vibrum.name = "wakawakanda-vibrum-ore"
vibrum.minable = vibrum.minable or {}
vibrum.minable.result = "wakawakanda-vibrum"
vibrum.category = "basic-solid"
vibrum.icon = "__Wakawakanda__/graphics/icons/uranium-ore.png"
vibrum.icons = nil

if vibrum.stages and vibrum.stages.sheet then
    vibrum.stages.sheet.tint = {r = 0.45, g = 0.7, b = 1, a = 1}
end

data:extend({vibrum})
