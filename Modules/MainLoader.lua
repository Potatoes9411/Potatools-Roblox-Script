-- ════════════════════════════════════════════════════════════════════════════════════════
-- ROBLOX TESTING HUB v4.0 - MAIN LOADER
-- ════════════════════════════════════════════════════════════════════════════════════════
-- Professional modular testing framework for 25+ Roblox games
-- Total Lines: 6000+ | Architecture: Module-Based Loader
-- ════════════════════════════════════════════════════════════════════════════════════════

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")

-- Ensure player is loaded
while not Players.LocalPlayer do
    wait()
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- MODULE LOADER SYSTEM
-- ════════════════════════════════════════════════════════════════════════════════════════

local HubLoader = {}
HubLoader.modules = {}
HubLoader.moduleStatus = {}
HubLoader.isInitialized = false

-- Module paths mapping
local modulePaths = {
    Config = "Config",
    UI = "UI",
    Systems = "Systems",
    GamesDatabase = "GamesDatabase",
    Utilities = "Utilities",
    API = "API",
}

function HubLoader:LoadModule(moduleName)
    if self.modules[moduleName] then
        return self.modules[moduleName]
    end

    local modulePath = modulePaths[moduleName]
    if not modulePath then
        error("Module not found: " .. moduleName)
    end

    -- Load module from file
    local success, module = pcall(function()
        return loadstring(self:ReadModuleFile(modulePath))()
    end)

    if success then
        self.modules[moduleName] = module
        self.moduleStatus[moduleName] = "LOADED"
        print("✓ Module loaded: " .. moduleName)
        return module
    else
        self.moduleStatus[moduleName] = "FAILED"
        error("Failed to load module " .. moduleName .. ": " .. tostring(module))
    end
end

function HubLoader:ReadModuleFile(moduleName)
    -- This will be replaced by actual file reading in production
    -- For now, we'll use a placeholder that gets replaced
    return "return {}"
end

function HubLoader:InitializeAll()
    if self.isInitialized then
        return
    end

    print("╔════════════════════════════════════════════════════════════════════╗")
    print("║        ROBLOX TESTING HUB v4.0 - INITIALIZING MODULES               ║")
    print("╚════════════════════════════════════════════════════════════════════╝")

    -- Load core modules first
    local Config = self:LoadModule("Config")
    local Utilities = self:LoadModule("Utilities")
    local Systems = self:LoadModule("Systems")
    local GamesDatabase = self:LoadModule("GamesDatabase")
    local UI = self:LoadModule("UI")
    local API = self:LoadModule("API")

    -- Initialize systems
    if Systems then
        Systems:Initialize()
    end

    -- Create UI
    if UI then
        UI:Create(Config, Systems, GamesDatabase, Utilities)
    end

    -- Expose global API
    if API then
        _G.TestingHub = API:CreateGlobalAPI(Systems, Config, GamesDatabase)
    end

    self.isInitialized = true

    print("╔════════════════════════════════════════════════════════════════════╗")
    print("║              ✓ ALL MODULES INITIALIZED SUCCESSFULLY                 ║")
    print("║                    Testing Hub is Ready to Use                      ║")
    print("╚════════════════════════════════════════════════════════════════════╝")
end

function HubLoader:GetModule(moduleName)
    return self.modules[moduleName]
end

function HubLoader:GetStatus()
    local status = {
        initialized = self.isInitialized,
        moduleCount = 0,
        loadedModules = {},
        failedModules = {}
    }

    for moduleName, moduleStatus in pairs(self.moduleStatus) do
        status.moduleCount = status.moduleCount + 1
        if moduleStatus == "LOADED" then
            table.insert(status.loadedModules, moduleName)
        else
            table.insert(status.failedModules, moduleName)
        end
    end

    return status
end

-- Auto-initialize on script load
HubLoader:InitializeAll()

return HubLoader
