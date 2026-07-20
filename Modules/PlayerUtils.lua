-- ════════════════════════════════════════════════════════════════════════════════════════
-- ROBLOX TESTING HUB v5.0 - PLAYER UTILITIES MODULE
-- ════════════════════════════════════════════════════════════════════════════════════════
-- Comprehensive player manipulation, detection, and utility functions
-- ════════════════════════════════════════════════════════════════════════════════════════

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local PlayerUtils = {}
PlayerUtils.playerCache = {}
PlayerUtils.playerTracking = {}
PlayerUtils.playerHooks = {}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- BASIC PLAYER FUNCTIONS
-- ════════════════════════════════════════════════════════════════════════════════════════

function PlayerUtils:GetAllPlayers()
    return Players:GetPlayers()
end

function PlayerUtils:GetPlayerByName(name)
    return Players:FindFirstChild(name)
end

function PlayerUtils:GetPlayerByUserId(userId)
    for _, player in ipairs(self:GetAllPlayers()) do
        if player.UserId == userId then
            return player
        end
    end
    return nil
end

function PlayerUtils:GetPlayerCount()
    return #self:GetAllPlayers()
end

function PlayerUtils:GetLocalPlayer()
    return Players.LocalPlayer
end

function PlayerUtils:IsPlayerValid(player)
    if not player or not player.Parent then
        return false
    end
    return Players:FindFirstChild(player.Name) ~= nil
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- CHARACTER FUNCTIONS
-- ════════════════════════════════════════════════════════════════════════════════════════

function PlayerUtils:GetCharacter(player)
    if not self:IsPlayerValid(player) then
        return nil
    end
    return player.Character
end

function PlayerUtils:IsCharacterAlive(player)
    local character = self:GetCharacter(player)
    if not character then
        return false
    end

    local humanoid = character:FindFirstChild("Humanoid")
    return humanoid and humanoid.Health > 0
end

function PlayerUtils:GetCharacterHealth(player)
    local character = self:GetCharacter(player)
    if not character then
        return nil
    end

    local humanoid = character:FindFirstChild("Humanoid")
    return humanoid and humanoid.Health or 0
end

function PlayerUtils:GetCharacterMaxHealth(player)
    local character = self:GetCharacter(player)
    if not character then
        return nil
    end

    local humanoid = character:FindFirstChild("Humanoid")
    return humanoid and humanoid.MaxHealth or 0
end

function PlayerUtils:SetCharacterHealth(player, health)
    local character = self:GetCharacter(player)
    if not character then
        return false
    end

    local humanoid = character:FindFirstChild("Humanoid")
    if humanoid then
        humanoid.Health = health
        return true
    end
    return false
end

function PlayerUtils:GetCharacterPosition(player)
    local character = self:GetCharacter(player)
    if not character then
        return nil
    end

    local rootPart = character:FindFirstChild("HumanoidRootPart")
    return rootPart and rootPart.Position or nil
end

function PlayerUtils:TeleportPlayerToPosition(player, position)
    local character = self:GetCharacter(player)
    if not character then
        return false
    end

    local rootPart = character:FindFirstChild("HumanoidRootPart")
    if rootPart then
        rootPart.CFrame = CFrame.new(position)
        return true
    end
    return false
end

function PlayerUtils:TeleportPlayerToPlayer(sourcePlayer, targetPlayer)
    local targetCharacter = self:GetCharacter(targetPlayer)
    if not targetCharacter then
        return false
    end

    local targetPosition = self:GetCharacterPosition(targetPlayer)
    if not targetPosition then
        return false
    end

    return self:TeleportPlayerToPosition(sourcePlayer, targetPosition)
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- HUMANOID & STAT MANIPULATION
-- ════════════════════════════════════════════════════════════════════════════════════════

function PlayerUtils:SetPlayerSpeed(player, speed)
    local character = self:GetCharacter(player)
    if not character then
        return false
    end

    local humanoid = character:FindFirstChild("Humanoid")
    if humanoid then
        humanoid.WalkSpeed = speed
        return true
    end
    return false
end

function PlayerUtils:GetPlayerSpeed(player)
    local character = self:GetCharacter(player)
    if not character then
        return nil
    end

    local humanoid = character:FindFirstChild("Humanoid")
    return humanoid and humanoid.WalkSpeed or 0
end

function PlayerUtils:SetJumpHeight(player, jumpHeight)
    local character = self:GetCharacter(player)
    if not character then
        return false
    end

    local humanoid = character:FindFirstChild("Humanoid")
    if humanoid then
        humanoid.JumpHeight = jumpHeight or 50
        return true
    end
    return false
end

function PlayerUtils:MakePlayerGodMode(player, enabled)
    local character = self:GetCharacter(player)
    if not character then
        return false
    end

    local humanoid = character:FindFirstChild("Humanoid")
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
    return false
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- PLAYER VISIBILITY & APPEARANCE
-- ════════════════════════════════════════════════════════════════════════════════════════

function PlayerUtils:MakePlayerInvisible(player, invisible)
    local character = self:GetCharacter(player)
    if not character then
        return false
    end

    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") then
            part.Transparency = invisible and 1 or 0
        end
    end
    return true
end

function PlayerUtils:ChangePlayerColor(player, color)
    local character = self:GetCharacter(player)
    if not character then
        return false
    end

    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") then
            part.Color = color
        end
    end
    return true
end

function PlayerUtils:ScalePlayerSize(player, scale)
    local character = self:GetCharacter(player)
    if not character then
        return false
    end

    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") then
            part.Size = part.Size * scale
        end
    end
    return true
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- PLAYER DISTANCE & LOCATION
-- ════════════════════════════════════════════════════════════════════════════════════════

function PlayerUtils:GetDistanceBetweenPlayers(player1, player2)
    local pos1 = self:GetCharacterPosition(player1)
    local pos2 = self:GetCharacterPosition(player2)

    if not pos1 or not pos2 then
        return nil
    end

    return (pos1 - pos2).Magnitude
end

function PlayerUtils:GetNearestPlayer(fromPlayer, maxDistance)
    maxDistance = maxDistance or math.huge
    local playerPos = self:GetCharacterPosition(fromPlayer)

    if not playerPos then
        return nil
    end

    local nearest = nil
    local nearestDistance = maxDistance

    for _, player in ipairs(self:GetAllPlayers()) do
        if player ~= fromPlayer then
            local distance = self:GetDistanceBetweenPlayers(fromPlayer, player)
            if distance and distance < nearestDistance then
                nearest = player
                nearestDistance = distance
            end
        end
    end

    return nearest, nearestDistance
end

function PlayerUtils:GetPlayersInRadius(fromPlayer, radius)
    local playerPos = self:GetCharacterPosition(fromPlayer)
    if not playerPos then
        return {}
    end

    local playersNearby = {}

    for _, player in ipairs(self:GetAllPlayers()) do
        if player ~= fromPlayer then
            local distance = self:GetDistanceBetweenPlayers(fromPlayer, player)
            if distance and distance <= radius then
                table.insert(playersNearby, {
                    player = player,
                    distance = distance
                })
            end
        end
    end

    table.sort(playersNearby, function(a, b)
        return a.distance < b.distance
    end)

    return playersNearby
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- PLAYER TRACKING & HOOKS
-- ════════════════════════════════════════════════════════════════════════════════════════

function PlayerUtils:TrackPlayer(player, trackId)
    trackId = trackId or player.Name
    self.playerTracking[trackId] = {
        player = player,
        startedTracking = os.time(),
        lastPosition = self:GetCharacterPosition(player),
        lastHealth = self:GetCharacterHealth(player),
    }
end

function PlayerUtils:UntrackPlayer(trackId)
    self.playerTracking[trackId] = nil
end

function PlayerUtils:UpdatePlayerTracking()
    for trackId, tracker in pairs(self.playerTracking) do
        if self:IsPlayerValid(tracker.player) then
            tracker.lastPosition = self:GetCharacterPosition(tracker.player)
            tracker.lastHealth = self:GetCharacterHealth(tracker.player)
        else
            self.playerTracking[trackId] = nil
        end
    end
end

function PlayerUtils:AddPlayerHook(eventName, callback)
    if not self.playerHooks[eventName] then
        self.playerHooks[eventName] = {}
    end
    table.insert(self.playerHooks[eventName], callback)
end

function PlayerUtils:RemovePlayerHook(eventName, callback)
    if self.playerHooks[eventName] then
        for i, hook in ipairs(self.playerHooks[eventName]) do
            if hook == callback then
                table.remove(self.playerHooks[eventName], i)
                break
            end
        end
    end
end

function PlayerUtils:FirePlayerHook(eventName, ...)
    if self.playerHooks[eventName] then
        for _, callback in ipairs(self.playerHooks[eventName]) do
            pcall(callback, ...)
        end
    end
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- PLAYER INFORMATION
-- ════════════════════════════════════════════════════════════════════════════════════════

function PlayerUtils:GetPlayerInfo(player)
    if not self:IsPlayerValid(player) then
        return nil
    end

    local info = {
        name = player.Name,
        userId = player.UserId,
        accountAge = player.AccountAge,
        character = player.Character ~= nil,
    }

    if player.Character then
        info.position = self:GetCharacterPosition(player),
        info.health = self:GetCharacterHealth(player),
        info.maxHealth = self:GetCharacterMaxHealth(player),
        info.speed = self:GetPlayerSpeed(player),
    end

    return info
end

function PlayerUtils:PrintPlayerInfo(player)
    local info = self:GetPlayerInfo(player)
    if not info then
        print("Player not found")
        return
    end

    print("╔════════════════════════════════════════════════════════════════════╗")
    print("║ PLAYER INFO: " .. info.name)
    print("╠════════════════════════════════════════════════════════════════════╣")
    print("║ UserId: " .. info.userId)
    print("║ Account Age: " .. info.accountAge .. " days")
    print("║ Character: " .. (info.character and "ALIVE" or "DEAD"))
    if info.character then
        print("║ Health: " .. info.health .. "/" .. info.maxHealth)
        print("║ Speed: " .. info.speed)
    end
    print("╚════════════════════════════════════════════════════════════════════╝")
end

function PlayerUtils:PrintAllPlayersInfo()
    print("╔════════════════════════════════════════════════════════════════════╗")
    print("║              ONLINE PLAYERS - " .. self:GetPlayerCount())
    print("╠════════════════════════════════════════════════════════════════════╣")

    for _, player in ipairs(self:GetAllPlayers()) do
        local info = self:GetPlayerInfo(player)
        print("║ " .. info.name .. " (ID: " .. info.userId .. ") - " ..
              (info.character and "ALIVE" or "DEAD"))
    end

    print("╚════════════════════════════════════════════════════════════════════╝")
end

function PlayerUtils:Initialize()
    print("[PlayerUtils] Module initialized successfully")
end

return PlayerUtils
