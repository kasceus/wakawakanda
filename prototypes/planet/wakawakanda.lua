local vulcanus = data.raw.planet and data.raw.planet["vulcanus"]
if not vulcanus then
    return
end

local blue_glow_tint = {r = 0.45, g = 0.7, b = 1, a = 0.45}
local wakawakanda_icon = "__Wakawakanda__/graphics/icons/wakawakanda-planet.png"
local wakawakanda_icon_size = 256
local fog = vulcanus.surface_render_parameters.fog;
fog.color1={r=0.1, g=0.1, b=0.5, a=0.5}
fog.color2={r=0.1, g=0.1, b=0.6, a=0.5}
data:extend({
    {
        type = "planet",
        name = "wakawakanda",
        localised_name = {"space-location-name.wakawakanda"},
        localised_description = {"space-location-description.wakawakanda"},
        order = "h[wakawakanda]",

        distance = vulcanus.distance + .75,
        orientation = ((vulcanus.orientation or 0) - 0.005) % 1,
        magnitude = vulcanus.magnitude*.45,
        label_orientation = vulcanus.label_orientation,
        parked_platforms_orientation = vulcanus.parked_platforms_orientation,
        gravity_pull = vulcanus.gravity_pull,
        solar_power_in_space = 0,
        asteroid_spawn_influence = vulcanus.asteroid_spawn_influence,
        draw_orbit = true,

        -- Use the custom Wakawakanda art and keep the blue glow style.
        icons = {
            {icon = wakawakanda_icon, icon_size = wakawakanda_icon_size, tint = blue_glow_tint},
            {icon = wakawakanda_icon, icon_size = wakawakanda_icon_size, tint = blue_glow_tint}
        },
        icon = wakawakanda_icon,
        icon_size = wakawakanda_icon_size,
        starmap_icons = {
            {icon = wakawakanda_icon, icon_size = wakawakanda_icon_size, tint = blue_glow_tint},
            {icon = wakawakanda_icon, icon_size = wakawakanda_icon_size, tint = blue_glow_tint}
        },
        starmap_icon = wakawakanda_icon,
        starmap_icon_size = wakawakanda_icon_size,
        asteroid_spawn_definitions = table.deepcopy(vulcanus.asteroid_spawn_definitions),
        platform_procession_set = table.deepcopy(vulcanus.platform_procession_set),
        planet_procession_set = table.deepcopy(vulcanus.planet_procession_set),

        pollutant_type = "wakawakanda-vibes",
        surface_render_parameters = {
            platform_backdrop = {
                planet_surface ={
                    filename = "__Wakawakanda__/graphics/space/wakawakanda.png",
                    width = 2048,
                    height = 1024
                },
                planet_normal={
                    filename = "__Wakawakanda__/graphics/space/wakawakanda-normal.png",
                    width = 2048,
                    height = 1024
                },
                planet_reflectivity={
                    filename = "__Wakawakanda__/graphics/space/wakawakanda-reflectivity.png",
                    width = 2048,
                    height = 1024   
                },
                global_cloud={
                    filename = "__Wakawakanda__/graphics/space/wakawakanda-cloud.png",
                    width = 2048,
                    height = 1024
                },
                global_cloud_normal={
                    filename = "__Wakawakanda__/graphics/space/wakawakanda-cloud-normal.png",
                    width = 2048,
                    height = 1024
                },
                global_cloud_flow={
                    filename = "__Wakawakanda__/graphics/space/wakawakanda-cloud-flow.png",
                    width = 2048,
                    height = 1024
                },
                rotation_seconds = 120,
            },
            fog=fog,
        },
        surface_properties = {
            ["wakawakanda-dead-space"] = 1
        }
    }
})
