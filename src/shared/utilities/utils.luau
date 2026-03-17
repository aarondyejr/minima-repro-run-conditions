local utils = {}

function utils.addSystems(folder: Folder, systems)
    for _, system in folder:GetDescendants() do
        if not system:IsA("ModuleScript") then
            continue
        end

        table.insert(systems, require(system))
    end
end

return utils
