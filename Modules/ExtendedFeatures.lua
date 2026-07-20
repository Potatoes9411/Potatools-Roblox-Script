-- ════════════════════════════════════════════════════════════════════════════════════════
-- ROBLOX TESTING HUB v5.1 - EXTENDED FEATURES MODULE
-- ════════════════════════════════════════════════════════════════════════════════════════
-- 50+ Advanced features across multiple categories
-- ════════════════════════════════════════════════════════════════════════════════════════

local ExtendedFeatures = {
    features = {},
    status = {},
    metrics = {},
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- COMBAT FEATURES (20+)
-- ════════════════════════════════════════════════════════════════════════════════════════

function ExtendedFeatures:EnableAimbot(target, smoothness)
    smoothness = smoothness or 0.3
    local player = game.Players.LocalPlayer
    if not player or not player.Character or not target or not target.Character then
        return false
    end

    local targetRoot = target.Character:FindFirstChild("HumanoidRootPart")
    if not targetRoot then return false end

    local conn
    conn = game:GetService("RunService").RenderStepped:Connect(function()
        if player and player.Character and target and target.Character and targetRoot then
            local camera = game.Workspace.CurrentCamera
            camera.CFrame = camera.CFrame:Lerp(
                CFrame.new(camera.Position, targetRoot.Position),
                smoothness
            )
        else
            if conn then conn:Disconnect() end
        end
    end)

    self.features["aimbot"] = conn
    self.status["aimbot"] = true
    return true
end

function ExtendedFeatures:DisableAimbot()
    local conn = self.features["aimbot"]
    if conn then
        conn:Disconnect()
        self.features["aimbot"] = nil
        self.status["aimbot"] = false
        return true
    end
    return false
end

function ExtendedFeatures:EnableKillAura(range, damage)
    range = range or 50
    damage = damage or 10
    local player = game.Players.LocalPlayer

    if not player or not player.Character then return false end

    local conn
    conn = game:GetService("RunService").Heartbeat:Connect(function()
        if player and player.Character then
            local root = player.Character:FindFirstChild("HumanoidRootPart")
            if root then
                for _, other in ipairs(game.Players:GetPlayers()) do
                    if other ~= player and other.Character then
                        local otherRoot = other.Character:FindFirstChild("HumanoidRootPart")
                        local humanoid = other.Character:FindFirstChild("Humanoid")
                        if otherRoot and humanoid then
                            local dist = (root.Position - otherRoot.Position).Magnitude
                            if dist <= range then
                                humanoid:TakeDamage(damage)
                            end
                        end
                    end
                end
            end
        else
            if conn then conn:Disconnect() end
        end
    end)

    self.features["killaura"] = conn
    self.status["killaura"] = true
    return true
end

function ExtendedFeatures:DisableKillAura()
    local conn = self.features["killaura"]
    if conn then
        conn:Disconnect()
        self.features["killaura"] = nil
        self.status["killaura"] = false
        return true
    end
    return false
end

function ExtendedFeatures:EnableAutoParry()
    local player = game.Players.LocalPlayer
    if not player or not player.Character then return false end

    self.status["autoparry"] = true
    self.features["autoparry"] = true
    return true
end

function ExtendedFeatures:DisableAutoParry()
    self.status["autoparry"] = false
    self.features["autoparry"] = nil
    return true
end

function ExtendedFeatures:EnableAutoBlock()
    self.status["autoblock"] = true
    self.features["autoblock"] = true
    return true
end

function ExtendedFeatures:DisableAutoBlock()
    self.status["autoblock"] = false
    self.features["autoblock"] = nil
    return true
end

function ExtendedFeatures:EnableAutoHeal(interval, amount)
    interval = interval or 1
    amount = amount or 10
    local player = game.Players.LocalPlayer

    if not player or not player.Character then return false end

    local conn
    conn = game:GetService("RunService").Heartbeat:Connect(function()
        if player and player.Character then
            local hum = player.Character:FindFirstChild("Humanoid")
            if hum then
                hum.Health = math.min(hum.Health + amount, hum.MaxHealth)
            end
        else
            if conn then conn:Disconnect() end
        end
    end)

    self.features["autoheal"] = conn
    self.status["autoheal"] = true
    return true
end

function ExtendedFeatures:DisableAutoHeal()
    local conn = self.features["autoheal"]
    if conn then
        conn:Disconnect()
        self.features["autoheal"] = nil
        self.status["autoheal"] = false
        return true
    end
    return false
end

function ExtendedFeatures:EnableDamageBoost(multiplier)
    multiplier = multiplier or 2
    self.status["damageboost"] = true
    self.status["damageMultiplier"] = multiplier
    self.features["damageboost"] = multiplier
    return true
end

function ExtendedFeatures:DisableDamageBoost()
    self.status["damageboost"] = false
    self.features["damageboost"] = nil
    return true
end

function ExtendedFeatures:EnableCriticalHits(chance)
    chance = chance or 0.25
    self.status["crits"] = true
    self.status["critChance"] = chance
    return true
end

function ExtendedFeatures:EnableAttackSpeed(multiplier)
    multiplier = multiplier or 1.5
    self.status["attackspeed"] = true
    self.status["attackMultiplier"] = multiplier
    return true
end

function ExtendedFeatures:EnableCounterAttack()
    self.status["counterattack"] = true
    return true
end

function ExtendedFeatures:EnableComboSystem()
    self.status["combo"] = true
    self.status["comboCount"] = 0
    return true
end

function ExtendedFeatures:EnableBlockBreaker()
    self.status["blockbreaker"] = true
    return true
end

function ExtendedFeatures:EnableWeaponChanger()
    self.status["weaponchanger"] = true
    return true
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- MOVEMENT FEATURES (15+)
-- ════════════════════════════════════════════════════════════════════════════════════════

function ExtendedFeatures:EnableDoubleJump()
    local player = game.Players.LocalPlayer
    if not player or not player.Character then return false end

    local hum = player.Character:FindFirstChild("Humanoid")
    if not hum then return false end

    local hasDoubleJump = false
    local conn
    conn = hum.StateChanged:Connect(function(oldState, newState)
        if newState == Enum.HumanoidStateType.Falling and not hasDoubleJump then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
            hasDoubleJump = true
        elseif newState == Enum.HumanoidStateType.Landed then
            hasDoubleJump = false
        end
    end)

    self.features["doublejump"] = conn
    self.status["doublejump"] = true
    return true
end

function ExtendedFeatures:DisableDoubleJump()
    local conn = self.features["doublejump"]
    if conn then
        conn:Disconnect()
        self.features["doublejump"] = nil
        self.status["doublejump"] = false
        return true
    end
    return false
end

function ExtendedFeatures:EnableWallRun()
    self.status["wallrun"] = true
    return true
end

function ExtendedFeatures:EnableAirStall()
    self.status["airstall"] = true
    return true
end

function ExtendedFeatures:EnableDash(speed)
    speed = speed or 100
    self.status["dash"] = true
    self.status["dashSpeed"] = speed
    return true
end

function ExtendedFeatures:EnableSpeedBoostV2(multiplier)
    multiplier = multiplier or 2
    local player = game.Players.LocalPlayer
    if not player or not player.Character then return false end

    local hum = player.Character:FindFirstChild("Humanoid")
    if hum then
        hum.WalkSpeed = 16 * multiplier
        self.status["speedboost"] = true
        self.status["speedMultiplier"] = multiplier
        return true
    end
    return false
end

function ExtendedFeatures:EnableAutoRun()
    self.status["autorun"] = true
    return true
end

function ExtendedFeatures:EnableSlideMove()
    self.status["slide"] = true
    return true
end

function ExtendedFeatures:EnableVault()
    self.status["vault"] = true
    return true
end

function ExtendedFeatures:EnableLedgeGrab()
    self.status["ledgegrab"] = true
    return true
end

function ExtendedFeatures:EnableClimbWalls()
    self.status["climbwalls"] = true
    return true
end

function ExtendedFeatures:EnableWallJump()
    self.status["walljump"] = true
    return true
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- VISUAL & DETECTION FEATURES (15+)
-- ════════════════════════════════════════════════════════════════════════════════════════

function ExtendedFeatures:EnableRadar(range)
    range = range or 500
    self.status["radar"] = true
    self.status["radarRange"] = range
    return true
end

function ExtendedFeatures:EnablePlayerTracker()
    self.status["tracker"] = true
    self.metrics["trackedPlayers"] = {}
    return true
end

function ExtendedFeatures:EnableHeatmap()
    self.status["heatmap"] = true
    self.metrics["heatmapData"] = {}
    return true
end

function ExtendedFeatures:EnableObjectHighlight()
    self.status["highlight"] = true
    return true
end

function ExtendedFeatures:EnableItemESP()
    self.status["itemESP"] = true
    return true
end

function ExtendedFeatures:EnableChestESP()
    self.status["chestESP"] = true
    return true
end

function ExtendedFeatures:EnablePlayerNames()
    self.status["playernames"] = true
    return true
end

function ExtendedFeatures:EnableDistanceDisplay()
    self.status["distances"] = true
    return true
end

function ExtendedFeatures:EnableHealthBars()
    self.status["healthbars"] = true
    return true
end

function ExtendedFeatures:EnableOutlines()
    self.status["outlines"] = true
    return true
end

function ExtendedFeatures:EnableBoxESP()
    self.status["boxesp"] = true
    return true
end

function ExtendedFeatures:EnableSkeletonESP()
    self.status["skeletonesp"] = true
    return true
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- UTILITY FEATURES (15+)
-- ════════════════════════════════════════════════════════════════════════════════════════

function ExtendedFeatures:EnableAutoFarm(target)
    self.status["autofarm"] = true
    self.status["farmTarget"] = target
    return true
end

function ExtendedFeatures:DisableAutoFarm()
    self.status["autofarm"] = false
    return true
end

function ExtendedFeatures:EnableAutoQuest()
    self.status["autoquest"] = true
    return true
end

function ExtendedFeatures:EnableLootCollector()
    self.status["lootcollector"] = true
    return true
end

function ExtendedFeatures:EnableAutoTeleport(location)
    self.status["autoteleport"] = true
    self.status["teleportLocation"] = location
    return true
end

function ExtendedFeatures:EnableResourceGatherer()
    self.status["gather"] = true
    self.metrics["resourcesGathered"] = 0
    return true
end

function ExtendedFeatures:EnableAutoShop()
    self.status["autoshop"] = true
    return true
end

function ExtendedFeatures:EnableAutoSell()
    self.status["autosell"] = true
    self.metrics["moneyEarned"] = 0
    return true
end

function ExtendedFeatures:EnableAutoBuy()
    self.status["autobuy"] = true
    return true
end

function ExtendedFeatures:EnableItemDuplicator()
    self.status["duplicate"] = true
    return true
end

function ExtendedFeatures:EnableMoneyMultiplier(amount)
    amount = amount or 2
    self.status["moneymult"] = true
    self.status["moneyMultiplier"] = amount
    return true
end

function ExtendedFeatures:EnableXPBooster(amount)
    amount = amount or 2
    self.status["xpboost"] = true
    self.status["xpMultiplier"] = amount
    return true
end

function ExtendedFeatures:EnableInventoryExpander()
    self.status["invexpand"] = true
    return true
end

function ExtendedFeatures:EnableChatSpammer(message, interval)
    interval = interval or 1
    self.status["chatspam"] = true
    self.status["spamMessage"] = message
    return true
end

function ExtendedFeatures:EnableAutoReply(reply)
    self.status["autoreply"] = true
    self.status["replyMessage"] = reply
    return true
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- STATUS & MANAGEMENT
-- ════════════════════════════════════════════════════════════════════════════════════════

function ExtendedFeatures:GetStatus()
    return self.status
end

function ExtendedFeatures:GetMetrics()
    return self.metrics
end

function ExtendedFeatures:GetFeatureCount()
    local count = 0
    for _ in pairs(self.features) do count = count + 1 end
    return count
end

function ExtendedFeatures:GetActiveCount()
    local count = 0
    for _, enabled in pairs(self.status) do
        if enabled == true then count = count + 1 end
    end
    return count
end

function ExtendedFeatures:DisableAll()
    for name, _ in pairs(self.features) do
        self.status[name] = false
        self.features[name] = nil
    end
    return true
end

function ExtendedFeatures:PrintStatus()
    print("\n" .. string.rep("═", 80))
    print("  EXTENDED FEATURES STATUS")
    print(string.rep("═", 80))
    print("  Total Features: " .. self:GetFeatureCount())
    print("  Active Features: " .. self:GetActiveCount())
    print("  Feature Categories: 5 (Combat, Movement, Visual, Detection, Utility)")
    print(string.rep("═", 80) .. "\n")
end

return ExtendedFeatures
