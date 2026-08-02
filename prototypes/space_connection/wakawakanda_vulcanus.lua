local vulcanus = data.raw.planet and data.raw.planet["vulcanus"]
local connection_icon = vulcanus and (vulcanus.starmap_icon or vulcanus.icon)
local connection_icon_size = vulcanus and (vulcanus.starmap_icon_size or vulcanus.icon_size) or 64

if not connection_icon then
    error("Wakawakanda requires a valid Vulcanus icon to define space-connection visuals.")
end

data:extend({
    {
        type = "space-connection",
        name = "wakawakanda-vulcanus-wakawakanda",
        from = "vulcanus",
        to = "wakawakanda",
        length = 5000,
        icon = connection_icon,
        icon_size = connection_icon_size
    },
    {
        type = "space-connection",
        name = "wakawakanda-vulcanus",
        from = "wakawakanda",
        to = "vulcanus",
        length = 5000,
        icon = connection_icon,
        icon_size = connection_icon_size
    }
})
