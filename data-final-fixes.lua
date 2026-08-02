if not (data.raw.planet and data.raw.planet["wakawakanda"]) then
    error("Wakawakanda planet prototype failed to register in data-final-fixes.")
end

require("prototypes.factoriopedia_descriptions")

local connections = data.raw["space-connection"]
if not connections then
    return
end

for name, connection in pairs(connections) do
    local touches_wakawakanda = connection.from == "wakawakanda" or connection.to == "wakawakanda"
    local is_vulcanus_link =
        (connection.from == "wakawakanda" and connection.to == "vulcanus") or
        (connection.from == "vulcanus" and connection.to == "wakawakanda")

    if touches_wakawakanda and not is_vulcanus_link then
        connections[name] = nil
    end
end
