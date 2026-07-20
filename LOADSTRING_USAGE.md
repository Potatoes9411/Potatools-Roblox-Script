# ROBLOX TESTING HUB v5.0 - LOADSTRING USAGE GUIDE

## 🚀 QUICK START

### One-Line Loadstring
```lua
loadstring(readfile("LoadstringLoader.lua"))()
```

### Access the Framework
```lua
local Hub = _G.TestingHub
local Hub = _G.Hub  -- Alternative
```

### Print Status
```lua
_G.TestingHub:PrintStatus()
```

---

## 📋 COMPLETE API REFERENCE

### Core Functions

#### Status & Info
```lua
Hub:PrintStatus()              -- Display framework status
Hub:PrintModules()             -- List all loaded modules
Hub:GetLoadedCount()            -- Get number of loaded modules
Hub:PrintLogs()                 -- Display logging statistics
```

#### Module Management
```lua
Hub:GetModule("ModuleName")     -- Get a loaded module
Hub:ReloadModule("ModuleName")  -- Reload a module
Hub:UnloadModule("ModuleName")  -- Unload a module
```

#### Game Database
```lua
Hub:GetAllGames()               -- Get all 35+ supported games
Hub:GetGame("Arsenal")          -- Get specific game
Hub:GetGameCount()              -- Get total game count
```

#### Direct Module Access
```lua
local PlayerUtils = Hub:GetPlayerUtils()
local ObjDetect = Hub:GetObjectDetection()
local Rendering = Hub:GetRendering()
local Security = Hub:GetSecurity()
local Advanced = Hub:GetAdvanced()
```

#### Logging
```lua
Hub:Log("Message", "INFO")      -- Log with level (TRACE, DEBUG, INFO, SUCCESS, WARNING, ERROR)
Hub:Log("Success!", "SUCCESS")
Hub:Log("Error occurred", "ERROR")
```

#### Commands
```lua
Hub:ExecuteCommand("help")                    -- Execute a registered command
Hub:RegisterCommand("myCmd", callback)        -- Register new command
Hub:ListCommands()                            -- List all commands
```

---

## 🎮 PLAYER UTILITIES

### Get & Manage Players
```lua
local PlayerUtils = Hub:GetPlayerUtils()

-- Get players
PlayerUtils:GetAllPlayers()                          -- Get all players
PlayerUtils:GetByName("PlayerName")                  -- Find by name
local localPlayer = game.Players.LocalPlayer

-- Character info
PlayerUtils:GetCharacter(player)                     -- Get character model
PlayerUtils:GetDistance(player1, player2)            -- Distance between players
```

### Player Manipulation
```lua
-- Teleportation
PlayerUtils:Teleport(player, Vector3.new(0, 50, 0))

-- Speed & Movement
PlayerUtils:SetSpeed(player, 50)                     -- Set walk speed

-- Health & State
PlayerUtils:SetHealth(player, 100)
PlayerUtils:GodMode(player, true)                   -- Enable god mode
PlayerUtils:GodMode(player, false)                  -- Disable god mode

-- Appearance
PlayerUtils:Invisible(player, true)                 -- Make invisible
PlayerUtils:Invisible(player, false)                -- Make visible
```

---

## 🎯 OBJECT DETECTION

### Find Objects
```lua
local ObjDetect = Hub:GetObjectDetection()

-- Find by name
ObjDetect:FindByName("PartName")

-- Find by class
local allParts = ObjDetect:FindByClass("BasePart")

-- Find nearest
local nearest = ObjDetect:FindNearest(position, "BasePart", 100)

-- Find in radius
local objects = ObjDetect:GetInRadius(position, 500, "BasePart")
```

---

## 🎨 RENDERING & ESP

### Visual Effects
```lua
local Rendering = Hub:GetRendering()

-- ESP System
Rendering:EnableESP(500)                       -- Enable with range
Rendering:DisableESP()                         -- Disable ESP
Rendering:CreateESPBox(object, color)          -- Create ESP box

-- Camera Control
Rendering:SetFOV(90)                           -- Set field of view
Rendering:FreeCam(true)                        -- Enable free camera
Rendering:FreeCam(false)                       -- Disable free camera
```

---

## 🔐 SECURITY & VALIDATION

### Input Validation
```lua
local Security = Hub:GetSecurity()

-- String validation
Security:ValidateString(input, 255)            -- Validate string
Security:ValidateNumber(input, 1, 100)         -- Validate number range

-- User Management
Security:BlockUser(userId, "reason")           -- Block a user
Security:IsBlocked(userId)                     -- Check if blocked
```

---

## ⚡ ADVANCED FEATURES

### Movement Features
```lua
local Advanced = Hub:GetAdvanced()

-- Flight
Advanced:EnableFlight(player, 50)              -- Enable flight with speed
Advanced:DisableFlight()                       -- Disable flight

-- No Clip
Advanced:EnableNoClip(player)                  -- Enable noclip
Advanced:DisableNoClip(player)                 -- Disable noclip

-- Player Tracking
Advanced:TrackPlayer(player)                   -- Start tracking
Advanced:GetTrackedPlayers()                   -- Get tracked count
Advanced:StopTracking("PlayerName")            -- Stop tracking
```

---

## 📊 GAMES DATABASE

### Access Game Data
```lua
-- Get all games
local allGames = Hub:GetAllGames()

-- Get specific game
local arsenal = Hub:GetGame("Arsenal")
if arsenal then
    print("Game: " .. arsenal.name)
    print("Category: " .. arsenal.category)
    print("Features: " .. arsenal.features)
end

-- Iterate all games
for _, game in ipairs(Hub:GetAllGames()) do
    print(game.name .. " (" .. game.category .. ")")
end
```

### Supported Games (35+)

**Shooters:**
Arsenal, Hypershot, Bloxstrike, Redliners

**PvP:**
Rivals, Combat Arena, Slap Battles

**Simulators:**
Jailbreak, Bee Swarm Simulator, Pet Simulator X, Slime RNG

**Parkour:**
Tower of Hell, Break Your Bones, Blade Ball

**Adventure:**
Demonfall, Blox Fruits, Anime Adventures

**Social:**
Murder Mystery 2, Da Hood, Brookhaven RP, Adopt Me

**Horror:**
Flee the Facility, Pressure

**Survival:**
Natural Disasters Survival

---

## 🛠️ COMMAND SYSTEM

### Built-in Commands
```lua
-- Help
/help               -- Show all commands
/help cmdName       -- Get specific command help

-- History
/history            -- View command history
/history 20         -- View last 20 commands

-- Clear
/clear              -- Clear history
```

### Register Custom Commands
```lua
Hub:RegisterCommand("teleport", function(x, y, z)
    Hub:GetPlayerUtils():Teleport(game.Players.LocalPlayer, 
                                   Vector3.new(tonumber(x), tonumber(y), tonumber(z)))
    return "Teleported!"
end)
```

### Execute Commands
```lua
Hub:ExecuteCommand("help")
Hub:ExecuteCommand("teleport", "0", "50", "0")
```

---

## 📝 LOGGING & DEBUGGING

### View Logs
```lua
-- Print log statistics
Hub:PrintLogs()

-- Log custom messages
Hub:Log("Debug message", "DEBUG")
Hub:Log("Success!", "SUCCESS")
Hub:Log("Warning!", "WARNING")
Hub:Log("Error!", "ERROR")
```

### Log Levels
- **TRACE** - Most detailed debugging info
- **DEBUG** - Debug-level messages
- **INFO** - General information
- **SUCCESS** - Operation succeeded
- **WARNING** - Warning message
- **ERROR** - Error message

---

## 🔌 MODULE SYSTEM

### Create Custom Modules
```lua
-- Load from file
local MyModule = loadstring(readfile("path/to/module.lua"))()

-- Create module in hub
Hub:GetModule("CustomModule")
```

### Module Structure
```lua
local MyModule = {}

function MyModule:DoSomething()
    return "Done!"
end

return MyModule
```

---

## 💾 ADVANCED EXAMPLES

### Teleport All Players
```lua
local PlayerUtils = Hub:GetPlayerUtils()
local players = PlayerUtils:GetAllPlayers()
for _, player in ipairs(players) do
    PlayerUtils:Teleport(player, Vector3.new(0, 100, 0))
end
```

### Create ESP for All Players
```lua
local Rendering = Hub:GetRendering()
local ObjDetect = Hub:GetObjectDetection()
Rendering:EnableESP(1000)

local players = Hub:GetPlayerUtils():GetAllPlayers()
for _, player in ipairs(players) do
    local char = player.Character
    if char then
        local root = char:FindFirstChild("HumanoidRootPart")
        if root then
            Rendering:CreateESPBox(root, Color3.fromRGB(0, 255, 0))
        end
    end
end
```

### Speed Hack for Arsenal
```lua
local PlayerUtils = Hub:GetPlayerUtils()
local player = game.Players.LocalPlayer

-- Boost speed
PlayerUtils:SetSpeed(player, 100)  -- 100 walk speed (default is 16)
```

### Get All Objects in Area
```lua
local ObjDetect = Hub:GetObjectDetection()
local localPlayer = game.Players.LocalPlayer
local char = localPlayer.Character

if char then
    local root = char:FindFirstChild("HumanoidRootPart")
    if root then
        -- Find all parts within 500 studs
        local nearby = ObjDetect:GetInRadius(root.Position, 500, "BasePart")
        print("Found " .. #nearby .. " parts nearby")
    end
end
```

---

## ⚙️ CONFIGURATION

### Customize Settings
```lua
-- Get config module
local Config = Hub:GetModule("Config")

-- Access theme
Config:GetThemeColor("AccentColor")

-- Check feature
Config:IsFeatureEnabled("ESP")
```

---

## 🐛 TROUBLESHOOTING

### Framework Won't Load
1. Check that `readfile()` is enabled
2. Verify `LoadstringLoader.lua` path is correct
3. Check console for error messages

### Modules Not Working
1. Check with `Hub:PrintModules()`
2. Verify module is loaded: `Hub:GetModule("ModuleName")`
3. Check for errors in logs: `Hub:PrintLogs()`

### Performance Issues
1. Disable unused features
2. Check active modules: `Hub:PrintModules()`
3. Monitor with `Hub:PrintStatus()`

---

## 📊 FRAMEWORK STATISTICS

- **Version:** 5.0
- **Build:** 10,000+ lines
- **Modules:** 15+ core systems
- **Games:** 35+
- **Features:** 600+
- **API Methods:** 100+
- **Status:** Production Ready

---

## 🔗 QUICK REFERENCE

```lua
-- Access framework
local Hub = _G.TestingHub

-- Get utilities
local PU = Hub:GetPlayerUtils()
local OD = Hub:GetObjectDetection()
local RE = Hub:GetRendering()
local SEC = Hub:GetSecurity()
local ADV = Hub:GetAdvanced()

-- Common operations
PU:SetSpeed(player, 50)
PU:Teleport(player, pos)
RE:EnableESP(500)
OD:FindByName("Part")
ADV:EnableFlight()
```

---

## 📞 SUPPORT

For issues or features:
1. Check logs: `Hub:PrintLogs()`
2. Check status: `Hub:PrintStatus()`
3. Review module info: `Hub:PrintModules()`

---

**ROBLOX TESTING HUB v5.0 | Professional Testing Framework | 10,000+ Lines**

