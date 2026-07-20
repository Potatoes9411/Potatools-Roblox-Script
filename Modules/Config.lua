-- ════════════════════════════════════════════════════════════════════════════════════════
-- ROBLOX TESTING HUB v5.0 - CONFIG MODULE
-- ════════════════════════════════════════════════════════════════════════════════════════
-- Comprehensive centralized configuration, theme settings, presets, and constants
-- ════════════════════════════════════════════════════════════════════════════════════════

local Config = {
    _version = "5.0",
    _buildNumber = 10000,
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- THEME CONFIGURATION
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.Theme = {
    -- Primary Colors
    AccentColor = Color3.fromRGB(0, 100, 255),
    DarkBG = Color3.fromRGB(25, 25, 25),
    LightBG = Color3.fromRGB(35, 35, 35),
    TextColor = Color3.fromRGB(255, 255, 255),

    -- Status Colors
    ErrorColor = Color3.fromRGB(255, 50, 50),
    SuccessColor = Color3.fromRGB(0, 200, 0),
    WarningColor = Color3.fromRGB(255, 165, 0),
    InfoColor = Color3.fromRGB(100, 150, 255),

    -- Secondary Colors
    BorderColor = Color3.fromRGB(50, 50, 50),
    HighlightColor = Color3.fromRGB(0, 150, 200),
    DisabledColor = Color3.fromRGB(100, 100, 100),
    HoverColor = Color3.fromRGB(0, 120, 255),
    SelectColor = Color3.fromRGB(0, 100, 255),

    -- Special Colors
    GradientStart = Color3.fromRGB(30, 30, 30),
    GradientEnd = Color3.fromRGB(40, 40, 40),
    RarityLegendary = Color3.fromRGB(255, 200, 0),
    RarityEpic = Color3.fromRGB(200, 100, 255),
    RarityRare = Color3.fromRGB(0, 200, 255),
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- GUI SIZE CONFIGURATION
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.GUI = {
    MainWindow = {
        Width = 1300,
        Height = 850,
    },
    LeftPanel = {
        Width = 350,
    },
    ButtonHeight = 40,
    SmallButtonHeight = 30,
    TabHeight = 35,
    CornerRadius = 12,
    Padding = 8,
    SmallPadding = 5,
    ToggleWidth = 50,
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- HUB INFORMATION
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.Hub = {
    Name = "ROBLOX TESTING HUB",
    Version = "4.0",
    Author = "Testing Framework",
    Description = "Professional multi-game testing platform",
    BuildNumber = 6000,
    ReleaseDate = "2026-07-18",
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- SYSTEM CONFIGURATION
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.System = {
    -- Logging
    MaxLogs = 2000,
    LogLevels = {"TRACE", "DEBUG", "INFO", "SUCCESS", "WARNING", "ERROR"},
    EnableFileLogging = true,
    LogBufferSize = 500,

    -- Configuration Management
    MaxConfigs = 50,
    MaxBackups = 20,
    AutoSaveInterval = 300, -- 5 minutes
    MaxPresets = 100,

    -- Performance
    UpdateInterval = 60, -- Heartbeat updates
    MemoryCheckInterval = 300,
    MaxUIElements = 1000,

    -- Safety
    CheckForUpdates = true,
    EnableSandbox = true,
    RequireConfirmation = true,

    -- Features
    EnableAnalytics = true,
    EnableMetrics = true,
    EnableCloudSync = false,
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- FEATURE CONFIGURATION
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.Features = {
    -- Core Features
    Logging = true,
    ConfigManagement = true,
    PresetSystem = true,
    FeatureManager = true,
    Analytics = true,

    -- UI Features
    DraggableWindow = true,
    TabbedInterface = true,
    SearchFunctionality = true,
    ThemeCustomization = true,
    MinimizeSupport = true,

    -- Advanced Features
    GameSpecificSettings = true,
    FeatureMetrics = true,
    AutoConfiguration = true,
    PresetSharing = false,
    CloudBackup = false,
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- KEYBOARD SHORTCUTS
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.Keybinds = {
    ToggleUI = Enum.KeyCode.Home,
    CloseHub = Enum.KeyCode.End,
    SaveConfig = Enum.KeyCode.F5,
    LoadConfig = Enum.KeyCode.F6,
    ReloadUI = Enum.KeyCode.F7,
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- LOG LEVEL COLORS & PREFIXES
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.LogLevelConfig = {
    TRACE = {
        Color = Color3.fromRGB(200, 200, 200),
        Prefix = "📍",
        Priority = 1,
    },
    DEBUG = {
        Color = Color3.fromRGB(150, 150, 255),
        Prefix = "🔧",
        Priority = 2,
    },
    INFO = {
        Color = Color3.fromRGB(100, 150, 255),
        Prefix = "ℹ️",
        Priority = 3,
    },
    SUCCESS = {
        Color = Color3.fromRGB(0, 200, 0),
        Prefix = "✓",
        Priority = 4,
    },
    WARNING = {
        Color = Color3.fromRGB(255, 165, 0),
        Prefix = "⚠️",
        Priority = 5,
    },
    ERROR = {
        Color = Color3.fromRGB(255, 50, 50),
        Prefix = "❌",
        Priority = 6,
    },
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- GAME CATEGORIES
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.GameCategories = {
    "Shooter",
    "PvP",
    "Simulator",
    "Parkour",
    "Horror",
    "Social",
    "Fighting",
    "Adventure",
    "Strategy",
    "Multiplayer",
    "Racing",
    "Survival",
    "Arcade",
    "Casual",
    "RPG",
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- PRESET TEMPLATES
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.PresetTemplates = {
    {
        name = "Aggressive",
        description = "Maximum damage and speed",
        icon = "⚡",
    },
    {
        name = "Balanced",
        description = "Moderate settings",
        icon = "⚖️",
    },
    {
        name = "Stealth",
        description = "Silent and invisible",
        icon = "👁️",
    },
    {
        name = "Speedrun",
        description = "Optimized for speed",
        icon = "🏃",
    },
    {
        name = "Casual",
        description = "Relaxed gameplay",
        icon = "😊",
    },
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- UI ELEMENT TEMPLATES
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.UIDefaults = {
    ButtonCornerRadius = 5,
    TabCornerRadius = 5,
    PanelCornerRadius = 8,
    WindowCornerRadius = 12,
    DefaultFont = Enum.Font.Gotham,
    BoldFont = Enum.Font.GothamBold,
    MonoFont = Enum.Font.GothamMono,
    DefaultTextSize = 13,
    LargeTextSize = 16,
    SmallTextSize = 11,
    TitleTextSize = 18,
    SubtitleTextSize = 10,
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ERROR MESSAGES
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.ErrorMessages = {
    MODULE_NOT_FOUND = "Module not found: %s",
    GAME_NOT_FOUND = "Game not found: %s",
    FEATURE_NOT_FOUND = "Feature not found: %s",
    CONFIG_LOAD_FAILED = "Failed to load configuration: %s",
    INVALID_INPUT = "Invalid input: %s",
    PERMISSION_DENIED = "Permission denied",
    FEATURE_DISABLED = "Feature is disabled: %s",
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- SUCCESS MESSAGES
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.SuccessMessages = {
    MODULE_LOADED = "Module loaded successfully: %s",
    GAME_SELECTED = "Game selected: %s",
    FEATURE_ENABLED = "Feature enabled: %s",
    FEATURE_DISABLED = "Feature disabled: %s",
    CONFIG_SAVED = "Configuration saved: %s",
    CONFIG_LOADED = "Configuration loaded: %s",
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- CONFIGURATION HELPER FUNCTIONS
-- ════════════════════════════════════════════════════════════════════════════════════════

function Config:GetThemeColor(colorName)
    return self.Theme[colorName] or self.Theme.TextColor
end

function Config:GetGUISize(sizeName)
    return self.GUI[sizeName]
end

function Config:IsFeatureEnabled(featureName)
    return self.Features[featureName] or false
end

function Config:GetLogLevelConfig(logLevel)
    return self.LogLevelConfig[logLevel] or self.LogLevelConfig.INFO
end

function Config:GetErrorMessage(key, ...)
    local message = self.ErrorMessages[key]
    if message then
        return string.format(message, ...)
    end
    return "Unknown error"
end

function Config:GetSuccessMessage(key, ...)
    local message = self.SuccessMessages[key]
    if message then
        return string.format(message, ...)
    end
    return "Operation successful"
end

function Config:PrintHubInfo()
    print("╔════════════════════════════════════════════════════════════════════╗")
    print("║            " .. self.Hub.Name .. " v" .. self.Hub.Version .. "                  ║")
    print("║              Build #" .. self.Hub.BuildNumber .. " | " .. self.Hub.ReleaseDate .. "                    ║")
    print("║                  " .. self.Hub.Description .. "            ║")
    print("╚════════════════════════════════════════════════════════════════════╝")
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- EXTENDED FEATURE PRESETS
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.FeaturePresets = {
    Arsenal = {
        {name = "Competitive", features = {"Aimbot", "ESP", "No Recoil", "Anti-Aim"}},
        {name = "Casual", features = {"Speed Boost", "Damage Multiplier"}},
        {name = "Speedrun", features = {"Speed Boost", "Infinite Ammo"}},
    },
    Rivals = {
        {name = "ComboMaster", features = {"Combo Generator", "Speed Hack", "Range Extender"}},
        {name = "Tank", features = {"God Mode", "Health Multiplier", "Super Armor"}},
    },
    Jailbreak = {
        {name = "MoneyGrinder", features = {"Auto Rob", "Infinite Money", "Money Farm"}},
        {name = "CopEscapist", features = {"Escape TP", "Cop Bypass", "No Arrest"}},
    },
    ["Bee Swarm Simulator"] = {
        {name = "SweetFarmer", features = {"Auto Farm", "Infinite Honey", "Pollen Collector"}},
        {name = "EventHunter", features = {"Event Completer", "Gift Claimer", "Ticket Farmer"}},
    },
    ["Tower of Hell"] = {
        {name = "Speedrunner", features = {"Noclip", "Speed Boost", "Teleport Checkpoints"}},
        {name = "Explorer", features = {"Platform Visualizer", "Glitch Finder"}},
    },
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ADVANCED PERFORMANCE TUNING
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.PerformanceTuning = {
    HighPerformance = {
        MaxESPRange = 1000,
        UpdateInterval = 0.05,
        MaxTrackedObjects = 500,
        EnableOptimizations = true,
    },
    Balanced = {
        MaxESPRange = 500,
        UpdateInterval = 0.1,
        MaxTrackedObjects = 250,
        EnableOptimizations = true,
    },
    LowPerformance = {
        MaxESPRange = 250,
        UpdateInterval = 0.2,
        MaxTrackedObjects = 100,
        EnableOptimizations = false,
    },
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- SECURITY POLICY CONFIGURATION
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.SecurityPolicy = {
    MinPasswordLength = 8,
    MaxLoginAttempts = 5,
    SessionTimeout = 3600,
    RequireTwoFactor = false,
    EncryptionLevel = "AES-256",
    AuditLogging = true,
    SecurityLevel = "NORMAL",
    BlockedFeatures = {},
    AllowedDomains = {"localhost", "roblox.com"},
    RateLimitRequests = true,
    MaxRequestsPerSecond = 100,
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- GAME-SPECIFIC CONFIGURATIONS
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.GameSpecificConfigs = {
    Arsenal = {
        DefaultSpeed = 50,
        SpeedMultiplier = 5,
        MaxRange = 1000,
        Features = 16,
        Category = "Shooter",
    },
    Rivals = {
        DefaultSpeed = 16,
        SpeedMultiplier = 5,
        MaxRange = 100,
        Features = 16,
        Category = "PvP",
    },
    Jailbreak = {
        DefaultSpeed = 16,
        SpeedMultiplier = 5,
        MaxRange = 500,
        Features = 16,
        Category = "Simulator",
    },
    ["Bee Swarm Simulator"] = {
        DefaultSpeed = 16,
        SpeedMultiplier = 5,
        MaxRange = 500,
        Features = 16,
        Category = "Simulator",
    },
    ["Tower of Hell"] = {
        DefaultSpeed = 16,
        SpeedMultiplier = 5,
        MaxRange = 1000,
        Features = 16,
        Category = "Parkour",
    },
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- NOTIFICATION CONFIGURATION
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.Notifications = {
    Enabled = true,
    Duration = 3,
    MaxNotifications = 5,
    Position = "TopRight",
    Sound = true,
    SoundVolume = 0.5,
    AnimationDuration = 0.5,
    Types = {
        "SUCCESS",
        "ERROR",
        "WARNING",
        "INFO",
        "SYSTEM",
    },
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- CACHE CONFIGURATION
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.Cache = {
    Enabled = true,
    MaxSize = 1000,
    TTL = 300,
    AutoCleanup = true,
    CleanupInterval = 60,
    Compression = false,
    Types = {
        "ObjectCache",
        "PlayerCache",
        "ConfigCache",
        "DataCache",
    },
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- NETWORK CONFIGURATION
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.Network = {
    Timeout = 30,
    RetryAttempts = 3,
    RetryDelay = 2,
    CompressionEnabled = true,
    BufferSize = 1024,
    ProtocolVersion = "5.0",
    MaxPacketSize = 65536,
    ConnectionPoolSize = 10,
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- DATABASE CONFIGURATION
-- ════════════════════════════════════════════════════════════════════════════════════════

Config.Database = {
    Type = "JSON",
    Location = "local",
    BackupEnabled = true,
    BackupInterval = 3600,
    MaxBackups = 50,
    Compression = true,
    Encryption = true,
    EncryptionKey = "default_key_change_me",
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ADVANCED CONFIGURATION HELPER FUNCTIONS
-- ════════════════════════════════════════════════════════════════════════════════════════

function Config:GetGameConfig(gameName)
    return self.GameSpecificConfigs[gameName] or {}
end

function Config:GetGamePresets(gameName)
    return self.FeaturePresets[gameName] or {}
end

function Config:GetPerformanceProfile(profileName)
    return self.PerformanceTuning[profileName] or self.PerformanceTuning.Balanced
end

function Config:ValidateGameName(gameName)
    return self.GameSpecificConfigs[gameName] ~= nil
end

function Config:GetMaxFeatureCount(gameName)
    local config = self:GetGameConfig(gameName)
    return config.Features or 16
end

function Config:IsFeatureAllowed(featureName)
    return not self:ContainsInArray(self.SecurityPolicy.BlockedFeatures, featureName)
end

function Config:ContainsInArray(array, value)
    for _, v in ipairs(array) do
        if v == value then
            return true
        end
    end
    return false
end

function Config:GetNotificationConfig()
    return self.Notifications
end

function Config:GetCacheConfig()
    return self.Cache
end

function Config:GetNetworkConfig()
    return self.Network
end

function Config:GetDatabaseConfig()
    return self.Database
end

function Config:GetSecurityPolicy()
    return self.SecurityPolicy
end

function Config:PrintGameConfigs()
    print("╔════════════════════════════════════════════════════════════════════╗")
    print("║              GAME CONFIGURATIONS")
    print("╠════════════════════════════════════════════════════════════════════╣")
    for gameName, config in pairs(self.GameSpecificConfigs) do
        print("║ " .. gameName .. ": " .. config.Features .. " features | Speed: " .. config.SpeedMultiplier .. "x")
    end
    print("╚════════════════════════════════════════════════════════════════════╝")
end

function Config:PrintSecurityPolicy()
    local policy = self.SecurityPolicy
    print("╔════════════════════════════════════════════════════════════════════╗")
    print("║           SECURITY POLICY CONFIGURATION")
    print("╠════════════════════════════════════════════════════════════════════╣")
    print("║ Security Level: " .. policy.SecurityLevel)
    print("║ Encryption: " .. policy.EncryptionLevel)
    print("║ Audit Logging: " .. (policy.AuditLogging and "ENABLED" or "DISABLED"))
    print("║ Two-Factor Auth: " .. (policy.RequireTwoFactor and "REQUIRED" or "OPTIONAL"))
    print("║ Max Login Attempts: " .. policy.MaxLoginAttempts)
    print("║ Session Timeout: " .. policy.SessionTimeout .. "s")
    print("╚════════════════════════════════════════════════════════════════════╝")
end

return Config
