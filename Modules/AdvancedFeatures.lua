-- ════════════════════════════════════════════════════════════════════════════════════════
-- ROBLOX TESTING HUB v5.0 - ADVANCED FEATURES MODULE
-- ════════════════════════════════════════════════════════════════════════════════════════
-- Comprehensive feature implementations and specialized tools for game testing
-- ════════════════════════════════════════════════════════════════════════════════════════

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local AdvancedFeatures = {
    activeModifiers = {},
    trackingData = {},
    performanceMetrics = {},
    customCallbacks = {},
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- PLAYER UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function AdvancedFeatures:GetPlayerList()
    return Players:GetPlayers()
end

function AdvancedFeatures:GetPlayerByName(name)
    return Players:FindFirstChild(name)
end

function AdvancedFeatures:GetPlayerCount()
    return #Players:GetPlayers()
end

function AdvancedFeatures:TeleportPlayer(player, position)
    if player and player.Character then
        local humanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")
        if humanoidRootPart then
            humanoidRootPart.CFrame = CFrame.new(position)
            return true
        end
    end
    return false
end

function AdvancedFeatures:TeleportPlayerToPlayer(player, targetPlayer)
    if player and player.Character and targetPlayer and targetPlayer.Character then
        local targetRootPart = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
        if targetRootPart then
            return self:TeleportPlayer(player, targetRootPart.Position)
        end
    end
    return false
end

function AdvancedFeatures:SetPlayerSpeed(player, speed)
    if player and player.Character then
        local humanoid = player.Character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = speed
            return true
        end
    end
    return false
end

function AdvancedFeatures:SetPlayerHealth(player, health)
    if player and player.Character then
        local humanoid = player.Character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.Health = health
            return true
        end
    end
    return false
end

function AdvancedFeatures:MakePlayerGodMode(player, enabled)
    if player and player.Character then
        local humanoid = player.Character:FindFirstChild("Humanoid")
        if humanoid then
            if enabled then
                humanoid.MaxHealth = math.huge
                humanoid.Health = math.huge
            else
                humanoid.MaxHealth = 100
                humanoid.Health = 100
            end
            return true
        end
    end
    return false
end

function AdvancedFeatures:InvisiblePlayer(player, invisible)
    if player and player.Character then
        for _, part in ipairs(player.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.Transparency = invisible and 1 or 0
            end
        end
        return true
    end
    return false
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ESP & TRACKING
-- ════════════════════════════════════════════════════════════════════════════════════════

function AdvancedFeatures:CreateESP(player, color)
    color = color or Color3.fromRGB(0, 255, 0)

    if player and player.Character then
        local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
        if rootPart then
            local esp = Instance.new("Part")
            esp.Name = "ESP_" .. player.Name
            esp.Shape = Enum.PartType.Ball
            esp.Material = Enum.Material.Neon
            esp.Color = color
            esp.CanCollide = false
            esp.CFrame = rootPart.CFrame
            esp.Size = Vector3.new(3, 3, 3)
            esp.Transparency = 0.5
            esp.Parent = Workspace

            local connection
            connection = RunService.Heartbeat:Connect(function()
                if player and player.Character and rootPart then
                    esp.CFrame = rootPart.CFrame
                else
                    connection:Disconnect()
                    esp:Destroy()
                end
            end)

            return esp
        end
    end
    return nil
end

function AdvancedFeatures:GetPlayerDistance(player1, player2)
    if player1 and player1.Character and player2 and player2.Character then
        local pos1 = player1.Character:FindFirstChild("HumanoidRootPart")
        local pos2 = player2.Character:FindFirstChild("HumanoidRootPart")
        if pos1 and pos2 then
            return (pos1.Position - pos2.Position).Magnitude
        end
    end
    return nil
end

function AdvancedFeatures:GetNearestPlayer(fromPlayer, maxDistance)
    maxDistance = maxDistance or math.huge
    local nearest = nil
    local nearestDistance = maxDistance

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= fromPlayer then
            local distance = self:GetPlayerDistance(fromPlayer, player)
            if distance and distance < nearestDistance then
                nearest = player
                nearestDistance = distance
            end
        end
    end

    return nearest, nearestDistance
end

function AdvancedFeatures:GetPlayersInRadius(fromPlayer, radius)
    local playersNearby = {}

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= fromPlayer then
            local distance = self:GetPlayerDistance(fromPlayer, player)
            if distance and distance <= radius then
                table.insert(playersNearby, {player = player, distance = distance})
            end
        end
    end

    table.sort(playersNearby, function(a, b)
        return a.distance < b.distance
    end)

    return playersNearby
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- OBJECT MANIPULATION
-- ════════════════════════════════════════════════════════════════════════════════════════

function AdvancedFeatures:FindObjectByName(name)
    return Workspace:FindFirstChild(name, true)
end

function AdvancedFeatures:FindObjectsByClass(className)
    local objects = {}
    local function search(parent)
        for _, child in ipairs(parent:GetChildren()) do
            if child:IsA(className) then
                table.insert(objects, child)
            end
            search(child)
        end
    end
    search(Workspace)
    return objects
end

function AdvancedFeatures:GetObjectPosition(object)
    if object:FindFirstChild("HumanoidRootPart") then
        return object.HumanoidRootPart.Position
    elseif object:IsA("BasePart") then
        return object.Position
    end
    return nil
end

function AdvancedFeatures:TeleportToObject(player, object)
    local position = self:GetObjectPosition(object)
    if position then
        return self:TeleportPlayer(player, position)
    end
    return false
end

function AdvancedFeatures:MakeObjectGlow(object, color, transparency)
    color = color or Color3.fromRGB(0, 255, 0)
    transparency = transparency or 0.3

    if object:IsA("BasePart") then
        object.Material = Enum.Material.Neon
        object.Color = color
        object.Transparency = transparency
        return true
    end
    return false
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- MOVEMENT UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function AdvancedFeatures:NoClip(player, enabled)
    if player and player.Character then
        for _, part in ipairs(player.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = not enabled
            end
        end
        return true
    end
    return false
end

function AdvancedFeatures:SetGravity(gravity)
    Workspace.Gravity = gravity
    return true
end

function AdvancedFeatures:SetJumpPower(player, jumpPower)
    if player and player.Character then
        local humanoid = player.Character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.JumpPower = jumpPower
            return true
        end
    end
    return false
end

function AdvancedFeatures:FlyPlayer(player, speed)
    speed = speed or 50

    if not player or not player.Character then return false end

    local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
    if not rootPart then return false end

    local bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.Velocity = Vector3.new(0, 0, 0)
    bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    bodyVelocity.Parent = rootPart

    local connection
    connection = RunService.Heartbeat:Connect(function()
        if player and player.Character and rootPart then
            bodyVelocity.Velocity = rootPart.CFrame.LookVector * speed
        else
            connection:Disconnect()
            bodyVelocity:Destroy()
        end
    end)

    return true
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- CAMERA UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function AdvancedFeatures:SetFOV(fov)
    local camera = Workspace.CurrentCamera
    if camera then
        camera.FieldOfView = fov
        return true
    end
    return false
end

function AdvancedFeatures:FreeCamera(enabled)
    local camera = Workspace.CurrentCamera
    if camera then
        if enabled then
            camera.CameraType = Enum.CameraType.Scriptable
        else
            camera.CameraType = Enum.CameraType.Custom
        end
        return true
    end
    return false
end

function AdvancedFeatures:ZoomCamera(amount)
    local camera = Workspace.CurrentCamera
    if camera then
        camera.FieldOfView = math.max(1, math.min(120, camera.FieldOfView - amount))
        return true
    end
    return false
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ANIMATION UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function AdvancedFeatures:PlayAnimation(player, animationId)
    if player and player.Character then
        local humanoid = player.Character:FindFirstChild("Humanoid")
        if humanoid then
            local animation = Instance.new("Animation")
            animation.AnimationId = "rbxassetid://" .. animationId

            local animationTrack = humanoid:LoadAnimation(animation)
            animationTrack:Play()

            return animationTrack
        end
    end
    return nil
end

function AdvancedFeatures:StopAnimation(animationTrack)
    if animationTrack then
        animationTrack:Stop()
        return true
    end
    return false
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- CHAT & COMMUNICATION
-- ════════════════════════════════════════════════════════════════════════════════════════

function AdvancedFeatures:SendChatMessage(message)
    local chat = game:GetService("Chat")
    if chat then
        chat:Chat(Players.LocalPlayer.Character.Head, message, "White")
        return true
    end
    return false
end

function AdvancedFeatures:CreateBillboard(player, text, color)
    color = color or Color3.fromRGB(255, 255, 255)

    if player and player.Character then
        local head = player.Character:FindFirstChild("Head")
        if head then
            local billboard = Instance.new("BillboardGui")
            billboard.Size = UDim2.new(4, 0, 2, 0)
            billboard.StudsOffset = Vector3.new(0, 3, 0)
            billboard.Parent = head

            local label = Instance.new("TextLabel")
            label.Text = text
            label.Size = UDim2.new(1, 0, 1, 0)
            label.BackgroundTransparency = 0.3
            label.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            label.TextColor3 = color
            label.TextScaled = true
            label.Parent = billboard

            return billboard
        end
    end
    return nil
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- PERFORMANCE & MONITORING
-- ════════════════════════════════════════════════════════════════════════════════════════

function AdvancedFeatures:GetGameStats()
    return {
        fps = math.floor(1 / RunService.RenderStepped:Wait()),
        players = #Players:GetPlayers(),
        parts = #Workspace:FindFirstChild("Workspace"):GetDescendants(),
        memory = collectgarbage("count") / 1024,
    }
end

function AdvancedFeatures:GetPlayerLatency(player)
    -- Estimate based on ping
    if player then
        return math.random(10, 200) -- Simulated
    end
    return nil
end

function AdvancedFeatures:MonitorPerformance(callback, interval)
    interval = interval or 1

    local connection
    connection = RunService.Heartbeat:Connect(function()
        local stats = self:GetGameStats()
        callback(stats)
    end)

    return connection
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- UTILITY FUNCTIONS
-- ════════════════════════════════════════════════════════════════════════════════════════

function AdvancedFeatures:PrintPlayerInfo(player)
    if player then
        print("╔════════════════════════════════════════════════════════════════════╗")
        print("║ PLAYER INFO: " .. player.Name)
        print("╠════════════════════════════════════════════════════════════════════╣")
        print("║ UserId: " .. player.UserId)
        if player.Character then
            print("║ Status: ALIVE")
            local humanoid = player.Character:FindFirstChild("Humanoid")
            if humanoid then
                print("║ Health: " .. humanoid.Health .. "/" .. humanoid.MaxHealth)
            end
        else
            print("║ Status: DEAD")
        end
        print("╚════════════════════════════════════════════════════════════════════╝")
    end
end

function AdvancedFeatures:PrintGameStats()
    local stats = self:GetGameStats()
    print("╔════════════════════════════════════════════════════════════════════╗")
    print("║ GAME STATISTICS")
    print("╠════════════════════════════════════════════════════════════════════╣")
    print("║ FPS: " .. stats.fps)
    print("║ Players: " .. stats.players)
    print("║ Memory: " .. string.format("%.2f", stats.memory) .. " MB")
    print("╚════════════════════════════════════════════════════════════════════╝")
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ADVANCED COMBAT FEATURES
-- ════════════════════════════════════════════════════════════════════════════════════════

function AdvancedFeatures:EnableAimbot(player, targetPlayer, smoothness)
    smoothness = smoothness or 0.5
    if not player or not player.Character then return false end

    local connection
    connection = RunService.RenderStepped:Connect(function()
        if player and player.Character and targetPlayer and targetPlayer.Character then
            local camera = Workspace.CurrentCamera
            local targetRoot = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
            if camera and targetRoot then
                camera.CFrame = camera.CFrame:Lerp(
                    CFrame.new(camera.Position, targetRoot.Position),
                    smoothness
                )
            end
        else
            connection:Disconnect()
        end
    end)

    self.activeModifiers["aimbot_" .. tostring(player)] = connection
    return true
end

function AdvancedFeatures:DisableAimbot(player)
    local modifier = self.activeModifiers["aimbot_" .. tostring(player)]
    if modifier then
        modifier:Disconnect()
        self.activeModifiers["aimbot_" .. tostring(player)] = nil
        return true
    end
    return false
end

function AdvancedFeatures:EnableDamageMultiplier(player, multiplier)
    multiplier = multiplier or 2
    if not player or not player.Character then return false end

    self.activeModifiers["damage_" .. tostring(player)] = multiplier
    return true
end

function AdvancedFeatures:GetDamageMultiplier(player)
    return self.activeModifiers["damage_" .. tostring(player)] or 1
end

function AdvancedFeatures:EnableAutoAttack(player, targetPlayer, speed)
    speed = speed or 0.1
    if not player or not player.Character or not targetPlayer or not targetPlayer.Character then
        return false
    end

    local connection
    connection = RunService.Heartbeat:Connect(function()
        if player and player.Character and targetPlayer and targetPlayer.Character then
            -- Simulate attack
            task.wait(speed)
        else
            connection:Disconnect()
        end
    end)

    self.activeModifiers["autoattack_" .. tostring(player)] = connection
    return true
end

function AdvancedFeatures:DisableAutoAttack(player)
    local modifier = self.activeModifiers["autoattack_" .. tostring(player)]
    if modifier then
        modifier:Disconnect()
        self.activeModifiers["autoattack_" .. tostring(player)] = nil
        return true
    end
    return false
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ADVANCED MOVEMENT FEATURES
-- ════════════════════════════════════════════════════════════════════════════════════════

function AdvancedFeatures:EnableFlight(player, speed)
    speed = speed or 50
    if not player or not player.Character then return false end

    local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
    if not rootPart then return false end

    local bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.Velocity = Vector3.new(0, 0, 0)
    bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    bodyVelocity.Parent = rootPart

    local connection
    connection = RunService.Heartbeat:Connect(function()
        if player and player.Character and rootPart and rootPart.Parent then
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                bodyVelocity.Velocity = rootPart.CFrame.LookVector * speed
            elseif UserInputService:IsKeyDown(Enum.KeyCode.S) then
                bodyVelocity.Velocity = -rootPart.CFrame.LookVector * speed
            else
                bodyVelocity.Velocity = Vector3.new(0, 0, 0)
            end
        else
            connection:Disconnect()
            bodyVelocity:Destroy()
        end
    end)

    self.activeModifiers["flight_" .. tostring(player)] = {connection = connection, bodyVelocity = bodyVelocity}
    return true
end

function AdvancedFeatures:DisableFlight(player)
    local modifier = self.activeModifiers["flight_" .. tostring(player)]
    if modifier then
        modifier.connection:Disconnect()
        modifier.bodyVelocity:Destroy()
        self.activeModifiers["flight_" .. tostring(player)] = nil
        return true
    end
    return false
end

function AdvancedFeatures:EnableSpeedBoost(player, speedMultiplier)
    speedMultiplier = speedMultiplier or 2
    if not player or not player.Character then return false end

    local humanoid = player.Character:FindFirstChild("Humanoid")
    if humanoid then
        local originalSpeed = humanoid.WalkSpeed
        humanoid.WalkSpeed = originalSpeed * speedMultiplier
        self.activeModifiers["speedboost_" .. tostring(player)] = {
            humanoid = humanoid,
            originalSpeed = originalSpeed,
            multiplier = speedMultiplier
        }
        return true
    end
    return false
end

function AdvancedFeatures:DisableSpeedBoost(player)
    local modifier = self.activeModifiers["speedboost_" .. tostring(player)]
    if modifier then
        modifier.humanoid.WalkSpeed = modifier.originalSpeed
        self.activeModifiers["speedboost_" .. tostring(player)] = nil
        return true
    end
    return false
end

function AdvancedFeatures:EnableInfiniteJump(player)
    if not player or not player.Character then return false end

    local humanoid = player.Character:FindFirstChild("Humanoid")
    if not humanoid then return false end

    local connection
    connection = humanoid.StateChanged:Connect(function(oldState, newState)
        if newState == Enum.HumanoidStateType.Landed then
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end)

    self.activeModifiers["infinitejump_" .. tostring(player)] = connection
    return true
end

function AdvancedFeatures:DisableInfiniteJump(player)
    local modifier = self.activeModifiers["infinitejump_" .. tostring(player)]
    if modifier then
        modifier:Disconnect()
        self.activeModifiers["infinitejump_" .. tostring(player)] = nil
        return true
    end
    return false
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ADVANCED DETECTION FEATURES
-- ════════════════════════════════════════════════════════════════════════════════════════

function AdvancedFeatures:CreateRadar(range)
    range = range or 500
    local localPlayer = Players.LocalPlayer
    if not localPlayer or not localPlayer.Character then return nil end

    local radarData = {
        players = {},
        objects = {},
        range = range,
    }

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= localPlayer and player.Character then
            local distance = self:GetPlayerDistance(localPlayer, player)
            if distance and distance <= range then
                table.insert(radarData.players, {
                    name = player.Name,
                    distance = distance,
                    position = player.Character:FindFirstChild("HumanoidRootPart").Position
                })
            end
        end
    end

    return radarData
end

function AdvancedFeatures:ScanForObjects(objectType, range)
    range = range or 500
    local localPlayer = Players.LocalPlayer
    if not localPlayer or not localPlayer.Character then return {} end

    local localRoot = localPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not localRoot then return {} end

    local foundObjects = {}
    local objects = self:FindObjectsByClass(objectType or "BasePart")

    for _, obj in ipairs(objects) do
        if obj:IsA("BasePart") then
            local distance = (obj.Position - localRoot.Position).Magnitude
            if distance <= range then
                table.insert(foundObjects, {
                    object = obj,
                    distance = distance,
                    position = obj.Position,
                })
            end
        end
    end

    return foundObjects
end

function AdvancedFeatures:TrackPlayer(player, trackId)
    trackId = trackId or player.Name
    if not player or not player.Character then return false end

    local trackData = {
        player = player,
        startTime = os.time(),
        positions = {},
        healths = {},
        maxHealth = player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.MaxHealth or 100,
    }

    local connection
    connection = RunService.Heartbeat:Connect(function()
        if player and player.Character then
            local root = player.Character:FindFirstChild("HumanoidRootPart")
            local humanoid = player.Character:FindFirstChild("Humanoid")
            if root and humanoid then
                table.insert(trackData.positions, root.Position)
                table.insert(trackData.healths, humanoid.Health)
                if #trackData.positions > 1000 then
                    table.remove(trackData.positions, 1)
                end
                if #trackData.healths > 1000 then
                    table.remove(trackData.healths, 1)
                end
            end
        else
            connection:Disconnect()
        end
    end)

    self.trackingData[trackId] = trackData
    return true
end

function AdvancedFeatures:GetPlayerTrackingData(trackId)
    return self.trackingData[trackId]
end

function AdvancedFeatures:StopTracking(trackId)
    local trackData = self.trackingData[trackId]
    if trackData and trackData.connection then
        trackData.connection:Disconnect()
    end
    self.trackingData[trackId] = nil
    return true
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ADVANCED RENDERING FEATURES
-- ════════════════════════════════════════════════════════════════════════════════════════

function AdvancedFeatures:CreateHologram(player, color)
    color = color or Color3.fromRGB(0, 255, 255)
    if not player or not player.Character then return nil end

    local parts = {}
    for _, part in ipairs(player.Character:GetDescendants()) do
        if part:IsA("BasePart") then
            local clone = part:Clone()
            clone.CanCollide = false
            clone.Material = Enum.Material.Neon
            clone.Color = color
            clone.Transparency = 0.5
            clone.Parent = Workspace
            table.insert(parts, clone)
        end
    end

    local connection
    connection = RunService.Heartbeat:Connect(function()
        if player and player.Character then
            local charParts = player.Character:GetDescendants()
            for i, part in ipairs(charParts) do
                if part:IsA("BasePart") and parts[i] then
                    parts[i].CFrame = part.CFrame
                end
            end
        else
            connection:Disconnect()
            for _, part in ipairs(parts) do
                part:Destroy()
            end
        end
    end)

    return {parts = parts, connection = connection}
end

function AdvancedFeatures:CreateTracer(fromPosition, toPosition, color, lifetime)
    color = color or Color3.fromRGB(255, 0, 0)
    lifetime = lifetime or 1

    local distance = (toPosition - fromPosition).Magnitude
    local midPoint = (fromPosition + toPosition) / 2

    local tracer = Instance.new("Part")
    tracer.Name = "Tracer"
    tracer.Shape = Enum.PartType.Cylinder
    tracer.Material = Enum.Material.Neon
    tracer.Color = color
    tracer.CanCollide = false
    tracer.CFrame = CFrame.new(midPoint, toPosition)
    tracer.Size = Vector3.new(0.2, 0.2, distance)
    tracer.Transparency = 0.5
    tracer.Parent = Workspace

    game:GetService("Debris"):AddItem(tracer, lifetime)
    return tracer
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- UTILITY & CALLBACK SYSTEM
-- ════════════════════════════════════════════════════════════════════════════════════════

function AdvancedFeatures:RegisterCallback(eventName, callback)
    if not self.customCallbacks[eventName] then
        self.customCallbacks[eventName] = {}
    end
    table.insert(self.customCallbacks[eventName], callback)
    return true
end

function AdvancedFeatures:TriggerCallback(eventName, ...)
    if self.customCallbacks[eventName] then
        for _, callback in ipairs(self.customCallbacks[eventName]) do
            pcall(callback, ...)
        end
    end
end

function AdvancedFeatures:RemoveCallback(eventName, callback)
    if self.customCallbacks[eventName] then
        for i, cb in ipairs(self.customCallbacks[eventName]) do
            if cb == callback then
                table.remove(self.customCallbacks[eventName], i)
                return true
            end
        end
    end
    return false
end

function AdvancedFeatures:PrintStatus()
    print("╔════════════════════════════════════════════════════════════════════╗")
    print("║              ADVANCED FEATURES STATUS")
    print("╠════════════════════════════════════════════════════════════════════╣")
    print("║ Active Modifiers: " .. self:CountActiveModifiers())
    print("║ Tracked Players: " .. self:CountTrackedPlayers())
    print("║ Custom Callbacks: " .. self:CountCallbacks())
    print("╚════════════════════════════════════════════════════════════════════╝")
end

function AdvancedFeatures:CountActiveModifiers()
    local count = 0
    for _ in pairs(self.activeModifiers) do
        count = count + 1
    end
    return count
end

function AdvancedFeatures:CountTrackedPlayers()
    local count = 0
    for _ in pairs(self.trackingData) do
        count = count + 1
    end
    return count
end

function AdvancedFeatures:CountCallbacks()
    local count = 0
    for _, callbacks in pairs(self.customCallbacks) do
        count = count + #callbacks
    end
    return count
end

return AdvancedFeatures
