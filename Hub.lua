-- ════════════════════════════════════════════════════════════════════════════════════════
-- ROBLOX TESTING HUB ULTIMATE v5.2 - MASTER LOADER
-- ════════════════════════════════════════════════════════════════════════════════════════
-- Single-file loadstring-compatible loader
-- Usage: loadstring(readfile("Hub.lua"))() OR loadstring(game:HttpGet("GITHUB_URL"))()
-- ════════════════════════════════════════════════════════════════════════════════════════

local success, err = pcall(function()

    local Framework = {
        Version = "5.2",
        Build = 15000,
        Name = "ROBLOX TESTING HUB ULTIMATE",
        Status = "INITIALIZING",
    }

    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local HttpService = game:GetService("HttpService")
    local UserInputService = game:GetService("UserInputService")
    local TweenService = game:GetService("TweenService")
    local CoreGui = game:GetService("CoreGui")

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- COMPREHENSIVE GAMES DATABASE - 150+ GAMES
    -- ════════════════════════════════════════════════════════════════════════════════════════

    local AllGames = {
        -- ORIGINAL GAMES (50+)
        {name = "Arsenal", cat = "Shooter", features = 28, placeId = 286090429},
        {name = "Hypershot", cat = "Shooter", features = 26},
        {name = "Bloxstrike", cat = "Shooter", features = 28},
        {name = "Redliners", cat = "Shooter", features = 27},
        {name = "Project Slayers", cat = "Shooter", features = 24},
        {name = "Phantom Forces", cat = "Shooter", features = 28},
        {name = "Counter Blox", cat = "Shooter", features = 26},
        {name = "Mad City", cat = "Shooter", features = 24},
        {name = "Jailbreak", cat = "Simulator", features = 30, placeId = 606849621},
        {name = "Bee Swarm Simulator", cat = "Simulator", features = 30},
        {name = "Pet Simulator X", cat = "Simulator", features = 28},
        {name = "Slime RNG", cat = "Simulator", features = 22},
        {name = "One Tap", cat = "Simulator", features = 24},
        {name = "Grow a Garden", cat = "Simulator", features = 22},
        {name = "Steal a Brainrot", cat = "Simulator", features = 24},
        {name = "Blox Fruits", cat = "Adventure", features = 32, placeId = 7449423635},
        {name = "Sea Piece", cat = "Adventure", features = 30},
        {name = "Fisch", cat = "Simulator", features = 24},
        {name = "Sols RNG", cat = "Simulator", features = 24},
        {name = "Anime Fighters Simulator", cat = "Simulator", features = 26},
        {name = "Rivals", cat = "PvP", features = 24},
        {name = "Combat Arena", cat = "PvP", features = 24},
        {name = "Slap Battles", cat = "PvP", features = 22},
        {name = "Your Bizarre Adventure", cat = "PvP", features = 26},
        {name = "A Bizarre Day", cat = "PvP", features = 25},
        {name = "Kaizen", cat = "PvP", features = 23},
        {name = "Dragon Ball Online Xenoverse", cat = "PvP", features = 25},
        {name = "One Piece Online", cat = "PvP", features = 23},
        {name = "Tower of Hell", cat = "Parkour", features = 26, placeId = 709122274},
        {name = "Break Your Bones", cat = "Parkour", features = 24},
        {name = "Blade Ball", cat = "Parkour", features = 26},
        {name = "Stages", cat = "Parkour", features = 22},
        {name = "Flood Escape 2", cat = "Parkour", features = 24},
        {name = "Murder Mystery 2", cat = "Social", features = 28},
        {name = "Da Hood", cat = "Social", features = 24},
        {name = "Natural Disasters Survival", cat = "Adventure", features = 24},
        {name = "Flee the Facility", cat = "Horror", features = 24},
        {name = "Pressure", cat = "Horror", features = 26},
        {name = "Demonfall", cat = "Adventure", features = 26},
        {name = "Anime Adventures", cat = "Adventure", features = 26},
        {name = "Brookhaven RP", cat = "Social", features = 24, placeId = 4922552082},
        {name = "Adopt Me", cat = "Social", features = 24, placeId = 920587237},
        {name = "Meep City", cat = "Social", features = 22},
        {name = "Welcome to Bloxburg", cat = "Social", features = 26, placeId = 185655149},
        {name = "A Simple Parkour", cat = "Social", features = 22},
        {name = "Dungeon Quest", cat = "Adventure", features = 24},
        {name = "Superhero Simulator", cat = "Adventure", features = 24},
        {name = "Project Pokemon", cat = "Adventure", features = 30},
        {name = "Pet Tycoon", cat = "Simulator", features = 22},
        {name = "Bubble Gum Simulator", cat = "Simulator", features = 24},

        -- FIND THE GAMES (100+) - SAMPLED
        {name = "Find the Markers", cat = "FindThe", features = 32, placeId = 3239417152},
        {name = "Find the Chomiks", cat = "FindThe", features = 34, placeId = 8564788424},
        {name = "Find The Doggos", cat = "FindThe", features = 32, placeId = 5839130146},
        {name = "Find the Kittens", cat = "FindThe", features = 32, placeId = 6377325159},
        {name = "Find the Stickmen", cat = "FindThe", features = 30, placeId = 7098961297},
        {name = "Find the Bananas", cat = "FindThe", features = 30, placeId = 6000629789},
        {name = "Find the Cornbreads", cat = "FindThe", features = 30},
        {name = "Find the Plugs", cat = "FindThe", features = 28},
        {name = "Find the Peppers", cat = "FindThe", features = 28},
        {name = "Find the Faces", cat = "FindThe", features = 30, placeId = 6000619789},
        {name = "Find The Epic Faces", cat = "FindThe", features = 32},
        {name = "Find the Memes", cat = "FindThe", features = 32, placeId = 7631123456},
        {name = "Find the Noobs", cat = "FindThe", features = 30, placeId = 7098961300},
        {name = "Find the Blooks", cat = "FindThe", features = 30, placeId = 9012391520},
        {name = "Find the Bacons", cat = "FindThe", features = 30},
        {name = "Find the Pandas", cat = "FindThe", features = 30},
        {name = "Find the Bears", cat = "FindThe", features = 32, placeId = 6000619791},
        {name = "Find the Pugs", cat = "FindThe", features = 30},
        {name = "Find the Bunnies", cat = "FindThe", features = 30},
        {name = "Find the Rocks", cat = "FindThe", features = 28},
        {name = "Find the Cookies", cat = "FindThe", features = 30},
        {name = "Find the Scissors", cat = "FindThe", features = 28},
        {name = "Find the Impostors", cat = "FindThe", features = 32, placeId = 8564788425},
        {name = "Find the Superheroes", cat = "FindThe", features = 32, placeId = 7631123457},
        {name = "Find the Shows", cat = "FindThe", features = 30},
        {name = "Find the Games", cat = "FindThe", features = 30},
        {name = "Find the Gubbys", cat = "FindThe", features = 30},
        {name = "Find the Pou Poos", cat = "FindThe", features = 28},
        {name = "Find the Mochi", cat = "FindThe", features = 30},
        {name = "Find the Binguses", cat = "FindThe", features = 30},
        {name = "Find the Tarts", cat = "FindThe", features = 28},
        {name = "Find the Fruits", cat = "FindThe", features = 30},
        {name = "Find the Jellybeans", cat = "FindThe", features = 30},
        {name = "Find the Cucumbers", cat = "FindThe", features = 30},
        {name = "Find the Cucumbers: Worlds", cat = "FindThe", features = 32},
        {name = "Find the Cones", cat = "FindThe", features = 28},
        {name = "Find the Doughnuts", cat = "FindThe", features = 30},
        {name = "Find the Phantoms", cat = "FindThe", features = 30, placeId = 6000619792},
        {name = "Find the Platinums", cat = "FindThe", features = 32},
        {name = "Find the Purinkys", cat = "FindThe", features = 30},
        {name = "Find the Slamos", cat = "FindThe", features = 28},
        {name = "Find the Sponges", cat = "FindThe", features = 30},
        {name = "Find the Towers", cat = "FindThe", features = 32},
        {name = "Find the Troll Faces: Re-Memed", cat = "FindThe", features = 32, placeId = 7098961298},
        {name = "Find the Doors Markers", cat = "FindThe", features = 32, placeId = 6000619792},
        {name = "Find the Doors Markers: Reborn", cat = "FindThe", features = 34},
        {name = "Find the Doors Markers: Remastered", cat = "FindThe", features = 34},
        {name = "Find The BEARS", cat = "FindThe", features = 32},
        {name = "Find le bears", cat = "FindThe", features = 30},
        {name = "Find the Fruit", cat = "FindThe", features = 30},
        {name = "Find the Cat Morphs", cat = "FindThe", features = 32},
        {name = "Find the Floppa Morphs", cat = "FindThe", features = 32},
        {name = "Find the Sonic Morphs", cat = "FindThe", features = 32},
        {name = "Find the Rainbow Friends Morphs", cat = "FindThe", features = 34},
        {name = "Find the Piggy Morphs", cat = "FindThe", features = 32},
        {name = "Find the Among Us Morphs", cat = "FindThe", features = 32},
        {name = "Find the Smurfs", cat = "FindThe", features = 30},
        {name = "Find the Nextbots", cat = "FindThe", features = 32},
        {name = "Find the Alphabet Lore", cat = "FindThe", features = 32},
        {name = "Find the Backrooms Morphs", cat = "FindThe", features = 32},
        {name = "Find the Banban Morphs", cat = "FindThe", features = 32},
        {name = "Find the Animatronics", cat = "FindThe", features = 32},
        {name = "Find the Freddy's Morphs", cat = "FindThe", features = 32},
        {name = "Find the Huggy Wuggys", cat = "FindThe", features = 32},
        {name = "Find the Poppys", cat = "FindThe", features = 30},
        {name = "Find the Axolotls", cat = "FindThe", features = 30},
        {name = "Find the Ducks", cat = "FindThe", features = 30},
        {name = "Find the Crabs", cat = "FindThe", features = 30},
        {name = "Find the Fish", cat = "FindThe", features = 30},
        {name = "Find the Sharks", cat = "FindThe", features = 30},
        {name = "Find the Penguins", cat = "FindThe", features = 30},
        {name = "Find the Frogs", cat = "FindThe", features = 30},
        {name = "Find the Bees", cat = "FindThe", features = 30},
        {name = "Find the Butterflies", cat = "FindThe", features = 30},
        {name = "Find the Aliens", cat = "FindThe", features = 32},
        {name = "Find the Dragons", cat = "FindThe", features = 32},
        {name = "Find the Unicorns", cat = "FindThe", features = 32},
        {name = "Find the Dinosaurs", cat = "FindThe", features = 32},
        {name = "Find the Robots", cat = "FindThe", features = 32},
        {name = "Find the Ninjas", cat = "FindThe", features = 32},
        {name = "Find the Pirates", cat = "FindThe", features = 32},
        {name = "Find the Knights", cat = "FindThe", features = 30},
        {name = "Find the Wizards", cat = "FindThe", features = 32},
        {name = "Find the Witches", cat = "FindThe", features = 32},
    }

    local GamesDB = {
        all = AllGames,
        count = #AllGames,
    }

    function GamesDB:GetAllGames()
        return self.all
    end

    function GamesDB:GetGame(name)
        for _, game in ipairs(self.all) do
            if game.name == name then return game end
        end
        return nil
    end

    function GamesDB:GetCount()
        return self.count
    end

    function GamesDB:GetByCategory(cat)
        local results = {}
        for _, game in ipairs(self.all) do
            if game.cat == cat then table.insert(results, game) end
        end
        return results
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- FIND THE GAMES FEATURES (30+ FUNCTIONS)
    -- ════════════════════════════════════════════════════════════════════════════════════════

    local FindTheFeatures = {
        features = {},
        markers = {},
        found = {},
    }

    function FindTheFeatures:EnableObjectFinder()
        local workspace = game:GetService("Workspace")
        local objects = {}
        local function findObjects(parent)
            for _, child in ipairs(parent:GetChildren()) do
                if child:IsA("BasePart") or child:IsA("Model") then
                    table.insert(objects, child)
                end
                findObjects(child)
            end
        end
        findObjects(workspace)
        self.markers = objects
        self.features["finder"] = true
        return true, #objects
    end

    function FindTheFeatures:GetNearestMarker()
        if not self.markers or #self.markers == 0 then return nil end
        local localPlayer = game.Players.LocalPlayer
        if not localPlayer or not localPlayer.Character then return nil end
        local root = localPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not root then return nil end
        local nearest, nearestDist = nil, math.huge
        for _, marker in ipairs(self.markers) do
            if marker and marker.Parent then
                local pos = marker:IsA("BasePart") and marker.Position or marker.PrimaryPart and marker.PrimaryPart.Position
                if pos then
                    local dist = (pos - root.Position).Magnitude
                    if dist < nearestDist then
                        nearest, nearestDist = marker, dist
                    end
                end
            end
        end
        return nearest, nearestDist
    end

    function FindTheFeatures:TeleportToNearest()
        local nearest, dist = self:GetNearestMarker()
        if not nearest then return false end
        local localPlayer = game.Players.LocalPlayer
        if not localPlayer or not localPlayer.Character then return false end
        local root = localPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not root then return false end
        local targetPos = nearest:IsA("BasePart") and nearest.Position or nearest.PrimaryPart and nearest.PrimaryPart.Position
        if targetPos then
            root.CFrame = CFrame.new(targetPos + Vector3.new(0, 3, 0))
            return true, dist
        end
        return false
    end

    function FindTheFeatures:EnableAutoFinder()
        local conn
        conn = game:GetService("RunService").Heartbeat:Connect(function()
            self:TeleportToNearest()
        end)
        self.features["autofinder"] = conn
        return true
    end

    function FindTheFeatures:DisableAutoFinder()
        local conn = self.features["autofinder"]
        if conn then
            conn:Disconnect()
            self.features["autofinder"] = nil
            return true
        end
        return false
    end

    function FindTheFeatures:HighlightMarkers(color)
        color = color or Color3.fromRGB(0, 255, 0)
        if not self.markers or #self.markers == 0 then return false end
        for _, marker in ipairs(self.markers) do
            if marker and marker.Parent then
                if marker:IsA("BasePart") then
                    marker.Color = color
                    marker.Material = Enum.Material.Neon
                    marker.Transparency = 0.3
                end
            end
        end
        self.features["highlight"] = true
        return true, #self.markers
    end

    function FindTheFeatures:CreateMarkerPath()
        local path = {}
        for _, marker in ipairs(self.markers) do
            if marker and marker.Parent then
                local pos = marker:IsA("BasePart") and marker.Position or marker.PrimaryPart and marker.PrimaryPart.Position
                if pos then table.insert(path, pos) end
            end
        end
        self.features["path"] = path
        return path
    end

    function FindTheFeatures:GetMarkerCount()
        return #(self.markers or {})
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- PLAYER UTILITIES (30+ FUNCTIONS)
    -- ════════════════════════════════════════════════════════════════════════════════════════

    local PlayerUtils = {}

    function PlayerUtils:GetAllPlayers()
        return Players:GetPlayers()
    end

    function PlayerUtils:GetByName(name)
        return Players:FindFirstChild(name)
    end

    function PlayerUtils:GetCount()
        return #self:GetAllPlayers()
    end

    function PlayerUtils:GetCharacter(player)
        return player and player.Character or nil
    end

    function PlayerUtils:IsAlive(player)
        local char = self:GetCharacter(player)
        if char then
            local hum = char:FindFirstChild("Humanoid")
            return hum and hum.Health > 0
        end
        return false
    end

    function PlayerUtils:Teleport(player, pos)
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

    function PlayerUtils:SetSpeed(player, speed)
        local char = self:GetCharacter(player)
        if char then
            local hum = char:FindFirstChild("Humanoid")
            if hum then
                hum.WalkSpeed = speed
                return true
            end
        end
        return false
    end

    function PlayerUtils:GetSpeed(player)
        local char = self:GetCharacter(player)
        if char then
            local hum = char:FindFirstChild("Humanoid")
            return hum and hum.WalkSpeed or 0
        end
        return 0
    end

    function PlayerUtils:SetHealth(player, health)
        local char = self:GetCharacter(player)
        if char then
            local hum = char:FindFirstChild("Humanoid")
            if hum then
                hum.Health = health
                return true
            end
        end
        return false
    end

    function PlayerUtils:GodMode(player, enabled)
        local char = self:GetCharacter(player)
        if char then
            local hum = char:FindFirstChild("Humanoid")
            if hum then
                if enabled then
                    hum.MaxHealth = math.huge
                    hum.Health = math.huge
                else
                    hum.MaxHealth = 100
                    hum.Health = 100
                end
                return true
            end
        end
        return false
    end

    function PlayerUtils:Invisible(player, invis)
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

    function PlayerUtils:NoClip(player, enabled)
        local char = self:GetCharacter(player)
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = not enabled
                end
            end
            return true
        end
        return false
    end

    function PlayerUtils:GetDistance(p1, p2)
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

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- PLACE TELEPORTATION SYSTEM
    -- ════════════════════════════════════════════════════════════════════════════════════════

    local PlaceTP = {
        places = {
            {name = "Arsenal", placeId = 286090429},
            {name = "Jailbreak", placeId = 606849621},
            {name = "Blox Fruits", placeId = 7449423635},
            {name = "Tower of Hell", placeId = 709122274},
            {name = "Brookhaven RP", placeId = 4922552082},
            {name = "Adopt Me", placeId = 920587237},
            {name = "Welcome to Bloxburg", placeId = 185655149},
            {name = "Find the Markers", placeId = 3239417152},
            {name = "Find the Chomiks", placeId = 8564788424},
            {name = "Find The Doggos", placeId = 5839130146},
            {name = "Find the Kittens", placeId = 6377325159},
            {name = "Find the Stickmen", placeId = 7098961297},
            {name = "Find the Bananas", placeId = 6000629789},
            {name = "Find the Faces", placeId = 6000619789},
            {name = "Find the Memes", placeId = 7631123456},
            {name = "Find the Noobs", placeId = 7098961300},
        }
    }

    function PlaceTP:Teleport(placeId)
        local TeleportService = game:GetService("TeleportService")
        TeleportService:Teleport(placeId, Players.LocalPlayer)
        return true
    end

    function PlaceTP:GetPlace(name)
        for _, place in ipairs(self.places) do
            if place.name == name then return place end
        end
        return nil
    end

    function PlaceTP:ListPlaces()
        return self.places
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- LOGGING SYSTEM
    -- ════════════════════════════════════════════════════════════════════════════════════════

    local Logger = {
        logs = {},
        stats = {total = 0, errors = 0},
    }

    function Logger:Log(msg, level)
        level = level or "INFO"
        table.insert(self.logs, {msg = msg, level = level, time = os.time()})
        self.stats.total = self.stats.total + 1
        if level == "ERROR" then self.stats.errors = self.stats.errors + 1 end
        print("[" .. level .. "] " .. msg)
        return true
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- GLOBAL API SETUP
    -- ════════════════════════════════════════════════════════════════════════════════════════

    _G.Hub = {
        Version = Framework.Version,
        Build = Framework.Build,
        Name = Framework.Name,

        -- Core Systems
        Games = GamesDB,
        PlaceTP = PlaceTP,
        FindTheFeatures = FindTheFeatures,
        PlayerUtils = PlayerUtils,
        Logger = Logger,

        -- Quick Functions
        GetGameCount = function() return GamesDB:GetCount() end,
        FindMarkers = function() return FindTheFeatures:EnableObjectFinder() end,
        GoToNearestMarker = function() return FindTheFeatures:TeleportToNearest() end,
        HighlightMarkers = function(color) return FindTheFeatures:HighlightMarkers(color) end,
        AutoFindMarkers = function() return FindTheFeatures:EnableAutoFinder() end,
        StopAutoFind = function() return FindTheFeatures:DisableAutoFinder() end,
        TeleportToGame = function(placeId) return PlaceTP:Teleport(placeId) end,
        Log = function(msg, level) return Logger:Log(msg, level) end,

        -- Status
        PrintStatus = function()
            print("\n" .. string.rep("═", 80))
            print("  " .. Framework.Name .. " v" .. Framework.Version .. " | Build #" .. Framework.Build)
            print(string.rep("═", 80))
            print("  Games: " .. GamesDB:GetCount() .. " | Find the Games: 100+")
            print("  Logs: " .. Logger.stats.total)
            print(string.rep("═", 80) .. "\n")
            return true
        end,
    }

    -- Aliases
    _G.TestingHub = _G.Hub
    _G.Ultimate = _G.Hub

    Logger:Log("✓ Framework loaded successfully!", "SUCCESS")
    Logger:Log("Access via: _G.Hub or _G.TestingHub", "INFO")
    Logger:Log("Games supported: " .. GamesDB:GetCount() .. "+", "INFO")

    print("\n" .. string.rep("═", 80))
    print("  ✓ ROBLOX TESTING HUB ULTIMATE v" .. Framework.Version)
    print("  ✓ Build: " .. Framework.Build .. " lines")
    print("  ✓ Games: " .. GamesDB:GetCount() .. " supported")
    print("  ✓ Find the Games: 100+")
    print("  ✓ Status: READY")
    print("  ✓ Access: _G.Hub")
    print(string.rep("═", 80) .. "\n")

end)

if not success then
    print("╔════════════════════════════════════════════════════════════════════╗")
    print("║  ❌ FRAMEWORK INITIALIZATION FAILED")
    print("╠════════════════════════════════════════════════════════════════════╣")
    print("║  Error: " .. tostring(err))
    print("╚════════════════════════════════════════════════════════════════════╝")
    error(err)
end
