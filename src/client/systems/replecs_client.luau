local collect = require("@shared/utilities/collect")
local zap = require("@shared/zap")
local replicator = require(script.Parent.Parent.replicator)

local reliable_updates = collect(zap.OnReliableUpdates.SetCallback)
local unreliable_updates = collect(zap.OnUnreliableUpdates.SetCallback)

local function replecs_client()
    for _, buf, variants in reliable_updates do
        replicator:apply_updates(buf, variants)
    end

    for _, buf, variants in unreliable_updates do
        replicator:apply_unreliable(buf, variants)
    end
end

return {
    system = replecs_client,
}
