local jecs = require("@packages/jecs")
local world = require("@shared/world")

function add_names<T>(entities: T): T
    for name, entity in pairs(entities :: any) do
        world:set(entity, jecs.Name, name)
    end
    return entities
end

return add_names
