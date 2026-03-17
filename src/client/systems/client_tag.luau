local Players = game:GetService("Players")
local jecs = require("@packages/jecs")
local components = require("@shared/components")

local clientExists = false

local function condition()
    return not clientExists
end

local function client_tag(world: jecs.World)
    for entity, playerInstance in world:query(components.Player):iter() do
        if playerInstance == Players.LocalPlayer then
            world:add(entity, components.Client)
            clientExists = true
        end
    end
end

return {
    system = client_tag,
    runConditions = { condition },
}
