local Players = game:GetService("Players")
local replicator = require("@self/replicator")
local zap = require("@shared/zap")
local utils = require("@shared/utilities/utils")
local start = require("@shared/start")
local world = require("@shared/world")
local components = require("@shared/components")

replicator:init()

local buf, variants = zap.WaitForServer.Call()

local systemsFolder = script.systems
local systems = {}

utils.addSystems(systemsFolder, systems)

start(systems)

if buf then
    replicator:apply_full(buf, variants)
end
