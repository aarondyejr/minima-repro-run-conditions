-- packages
local Planck = require("@packages/planck")
local PlanckJabby = require("@packages/planck-jabby")
local PlanckRunService = require("@packages/planck-runservice")

-- shared
local world = require("@shared/world")

-- local
local jabbyPlugin = PlanckJabby.new()
local runServicePlugin = PlanckRunService.Plugin.new()

return Planck.Scheduler.new(world):addPlugin(jabbyPlugin):addPlugin(runServicePlugin)
