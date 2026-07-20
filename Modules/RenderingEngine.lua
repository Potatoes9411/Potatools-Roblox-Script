-- ════════════════════════════════════════════════════════════════════════════════════════
-- ROBLOX TESTING HUB v5.0 - RENDERING ENGINE MODULE
-- ════════════════════════════════════════════════════════════════════════════════════════
-- Advanced rendering, visual effects, and ESP system
-- ════════════════════════════════════════════════════════════════════════════════════════

local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local RenderingEngine = {}
RenderingEngine.espObjects = {}
RenderingEngine.visualEffects = {}
RenderingEngine.renderSettings = {
    espEnabled = false,
    espRange = 500,
    espUpdateInterval = 0.1,
    highlightColor = Color3.fromRGB(0, 255, 0),
    highlightTransparency = 0.5,
}
RenderingEngine.lastEspUpdate = 0

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ESP SYSTEM
-- ════════════════════════════════════════════════════════════════════════════════════════

function RenderingEngine:CreateESPBox(object, color, transparency)
    color = color or self.renderSettings.highlightColor
    transparency = transparency or self.renderSettings.highlightTransparency

    if not object:IsA("BasePart") then
        return nil
    end

    -- Create neon box for ESP
    local espBox = Instance.new("Part")
    espBox.Name = "ESPBox_" .. object.Name
    espBox.Shape = Enum.PartType.Ball
    espBox.Material = Enum.Material.Neon
    espBox.Color = color
    espBox.CanCollide = false
    espBox.CFrame = object.CFrame
    espBox.Size = Vector3.new(3, 3, 3)
    espBox.Transparency = transparency
    espBox.Parent = Workspace

    -- Store reference
    self.espObjects[object] = espBox

    return espBox
end

function RenderingEngine:CreateESPBillboard(object, labelText, color)
    color = color or self.renderSettings.highlightColor

    if not object:IsA("BasePart") then
        return nil
    end

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "ESPBillboard_" .. object.Name
    billboard.Size = UDim2.new(4, 0, 2, 0)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.MaxDistance = self.renderSettings.espRange
    billboard.Parent = object

    local label = Instance.new("TextLabel")
    label.Text = labelText
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 0.3
    label.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    label.TextColor3 = color
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = billboard

    return billboard
end

function RenderingEngine:CreatePlayerESP(player, showDistance)
    showDistance = showDistance or true

    if not player.Character then
        return nil
    end

    local character = player.Character
    local rootPart = character:FindFirstChild("HumanoidRootPart")

    if not rootPart then
        return nil
    end

    local labelText = player.Name
    if showDistance then
        local localPlayer = Players.LocalPlayer
        if localPlayer and localPlayer.Character then
            local localRootPart = localPlayer.Character:FindFirstChild("HumanoidRootPart")
            if localRootPart then
                local distance = (rootPart.Position - localRootPart.Position).Magnitude
                labelText = player.Name .. " [" .. math.floor(distance) .. "m]"
            end
        end
    end

    return self:CreateESPBillboard(rootPart, labelText, Color3.fromRGB(0, 255, 0))
end

function RenderingEngine:EnableESP(range)
    self.renderSettings.espEnabled = true
    self.renderSettings.espRange = range or 500

    print("[RenderingEngine] ESP enabled with range: " .. self.renderSettings.espRange)
end

function RenderingEngine:DisableESP()
    self.renderSettings.espEnabled = false
    self:ClearAllESP()

    print("[RenderingEngine] ESP disabled")
end

function RenderingEngine:ClearAllESP()
    for object, espBox in pairs(self.espObjects) do
        if espBox and espBox.Parent then
            espBox:Destroy()
        end
    end
    self.espObjects = {}
end

function RenderingEngine:UpdateESP()
    if not self.renderSettings.espEnabled then
        return
    end

    local currentTime = os.time()
    if currentTime - self.lastEspUpdate < self.renderSettings.espUpdateInterval then
        return
    end

    self.lastEspUpdate = currentTime

    local localPlayer = Players.LocalPlayer
    if not localPlayer or not localPlayer.Character then
        return
    end

    local localRootPart = localPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not localRootPart then
        return
    end

    -- Update or create ESP for all players
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= localPlayer and player.Character then
            local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
            if rootPart then
                local distance = (rootPart.Position - localRootPart.Position).Magnitude

                if distance <= self.renderSettings.espRange then
                    if not self.espObjects[rootPart] then
                        self:CreatePlayerESP(player, true)
                    end
                else
                    if self.espObjects[rootPart] then
                        self.espObjects[rootPart]:Destroy()
                        self.espObjects[rootPart] = nil
                    end
                end
            end
        end
    end
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- VISUAL EFFECTS
-- ════════════════════════════════════════════════════════════════════════════════════════

function RenderingEngine:HighlightObject(object, color, transparency)
    color = color or Color3.fromRGB(0, 255, 0)
    transparency = transparency or 0.3

    if not object:IsA("BasePart") then
        return nil
    end

    local highlight = Instance.new("Part")
    highlight.Name = "Highlight_" .. object.Name
    highlight.Shape = Enum.PartType.Ball
    highlight.Material = Enum.Material.Neon
    highlight.Color = color
    highlight.CanCollide = false
    highlight.Transparency = transparency
    highlight.Size = object.Size + Vector3.new(0.5, 0.5, 0.5)
    highlight.CFrame = object.CFrame
    highlight.Parent = Workspace

    -- Make it follow the original object
    local connection
    connection = RunService.Heartbeat:Connect(function()
        if object and object.Parent then
            highlight.CFrame = object.CFrame
        else
            connection:Disconnect()
            highlight:Destroy()
        end
    end)

    table.insert(self.visualEffects, highlight)
    return highlight
end

function RenderingEngine:CreateGlowEffect(object, color, size)
    color = color or Color3.fromRGB(255, 255, 0)
    size = size or 1

    if not object:IsA("BasePart") then
        return nil
    end

    object.Material = Enum.Material.Neon
    local originalColor = object.Color
    local originalTransparency = object.Transparency

    object.Color = color

    -- Pulsing effect
    local connection
    local time = 0
    connection = RunService.Heartbeat:Connect(function()
        time = time + 0.016
        if object and object.Parent then
            object.Transparency = originalTransparency + (math.sin(time * 2) * 0.3)
        else
            connection:Disconnect()
            object.Color = originalColor
            object.Transparency = originalTransparency
        end
    end)

    return connection
end

function RenderingEngine:CreateTracer(fromPosition, toPosition, color, thickness)
    color = color or Color3.fromRGB(255, 0, 0)
    thickness = thickness or 0.2

    local distance = (toPosition - fromPosition).Magnitude
    local midPoint = (fromPosition + toPosition) / 2

    local tracer = Instance.new("Part")
    tracer.Name = "Tracer"
    tracer.Shape = Enum.PartType.Cylinder
    tracer.Material = Enum.Material.Neon
    tracer.Color = color
    tracer.CanCollide = false
    tracer.CFrame = CFrame.new(midPoint, toPosition)
    tracer.Size = Vector3.new(thickness, thickness, distance)
    tracer.Transparency = 0.5
    tracer.Parent = Workspace

    table.insert(self.visualEffects, tracer)

    -- Auto-cleanup after 1 second
    game:GetService("Debris"):AddItem(tracer, 1)

    return tracer
end

function RenderingEngine:CreateExplosionEffect(position, size, color)
    color = color or Color3.fromRGB(255, 100, 0)
    size = size or 10

    local explosion = Instance.new("Part")
    explosion.Name = "ExplosionEffect"
    explosion.Shape = Enum.PartType.Ball
    explosion.Material = Enum.Material.Neon
    explosion.Color = color
    explosion.CanCollide = false
    explosion.Position = position
    explosion.Size = Vector3.new(size, size, size)
    explosion.Transparency = 0.3
    explosion.Parent = Workspace

    table.insert(self.visualEffects, explosion)

    -- Expand and fade out
    local startSize = size
    local connection
    local time = 0
    connection = RunService.Heartbeat:Connect(function()
        time = time + 0.016
        if explosion and explosion.Parent then
            local progress = math.min(time / 0.5, 1)
            explosion.Size = Vector3.new(
                startSize + (progress * 5),
                startSize + (progress * 5),
                startSize + (progress * 5)
            )
            explosion.Transparency = 0.3 + (progress * 0.7)

            if progress >= 1 then
                connection:Disconnect()
                explosion:Destroy()
            end
        else
            connection:Disconnect()
        end
    end)

    return explosion
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- CAMERA EFFECTS
-- ════════════════════════════════════════════════════════════════════════════════════════

function RenderingEngine:SetCameraFOV(fov)
    local camera = Workspace.CurrentCamera
    if camera then
        camera.FieldOfView = math.clamp(fov, 1, 120)
        return true
    end
    return false
end

function RenderingEngine:GetCameraFOV()
    local camera = Workspace.CurrentCamera
    return camera and camera.FieldOfView or 70
end

function RenderingEngine:ZoomCamera(amount)
    return self:SetCameraFOV(self:GetCameraFOV() - amount)
end

function RenderingEngine:EnableFreecam()
    local camera = Workspace.CurrentCamera
    if camera then
        camera.CameraType = Enum.CameraType.Scriptable
        return true
    end
    return false
end

function RenderingEngine:DisableFreecam()
    local camera = Workspace.CurrentCamera
    if camera then
        camera.CameraType = Enum.CameraType.Custom
        return true
    end
    return false
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- RENDERING SETTINGS
-- ════════════════════════════════════════════════════════════════════════════════════════

function RenderingEngine:SetESPColor(color)
    self.renderSettings.highlightColor = color
end

function RenderingEngine:SetESPTransparency(transparency)
    self.renderSettings.highlightTransparency = math.clamp(transparency, 0, 1)
end

function RenderingEngine:SetESPRange(range)
    self.renderSettings.espRange = math.max(range, 10)
end

function RenderingEngine:GetRenderSettings()
    return self.renderSettings
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- CLEANUP & UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function RenderingEngine:ClearAllEffects()
    for _, effect in ipairs(self.visualEffects) do
        if effect and effect.Parent then
            effect:Destroy()
        end
    end
    self.visualEffects = {}
    self:ClearAllESP()
end

function RenderingEngine:PrintRenderingStats()
    print("╔════════════════════════════════════════════════════════════════════╗")
    print("║         RENDERING ENGINE - STATISTICS")
    print("╠════════════════════════════════════════════════════════════════════╣")
    print("║ ESP Enabled: " .. (self.renderSettings.espEnabled and "YES" or "NO"))
    print("║ ESP Range: " .. self.renderSettings.espRange .. " studs")
    print("║ Active ESP Objects: " .. #self.espObjects)
    print("║ Active Visual Effects: " .. #self.visualEffects)
    print("║ Camera FOV: " .. self:GetCameraFOV())
    print("╚════════════════════════════════════════════════════════════════════╝")
end

function RenderingEngine:Initialize()
    -- Set up ESP update loop
    RunService.Heartbeat:Connect(function()
        self:UpdateESP()
    end)

    print("[RenderingEngine] Module initialized successfully")
end

return RenderingEngine
