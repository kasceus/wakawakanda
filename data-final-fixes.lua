if not mods["space-age"] then
  return
end
-- data-final-fixes.lua
if not (data.raw.planet and data.raw.planet["wakawakanda"]) then
    error("Wakawakanda planet prototype failed to register in data-final-fixes.")
end

require("prototypes.factoriopedia_descriptions")

local connections = data.raw["space-connection"]
if connections then
    for name, connection in pairs(connections) do
        local touches_wakawakanda = connection.from == "wakawakanda" or connection.to == "wakawakanda"
        local is_vulcanus_link =
            (connection.from == "wakawakanda" and connection.to == "vulcanus") or
            (connection.from == "vulcanus" and connection.to == "wakawakanda")

        if touches_wakawakanda and not is_vulcanus_link then
            connections[name] = nil
        end
    end
end

-- Populate crafting categories for wakawakanda-assembling-machine-4 from all existing categories
local machine = data.raw["assembling-machine"] and data.raw["assembling-machine"]["wakawakanda-assembling-machine-4"]
if machine and data.raw["recipe-category"] then
    local blacklist = {
        ["rocket-building"] = true,
        ["recycling"] = true,
        ["recycling-or-hand-crafting"] = true,
    }

    local all_categories = {}
    for category_name, _ in pairs(data.raw["recipe-category"]) do
        if not blacklist[category_name] then
            table.insert(all_categories, category_name)
        end
    end

    machine.crafting_categories = all_categories
end