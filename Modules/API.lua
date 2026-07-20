-- ════════════════════════════════════════════════════════════════════════════════════════
-- ROBLOX TESTING HUB v4.0 - API MODULE
-- ════════════════════════════════════════════════════════════════════════════════════════
-- Global API exposure and high-level interface for the testing hub
-- ════════════════════════════════════════════════════════════════════════════════════════

local API = {}

function API:CreateGlobalAPI(Systems, Config, GamesDatabase)
    local GlobalAPI = {}

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- HUB INFORMATION
    -- ════════════════════════════════════════════════════════════════════════════════════════

    function GlobalAPI:GetHubInfo()
        return {
            name = Config.Hub.Name,
            version = Config.Hub.Version,
            author = Config.Hub.Author,
            description = Config.Hub.Description,
            buildNumber = Config.Hub.BuildNumber,
            releaseDate = Config.Hub.ReleaseDate,
        }
    end

    function GlobalAPI:PrintHubInfo()
        print("╔════════════════════════════════════════════════════════════════════╗")
        print("║         ROBLOX TESTING HUB v" .. Config.Hub.Version .. " - PROFESSIONAL EDITION         ║")
        print("║                  Module-Based Architecture                         ║")
        print("║                  Total Lines: 6000+                                ║")
        print("╠════════════════════════════════════════════════════════════════════╣")
        print("║ Author: " .. Config.Hub.Author)
        print("║ Build: #" .. Config.Hub.BuildNumber .. " | Released: " .. Config.Hub.ReleaseDate)
        print("║ Description: " .. Config.Hub.Description)
        print("╠════════════════════════════════════════════════════════════════════╣")
        print("║ CORE SYSTEMS:")
        print("║ ✓ Logging System (6 log levels)")
        print("║ ✓ Configuration Management (Backups & Versioning)")
        print("║ ✓ Feature Manager (State Tracking & Metrics)")
        print("║ ✓ Preset System (Custom & Built-in)")
        print("║ ✓ Analytics System (Event Tracking)")
        print("╠════════════════════════════════════════════════════════════════════╣")
        print("║ GAMES: " .. GamesDatabase:GetGameCount())
        local categories = GamesDatabase:GetCategories()
        for _, category in ipairs(categories) do
            print("║ • " .. category)
        end
        print("╚════════════════════════════════════════════════════════════════════╝")
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- GAMES API
    -- ════════════════════════════════════════════════════════════════════════════════════════

    function GlobalAPI:GetAllGames()
        return GamesDatabase:GetAllGames()
    end

    function GlobalAPI:GetGame(gameName)
        return GamesDatabase:GetGame(gameName)
    end

    function GlobalAPI:GetGameCount()
        return GamesDatabase:GetGameCount()
    end

    function GlobalAPI:GetGamesByCategory(category)
        return GamesDatabase:GetGamesByCategory(category)
    end

    function GlobalAPI:GetGameCategories()
        return GamesDatabase:GetCategories()
    end

    function GlobalAPI:SearchGames(query)
        return GamesDatabase:SearchGames(query)
    end

    function GlobalAPI:GetGameFeatures(gameName)
        return GamesDatabase:GetGameFeatures(gameName)
    end

    function GlobalAPI:GetGameSliders(gameName)
        return GamesDatabase:GetGameSliders(gameName)
    end

    function GlobalAPI:GetGamePresets(gameName)
        return GamesDatabase:GetGamePresets(gameName)
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- FEATURE MANAGEMENT API
    -- ════════════════════════════════════════════════════════════════════════════════════════

    function GlobalAPI:EnableFeature(gameName, featureName)
        return Systems.FeatureManager:EnableFeature(gameName, featureName)
    end

    function GlobalAPI:DisableFeature(gameName, featureName)
        return Systems.FeatureManager:DisableFeature(gameName, featureName)
    end

    function GlobalAPI:IsFeatureEnabled(gameName, featureName)
        return Systems.FeatureManager:IsFeatureEnabled(gameName, featureName)
    end

    function GlobalAPI:GetActiveFeatures(gameName)
        return Systems.FeatureManager:GetActiveFeatures(gameName)
    end

    function GlobalAPI:SetFeatureValue(gameName, featureName, value)
        return Systems.FeatureManager:SetFeatureValue(gameName, featureName, value)
    end

    function GlobalAPI:GetFeatureValue(gameName, featureName)
        return Systems.FeatureManager:GetFeatureValue(gameName, featureName)
    end

    function GlobalAPI:GetGameMetrics(gameName)
        return Systems.FeatureManager:GetGameMetrics(gameName)
    end

    function GlobalAPI:ResetFeatures(gameName)
        return Systems.FeatureManager:ResetFeatures(gameName)
    end

    function GlobalAPI:EnableAllFeatures(gameName)
        local features = self:GetGameFeatures(gameName)
        for _, feature in ipairs(features) do
            self:EnableFeature(gameName, feature)
        end
    end

    function GlobalAPI:DisableAllFeatures(gameName)
        local features = self:GetGameFeatures(gameName)
        for _, feature in ipairs(features) do
            self:DisableFeature(gameName, feature)
        end
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- CONFIGURATION API
    -- ════════════════════════════════════════════════════════════════════════════════════════

    function GlobalAPI:SaveConfiguration(gameName, configData, configName)
        return Systems.ConfigurationSystem:SaveConfig(gameName, configData, configName)
    end

    function GlobalAPI:LoadConfiguration(gameName, index)
        return Systems.ConfigurationSystem:LoadConfig(gameName, index)
    end

    function GlobalAPI:DeleteConfiguration(gameName, index)
        return Systems.ConfigurationSystem:DeleteConfig(gameName, index)
    end

    function GlobalAPI:GetConfigurations(gameName)
        return Systems.ConfigurationSystem:GetAllConfigs(gameName)
    end

    function GlobalAPI:GetConfigurationCount(gameName)
        return Systems.ConfigurationSystem:GetConfigCount(gameName)
    end

    function GlobalAPI:RenameConfiguration(gameName, index, newName)
        return Systems.ConfigurationSystem:RenameConfig(gameName, index, newName)
    end

    function GlobalAPI:DuplicateConfiguration(gameName, sourceIndex, newName)
        return Systems.ConfigurationSystem:DuplicateConfig(gameName, sourceIndex, newName)
    end

    function GlobalAPI:ExportConfiguration(gameName, index)
        return Systems.ConfigurationSystem:ExportConfig(gameName, index)
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- PRESET API
    -- ════════════════════════════════════════════════════════════════════════════════════════

    function GlobalAPI:CreatePreset(gameName, presetName, features, settings)
        return Systems.PresetSystem:CreatePreset(gameName, presetName, features, settings)
    end

    function GlobalAPI:LoadPreset(gameName, presetName)
        return Systems.PresetSystem:LoadPreset(gameName, presetName)
    end

    function GlobalAPI:DeletePreset(gameName, presetName)
        return Systems.PresetSystem:DeletePreset(gameName, presetName)
    end

    function GlobalAPI:GetPresets(gameName)
        return Systems.PresetSystem:GetPresets(gameName)
    end

    function GlobalAPI:RenamePreset(gameName, oldName, newName)
        return Systems.PresetSystem:RenamePreset(gameName, oldName, newName)
    end

    function GlobalAPI:DuplicatePreset(gameName, presetName, newName)
        return Systems.PresetSystem:DuplicatePreset(gameName, presetName, newName)
    end

    function GlobalAPI:GetMostUsedPresets(gameName, limit)
        return Systems.PresetSystem:GetMostUsedPresets(gameName, limit)
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- LOGGING API
    -- ════════════════════════════════════════════════════════════════════════════════════════

    function GlobalAPI:Log(message, level, data)
        return Systems.LogSystem:Log(message, level, data)
    end

    function GlobalAPI:GetLogs(level, limit)
        return Systems.LogSystem:GetLogs(level, limit)
    end

    function GlobalAPI:ClearLogs()
        return Systems.LogSystem:ClearLogs()
    end

    function GlobalAPI:GetLogStatistics()
        return Systems.LogSystem:GetStatistics()
    end

    function GlobalAPI:GetLogsByTimeRange(startTime, endTime)
        return Systems.LogSystem:GetLogsByTimeRange(startTime, endTime)
    end

    function GlobalAPI:ExportLogs()
        return Systems.LogSystem:ExportLogs()
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- ANALYTICS API
    -- ════════════════════════════════════════════════════════════════════════════════════════

    function GlobalAPI:TrackEvent(eventName, eventData)
        return Systems.AnalyticsSystem:TrackEvent(eventName, eventData)
    end

    function GlobalAPI:GetSessionDuration()
        return Systems.AnalyticsSystem:GetSessionDuration()
    end

    function GlobalAPI:GetAnalytics()
        return Systems.AnalyticsSystem:GetAnalytics()
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- UTILITY API
    -- ════════════════════════════════════════════════════════════════════════════════════════

    function GlobalAPI:FormatNumber(number)
        if number >= 1000000 then
            return string.format("%.2fM", number / 1000000)
        elseif number >= 1000 then
            return string.format("%.2fK", number / 1000)
        else
            return tostring(number)
        end
    end

    function GlobalAPI:FormatTime(seconds)
        local hours = math.floor(seconds / 3600)
        local minutes = math.floor((seconds % 3600) / 60)
        local secs = seconds % 60
        return string.format("%02d:%02d:%02d", hours, minutes, secs)
    end

    function GlobalAPI:GetTimestamp()
        return os.date("%Y-%m-%d %H:%M:%S")
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- STATUS & INFORMATION API
    -- ════════════════════════════════════════════════════════════════════════════════════════

    function GlobalAPI:PrintStatus()
        print("╔════════════════════════════════════════════════════════════════════╗")
        print("║                    TESTING HUB STATUS REPORT                       ║")
        print("╠════════════════════════════════════════════════════════════════════╣")

        local gameMetrics = Systems.FeatureManager:GetAllMetrics()
        print("║ Games with Active Features: " .. #gameMetrics)
        print("║ Total Logs: " .. #Systems.LogSystem.logs)

        local stats = Systems.LogSystem:GetStatistics()
        print("║ Log Errors: " .. stats.errorCount .. " | Warnings: " .. stats.warningCount)

        local analytics = Systems.AnalyticsSystem:GetAnalytics()
        print("║ Session Duration: " .. self:FormatTime(analytics.sessionDuration))
        print("║ Events Tracked: " .. analytics.totalEvents)

        print("╚════════════════════════════════════════════════════════════════════╝")
    end

    function GlobalAPI:PrintGameStatus(gameName)
        local game = self:GetGame(gameName)
        if not game then
            print("Game not found: " .. gameName)
            return
        end

        print("╔════════════════════════════════════════════════════════════════════╗")
        print("║ GAME STATUS: " .. game.name)
        print("╠════════════════════════════════════════════════════════════════════╣")
        print("║ Description: " .. game.description)
        print("║ Category: " .. game.category)
        print("║ Features: " .. #game.features)

        local activeFeatures = self:GetActiveFeatures(gameName)
        print("║ Active Features: " .. #activeFeatures)

        local configs = self:GetConfigurations(gameName)
        print("║ Saved Configurations: " .. #configs)

        local presets = self:GetPresets(gameName)
        print("║ Custom Presets: " .. #presets)

        print("╚════════════════════════════════════════════════════════════════════╝")
    end

    function GlobalAPI:PrintAllGames()
        print("╔════════════════════════════════════════════════════════════════════╗")
        print("║              AVAILABLE GAMES (" .. self:GetGameCount() .. ")")
        print("╠════════════════════════════════════════════════════════════════════╣")

        local categories = self:GetGameCategories()
        for _, category in ipairs(categories) do
            print("║ [" .. category .. "]")
            local games = self:GetGamesByCategory(category)
            for _, game in ipairs(games) do
                print("║   " .. game.icon .. " " .. game.name .. " - " .. game.description)
            end
        end

        print("╚════════════════════════════════════════════════════════════════════╝")
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- BULK OPERATIONS API
    -- ════════════════════════════════════════════════════════════════════════════════════════

    function GlobalAPI:SaveAllConfigurations()
        local games = self:GetAllGames()
        for _, game in ipairs(games) do
            self:SaveConfiguration(game.name, {})
        end
        print("✓ All configurations saved")
    end

    function GlobalAPI:BackupAllData()
        local backup = {
            timestamp = os.time(),
            hubVersion = Config.Hub.Version,
            games = self:GetAllGames(),
            logs = self:GetLogs(),
        }
        return backup
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- SYSTEM HEALTH CHECK
    -- ════════════════════════════════════════════════════════════════════════════════════════

    function GlobalAPI:RunHealthCheck()
        local health = {
            status = "OK",
            systems = {
                logging = "HEALTHY",
                configuration = "HEALTHY",
                features = "HEALTHY",
                presets = "HEALTHY",
                analytics = "HEALTHY",
            },
            issues = {},
        }

        if #Systems.LogSystem.logs > Config.System.MaxLogs then
            table.insert(health.issues, "Log buffer nearly full")
        end

        if Systems.AnalyticsSystem:GetSessionDuration() > 3600 then
            table.insert(health.issues, "Long session duration - consider reloading")
        end

        if #health.issues > 0 then
            health.status = "WARNING"
        end

        return health
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- COMMAND SHORTCUTS
    -- ════════════════════════════════════════════════════════════════════════════════════════

    function GlobalAPI:Enable(gameName, feature)
        return self:EnableFeature(gameName, feature)
    end

    function GlobalAPI:Disable(gameName, feature)
        return self:DisableFeature(gameName, feature)
    end

    function GlobalAPI:Save(gameName, name)
        return self:SaveConfiguration(gameName, {}, name)
    end

    function GlobalAPI:Load(gameName)
        return self:LoadConfiguration(gameName)
    end

    function GlobalAPI:Status()
        return self:PrintStatus()
    end

    function GlobalAPI:Info()
        return self:PrintHubInfo()
    end

    function GlobalAPI:Games()
        return self:PrintAllGames()
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- CONFIGURATION SHORTCUTS
    -- ════════════════════════════════════════════════════════════════════════════════════════

    function GlobalAPI:GetConfig()
        return Config
    end

    function GlobalAPI:GetTheme()
        return Config.Theme
    end

    function GlobalAPI:GetSystems()
        return {
            logging = Systems.LogSystem,
            configuration = Systems.ConfigurationSystem,
            features = Systems.FeatureManager,
            presets = Systems.PresetSystem,
            analytics = Systems.AnalyticsSystem,
        }
    end

    -- ════════════════════════════════════════════════════════════════════════════════════════
    -- DOCUMENTATION
    -- ════════════════════════════════════════════════════════════════════════════════════════

    function GlobalAPI:PrintHelp()
        print("╔════════════════════════════════════════════════════════════════════╗")
        print("║              TESTING HUB - API DOCUMENTATION")
        print("╠════════════════════════════════════════════════════════════════════╣")
        print("║ GAMES:")
        print("║ • _G.TestingHub:GetAllGames()")
        print("║ • _G.TestingHub:GetGame(name)")
        print("║ • _G.TestingHub:SearchGames(query)")
        print("║")
        print("║ FEATURES:")
        print("║ • _G.TestingHub:EnableFeature(game, feature)")
        print("║ • _G.TestingHub:DisableFeature(game, feature)")
        print("║ • _G.TestingHub:GetActiveFeatures(game)")
        print("║")
        print("║ CONFIGURATION:")
        print("║ • _G.TestingHub:SaveConfiguration(game, data)")
        print("║ • _G.TestingHub:LoadConfiguration(game)")
        print("║ • _G.TestingHub:GetConfigurations(game)")
        print("║")
        print("║ PRESETS:")
        print("║ • _G.TestingHub:CreatePreset(game, name, features)")
        print("║ • _G.TestingHub:LoadPreset(game, name)")
        print("║ • _G.TestingHub:GetPresets(game)")
        print("║")
        print("║ SHORTCUTS:")
        print("║ • _G.TestingHub:Info()   - Hub information")
        print("║ • _G.TestingHub:Status() - Current status")
        print("║ • _G.TestingHub:Games()  - List all games")
        print("║ • _G.TestingHub:Help()   - This help message")
        print("║")
        print("║ For more: _G.TestingHub:PrintStatus()")
        print("╚════════════════════════════════════════════════════════════════════╝")
    end

    return GlobalAPI
end

return API
