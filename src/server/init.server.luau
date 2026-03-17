local Players = game:GetService("Players")
require("@packages/replecs")

local components = require("@shared/components")

local start = require("@shared/start")
local players = require("@shared/players")

local datastore = require("@self/data/datastore")
local world = require("@shared/world")
local ref = require("@shared/ecs/ref")

local replicator = require("@self/replicator")
local zap = require("@self/zap")

replicator:init()

local systems = require("@self/systems_order")

start(systems)

Players.PlayerAdded:Connect(function(player)
    datastore.store:loadAsync(player)

    players.setup(player)
end)

Players.PlayerRemoving:Connect(function(player)
    local entity = ref.search(player)

    if entity then
        local health = world:get(entity, components.Health)
        local stamina = world:get(entity, components.Stamina)
        local mana = world:get(entity, components.Mana)

        datastore.store:updateAsync(player, function(data)
            data.stats = {
                health = health,
                stamina = stamina,
                mana = mana,
            }

            return true
        end)
    end

    players.cleanup(player)

    datastore.store:unloadAsync(player)
end)

for _, player in Players:GetPlayers() do
    datastore.store:loadAsync(player)
    players.setup(player)
end

zap.WaitForServer.SetCallback(function(player)
    if replicator:is_player_ready(player) then
        return nil, nil
    end

    replicator:mark_player_ready(player)
    local buf, variants = replicator:get_full(player)

    return buf, variants
end)

game:BindToClose(function()
    datastore:close()
    task.wait(2)
end)
