local jecs = require("@packages/jecs")
local planck = require("@packages/planck")
local components = require("@shared/components")
local phase = planck.Phase

local datastore = require("@server/data/datastore")

local replicator = require("@server/replicator")

local function init_player(world: jecs.World)
    local init_player = world:entity()

    world:set(init_player, components.SetupPlayer, function(player, entity)
        local data = datastore.store:getAsync(player)
        world:set(entity, components.Health, data.stats.health)
        replicator:set_reliable(entity, components.Health)
        world:set(entity, components.Stamina, data.stats.stamina)
        replicator:set_reliable(entity, components.Stamina)
        world:set(entity, components.Mana, data.stats.mana)
        replicator:set_reliable(entity, components.Mana)
    end)
end

return {
    system = init_player,
    phase = phase.Startup,
}
