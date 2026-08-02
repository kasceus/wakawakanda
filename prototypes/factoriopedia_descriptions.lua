local custom_names = {
    -- Entities
    "wakawakanda-hover-rail",
    "wakawakanda-hover-elevator",
    "wakawakanda-hover-rail-support",
    "wakawakanda-maglev-train-stop",
    "wakawakanda-super-train-stop",
    "wakawakanda-maglev-cargo-wagon",
    "wakawakanda-maglev-fluid-wagon",
    "wakawakanda-maglev-locomotive",
    "wakawakanda-vibrum-roboport",
    "wakawakanda-vibe-accumulator",
    "wakawakanda-assembling-machine-4",
    "wakawakanda-vibro-pump",
    "wakawakanda-vibroactor",
    "wakawakanda-space-teleporter-sender",
    "wakawakanda-space-teleporter-receiver",
    "wakawakanda-planetary-teleporter",
    "wakawakanda-big-vibrum-rock",

    -- Items and special item-like prototypes
    "wakawakanda-hover-rail",
    "wakawakanda-assembling-machine-4",
    "wakawakanda-big-vibrum-rock",
    "wakawakanda-hover-elevator",
    "wakawakanda-hover-rail-support",
    "wakawakanda-maglev-cargo-wagon",
    "wakawakanda-maglev-fluid-wagon",
    "wakawakanda-maglev-locomotive",
    "wakawakanda-maglev-train-stop",
    "wakawakanda-planetary-teleporter",
    "wakawakanda-refined-vibrum",
    "wakawakanda-sonic-herb",
    "wakawakanda-sonic-science-pack",
    "wakawakanda-space-teleporter-receiver",
    "wakawakanda-space-teleporter-sender",
    "wakawakanda-super-train-stop",
    "wakawakanda-vibe-accumulator",
    "wakawakanda-vibro-pump",
    "wakawakanda-vibroactor",
    "wakawakanda-vibrum-enriched-soil",
    "wakawakanda-vibrum-plate",
    "wakawakanda-vibrum-roboport",
    "wakawakanda-vibrum-tungsten-alloy",
    "wakawakanda-vibrum",

    -- Fluids, planet, pollution, resources, and map metadata
    "wakawakanda-heavy-water",
    "wakawakanda",
    "wakawakanda-vibes",
    "wakawakanda-vibrum-ore",
    "wakawakanda-dead-space",
    "wakawakanda-vulcanus-wakawakanda",
    "wakawakanda-vulcanus",

    -- Recipes
    "wakawakanda-hover-rail",
    "wakawakanda-hover-elevator",
    "wakawakanda-hover-rail-support",
    "wakawakanda-maglev-cargo-wagon",
    "wakawakanda-maglev-fluid-wagon",
    "wakawakanda-maglev-locomotive",
    "wakawakanda-maglev-train-stop",
    "wakawakanda-sonic-science-pack",
    "wakawakanda-super-train-stop",
    "wakawakanda-space-teleporter-sender",
    "wakawakanda-space-teleporter-receiver",
    "wakawakanda-planetary-teleporter",
    "wakawakanda-vibe-accumulator",
    "wakawakanda-assembling-machine-4",
    "wakawakanda-vibro-pump",
    "wakawakanda-vibroactor",
    "wakawakanda-refined-vibrum",
    "wakawakanda-vibrum-plate",
    "wakawakanda-vibrum-tungsten-alloy",
    "wakawakanda-vibrum-enriched-soil",
    "wakawakanda-vibrum-roboport",

    -- Technologies
    "wakawakanda-heavy-water-processing",
    "wakawakanda-hover-logistics",
    "wakawakanda-maglev-systems",
    "wakawakanda-sonic-science",
    "wakawakanda-teleportation",
    "wakawakanda-teleportation-2",
    "wakawakanda-vibro-industry",
    "wakawakanda-vibrum-processing",
    "planet-discovery-wakawakanda"
}

local function apply_factoriopedia_description(name)
    for _, group in pairs(data.raw) do
        local prototype = group[name]
        if prototype and not prototype.factoriopedia_description then
            prototype.factoriopedia_description = {"factoriopedia-description." .. name}
        end
    end
end

for _, name in pairs(custom_names) do
    apply_factoriopedia_description(name)
end
