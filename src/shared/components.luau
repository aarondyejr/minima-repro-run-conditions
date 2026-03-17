local jecs = require("@packages/jecs")
local world = require("@shared/world")
local replecs = require("@packages/replecs")
local add_shared = require("@shared/ecs/add_shared")
local add_names = require("@shared/ecs/add_names")
local ref = require("@shared/ecs/ref")

export type RunRequest = {
    player: jecs.Entity,
    dungeonId: string,
}

local components = {
    -- components
    Transform = world:component() :: jecs.Id<CFrame>,
    Player = world:component() :: jecs.Id<Player>,
    Health = world:component() :: jecs.Id<number>,
    Stamina = world:component() :: jecs.Id<number>,
    Mana = world:component() :: jecs.Id<number>,
    Model = world:component() :: jecs.Id<Model>,
    ResourceType = world:component() :: jecs.Id<string>,
    Yield = world:component() :: jecs.Id<number>,

    -- Util
    SetupPlayer = world:component() :: jecs.Id<(Player, jecs.Id) -> ()>,
    Cleanup = world:component() :: jecs.Id<(jecs.Id) -> ()>,
    Client = world:entity(),

    -- tags
}

world:set(components.Player, replecs.custom_handler, function(player: Player)
    local entity = ref(player)
    return entity
end)

world:set(components.Transform, replecs.serdes, {
    bytespan = 12,
    serialize = function(transform: CFrame)
        local buf = buffer.create(12)
        buffer.writef32(buf, 0, transform.X)
        buffer.writef32(buf, 4, transform.Y)
        buffer.writef32(buf, 8, transform.Z)
        return buf
    end,
    deserialize = function(buf: buffer)
        return CFrame.new(buffer.readf32(buf, 0), buffer.readf32(buf, 4), buffer.readf32(buf, 8))
    end,
})

world:removed(components.Cleanup, function(entity: jecs.Id)
    local callback = world:get(entity, components.Cleanup)

    if callback then
        callback(entity)
    end
end)

add_names(components)
add_shared(components)

return components
