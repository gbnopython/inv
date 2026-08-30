
local aa = {
    "structure base home",
    "Side 1",
    "Side 2",
    "Side 3",
    "Laser"
}

local function aplicarTransparencia(obj)
    if table.find(aa, obj.Name) then
        if obj:IsA("BasePart") then
            obj.Transparency = 0.5
        end
    end
end


for _, obj in pairs(workspace:GetDescendants()) do
    aplicarTransparencia(obj)
end


workspace.DescendantAdded:Connect(function(obj)
    aplicarTransparencia(obj)
end)

-- by masssync/ferrari >3
