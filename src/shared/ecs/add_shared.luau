local world = require("@shared/world")
local replecs = require("@packages/replecs")

function add_shared<T>(entities: T): T
    for _, entity in pairs(entities :: any) do
        world:add(entity, replecs.shared)
    end
    return entities
end

return add_shared
