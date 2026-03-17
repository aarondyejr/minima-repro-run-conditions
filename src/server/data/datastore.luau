local lyra = require("@packages/lyra")
local types = require("@self/types")
local t = require("@packages/t")

type datastore = {
    close: (self: datastore) -> (),
    template: types.PlayerData,
    store: lyra.PlayerStore<types.PlayerData>,
}

local datastore = {} :: datastore

datastore.template = {
    inventory = {},
    stats = {
        health = 100,
        stamina = 100,
        mana = 50,
    },
} :: types.PlayerData

datastore.schema = t.strictInterface({
    inventory = t.map(t.string, t.number),
    stats = t.strictInterface({
        health = t.number,
        stamina = t.number,
        mana = t.number,
    }),
})

datastore.store = lyra.createPlayerStore({
    name = "PlayerData",
    template = datastore.template,
    schema = datastore.schema,
})

function datastore:close()
    self.store:closeAsync()
end

return datastore
