local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local scheduler = require("@shared/scheduler")
local world = require("@shared/world")
local jabby = require("@packages/jabby")

function start_jabby()
    local prefix = RunService:IsServer() and "Server" or "Client"

    jabby.register({
        applet = jabby.applets.world,
        name = `World - {prefix}`,
        configuration = {
            world = world,
        },
    })

    jabby.register({
        applet = jabby.applets.scheduler,
        name = `Scheduler - {prefix}`,
        configuration = {
            scheduler = scheduler :: any,
        },
    })

    jabby.set_check_function(function()
        return true
    end)

    if RunService:IsClient() then
        local mounted = false
        local client = jabby.obtain_client()

        UserInputService.InputBegan:Connect(function(input)
            if input.KeyCode ~= Enum.KeyCode.F4 then
                return
            end

            if mounted then
                client.unmount_all()
                mounted = false
            else
                client.spawn_app(client.apps.home)
                mounted = true
            end
        end)
    end
end

function start(systems_order: any)
    start_jabby()
    scheduler:addSystems(systems_order)
end

return start
