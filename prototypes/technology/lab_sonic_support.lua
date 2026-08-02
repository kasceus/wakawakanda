local sonic_pack = "wakawakanda-sonic-science-pack"

for _, lab in pairs(data.raw["lab"] or {}) do
    lab.inputs = lab.inputs or {}

    local has_sonic_pack = false
    for _, input in pairs(lab.inputs) do
        if input == sonic_pack then
            has_sonic_pack = true
            break
        end
    end

    if not has_sonic_pack then
        table.insert(lab.inputs, sonic_pack)
    end
end
