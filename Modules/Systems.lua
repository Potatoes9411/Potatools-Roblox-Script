-- ════════════════════════════════════════════════════════════════════════════════════════
-- ROBLOX TESTING HUB v5.0 - COMPREHENSIVE SYSTEMS MODULE
-- ════════════════════════════════════════════════════════════════════════════════════════
-- Core backend systems: Logging, Configuration, Features, Presets, Analytics
-- ════════════════════════════════════════════════════════════════════════════════════════

local RunService = game:GetService("RunService")

local Systems = {}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ADVANCED LOGGING SYSTEM WITH MULTIPLE LEVELS
-- ════════════════════════════════════════════════════════════════════════════════════════

local LogSystem = {}
LogSystem.logs = {}
LogSystem.maxLogs = 2000
LogSystem.logBuffer = {}
LogSystem.statistics = {
    totalLogs = 0,
    byLevel = {},
    errorCount = 0,
    warningCount = 0,
    successCount = 0,
    debugCount = 0,
}
LogSystem.filters = {}
LogSystem.logHistory = {}

function LogSystem:Log(message, level, data, source)
    level = level or "INFO"
    source = source or "SYSTEM"
    local timestamp = os.date("%H:%M:%S")
    local epochTime = os.time()

    local logEntry = {
        time = timestamp,
        message = message,
        level = level,
        data = data,
        source = source,
        fullMessage = "[" .. timestamp .. "] [" .. level .. "] (" .. source .. ") " .. message,
        epochTime = epochTime,
        index = #self.logs + 1,
    }

    table.insert(self.logs, logEntry)
    table.insert(self.logBuffer, logEntry)
    table.insert(self.logHistory, logEntry)

    if #self.logs > self.maxLogs then
        table.remove(self.logs, 1)
    end

    self.statistics.totalLogs = self.statistics.totalLogs + 1
    self.statistics.byLevel[level] = (self.statistics.byLevel[level] or 0) + 1

    if level == "ERROR" then
        self.statistics.errorCount = self.statistics.errorCount + 1
    elseif level == "WARNING" then
        self.statistics.warningCount = self.statistics.warningCount + 1
    elseif level == "SUCCESS" then
        self.statistics.successCount = self.statistics.successCount + 1
    elseif level == "DEBUG" then
        self.statistics.debugCount = self.statistics.debugCount + 1
    end

    print(logEntry.fullMessage)
    return logEntry
end

function LogSystem:GetLogs(level, limit, source)
    local filtered = {}

    for _, log in ipairs(self.logs) do
        local matches = true

        if level and log.level ~= level then
            matches = false
        end

        if source and log.source ~= source then
            matches = false
        end

        if matches then
            table.insert(filtered, log)
        end
    end

    if limit then
        return {unpack(filtered, 1, math.min(limit, #filtered))}
    end

    return filtered
end

function LogSystem:ClearLogs()
    self.logs = {}
    self.logBuffer = {}
end

function LogSystem:GetStatistics()
    return self.statistics
end

function LogSystem:AddFilter(filterName, filterFunction)
    self.filters[filterName] = filterFunction
end

function LogSystem:ApplyFilter(filterName)
    local filter = self.filters[filterName]
    if not filter then return self.logs end

    local filtered = {}
    for _, log in ipairs(self.logs) do
        if filter(log) then
            table.insert(filtered, log)
        end
    end

    return filtered
end

function LogSystem:GetLogsByTimeRange(startTime, endTime)
    local result = {}
    for _, log in ipairs(self.logs) do
        if log.epochTime >= startTime and log.epochTime <= endTime then
            table.insert(result, log)
        end
    end
    return result
end

function LogSystem:ExportLogs(format)
    format = format or "json"

    if format == "json" then
        return game:GetService("HttpService"):JSONEncode({
            exportTime = os.time(),
            totalLogs = #self.logs,
            statistics = self.statistics,
            logs = self.logs
        })
    else
        local export = "LOG EXPORT\n" ..
                      "Exported: " .. os.date("%Y-%m-%d %H:%M:%S") .. "\n" ..
                      "Total Logs: " .. #self.logs .. "\n" ..
                      "==========================================\n"

        for _, log in ipairs(self.logs) do
            export = export .. log.fullMessage .. "\n"
        end

        return export
    end
end

function LogSystem:PrintStatistics()
    print("╔════════════════════════════════════════════════════════════════════╗")
    print("║                    LOG SYSTEM STATISTICS")
    print("╠════════════════════════════════════════════════════════════════════╣")
    print("║ Total Logs: " .. self.statistics.totalLogs)
    print("║ Errors: " .. self.statistics.errorCount)
    print("║ Warnings: " .. self.statistics.warningCount)
    print("║ Success: " .. self.statistics.successCount)
    print("║ Debug: " .. self.statistics.debugCount)
    print("║ Buffer Size: " .. #self.logBuffer)
    print("╚════════════════════════════════════════════════════════════════════╝")
end

Systems.LogSystem = LogSystem

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ADVANCED CONFIGURATION MANAGEMENT SYSTEM
-- ════════════════════════════════════════════════════════════════════════════════════════

local ConfigurationSystem = {}
ConfigurationSystem.configs = {}
ConfigurationSystem.activeConfig = {}
ConfigurationSystem.backups = {}
ConfigurationSystem.maxBackups = 50
ConfigurationSystem.maxConfigs = 100
ConfigurationSystem.autoSaveEnabled = true
ConfigurationSystem.autoSaveInterval = 300

function ConfigurationSystem:SaveConfig(gameName, configData, configName)
    if not self.configs[gameName] then
        self.configs[gameName] = {}
    end

    configName = configName or "Config_" .. os.time()

    if #self.configs[gameName] >= self.maxConfigs then
        table.remove(self.configs[gameName], 1)
    end

    local config = {
        gameName = gameName,
        configName = configName,
        timestamp = os.time(),
        timeStr = os.date("%Y-%m-%d %H:%M:%S"),
        data = configData,
        version = "5.0",
        features = configData.features or {},
        settings = configData.settings or {},
        description = "Configuration for " .. gameName,
        tags = {},
        locked = false,
    }

    table.insert(self.configs[gameName], config)
    self.activeConfig[gameName] = config

    -- Backup
    if not self.backups[gameName] then
        self.backups[gameName] = {}
    end
    table.insert(self.backups[gameName], config)
    if #self.backups[gameName] > self.maxBackups then
        table.remove(self.backups[gameName], 1)
    end

    LogSystem:Log("Configuration saved for " .. gameName .. ": " .. configName, "SUCCESS", {game = gameName, config = configName}, "ConfigurationSystem")
    return config
end

function ConfigurationSystem:LoadConfig(gameName, index)
    if not self.configs[gameName] then
        LogSystem:Log("No configurations found for " .. gameName, "WARNING", {game = gameName}, "ConfigurationSystem")
        return nil
    end

    index = index or #self.configs[gameName]
    if index > 0 and index <= #self.configs[gameName] then
        self.activeConfig[gameName] = self.configs[gameName][index]
        LogSystem:Log("Configuration loaded for " .. gameName, "SUCCESS", {game = gameName, index = index}, "ConfigurationSystem")
        return self.configs[gameName][index]
    end

    return nil
end

function ConfigurationSystem:DeleteConfig(gameName, index)
    if self.configs[gameName] and index > 0 and index <= #self.configs[gameName] then
        local deleted = table.remove(self.configs[gameName], index)
        LogSystem:Log("Configuration deleted: " .. deleted.configName, "SUCCESS", {game = gameName}, "ConfigurationSystem")
        return true
    end
    LogSystem:Log("Failed to delete configuration", "ERROR", {game = gameName, index = index}, "ConfigurationSystem")
    return false
end

function ConfigurationSystem:GetAllConfigs(gameName)
    return self.configs[gameName] or {}
end

function ConfigurationSystem:GetConfigCount(gameName)
    if self.configs[gameName] then
        return #self.configs[gameName]
    end
    return 0
end

function ConfigurationSystem:RenameConfig(gameName, index, newName)
    if self.configs[gameName] and index > 0 and index <= #self.configs[gameName] then
        local oldName = self.configs[gameName][index].configName
        self.configs[gameName][index].configName = newName
        LogSystem:Log("Configuration renamed: " .. oldName .. " -> " .. newName, "SUCCESS", {game = gameName}, "ConfigurationSystem")
        return true
    end
    return false
end

function ConfigurationSystem:DuplicateConfig(gameName, sourceIndex, newName)
    if self.configs[gameName] and sourceIndex > 0 and sourceIndex <= #self.configs[gameName] then
        local sourceConfig = self.configs[gameName][sourceIndex]
        local newConfig = {
            gameName = sourceConfig.gameName,
            configName = newName or sourceConfig.configName .. "_Copy",
            timestamp = os.time(),
            timeStr = os.date("%Y-%m-%d %H:%M:%S"),
            data = sourceConfig.data,
            version = sourceConfig.version,
            features = sourceConfig.features,
            settings = sourceConfig.settings,
            description = sourceConfig.description,
            tags = sourceConfig.tags,
            locked = false,
        }
        table.insert(self.configs[gameName], newConfig)
        LogSystem:Log("Configuration duplicated: " .. newConfig.configName, "SUCCESS", {game = gameName}, "ConfigurationSystem")
        return true
    end
    return false
end

function ConfigurationSystem:LockConfig(gameName, index, locked)
    if self.configs[gameName] and index > 0 and index <= #self.configs[gameName] then
        self.configs[gameName][index].locked = locked
        LogSystem:Log("Configuration " .. (locked and "locked" or "unlocked") .. ": " .. self.configs[gameName][index].configName, "INFO", {game = gameName}, "ConfigurationSystem")
        return true
    end
    return false
end

function ConfigurationSystem:AddTag(gameName, index, tag)
    if self.configs[gameName] and index > 0 and index <= #self.configs[gameName] then
        table.insert(self.configs[gameName][index].tags, tag)
        return true
    end
    return false
end

function ConfigurationSystem:RestoreFromBackup(gameName, backupIndex)
    if self.backups[gameName] and backupIndex > 0 and backupIndex <= #self.backups[gameName] then
        local backup = self.backups[gameName][backupIndex]
        table.insert(self.configs[gameName], backup)
        self.activeConfig[gameName] = backup
        LogSystem:Log("Configuration restored from backup", "SUCCESS", {game = gameName}, "ConfigurationSystem")
        return true
    end
    return false
end

Systems.ConfigurationSystem = ConfigurationSystem

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ADVANCED FEATURE MANAGER WITH DEPENDENCIES & METRICS
-- ════════════════════════════════════════════════════════════════════════════════════════

local FeatureManager = {}
FeatureManager.activeFeatures = {}
FeatureManager.featureStates = {}
FeatureManager.featureMetrics = {}
FeatureManager.featureDependencies = {}
FeatureManager.featureGroups = {}
FeatureManager.featureCallbacks = {}

function FeatureManager:EnableFeature(gameName, featureName)
    if not self.activeFeatures[gameName] then
        self.activeFeatures[gameName] = {}
    end

    self.activeFeatures[gameName][featureName] = true

    if not self.featureMetrics[gameName] then
        self.featureMetrics[gameName] = {}
    end

    self.featureMetrics[gameName][featureName] = {
        enabled = true,
        enabledAt = os.time(),
        usage = 0,
        lastUsed = os.time(),
        activationCount = (self.featureMetrics[gameName][featureName] and self.featureMetrics[gameName][featureName].activationCount or 0) + 1,
    }

    if self.featureCallbacks[gameName] and self.featureCallbacks[gameName][featureName] then
        for _, callback in ipairs(self.featureCallbacks[gameName][featureName]) do
            pcall(callback, true)
        end
    end

    LogSystem:Log("Feature enabled: " .. featureName .. " (" .. gameName .. ")", "SUCCESS", {game = gameName, feature = featureName}, "FeatureManager")
    return true
end

function FeatureManager:DisableFeature(gameName, featureName)
    if not self.activeFeatures[gameName] then
        self.activeFeatures[gameName] = {}
    end

    self.activeFeatures[gameName][featureName] = false

    if self.featureMetrics[gameName] and self.featureMetrics[gameName][featureName] then
        self.featureMetrics[gameName][featureName].enabled = false
        self.featureMetrics[gameName][featureName].disabledAt = os.time()
    end

    if self.featureCallbacks[gameName] and self.featureCallbacks[gameName][featureName] then
        for _, callback in ipairs(self.featureCallbacks[gameName][featureName]) do
            pcall(callback, false)
        end
    end

    LogSystem:Log("Feature disabled: " .. featureName .. " (" .. gameName .. ")", "WARNING", {game = gameName, feature = featureName}, "FeatureManager")
    return true
end

function FeatureManager:IsFeatureEnabled(gameName, featureName)
    if self.activeFeatures[gameName] then
        return self.activeFeatures[gameName][featureName] or false
    end
    return false
end

function FeatureManager:GetActiveFeatures(gameName)
    local active = {}
    if self.activeFeatures[gameName] then
        for featureName, state in pairs(self.activeFeatures[gameName]) do
            if state then
                table.insert(active, featureName)
            end
        end
    end
    return active
end

function FeatureManager:SetFeatureValue(gameName, featureName, value)
    if not self.featureStates[gameName] then
        self.featureStates[gameName] = {}
    end

    self.featureStates[gameName][featureName] = value

    if self.featureMetrics[gameName] and self.featureMetrics[gameName][featureName] then
        self.featureMetrics[gameName][featureName].usage = self.featureMetrics[gameName][featureName].usage + 1
        self.featureMetrics[gameName][featureName].lastUsed = os.time()
    end

    LogSystem:Log("Feature value set: " .. featureName .. " = " .. tostring(value), "DEBUG", {game = gameName, feature = featureName, value = value}, "FeatureManager")
    return true
end

function FeatureManager:GetFeatureValue(gameName, featureName)
    if self.featureStates[gameName] then
        return self.featureStates[gameName][featureName]
    end
    return nil
end

function FeatureManager:GetGameMetrics(gameName)
    local metrics = {
        gameName = gameName,
        totalFeatures = 0,
        enabledFeatures = 0,
        totalUsage = 0,
        features = {},
        generatedAt = os.time(),
    }

    if self.featureMetrics[gameName] then
        for featureName, metric in pairs(self.featureMetrics[gameName]) do
            metrics.totalFeatures = metrics.totalFeatures + 1
            if metric.enabled then
                metrics.enabledFeatures = metrics.enabledFeatures + 1
            end
            metrics.totalUsage = metrics.totalUsage + metric.usage
            table.insert(metrics.features, {
                name = featureName,
                enabled = metric.enabled,
                usage = metric.usage,
                enabledAt = metric.enabledAt,
                uptime = metric.enabled and (os.time() - metric.enabledAt) or 0,
                activations = metric.activationCount,
            })
        end
    end

    return metrics
end

function FeatureManager:GetAllMetrics()
    local allMetrics = {}
    for gameName, _ in pairs(self.featureMetrics) do
        table.insert(allMetrics, self:GetGameMetrics(gameName))
    end
    return allMetrics
end

function FeatureManager:RegisterCallback(gameName, featureName, callback)
    if not self.featureCallbacks[gameName] then
        self.featureCallbacks[gameName] = {}
    end
    if not self.featureCallbacks[gameName][featureName] then
        self.featureCallbacks[gameName][featureName] = {}
    end
    table.insert(self.featureCallbacks[gameName][featureName], callback)
end

function FeatureManager:ResetFeatures(gameName)
    if self.activeFeatures[gameName] then
        for featureName, _ in pairs(self.activeFeatures[gameName]) do
            self:DisableFeature(gameName, featureName)
        end
    end
    LogSystem:Log("All features reset for " .. gameName, "INFO", {game = gameName}, "FeatureManager")
end

Systems.FeatureManager = FeatureManager

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ADVANCED PRESET SYSTEM
-- ════════════════════════════════════════════════════════════════════════════════════════

local PresetSystem = {}
PresetSystem.presets = {}
PresetSystem.customPresets = {}
PresetSystem.maxPresets = 200
PresetSystem.presetTags = {}

function PresetSystem:CreatePreset(gameName, presetName, features, settings, description)
    if not self.customPresets[gameName] then
        self.customPresets[gameName] = {}
    end

    if #self.customPresets[gameName] >= self.maxPresets then
        table.remove(self.customPresets[gameName], 1)
    end

    local preset = {
        gameName = gameName,
        name = presetName,
        features = features or {},
        settings = settings or {},
        description = description or "",
        createdAt = os.time(),
        createdAtStr = os.date("%Y-%m-%d %H:%M:%S"),
        usage = 0,
        lastUsed = nil,
        tags = {},
        starred = false,
    }

    table.insert(self.customPresets[gameName], preset)
    LogSystem:Log("Preset created: " .. presetName .. " for " .. gameName, "SUCCESS", {game = gameName, preset = presetName}, "PresetSystem")
    return preset
end

function PresetSystem:LoadPreset(gameName, presetName)
    if self.customPresets[gameName] then
        for _, preset in ipairs(self.customPresets[gameName]) do
            if preset.name == presetName then
                preset.usage = preset.usage + 1
                preset.lastUsed = os.time()
                LogSystem:Log("Preset loaded: " .. presetName, "SUCCESS", {game = gameName, preset = presetName}, "PresetSystem")
                return preset
            end
        end
    end
    return nil
end

function PresetSystem:DeletePreset(gameName, presetName)
    if self.customPresets[gameName] then
        for i, preset in ipairs(self.customPresets[gameName]) do
            if preset.name == presetName then
                table.remove(self.customPresets[gameName], i)
                LogSystem:Log("Preset deleted: " .. presetName, "SUCCESS", {game = gameName, preset = presetName}, "PresetSystem")
                return true
            end
        end
    end
    return false
end

function PresetSystem:GetPresets(gameName)
    return self.customPresets[gameName] or {}
end

function PresetSystem:RenamePreset(gameName, oldName, newName)
    if self.customPresets[gameName] then
        for _, preset in ipairs(self.customPresets[gameName]) do
            if preset.name == oldName then
                preset.name = newName
                LogSystem:Log("Preset renamed: " .. oldName .. " -> " .. newName, "SUCCESS", {game = gameName}, "PresetSystem")
                return true
            end
        end
    end
    return false
end

function PresetSystem:DuplicatePreset(gameName, presetName, newName)
    if self.customPresets[gameName] then
        for _, preset in ipairs(self.customPresets[gameName]) do
            if preset.name == presetName then
                local newPreset = {
                    gameName = preset.gameName,
                    name = newName or presetName .. "_Copy",
                    features = preset.features,
                    settings = preset.settings,
                    description = preset.description,
                    createdAt = os.time(),
                    createdAtStr = os.date("%Y-%m-%d %H:%M:%S"),
                    usage = 0,
                    lastUsed = nil,
                    tags = preset.tags,
                    starred = false,
                }
                table.insert(self.customPresets[gameName], newPreset)
                LogSystem:Log("Preset duplicated: " .. newPreset.name, "SUCCESS", {game = gameName}, "PresetSystem")
                return true
            end
        end
    end
    return false
end

function PresetSystem:GetMostUsedPresets(gameName, limit)
    local presets = self:GetPresets(gameName)
    table.sort(presets, function(a, b)
        return a.usage > b.usage
    end)
    if limit then
        return {unpack(presets, 1, math.min(limit, #presets))}
    end
    return presets
end

function PresetSystem:StarPreset(gameName, presetName, starred)
    if self.customPresets[gameName] then
        for _, preset in ipairs(self.customPresets[gameName]) do
            if preset.name == presetName then
                preset.starred = starred
                return true
            end
        end
    end
    return false
end

Systems.PresetSystem = PresetSystem

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ADVANCED ANALYTICS SYSTEM
-- ════════════════════════════════════════════════════════════════════════════════════════

local AnalyticsSystem = {}
AnalyticsSystem.events = {}
AnalyticsSystem.sessionStart = os.time()
AnalyticsSystem.eventCount = 0
AnalyticsSystem.sessionEvents = {}
AnalyticsSystem.eventTypes = {}

function AnalyticsSystem:TrackEvent(eventName, eventData, eventType)
    eventType = eventType or "GENERIC"

    local event = {
        name = eventName,
        timestamp = os.time(),
        timeStr = os.date("%H:%M:%S"),
        data = eventData or {},
        type = eventType,
    }

    table.insert(self.events, event)
    table.insert(self.sessionEvents, event)
    self.eventCount = self.eventCount + 1
    self.eventTypes[eventType] = (self.eventTypes[eventType] or 0) + 1

    LogSystem:Log("Event tracked: " .. eventName, "DEBUG", {eventType = eventType}, "AnalyticsSystem")
end

function AnalyticsSystem:GetSessionDuration()
    return os.time() - self.sessionStart
end

function AnalyticsSystem:GetEventsByType(eventType)
    local result = {}
    for _, event in ipairs(self.events) do
        if event.type == eventType then
            table.insert(result, event)
        end
    end
    return result
end

function AnalyticsSystem:GetAnalytics()
    local analytics = {
        sessionStart = self.sessionStart,
        sessionStartStr = os.date("%Y-%m-%d %H:%M:%S", self.sessionStart),
        sessionDuration = self:GetSessionDuration(),
        totalEvents = self.eventCount,
        eventsByType = self.eventTypes,
        eventsByName = {},
    }

    for _, event in ipairs(self.events) do
        analytics.eventsByName[event.name] = (analytics.eventsByName[event.name] or 0) + 1
    end

    return analytics
end

function AnalyticsSystem:ExportAnalytics()
    return game:GetService("HttpService"):JSONEncode(self:GetAnalytics())
end

Systems.AnalyticsSystem = AnalyticsSystem

-- ════════════════════════════════════════════════════════════════════════════════════════
-- INITIALIZATION
-- ════════════════════════════════════════════════════════════════════════════════════════

function Systems:Initialize()
    LogSystem:Log("Initializing Systems Module", "INFO", {}, "Systems")
    LogSystem:Log("Logging System: Ready", "SUCCESS", {}, "Systems")
    LogSystem:Log("Configuration System: Ready", "SUCCESS", {}, "Systems")
    LogSystem:Log("Feature Manager: Ready", "SUCCESS", {}, "Systems")
    LogSystem:Log("Preset System: Ready", "SUCCESS", {}, "Systems")
    LogSystem:Log("Analytics System: Ready", "SUCCESS", {}, "Systems")
end

function Systems:PrintStatus()
    print("╔════════════════════════════════════════════════════════════════════╗")
    print("║                    SYSTEMS STATUS REPORT")
    print("╠════════════════════════════════════════════════════════════════════╣")
    print("║ Logging System:        ACTIVE | Logs: " .. #LogSystem.logs)
    print("║ Configuration System:  ACTIVE | Configs: Active")
    print("║ Feature Manager:       ACTIVE | Features: Tracked")
    print("║ Preset System:         ACTIVE | Presets: " .. #PresetSystem.customPresets)
    print("║ Analytics System:      ACTIVE | Events: " .. AnalyticsSystem.eventCount)
    print("╚════════════════════════════════════════════════════════════════════╝")
end

return Systems
