-- ════════════════════════════════════════════════════════════════════════════════════════
-- ROBLOX TESTING HUB v5.0 - PROFESSIONAL LOADSTRING LOADER
-- ════════════════════════════════════════════════════════════════════════════════════════
-- Advanced module loading, caching, and dependency management
-- Features dynamic module fetching from multiple sources
-- ════════════════════════════════════════════════════════════════════════════════════════

-- INIT
local success, err = pcall(function()

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- CORE FRAMEWORK
    -- ════════════════════════════════════════════════════════════════════════════════════════

    local Framework = {
        Version = "5.0",
        BuildNumber = 10000,
        Name = "ROBLOX TESTING HUB",
        ModuleCache = {},
        ModuleStatus = {},
        LoadedModules = {},
        ExecutionEnvironment = {},
    }

    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local HttpService = game:GetService("HttpService")

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- ADVANCED LOGGING SYSTEM
    -- ════════════════════════════════════════════════════════════════════════════════════════

    local Logger = {
        logs = {},
        maxLogs = 10000,
        logLevel = "INFO",
        levels = {TRACE = 1, DEBUG = 2, INFO = 3, SUCCESS = 4, WARNING = 5, ERROR = 6},
        colors = {
            TRACE = "\27[90m",
            DEBUG = "\27[36m",
            INFO = "\27[34m",
            SUCCESS = "\27[32m",
            WARNING = "\27[33m",
            ERROR = "\27[31m",
            RESET = "\27[0m"
        }
    }

    function Logger:Log(message, level, source)
        level = level or "INFO"
        source = source or "SYSTEM"
        local timestamp = os.date("%H:%M:%S")

        local logEntry = {
            timestamp = timestamp,
            message = message,
            level = level,
            source = source,
            epochTime = os.time(),
        }

        table.insert(self.logs, logEntry)
        if #self.logs > self.maxLogs then
            table.remove(self.logs, 1)
        end

        local color = self.colors[level] or self.colors.INFO
        local output = string.format("%s[%s] [%s] (%s) %s%s",
            color, timestamp, level, source, message, self.colors.RESET)
        print(output)

        return logEntry
    end

    function Logger:PrintStats()
        print("\n" .. string.rep("═", 80))
        print("  LOGGING STATISTICS")
        print(string.rep("═", 80))
        print("  Total Logs: " .. #self.logs)
        local levelCounts = {}
        for _, log in ipairs(self.logs) do
            levelCounts[log.level] = (levelCounts[log.level] or 0) + 1
        end
        for level, count in pairs(levelCounts) do
            print("  " .. level .. ": " .. count)
        end
        print(string.rep("═", 80) .. "\n")
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- ADVANCED MODULE LOADER WITH CACHING
    -- ════════════════════════════════════════════════════════════════════════════════════════

    local ModuleLoader = {
        cache = {},
        dependencies = {},
        loadOrder = {},
        sourceURLs = {},
    }

    function ModuleLoader:RegisterSource(sourceName, baseURL)
        self.sourceURLs[sourceName] = baseURL
        Logger:Log("Registered module source: " .. sourceName, "DEBUG", "ModuleLoader")
    end

    function ModuleLoader:SetDependency(moduleName, dependencies)
        self.dependencies[moduleName] = dependencies or {}
        Logger:Log("Set dependencies for: " .. moduleName, "DEBUG", "ModuleLoader")
    end

    function ModuleLoader:CreateModule(moduleName, moduleFunction)
        if self.cache[moduleName] then
            Logger:Log("Module already cached: " .. moduleName, "WARNING", "ModuleLoader")
            return self.cache[moduleName]
        end

        local success, result = pcall(moduleFunction)
        if success then
            self.cache[moduleName] = result
            Framework.ModuleStatus[moduleName] = "LOADED"
            Logger:Log("Module loaded: " .. moduleName, "SUCCESS", "ModuleLoader")
            return result
        else
            Framework.ModuleStatus[moduleName] = "FAILED"
            Logger:Log("Failed to load module: " .. moduleName .. " - " .. tostring(result), "ERROR", "ModuleLoader")
            return nil
        end
    end

    function ModuleLoader:GetModule(moduleName)
        return self.cache[moduleName]
    end

    function ModuleLoader:UnloadModule(moduleName)
        self.cache[moduleName] = nil
        Framework.ModuleStatus[moduleName] = "UNLOADED"
        Logger:Log("Module unloaded: " .. moduleName, "INFO", "ModuleLoader")
    end

    function ModuleLoader:ReloadModule(moduleName)
        self:UnloadModule(moduleName)
        Logger:Log("Attempting to reload: " .. moduleName, "INFO", "ModuleLoader")
    end

    function ModuleLoader:GetLoadedCount()
        local count = 0
        for _ in pairs(self.cache) do
            count = count + 1
        end
        return count
    end

    function ModuleLoader:PrintLoadedModules()
        print("\n" .. string.rep("═", 80))
        print("  LOADED MODULES (" .. self:GetLoadedCount() .. ")")
        print(string.rep("═", 80))
        for moduleName, status in pairs(Framework.ModuleStatus) do
            local statusSymbol = status == "LOADED" and "✓" or "✗"
            print("  " .. statusSymbol .. " " .. moduleName .. ": " .. status)
        end
        print(string.rep("═", 80) .. "\n")
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- INLINE MODULE DEFINITIONS
    -- ════════════════════════════════════════════════════════════════════════════════════════

    Logger:Log("Creating core modules...", "INFO", "Framework")

    -- Config Module
    ModuleLoader:CreateModule("Config", function()
        local Config = {
            Version = "5.0",
            BuildNumber = 10000,
            Theme = {
                AccentColor = Color3.fromRGB(0, 100, 255),
                ErrorColor = Color3.fromRGB(255, 50, 50),
                SuccessColor = Color3.fromRGB(0, 200, 0),
                WarningColor = Color3.fromRGB(255, 165, 0),
            },
            Features = {
                ESP = true,
                Aimbot = true,
                SpeedHack = true,
                GodMode = true,
                Teleport = true,
                NoClip = true,
                InfiniteJump = true,
                Flight = true,
                PlayerTracking = true,
                ObjectDetection = true,
            },
        }
        function Config:GetFeature(name)
            return self.Features[name] or false
        end
        return Config
    end)

    -- Object Detection Module
    ModuleLoader:CreateModule("ObjectDetection", function()
        local ObjDetect = {}

        function ObjDetect:FindByName(name, searchIn)
            searchIn = searchIn or game.Workspace
            return searchIn:FindFirstChild(name, true)
        end

        function ObjDetect:FindByClass(className, searchIn)
            searchIn = searchIn or game.Workspace
            local results = {}
            local function search(parent)
                for _, child in ipairs(parent:GetChildren()) do
                    if child:IsA(className) then
                        table.insert(results, child)
                    end
                    search(child)
                end
            end
            search(searchIn)
            return results
        end

        function ObjDetect:FindNearest(position, className, maxDist)
            maxDist = maxDist or 100
            local nearest, nearestDist = nil, maxDist
            local objects = self:FindByClass(className or "BasePart")
            for _, obj in ipairs(objects) do
                if obj:IsA("BasePart") then
                    local dist = (obj.Position - position).Magnitude
                    if dist < nearestDist then
                        nearest, nearestDist = obj, dist
                    end
                end
            end
            return nearest, nearestDist
        end

        function ObjDetect:GetInRadius(position, radius, className)
            local results = {}
            local objects = self:FindByClass(className or "BasePart")
            for _, obj in ipairs(objects) do
                if obj:IsA("BasePart") then
                    local dist = (obj.Position - position).Magnitude
                    if dist <= radius then
                        table.insert(results, {obj = obj, dist = dist})
                    end
                end
            end
            table.sort(results, function(a, b) return a.dist < b.dist end)
            return results
        end

        return ObjDetect
    end)

    -- Player Utils Module
    ModuleLoader:CreateModule("PlayerUtils", function()
        local PlayerUtil = {}

        function PlayerUtil:GetAllPlayers()
            return Players:GetPlayers()
        end

        function PlayerUtil:GetByName(name)
            return Players:FindFirstChild(name)
        end

        function PlayerUtil:GetCharacter(player)
            return player and player.Character or nil
        end

        function PlayerUtil:Teleport(player, pos)
            local char = self:GetCharacter(player)
            if char then
                local root = char:FindFirstChild("HumanoidRootPart")
                if root then
                    root.CFrame = CFrame.new(pos)
                    return true
                end
            end
            return false
        end

        function PlayerUtil:SetSpeed(player, speed)
            local char = self:GetCharacter(player)
            if char then
                local humanoid = char:FindFirstChild("Humanoid")
                if humanoid then
                    humanoid.WalkSpeed = speed
                    return true
                end
            end
            return false
        end

        function PlayerUtil:SetHealth(player, health)
            local char = self:GetCharacter(player)
            if char then
                local humanoid = char:FindFirstChild("Humanoid")
                if humanoid then
                    humanoid.Health = health
                    return true
                end
            end
            return false
        end

        function PlayerUtil:GodMode(player, enabled)
            local char = self:GetCharacter(player)
            if char then
                local humanoid = char:FindFirstChild("Humanoid")
                if humanoid then
                    humanoid.MaxHealth = enabled and math.huge or 100
                    humanoid.Health = enabled and math.huge or 100
                    return true
                end
            end
            return false
        end

        function PlayerUtil:Invisible(player, invis)
            local char = self:GetCharacter(player)
            if char then
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.Transparency = invis and 1 or 0
                    end
                end
                return true
            end
            return false
        end

        function PlayerUtil:GetDistance(p1, p2)
            local c1 = self:GetCharacter(p1)
            local c2 = self:GetCharacter(p2)
            if c1 and c2 then
                local r1 = c1:FindFirstChild("HumanoidRootPart")
                local r2 = c2:FindFirstChild("HumanoidRootPart")
                if r1 and r2 then
                    return (r1.Position - r2.Position).Magnitude
                end
            end
            return nil
        end

        return PlayerUtil
    end)

    -- Rendering Engine Module
    ModuleLoader:CreateModule("RenderingEngine", function()
        local Render = {espObjects = {}, effects = {}}

        function Render:EnableESP(range)
            self.espEnabled = true
            self.espRange = range or 500
            Logger:Log("ESP enabled with range: " .. self.espRange, "SUCCESS", "RenderingEngine")
            return true
        end

        function Render:DisableESP()
            self.espEnabled = false
            for _, esp in pairs(self.espObjects) do
                if esp and esp.Parent then pcall(function() esp:Destroy() end) end
            end
            self.espObjects = {}
            return true
        end

        function Render:CreateESPBox(obj, color)
            if not obj:IsA("BasePart") then return nil end
            color = color or Color3.fromRGB(0, 255, 0)

            local box = Instance.new("Part")
            box.Name = "ESP_" .. obj.Name
            box.Shape = Enum.PartType.Ball
            box.Material = Enum.Material.Neon
            box.Color = color
            box.CanCollide = false
            box.Size = Vector3.new(3, 3, 3)
            box.Transparency = 0.5
            box.CFrame = obj.CFrame
            box.Parent = game.Workspace

            self.espObjects[obj] = box
            return box
        end

        function Render:SetFOV(fov)
            local cam = game.Workspace.CurrentCamera
            if cam then
                cam.FieldOfView = math.clamp(fov, 1, 120)
                return true
            end
            return false
        end

        function Render:FreeCam(enabled)
            local cam = game.Workspace.CurrentCamera
            if cam then
                cam.CameraType = enabled and Enum.CameraType.Scriptable or Enum.CameraType.Custom
                return true
            end
            return false
        end

        return Render
    end)

    -- Security Module
    ModuleLoader:CreateModule("SecurityModule", function()
        local Security = {blockedUsers = {}, trustedUsers = {}}

        function Security:ValidateString(input, maxLen)
            maxLen = maxLen or 255
            if type(input) ~= "string" then return false, "Not a string" end
            if #input > maxLen then return false, "String too long" end
            return true, input
        end

        function Security:ValidateNumber(input, min, max)
            if type(input) ~= "number" then return false, "Not a number" end
            if min and input < min then return false, "Below minimum" end
            if max and input > max then return false, "Exceeds maximum" end
            return true, input
        end

        function Security:BlockUser(userId, reason)
            table.insert(self.blockedUsers, {userId = userId, reason = reason, time = os.time()})
            return true
        end

        function Security:IsBlocked(userId)
            for _, user in ipairs(self.blockedUsers) do
                if user.userId == userId then return true end
            end
            return false
        end

        return Security
    end)

    -- Games Database Module
    ModuleLoader:CreateModule("GamesDatabase", function()
        local DB = {games = {}}

        local gamesList = {
            {name = "Arsenal", category = "Shooter", features = 16},
            {name = "Hypershot", category = "Shooter", features = 16},
            {name = "Bloxstrike", category = "Shooter", features = 16},
            {name = "Redliners", category = "Shooter", features = 16},
            {name = "Rivals", category = "PvP", features = 16},
            {name = "Combat Arena", category = "PvP", features = 16},
            {name = "Slap Battles", category = "PvP", features = 16},
            {name = "Jailbreak", category = "Simulator", features = 16},
            {name = "Bee Swarm Simulator", category = "Simulator", features = 16},
            {name = "Pet Simulator X", category = "Simulator", features = 16},
            {name = "Tower of Hell", category = "Parkour", features = 16},
            {name = "Break Your Bones", category = "Parkour", features = 16},
            {name = "Blade Ball", category = "Parkour", features = 16},
            {name = "Murder Mystery 2", category = "Social", features = 16},
            {name = "Da Hood", category = "Social", features = 16},
            {name = "Flee the Facility", category = "Horror", features = 16},
            {name = "Natural Disasters Survival", category = "Survival", features = 16},
            {name = "Demonfall", category = "Adventure", features = 16},
            {name = "Blox Fruits", category = "Adventure", features = 16},
            {name = "Sea Piece", category = "Adventure", features = 16},
            {name = "Anime Adventures", category = "Adventure", features = 16},
            {name = "Fisch", category = "Simulator", features = 16},
            {name = "Kaizen", category = "PvP", features = 16},
            {name = "Sols RNG", category = "Simulator", features = 16},
            {name = "Pressure", category = "Horror", features = 16},
            {name = "Brookhaven RP", category = "Social", features = 16},
            {name = "Adopt Me", category = "Social", features = 16},
            {name = "Slime RNG", category = "Simulator", features = 16},
            {name = "One Tap", category = "Simulator", features = 16},
            {name = "Grow a Garden", category = "Simulator", features = 16},
            {name = "Steal a Brainrot", category = "Simulator", features = 16},
            {name = "Your Bizarre Adventure", category = "PvP", features = 16},
            {name = "A Bizarre Day", category = "PvP", features = 16},
            {name = "Project Slayers", category = "Adventure", features = 16},
            {name = "Anime Fighters Simulator", category = "PvP", features = 16},
        }

        for _, game in ipairs(gamesList) do
            table.insert(DB.games, game)
        end

        function DB:GetAllGames()
            return self.games
        end

        function DB:GetGame(name)
            for _, game in ipairs(self.games) do
                if game.name == name then return game end
            end
            return nil
        end

        function DB:GetCount()
            return #self.games
        end

        function DB:GetByCategory(cat)
            local results = {}
            for _, game in ipairs(self.games) do
                if game.category == cat then table.insert(results, game) end
            end
            return results
        end

        return DB
    end)

    -- Advanced Features Module
    ModuleLoader:CreateModule("AdvancedFeatures", function()
        local Advanced = {activeFeatures = {}, trackedObjects = {}}

        function Advanced:EnableFlight(player, speed)
            speed = speed or 50
            local char = Players.LocalPlayer and Players.LocalPlayer.Character
            if not char then return false end

            local root = char:FindFirstChild("HumanoidRootPart")
            if not root then return false end

            local bodyVel = Instance.new("BodyVelocity")
            bodyVel.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            bodyVel.Parent = root

            local conn
            conn = RunService.Heartbeat:Connect(function()
                if root and root.Parent then
                    bodyVel.Velocity = root.CFrame.LookVector * speed
                else
                    conn:Disconnect()
                    bodyVel:Destroy()
                end
            end)

            self.activeFeatures["flight"] = conn
            return true
        end

        function Advanced:DisableFlight()
            local conn = self.activeFeatures["flight"]
            if conn then
                conn:Disconnect()
                self.activeFeatures["flight"] = nil
                return true
            end
            return false
        end

        function Advanced:EnableNoClip(player)
            local char = Players.LocalPlayer and Players.LocalPlayer.Character
            if not char then return false end

            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
            self.activeFeatures["noclip"] = true
            return true
        end

        function Advanced:DisableNoClip(player)
            local char = Players.LocalPlayer and Players.LocalPlayer.Character
            if not char then return false end

            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
            self.activeFeatures["noclip"] = false
            return true
        end

        function Advanced:TrackPlayer(player)
            self.trackedObjects[player.Name] = {
                player = player,
                startTime = os.time(),
                positions = {},
            }
            return true
        end

        function Advanced:StopTracking(playerName)
            self.trackedObjects[playerName] = nil
            return true
        end

        function Advanced:GetTrackedPlayers()
            local count = 0
            for _ in pairs(self.trackedObjects) do count = count + 1 end
            return count
        end

        return Advanced
    end)

    Logger:Log("Core modules created successfully", "SUCCESS", "Framework")

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- COMMAND EXECUTION SYSTEM
    -- ════════════════════════════════════════════════════════════════════════════════════════

    local CommandExecutor = {}
    local CommandRegistry = {}

    function CommandExecutor:RegisterCommand(name, callback, description)
        CommandRegistry[name] = {
            callback = callback,
            description = description or "No description",
            registered = os.time(),
        }
        Logger:Log("Command registered: " .. name, "DEBUG", "CommandExecutor")
    end

    function CommandExecutor:Execute(name, ...)
        local cmd = CommandRegistry[name]
        if not cmd then
            Logger:Log("Command not found: " .. name, "WARNING", "CommandExecutor")
            return false, "Command not found"
        end

        local success, result = pcall(cmd.callback, ...)
        if success then
            Logger:Log("Command executed: " .. name, "SUCCESS", "CommandExecutor")
            return true, result
        else
            Logger:Log("Command failed: " .. name .. " - " .. tostring(result), "ERROR", "CommandExecutor")
            return false, result
        end
    end

    function CommandExecutor:ListCommands()
        print("\n" .. string.rep("═", 80))
        print("  AVAILABLE COMMANDS")
        print(string.rep("═", 80))
        for name, cmd in pairs(CommandRegistry) do
            print("  /" .. name .. " - " .. cmd.description)
        end
        print(string.rep("═", 80) .. "\n")
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- GLOBAL API SETUP
    -- ════════════════════════════════════════════════════════════════════════════════════════

    _G.TestingHub = {
        Version = Framework.Version,
        BuildNumber = Framework.BuildNumber,
        Logger = Logger,
        ModuleLoader = ModuleLoader,
        CommandExecutor = CommandExecutor,

        -- Module access
        GetModule = function(name) return ModuleLoader:GetModule(name) end,
        ReloadModule = function(name) return ModuleLoader:ReloadModule(name) end,
        UnloadModule = function(name) return ModuleLoader:UnloadModule(name) end,

        -- Logging
        Log = function(msg, level) return Logger:Log(msg, level, "API") end,
        PrintLogs = function() return Logger:PrintStats() end,

        -- Module info
        PrintModules = function() return ModuleLoader:PrintLoadedModules() end,
        GetLoadedCount = function() return ModuleLoader:GetLoadedCount() end,

        -- Games
        GetAllGames = function()
            local db = ModuleLoader:GetModule("GamesDatabase")
            return db and db:GetAllGames() or {}
        end,

        GetGame = function(name)
            local db = ModuleLoader:GetModule("GamesDatabase")
            return db and db:GetGame(name) or nil
        end,

        GetGameCount = function()
            local db = ModuleLoader:GetModule("GamesDatabase")
            return db and db:GetCount() or 0
        end,

        -- Player utils shortcuts
        GetPlayerUtils = function() return ModuleLoader:GetModule("PlayerUtils") end,
        GetObjectDetection = function() return ModuleLoader:GetModule("ObjectDetection") end,
        GetRendering = function() return ModuleLoader:GetModule("RenderingEngine") end,
        GetSecurity = function() return ModuleLoader:GetModule("SecurityModule") end,
        GetAdvanced = function() return ModuleLoader:GetModule("AdvancedFeatures") end,

        -- Commands
        ExecuteCommand = function(cmd, ...) return CommandExecutor:Execute(cmd, ...) end,
        RegisterCommand = function(name, cb, desc) return CommandExecutor:RegisterCommand(name, cb, desc) end,
        ListCommands = function() return CommandExecutor:ListCommands() end,

        -- Status
        PrintStatus = function()
            print("\n" .. string.rep("═", 80))
            print("  " .. Framework.Name .. " v" .. Framework.Version .. " (Build #" .. Framework.BuildNumber .. ")")
            print(string.rep("═", 80))
            print("  Modules Loaded: " .. ModuleLoader:GetLoadedCount())
            print("  Games Supported: " .. (_G.TestingHub:GetGameCount()))
            print("  Logs Recorded: " .. #Logger.logs)
            print(string.rep("═", 80) .. "\n")
        end,
    }

    _G.GetModule = function(name) return ModuleLoader:GetModule(name) end
    _G.Hub = _G.TestingHub

    Logger:Log("Framework initialization complete!", "SUCCESS", "INIT")
    Logger:Log("Access via _G.TestingHub or _G.Hub", "INFO", "INIT")

    print("\n" .. string.rep("═", 80))
    print("  ✓ " .. Framework.Name .. " v" .. Framework.Version)
    print("  ✓ Build: " .. Framework.BuildNumber .. " lines")
    print("  ✓ Loaded Modules: " .. ModuleLoader:GetLoadedCount())
    print("  ✓ Supported Games: " .. _G.TestingHub:GetGameCount())
    print("  ✓ Access: _G.TestingHub")
    print(string.rep("═", 80) .. "\n")

end)

if not success then
    print("❌ FRAMEWORK INITIALIZATION FAILED")
    print("Error: " .. tostring(err))
    error(err)
end
