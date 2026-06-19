local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Parent = game.CoreGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0,200,0,120)
frame.Position = UDim2.new(0,20,0,100)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
frame.Parent = gui
frame.Active = true
frame.Draggable = true

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,30)
title.Text = "TSUM ESP"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundColor3 = Color3.fromRGB(50,50,50)
title.Parent = frame

local button = Instance.new("TextButton")
button.Size = UDim2.new(0.8,0,0,40)
button.Position = UDim2.new(0.1,0,0.4,0)
button.Text = "ESP OFF"
button.Parent = frame

local espEnabled = false
local espObjects = {}

local function createESP(obj)
    if espObjects[obj] then return end
    if obj:IsA("Model") or obj:IsA("Part") then
        local hl = Instance.new("Highlight")
        hl.FillTransparency = 0.5
        hl.OutlineTransparency = 0
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.Parent = obj
        espObjects[obj] = hl
    end
end

local function removeESP()
    for obj, hl in pairs(espObjects) do
        if hl then
            hl:Destroy()
        end
    end
    espObjects = {}
end

local function scanMap()
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("Model") or obj:IsA("Part") then
            local name = string.lower(obj.Name)

            if string.find(name,"item")
            or string.find(name,"drop")
            or string.find(name,"loot")
            or string.find(name,"box")
            or string.find(name,"phone")
            or string.find(name,"case")
            or string.find(name,"rare")
            then
                createESP(obj)
            end
        end
    end
end

button.MouseButton1Click:Connect(function()
    espEnabled = not espEnabled

    if espEnabled then
        button.Text = "ESP ON"
        scanMap()
    else
        button.Text = "ESP OFF"
        removeESP()
    end
end)

workspace.DescendantAdded:Connect(function(obj)
    if espEnabled then
        task.wait(0.1)
        local name = string.lower(obj.Name)

        if string.find(name,"item")
        or string.find(name,"drop")
        or string.find(name,"loot")
        or string.find(name,"box")
        or string.find(name,"phone")
        or string.find(name,"case")
        then
            createESP(obj)
        end
    end
end)
