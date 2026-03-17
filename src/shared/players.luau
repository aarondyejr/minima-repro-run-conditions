local RunService = game:GetService("RunService")
local components = require("@shared/components")
local world = require("@shared/world")
local replecs = require("@packages/replecs")
local ref = require("@shared/ecs/ref")
local replicator = require("@shared/replicator")

local players = {}

function players.setup(player: Player)
    local entity = ref(player)
    world:set(entity, components.Player, player)

    if RunService:IsServer() then
        world:add(entity, replecs.networked)
        replicator.server:set_custom(entity, components.Player)
        replicator.server:set_reliable(entity, components.Player)
    end

    for _, callback in world:query(components.SetupPlayer):iter() do
        callback(player, entity)
    end
end

function players.cleanup(player: Player)
    local entity = ref.search(player)
    if entity then
        world:delete(entity)
    end
end

-- function players.start_current_players()
--     for _, player in Players:GetPlayers() do
--         players.setup(player)
--     end
-- end

-- function players.listen_for_players()
--     Players.PlayerAdded:Connect(players.setup)
--     Players.PlayerRemoving:Connect(players.cleanup)
-- end

return players
