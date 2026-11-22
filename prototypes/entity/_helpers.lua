local Helpers = {}

function Helpers.clone_entity(entity_type, source_name, new_name, icon, minable_result, localised_name)
    local source_group = data.raw[entity_type]
    if not source_group or not source_group[source_name] then
        return nil
    end

    local prototype = table.deepcopy(source_group[source_name])
    prototype.name = new_name
    prototype.icon = icon or prototype.icon
    prototype.icons = nil
    prototype.factoriopedia_description = {"factoriopedia-description." .. new_name}
    prototype.localised_name = {"entity-name." .. new_name}

    if minable_result then
        prototype.minable = prototype.minable or {mining_time = 0.5}
        prototype.minable.results = nil
        prototype.minable.result = minable_result

        -- Keep entity display text aligned with the item players place.
        prototype.localised_name = {"item-name." .. minable_result}
    end

    if localised_name then
        prototype.localised_name = localised_name
    end

    return prototype
end

function Helpers.extend_if_valid(prototype)
    if prototype then
        data:extend({prototype})
    end
end

return Helpers
