-- ==========================================
-- ROBLOX TESTING HUB v2.0
-- Multi-Game Testing Script
-- Created for Studio Testing Environments
-- ==========================================

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")

-- Wait for player to load
while not Players.LocalPlayer do
    wait()
end

local player = Players.LocalPlayer
local mouse = player:GetMouse()
local character = player.Character or player.CharacterAdded:Wait()

-- ==========================================
-- CONSTANTS & THEME
-- ==========================================
local THEME = {
    AccentColor = Color3.fromRGB(0, 100, 255),
    DarkBG = Color3.fromRGB(25, 25, 25),
    LightBG = Color3.fromRGB(35, 35, 35),
    TextColor = Color3.fromRGB(255, 255, 255),
    ErrorColor = Color3.fromRGB(255, 50, 50),
    SuccessColor = Color3.fromRGB(0, 200, 0),
    WarningColor = Color3.fromRGB(255, 165, 0),
    BorderColor = Color3.fromRGB(50, 50, 50),
}

local SIZES = {
    MainWindowWidth = 950,
    MainWindowHeight = 650,
    LeftPanelWidth = 250,
    ButtonHeight = 40,
    SmallButtonHeight = 30,
    ToggleWidth = 50,
}

-- ==========================================
-- UTILITY FUNCTIONS
-- ==========================================

local Utilities = {}

function Utilities:CreateLabel(text, parent, size, color, bold)
    local label = Instance.new("TextLabel")
    label.Text = text
    label.Size = UDim2.new(1, -10, 0, size or 25)
    label.BackgroundTransparency = 1
    label.TextColor3 = color or THEME.TextColor
    label.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextWrapped = true
    label.ClipsDescendants = false
    label.Parent = parent
    return label
end

function Utilities:CreateButton(text, parent, callback, width)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(width or 1, -10, 0, SIZES.ButtonHeight)
    button.BackgroundColor3 = THEME.AccentColor
    button.TextColor3 = THEME.TextColor
    button.Text = text
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.BorderSizePixel = 0
    button.ClipsDescendants = false
    button.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 5)
    corner.Parent = button

    button.MouseButton1Click:Connect(callback)

    -- Hover effects
    button.MouseEnter:Connect(function()
        button.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
    end)
    button.MouseLeave:Connect(function()
        button.BackgroundColor3 = THEME.AccentColor
    end)

    return button
end

function Utilities:CreateToggle(text, parent, callback)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -10, 0, SIZES.ButtonHeight)
    container.BackgroundColor3 = THEME.LightBG
    container.BorderSizePixel = 0
    container.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 5)
    corner.Parent = container

    local label = Instance.new("TextLabel")
    label.Text = text
    label.Size = UDim2.new(1, -70, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = THEME.TextColor
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container

    local toggleBg = Instance.new("Frame")
    toggleBg.Size = UDim2.new(0, SIZES.ToggleWidth, 0, 24)
    toggleBg.Position = UDim2.new(1, -65, 0.5, -12)
    toggleBg.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    toggleBg.BorderSizePixel = 0
    toggleBg.Parent = container

    local toggleCorner = Instance.new("UICorner")
    toggleCorner.CornerRadius = UDim.new(0, 5)
    toggleCorner.Parent = toggleBg

    local toggleButton = Instance.new("TextButton")
    toggleButton.Size = UDim2.new(0, 20, 0, 20)
    toggleButton.Position = UDim2.new(0, 2, 0.5, -10)
    toggleButton.BackgroundColor3 = THEME.TextColor
    toggleButton.Text = ""
    toggleButton.BorderSizePixel = 0
    toggleButton.Parent = toggleBg

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 3)
    btnCorner.Parent = toggleButton

    local isToggled = false

    local function updateToggle()
        isToggled = not isToggled
        if isToggled then
            toggleBg.BackgroundColor3 = THEME.SuccessColor
            toggleButton.Position = UDim2.new(0, SIZES.ToggleWidth - 22, 0.5, -10)
        else
            toggleBg.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
            toggleButton.Position = UDim2.new(0, 2, 0.5, -10)
        end
        callback(isToggled)
    end

    toggleButton.MouseButton1Click:Connect(updateToggle)

    return {
        container = container,
        toggle = toggleButton,
        background = toggleBg,
        isToggled = function() return isToggled end,
        setValue = function(val)
            if val ~= isToggled then updateToggle() end
        end
    }
end

function Utilities:CreateSlider(text, parent, min, max, default, callback)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -10, 0, 75)
    container.BackgroundColor3 = THEME.LightBG
    container.BorderSizePixel = 0
    container.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 5)
    corner.Parent = container

    local label = Instance.new("TextLabel")
    label.Text = text
    label.Size = UDim2.new(1, -10, 0, 20)
    label.Position = UDim2.new(0, 5, 0, 5)
    label.BackgroundTransparency = 1
    label.TextColor3 = THEME.TextColor
    label.Font = Enum.Font.GothamBold
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container

    local sliderBg = Instance.new("Frame")
    sliderBg.Size = UDim2.new(1, -10, 0, 6)
    sliderBg.Position = UDim2.new(0, 5, 0, 32)
    sliderBg.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    sliderBg.BorderSizePixel = 0
    sliderBg.Parent = container

    local sliderCorner = Instance.new("UICorner")
    sliderCorner.CornerRadius = UDim.new(0, 3)
    sliderCorner.Parent = sliderBg

    local sliderFill = Instance.new("Frame")
    sliderFill.Size = UDim2.new(0, 0, 1, 0)
    sliderFill.BackgroundColor3 = THEME.AccentColor
    sliderFill.BorderSizePixel = 0
    sliderFill.Parent = sliderBg

    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(0, 3)
    fillCorner.Parent = sliderFill

    local sliderHandle = Instance.new("Frame")
    sliderHandle.Size = UDim2.new(0, 16, 0, 16)
    sliderHandle.Position = UDim2.new(0, -8, 0.5, -8)
    sliderHandle.BackgroundColor3 = THEME.AccentColor
    sliderHandle.BorderSizePixel = 0
    sliderHandle.Parent = sliderBg

    local handleCorner = Instance.new("UICorner")
    handleCorner.CornerRadius = UDim.new(0, 8)
    handleCorner.Parent = sliderHandle

    local valueLabel = Instance.new("TextLabel")
    valueLabel.Text = tostring(default or min)
    valueLabel.Size = UDim2.new(0, 60, 0, 20)
    valueLabel.Position = UDim2.new(1, -65, 0, 32)
    valueLabel.BackgroundTransparency = 1
    valueLabel.TextColor3 = THEME.AccentColor
    valueLabel.Font = Enum.Font.GothamBold
    valueLabel.TextSize = 12
    valueLabel.Parent = container

    local dragging = false

    local function updateSlider(percentage)
        percentage = math.clamp(percentage, 0, 1)
        local value = min + (max - min) * percentage
        value = math.round(value)

        sliderHandle.Position = UDim2.new(percentage, -8, 0.5, -8)
        sliderFill.Size = UDim2.new(percentage, 0, 1, 0)
        valueLabel.Text = tostring(value)
        callback(value)

        return value
    end

    sliderHandle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.Mouse then
            local mousePos = input.Position.X
            local sliderPos = sliderBg.AbsolutePosition.X
            local sliderSize = sliderBg.AbsoluteSize.X

            local percentage = (mousePos - sliderPos) / sliderSize
            updateSlider(percentage)
        end
    end)

    if default then
        updateSlider((default - min) / (max - min))
    end

    return {
        container = container,
        getValue = function() return tonumber(valueLabel.Text) end,
        setValue = function(val) updateSlider((val - min) / (max - min)) end
    }
end

function Utilities:CreateTextBox(placeholder, parent, callback)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -10, 0, SIZES.ButtonHeight)
    container.BackgroundColor3 = THEME.LightBG
    container.BorderSizePixel = 0
    container.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 5)
    corner.Parent = container

    local textBox = Instance.new("TextBox")
    textBox.Size = UDim2.new(1, -10, 1, 0)
    textBox.Position = UDim2.new(0, 5, 0, 0)
    textBox.BackgroundTransparency = 1
    textBox.TextColor3 = THEME.TextColor
    textBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
    textBox.PlaceholderText = placeholder
    textBox.Text = ""
    textBox.Font = Enum.Font.Gotham
    textBox.TextSize = 13
    textBox.BorderSizePixel = 0
    textBox.Parent = container

    textBox.FocusLost:Connect(function()
        callback(textBox.Text)
    end)

    return {
        container = container,
        textBox = textBox,
        getValue = function() return textBox.Text end
    }
end

function Utilities:CreateDropdown(options, parent, callback, defaultIndex)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -10, 0, SIZES.ButtonHeight)
    container.BackgroundColor3 = THEME.LightBG
    container.BorderSizePixel = 0
    container.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 5)
    corner.Parent = container

    local currentValue = options[defaultIndex or 1]

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 1, 0)
    button.BackgroundTransparency = 1
    button.Text = currentValue
    button.TextColor3 = THEME.TextColor
    button.Font = Enum.Font.Gotham
    button.TextSize = 13
    button.Parent = container

    local dropdownMenu = Instance.new("Frame")
    dropdownMenu.Size = UDim2.new(1, 0, 0, 0)
    dropdownMenu.Position = UDim2.new(0, 0, 1, 5)
    dropdownMenu.BackgroundColor3 = THEME.LightBG
    dropdownMenu.BorderSizePixel = 0
    dropdownMenu.Visible = false
    dropdownMenu.ZIndex = 100
    dropdownMenu.Parent = container

    local menuCorner = Instance.new("UICorner")
    menuCorner.CornerRadius = UDim.new(0, 5)
    menuCorner.Parent = dropdownMenu

    local menuLayout = Instance.new("UIListLayout")
    menuLayout.FillDirection = Enum.FillDirection.Vertical
    menuLayout.SortOrder = Enum.SortOrder.LayoutOrder
    menuLayout.Parent = dropdownMenu

    local function showDropdown()
        dropdownMenu.Visible = true
        local height = (#options * SIZES.ButtonHeight) + 5
        dropdownMenu.Size = UDim2.new(1, 0, 0, height)
    end

    local function hideDropdown()
        dropdownMenu.Visible = false
        dropdownMenu.Size = UDim2.new(1, 0, 0, 0)
    end

    button.MouseButton1Click:Connect(function()
        if dropdownMenu.Visible then
            hideDropdown()
        else
            showDropdown()
        end
    end)

    for i, option in ipairs(options) do
        local optionButton = Instance.new("TextButton")
        optionButton.Size = UDim2.new(1, 0, 0, SIZES.ButtonHeight)
        optionButton.BackgroundColor3 = THEME.LightBG
        optionButton.TextColor3 = THEME.TextColor
        optionButton.Text = option
        optionButton.Font = Enum.Font.Gotham
        optionButton.TextSize = 12
        optionButton.BorderSizePixel = 0
        optionButton.Parent = dropdownMenu

        optionButton.MouseButton1Click:Connect(function()
            currentValue = option
            button.Text = option
            callback(option, i)
            hideDropdown()
        end)

        optionButton.MouseEnter:Connect(function()
            optionButton.BackgroundColor3 = THEME.AccentColor
        end)
        optionButton.MouseLeave:Connect(function()
            optionButton.BackgroundColor3 = THEME.LightBG
        end)
    end

    return {
        container = container,
        menu = dropdownMenu,
        getValue = function() return currentValue end
    }
end

-- ==========================================
-- GAME DATABASE & FEATURES
-- ==========================================

local GamesDatabase = {
    {
        name = "Arsenal",
        icon = "🎯",
        description = "Fast-paced FPS shooter",
        category = "Shooter",
        features = {
            "Aimbot Toggle",
            "ESP - Show Players",
            "Speed Boost",
            "Infinite Ammo",
            "No Recoil",
            "Kill Aura",
            "Anti-Aim",
            "Weapon Selector",
            "Damage Multiplier",
            "Crosshair Customizer",
            "Headshot Only",
            "Silent Aim",
            "Auto Reload",
            "Bullet Tracer",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Damage Boost", min = 1, max = 10, default = 1},
            {name = "FOV", min = 60, max = 120, default = 100},
        }
    },
    {
        name = "Rivals",
        icon = "🥊",
        description = "1v1 Fighting Game",
        category = "PvP",
        features = {
            "Combo Generator",
            "One-Hit Kill",
            "Speed Hack",
            "Hitbox Expander",
            "Auto Parry",
            "God Mode",
            "Teleport to Player",
            "Stats Viewer",
            "Health Multiplier",
            "Stun Lock",
            "Auto Block",
            "Perfect Guard",
            "Animation Changer",
            "Sound Remover",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
            {name = "Attack Speed", min = 1, max = 5, default = 1},
        }
    },
    {
        name = "Hypershot",
        icon = "💥",
        description = "Fast-paced Shooter",
        category = "Shooter",
        features = {
            "Aimbot",
            "Wallhack ESP",
            "Speed Mod",
            "Infinite Health",
            "Weapon Unlocker",
            "Instant Reload",
            "Anti-Knockback",
            "Crosshair Mod",
            "Kill Counter",
            "Enemy Radar",
            "No Spread",
            "Bullet Drop Remover",
            "Invisibility Toggle",
            "Auto Headshot",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Sensitivity", min = 0.1, max = 3, default = 1},
            {name = "Zoom Level", min = 1, max = 10, default = 1},
        }
    },
    {
        name = "Jailbreak",
        icon = "🚔",
        description = "Cops vs Robbers",
        category = "Simulator",
        features = {
            "Auto Rob Store",
            "Cop Bypass",
            "Infinite Money",
            "Car Spawner",
            "Teleport Locations",
            "No Arrest",
            "Keycard Bypass",
            "Wanted Level Remover",
            "Speed Hack",
            "Gravity Controller",
            "Money Farm Bot",
            "Escape Teleporter",
            "Safe Finder",
            "Vehicle Controller",
        },
        sliders = {
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Walk Speed", min = 16, max = 50, default = 16},
        }
    },
    {
        name = "Combat Arena",
        icon = "⚔️",
        description = "PvP Combat Game",
        category = "PvP",
        features = {
            "Auto Block",
            "Damage Multiplier",
            "Speed Boost",
            "Heal Self",
            "Teleport Enemy",
            "Stun Lock",
            "Invincibility",
            "Stat Multiplier",
            "Weapon Changer",
            "Animation Exploit",
            "Knockback Reducer",
            "Health Stealer",
            "Range Expander",
            "Combo Detector",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
            {name = "Health Boost", min = 1, max = 5, default = 1},
        }
    },
    {
        name = "Steal a Brainrot",
        icon = "🧠",
        description = "Heist Game",
        category = "Simulator",
        features = {
            "Auto Stealth",
            "Guard Bypass",
            "Infinite Cash",
            "Teleport Safe",
            "No Detection",
            "Speed Run",
            "Blueprint Viewer",
            "Escape Teleporter",
            "Item Duplicator",
            "Security Jammer",
            "Alarm Disabler",
            "Inventory Manager",
            "Path Finder",
            "Time Freezer",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Cash Multiplier", min = 1, max = 10, default = 1},
            {name = "Walk Speed", min = 16, max = 50, default = 16},
        }
    },
    {
        name = "Murder Mystery 2",
        icon = "🔪",
        description = "Murder Mystery Game",
        category = "Social",
        features = {
            "Murder/Sheriff Changer",
            "Knife Bypass",
            "Gun Finder",
            "Wallhack",
            "Auto Win",
            "Player Nametags",
            "Teleport to Knife",
            "Game Detector",
            "Death Notifier",
            "Role Announcer",
            "Innocent Finder",
            "Safe Zone Revealer",
            "Auto Hide",
            "Victory Predictor",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Kill Distance", min = 1, max = 50, default = 5},
            {name = "Visibility Range", min = 10, max = 500, default = 100},
        }
    },
    {
        name = "Blade Ball",
        icon = "⚽",
        description = "Ball Physics Game",
        category = "Simulator",
        features = {
            "Auto Dodge",
            "Speed Controller",
            "Ball Tracker",
            "Impact Multiplier",
            "Knockback Reducer",
            "Visual Enhancement",
            "Game Time Changer",
            "Size Modifier",
            "Ball Predictor",
            "Freeze Ball",
            "Bounce Modifier",
            "Health Regen",
            "Anti-Stun",
            "Momentum Keeper",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Ball Size", min = 0.5, max = 2, default = 1},
            {name = "Dodge Speed", min = 1, max = 10, default = 1},
        }
    },
    {
        name = "Tower of Hell",
        icon = "🏢",
        description = "Obby Challenge",
        category = "Parkour",
        features = {
            "Noclip",
            "Speed Boost",
            "No Fall Damage",
            "Auto Checkpoint",
            "Jump Boost",
            "Clip Through Walls",
            "Time Display",
            "Teleport to Checkpoints",
            "Gravity Toggle",
            "Platform Maker",
            "Jump Height Multiplier",
            "Anti-Ragdoll",
            "Glitch Finder",
            "Speed Runner Mode",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Jump Height", min = 1, max = 10, default = 1},
            {name = "Gravity", min = 0, max = 2, default = 1},
        }
    },
    {
        name = "Da Hood",
        icon = "🏘️",
        description = "Street Gang Game",
        category = "Social",
        features = {
            "Infinite Money",
            "God Mode",
            "Speed Hack",
            "Teleport Spawner",
            "Weapon Spawner",
            "Anti-Ragdoll",
            "Combat ESP",
            "Outfit Changer",
            "Tag Tagger",
            "Bullet Time",
            "Auto Farm",
            "Hitbox Modifier",
            "Sound Spoofer",
            "Police Bypass",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
        }
    },
    {
        name = "Natural Disasters Survival",
        icon = "🌪️",
        description = "Survival Game",
        category = "Simulator",
        features = {
            "Disaster Timer",
            "Safe Zone Finder",
            "Speed Boost",
            "No Damage Mode",
            "Player Locator",
            "Platform Teleporter",
            "Gravity Modifier",
            "Invincibility Toggle",
            "Disaster Predictor",
            "Platform Spawner",
            "Oxygen Controller",
            "Health Manager",
            "Countdown Warning",
            "Evacuation Helper",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Health Boost", min = 1, max = 5, default = 1},
            {name = "Disaster Speed", min = 0.5, max = 2, default = 1},
        }
    },
    {
        name = "One Tap",
        icon = "🖱️",
        description = "Clicker Game",
        category = "Simulator",
        features = {
            "Auto Clicker",
            "Click Multiplier",
            "Currency Boost",
            "Prestige Auto",
            "Upgrade Buyer",
            "Pet Summon",
            "Rebirth Helper",
            "Stats Display",
            "Offline Earnings",
            "Combo Counter",
            "Damage Per Tap Multiplier",
            "Prestige Calculator",
            "Achievement Unlocker",
            "Speed Up Multiplier",
        },
        sliders = {
            {name = "Click Speed", min = 1, max = 100, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
            {name = "Idle Multiplier", min = 1, max = 10, default = 1},
        }
    },
    {
        name = "Bee Swarm Simulator",
        icon = "🐝",
        description = "Bee Farming Game",
        category = "Simulator",
        features = {
            "Auto Farm Nectar",
            "Infinite Honey",
            "Bee Spawner",
            "Egg Hatcher",
            "Gift Claimer",
            "Amulet Wearer",
            "Automatic Conversion",
            "Quest Completer",
            "Hive Organizer",
            "Pollen Collector",
            "Jelly Converter",
            "Ticket Farmer",
            "Event Completer",
            "Mutation Trigger",
        },
        sliders = {
            {name = "Honey Multiplier", min = 1, max = 10, default = 1},
            {name = "Farm Speed", min = 1, max = 5, default = 1},
            {name = "Pollen Boost", min = 1, max = 10, default = 1},
        }
    },
    {
        name = "Flee the Facility",
        icon = "🏃",
        description = "Horror Chase Game",
        category = "Horror",
        features = {
            "Scientist Finder",
            "Escape Door Locator",
            "Speed Hack",
            "Invisible Mode",
            "Anti-Chase",
            "Safe Zone Teleporter",
            "Keycard Finder",
            "Player Tracker",
            "Scientist Detector",
            "Door Opener",
            "Stun Immunity",
            "Sprint Infinite",
            "Sound Muter",
            "Victory Predictor",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Sprint Multiplier", min = 1, max = 5, default = 1},
            {name = "Visibility Range", min = 10, max = 500, default = 100},
        }
    },
    {
        name = "Grow a Garden",
        icon = "🌻",
        description = "Farming Sim",
        category = "Simulator",
        features = {
            "Auto Plant",
            "Instant Grow",
            "Sell Optimizer",
            "Currency Multiplier",
            "Seed Unlocker",
            "Combo Counter",
            "Growth Speedup",
            "Auto Harvest",
            "Fertilizer Auto-Applier",
            "Garden Planner",
            "Weed Remover",
            "Weather Changer",
            "Crop Mutation Trigger",
            "Income Tracker",
        },
        sliders = {
            {name = "Growth Speed", min = 1, max = 10, default = 1},
            {name = "Income Multiplier", min = 1, max = 10, default = 1},
            {name = "Plant Yield", min = 1, max = 5, default = 1},
        }
    },
    {
        name = "Bloxstrike",
        icon = "🎮",
        description = "Counter-Strike Clone",
        category = "Shooter",
        features = {
            "Weapon Selector",
            "Infinite Ammo",
            "No Spread",
            "Wallhack",
            "Aimbot",
            "Money Generator",
            "Bomb Timer",
            "Round Manager",
            "Radar Hacker",
            "Economy Viewer",
            "Smoke Remover",
            "Player Tracker",
            "Weapon Skins",
            "Anti-Ban Protection",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Sensitivity", min = 0.1, max = 3, default = 1},
            {name = "Zoom Level", min = 1, max = 10, default = 1},
        }
    },
    {
        name = "Break Your Bones",
        icon = "🦴",
        description = "Parkour Game",
        category = "Parkour",
        features = {
            "Speed Multiplier",
            "Jump Height Boost",
            "No Fall Damage",
            "Wall Run Helper",
            "Checkpoint Teleporter",
            "Gravity Controller",
            "Animation Changer",
            "Leaderboard Modifier",
            "Grapple Modifier",
            "Slide Speed Boost",
            "Double Jump",
            "Platform Spawner",
            "Recovery Helper",
            "Time Tracker",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Jump Height", min = 1, max = 10, default = 1},
            {name = "Gravity", min = 0, max = 2, default = 1},
        }
    },
    {
        name = "Slime RNG",
        icon = "🧩",
        description = "Gacha Collecting Game",
        category = "Simulator",
        features = {
            "Free Summons",
            "Luck Multiplier",
            "Currency Generator",
            "Auto Summon",
            "Rare Drop Simulator",
            "Pet Leveler",
            "Stat Booster",
            "Event Opener",
            "Pull Simulator",
            "Guarantee Trigger",
            "Reroll Helper",
            "Fusion Auto",
            "Tier List Viewer",
            "Collection Completer",
        },
        sliders = {
            {name = "Luck Multiplier", min = 1, max = 10, default = 1},
            {name = "Summon Multiplier", min = 1, max = 5, default = 1},
            {name = "Experience Boost", min = 1, max = 10, default = 1},
        }
    },
    {
        name = "Redliners",
        icon = "🎯",
        description = "FPS Competitive Game",
        category = "Shooter",
        features = {
            "Aimbot Assist",
            "Crosshair Customizer",
            "Map Wallhack",
            "Enemy Locator",
            "Damage Booster",
            "Ammo Manager",
            "Anti-Flinch",
            "Performance Enhancer",
            "Radar Overlay",
            "Sound Spoofer",
            "Hitbox Viewer",
            "Sensitivity Manager",
            "FPS Optimizer",
            "Player Stats Viewer",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Sensitivity", min = 0.1, max = 3, default = 1},
            {name = "FOV", min = 60, max = 120, default = 100},
        }
    },
}

-- ==========================================
-- MAIN GUI CREATION
-- ==========================================

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TestingHubGui"
screenGui.ResetOnSpawn = false
screenGui.DisplayOrder = 999
screenGui.Parent = CoreGui

-- Main Frame
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, SIZES.MainWindowWidth, 0, SIZES.MainWindowHeight)
mainFrame.Position = UDim2.new(0.5, -SIZES.MainWindowWidth/2, 0.5, -SIZES.MainWindowHeight/2)
mainFrame.BackgroundColor3 = THEME.DarkBG
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = mainFrame

-- Title Bar
local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 50)
titleBar.BackgroundColor3 = THEME.LightBG
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 12)
titleCorner.Parent = titleBar

-- Title Text
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Text = "⚙️ ROBLOX TESTING HUB v2.0"
titleLabel.Size = UDim2.new(1, -100, 1, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.TextColor3 = THEME.AccentColor
titleLabel.TextSize = 16
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.TextYAlignment = Enum.TextYAlignment.Center
titleLabel.Parent = titleBar

-- Minimize Button
local minimizeButton = Instance.new("TextButton")
minimizeButton.Name = "MinimizeButton"
minimizeButton.Size = UDim2.new(0, 40, 1, 0)
minimizeButton.Position = UDim2.new(1, -100, 0, 0)
minimizeButton.BackgroundColor3 = THEME.WarningColor
minimizeButton.TextColor3 = THEME.TextColor
minimizeButton.Text = "−"
minimizeButton.Font = Enum.Font.GothamBold
minimizeButton.TextSize = 20
minimizeButton.BorderSizePixel = 0
minimizeButton.Parent = titleBar

-- Close Button
local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Size = UDim2.new(0, 40, 1, 0)
closeButton.Position = UDim2.new(1, -40, 0, 0)
closeButton.BackgroundColor3 = THEME.ErrorColor
closeButton.TextColor3 = THEME.TextColor
closeButton.Text = "✕"
closeButton.Font = Enum.Font.GothamBold
closeButton.TextSize = 18
closeButton.BorderSizePixel = 0
closeButton.Parent = titleBar

-- Dragging functionality
local dragToggle = false
local dragStart = nil
local startPos = nil

titleBar.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragToggle = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)

titleBar.InputEnded:Connect(function(input, gameProcessed)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragToggle = false
    end
end)

UserInputService.InputChanged:Connect(function(input, gameProcessed)
    if dragToggle and input.UserInputType == Enum.UserInputType.Mouse then
        local delta = input.Position - dragStart
        mainFrame.Position = startPos + UDim2.new(0, delta.X, 0, delta.Y)
    end
end)

-- Minimize/Restore functionality
local isMinimized = false
minimizeButton.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    if isMinimized then
        mainFrame.Size = UDim2.new(0, SIZES.MainWindowWidth, 0, 50)
        minimizeButton.Text = "+"
    else
        mainFrame.Size = UDim2.new(0, SIZES.MainWindowWidth, 0, SIZES.MainWindowHeight)
        minimizeButton.Text = "−"
    end
end)

-- Close functionality
closeButton.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- Content Container
local contentFrame = Instance.new("Frame")
contentFrame.Name = "ContentFrame"
contentFrame.Size = UDim2.new(1, 0, 1, -50)
contentFrame.Position = UDim2.new(0, 0, 0, 50)
contentFrame.BackgroundColor3 = THEME.DarkBG
contentFrame.BorderSizePixel = 0
contentFrame.Parent = mainFrame

-- Left Panel (Games List)
local leftPanel = Instance.new("Frame")
leftPanel.Name = "LeftPanel"
leftPanel.Size = UDim2.new(0, SIZES.LeftPanelWidth, 1, 0)
leftPanel.BackgroundColor3 = THEME.LightBG
leftPanel.BorderSizePixel = 0
leftPanel.Parent = contentFrame

-- Games List Title
local gamesTitle = Instance.new("TextLabel")
gamesTitle.Text = "📋 Games"
gamesTitle.Size = UDim2.new(1, 0, 0, 35)
gamesTitle.BackgroundColor3 = THEME.DarkBG
gamesTitle.TextColor3 = THEME.AccentColor
gamesTitle.Font = Enum.Font.GothamBold
gamesTitle.TextSize = 14
gamesTitle.BorderSizePixel = 0
gamesTitle.Parent = leftPanel

-- Search Box
local searchBox = Instance.new("TextBox")
searchBox.Name = "SearchBox"
searchBox.Size = UDim2.new(1, -10, 0, 30)
searchBox.Position = UDim2.new(0, 5, 0, 40)
searchBox.BackgroundColor3 = THEME.DarkBG
searchBox.TextColor3 = THEME.TextColor
searchBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
searchBox.PlaceholderText = "Search..."
searchBox.Font = Enum.Font.Gotham
searchBox.TextSize = 12
searchBox.BorderSizePixel = 0
searchBox.Parent = leftPanel

local searchCorner = Instance.new("UICorner")
searchCorner.CornerRadius = UDim.new(0, 5)
searchCorner.Parent = searchBox

-- Games Scrolling Frame
local gamesScroll = Instance.new("ScrollingFrame")
gamesScroll.Name = "GamesScroll"
gamesScroll.Size = UDim2.new(1, 0, 1, -80)
gamesScroll.Position = UDim2.new(0, 0, 0, 75)
gamesScroll.BackgroundTransparency = 1
gamesScroll.BorderSizePixel = 0
gamesScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
gamesScroll.Parent = leftPanel

local gamesLayout = Instance.new("UIListLayout")
gamesLayout.FillDirection = Enum.FillDirection.Vertical
gamesLayout.SortOrder = Enum.SortOrder.LayoutOrder
gamesLayout.Padding = UDim.new(0, 5)
gamesLayout.Parent = gamesScroll

-- Right Panel (Game Details)
local rightPanel = Instance.new("Frame")
rightPanel.Name = "RightPanel"
rightPanel.Size = UDim2.new(1, -SIZES.LeftPanelWidth, 1, 0)
rightPanel.Position = UDim2.new(0, SIZES.LeftPanelWidth, 0, 0)
rightPanel.BackgroundColor3 = THEME.DarkBG
rightPanel.BorderSizePixel = 0
rightPanel.Parent = contentFrame

-- Details Scroll
local detailsScroll = Instance.new("ScrollingFrame")
detailsScroll.Name = "DetailsScroll"
detailsScroll.Size = UDim2.new(1, 0, 1, 0)
detailsScroll.BackgroundTransparency = 1
detailsScroll.BorderSizePixel = 0
detailsScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
detailsScroll.Parent = rightPanel

local detailsLayout = Instance.new("UIListLayout")
detailsLayout.FillDirection = Enum.FillDirection.Vertical
detailsLayout.SortOrder = Enum.SortOrder.LayoutOrder
detailsLayout.Padding = UDim.new(0, 8)
detailsLayout.Parent = detailsScroll

-- Padding Frame for details
local detailsPadding = Instance.new("Frame")
detailsPadding.Name = "Padding"
detailsPadding.Size = UDim2.new(1, 0, 0, 10)
detailsPadding.BackgroundTransparency = 1
detailsPadding.Parent = detailsScroll

-- ==========================================
-- GAME BUTTON CREATION
-- ==========================================

local function createGameButton(gameData, index)
    local button = Instance.new("TextButton")
    button.Name = gameData.name
    button.Size = UDim2.new(1, -10, 0, SIZES.ButtonHeight)
    button.Position = UDim2.new(0, 5, 0, 0)
    button.BackgroundColor3 = THEME.LightBG
    button.TextColor3 = THEME.TextColor
    button.Text = gameData.icon .. " " .. gameData.name
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.BorderSizePixel = 0
    button.Parent = gamesScroll

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 5)
    corner.Parent = button

    button.MouseEnter:Connect(function()
        button.BackgroundColor3 = THEME.AccentColor
    end)
    button.MouseLeave:Connect(function()
        button.BackgroundColor3 = THEME.LightBG
    end)

    button.MouseButton1Click:Connect(function()
        -- Clear previous content
        for _, child in ipairs(detailsScroll:GetChildren()) do
            if child ~= detailsLayout and child ~= detailsPadding then
                child:Destroy()
            end
        end

        -- Game Header
        local headerFrame = Instance.new("Frame")
        headerFrame.Size = UDim2.new(1, 0, 0, 80)
        headerFrame.BackgroundColor3 = THEME.LightBG
        headerFrame.BorderSizePixel = 0
        headerFrame.Parent = detailsScroll

        local headerCorner = Instance.new("UICorner")
        headerCorner.CornerRadius = UDim.new(0, 8)
        headerCorner.Parent = headerFrame

        local gameTitleLabel = Instance.new("TextLabel")
        gameTitleLabel.Text = gameData.icon .. " " .. gameData.name
        gameTitleLabel.Size = UDim2.new(1, -10, 0, 30)
        gameTitleLabel.Position = UDim2.new(0, 5, 0, 5)
        gameTitleLabel.BackgroundTransparency = 1
        gameTitleLabel.TextColor3 = THEME.AccentColor
        gameTitleLabel.Font = Enum.Font.GothamBold
        gameTitleLabel.TextSize = 18
        gameTitleLabel.TextXAlignment = Enum.TextXAlignment.Left
        gameTitleLabel.Parent = headerFrame

        local categoryLabel = Instance.new("TextLabel")
        categoryLabel.Text = "Category: " .. gameData.category
        categoryLabel.Size = UDim2.new(1, -10, 0, 20)
        categoryLabel.Position = UDim2.new(0, 5, 0, 35)
        categoryLabel.BackgroundTransparency = 1
        categoryLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
        categoryLabel.Font = Enum.Font.Gotham
        categoryLabel.TextSize = 11
        categoryLabel.TextXAlignment = Enum.TextXAlignment.Left
        categoryLabel.Parent = headerFrame

        local descLabel = Instance.new("TextLabel")
        descLabel.Text = gameData.description
        descLabel.Size = UDim2.new(1, -10, 0, 20)
        descLabel.Position = UDim2.new(0, 5, 0, 55)
        descLabel.BackgroundTransparency = 1
        descLabel.TextColor3 = THEME.TextColor
        descLabel.Font = Enum.Font.Gotham
        descLabel.TextSize = 12
        descLabel.TextXAlignment = Enum.TextXAlignment.Left
        descLabel.Parent = headerFrame

        headerFrame.LayoutOrder = 1

        -- Features Section Title
        local featuresTitleFrame = Instance.new("Frame")
        featuresTitleFrame.Size = UDim2.new(1, 0, 0, 35)
        featuresTitleFrame.BackgroundColor3 = THEME.DarkBG
        featuresTitleFrame.BorderSizePixel = 0
        featuresTitleFrame.Parent = detailsScroll
        featuresTitleFrame.LayoutOrder = 2

        local featuresTitle = Instance.new("TextLabel")
        featuresTitle.Text = "✨ Features"
        featuresTitle.Size = UDim2.new(1, 0, 1, 0)
        featuresTitle.BackgroundTransparency = 1
        featuresTitle.TextColor3 = THEME.AccentColor
        featuresTitle.Font = Enum.Font.GothamBold
        featuresTitle.TextSize = 14
        featuresTitle.TextXAlignment = Enum.TextXAlignment.Left
        featuresTitle.Parent = featuresTitleFrame

        -- Feature Toggles
        local featureStates = {}
        for featureIndex, feature in ipairs(gameData.features) do
            local toggle = Utilities:CreateToggle(feature, detailsScroll, function(state)
                featureStates[feature] = state
            end)
            toggle.container.LayoutOrder = 100 + featureIndex
        end

        -- Settings Section
        if gameData.sliders and #gameData.sliders > 0 then
            local settingsSeparator = Instance.new("Frame")
            settingsSeparator.Size = UDim2.new(1, 0, 0, 15)
            settingsSeparator.BackgroundTransparency = 1
            settingsSeparator.Parent = detailsScroll
            settingsSeparator.LayoutOrder = 199

            local settingsTitleFrame = Instance.new("Frame")
            settingsTitleFrame.Size = UDim2.new(1, 0, 0, 35)
            settingsTitleFrame.BackgroundColor3 = THEME.DarkBG
            settingsTitleFrame.BorderSizePixel = 0
            settingsTitleFrame.Parent = detailsScroll
            settingsTitleFrame.LayoutOrder = 200

            local settingsTitle = Instance.new("TextLabel")
            settingsTitle.Text = "⚙️ Settings"
            settingsTitle.Size = UDim2.new(1, 0, 1, 0)
            settingsTitle.BackgroundTransparency = 1
            settingsTitle.TextColor3 = THEME.AccentColor
            settingsTitle.Font = Enum.Font.GothamBold
            settingsTitle.TextSize = 14
            settingsTitle.TextXAlignment = Enum.TextXAlignment.Left
            settingsTitle.Parent = settingsTitleFrame

            local sliderStates = {}
            for sliderIndex, sliderData in ipairs(gameData.sliders) do
                local slider = Utilities:CreateSlider(
                    sliderData.name,
                    detailsScroll,
                    sliderData.min,
                    sliderData.max,
                    sliderData.default,
                    function(value)
                        sliderStates[sliderData.name] = value
                    end
                )
                slider.container.LayoutOrder = 200 + sliderIndex
            end
        end

        -- Action Buttons Section
        local buttonsSeparator = Instance.new("Frame")
        buttonsSeparator.Size = UDim2.new(1, 0, 0, 15)
        buttonsSeparator.BackgroundTransparency = 1
        buttonsSeparator.Parent = detailsScroll
        buttonsSeparator.LayoutOrder = 299

        local buttonsTitleFrame = Instance.new("Frame")
        buttonsTitleFrame.Size = UDim2.new(1, 0, 0, 35)
        buttonsTitleFrame.BackgroundColor3 = THEME.DarkBG
        buttonsTitleFrame.BorderSizePixel = 0
        buttonsTitleFrame.Parent = detailsScroll
        buttonsTitleFrame.LayoutOrder = 300

        local buttonsTitle = Instance.new("TextLabel")
        buttonsTitle.Text = "🎮 Actions"
        buttonsTitle.Size = UDim2.new(1, 0, 1, 0)
        buttonsTitle.BackgroundTransparency = 1
        buttonsTitle.TextColor3 = THEME.AccentColor
        buttonsTitle.Font = Enum.Font.GothamBold
        buttonsTitle.TextSize = 14
        buttonsTitle.TextXAlignment = Enum.TextXAlignment.Left
        buttonsTitle.Parent = buttonsTitleFrame

        -- Enable All Button
        local enableAllBtn = Utilities:CreateButton("✓ Enable All Features", detailsScroll, function()
            print("✓ Enabled all features for " .. gameData.name)
            for feature, _ in pairs(featureStates) do
                featureStates[feature] = true
            end
        end)
        enableAllBtn.LayoutOrder = 301

        -- Disable All Button
        local disableAllBtn = Utilities:CreateButton("✗ Disable All Features", detailsScroll, function()
            print("✗ Disabled all features for " .. gameData.name)
            for feature, _ in pairs(featureStates) do
                featureStates[feature] = false
            end
        end)
        disableAllBtn.LayoutOrder = 302

        -- Save Config Button
        local saveConfigBtn = Utilities:CreateButton("💾 Save Configuration", detailsScroll, function()
            local config = {
                game = gameData.name,
                timestamp = os.time(),
                features = featureStates,
            }
            print("✓ Configuration saved for " .. gameData.name)
            print(HttpService:JSONEncode(config))
        end)
        saveConfigBtn.LayoutOrder = 303

        -- Load Config Button
        local loadConfigBtn = Utilities:CreateButton("📂 Load Configuration", detailsScroll, function()
            print("Attempting to load configuration for " .. gameData.name)
            -- Config loading logic would go here
        end)
        loadConfigBtn.LayoutOrder = 304

        -- Test Button
        local testBtn = Utilities:CreateButton("🧪 Test Features", detailsScroll, function()
            print("Starting feature test for " .. gameData.name)
            local enabledFeatures = {}
            for feature, state in pairs(featureStates) do
                if state then
                    table.insert(enabledFeatures, feature)
                end
            end
            print("Enabled features: " .. table.concat(enabledFeatures, ", "))
        end)
        testBtn.LayoutOrder = 305

        -- Export Button
        local exportBtn = Utilities:CreateButton("📤 Export Config", detailsScroll, function()
            local config = {
                game = gameData.name,
                version = "2.0",
                features = featureStates,
            }
            local exported = HttpService:JSONEncode(config)
            print("Exported configuration:")
            print(exported)
        end)
        exportBtn.LayoutOrder = 306

        -- Duplicate for button 2
        local testBtn2 = Utilities:CreateButton("▶️ Run Selected Features", detailsScroll, function()
            print("Running selected features for " .. gameData.name)
        end)
        testBtn2.LayoutOrder = 307

        local resetBtn = Utilities:CreateButton("🔄 Reset All Settings", detailsScroll, function()
            print("Reset all settings for " .. gameData.name)
            for feature, _ in pairs(featureStates) do
                featureStates[feature] = false
            end
        end)
        resetBtn.LayoutOrder = 308

        -- Footer
        local footerFrame = Instance.new("Frame")
        footerFrame.Size = UDim2.new(1, 0, 0, 50)
        footerFrame.BackgroundTransparency = 1
        footerFrame.Parent = detailsScroll
        footerFrame.LayoutOrder = 999

        -- Update canvas
        wait()
        detailsScroll.CanvasSize = UDim2.new(0, 0, 0, detailsLayout.AbsoluteContentSize.Y + 30)
    end)

    return button
end

-- Create all game buttons
for i, gameData in ipairs(GamesDatabase) do
    createGameButton(gameData, i)
end

-- Update games scroll canvas
wait()
gamesScroll.CanvasSize = UDim2.new(0, 0, 0, gamesLayout.AbsoluteContentSize.Y + 20)

-- Search functionality
searchBox.Changed:Connect(function(property)
    if property == "Text" then
        local searchText = string.lower(searchBox.Text)

        for _, button in ipairs(gamesScroll:GetChildren()) do
            if button:IsA("TextButton") then
                local gameName = string.lower(button.Name)
                if string.find(gameName, searchText, 1, true) then
                    button.Visible = true
                else
                    button.Visible = false
                end
            end
        end

        wait()
        gamesScroll.CanvasSize = UDim2.new(0, 0, 0, gamesLayout.AbsoluteContentSize.Y + 20)
    end
end)

-- ==========================================
-- STATUS BAR
-- ==========================================

local statusBar = Instance.new("Frame")
statusBar.Size = UDim2.new(1, 0, 0, 25)
statusBar.Position = UDim2.new(0, 0, 1, -25)
statusBar.BackgroundColor3 = THEME.LightBG
statusBar.BorderSizePixel = 0
statusBar.Parent = mainFrame

local statusLabel = Instance.new("TextLabel")
statusLabel.Text = "✓ Ready | Games: " .. #GamesDatabase .. " | Status: Online"
statusLabel.Size = UDim2.new(1, -10, 1, 0)
statusLabel.Position = UDim2.new(0, 5, 0, 0)
statusLabel.BackgroundTransparency = 1
statusLabel.TextColor3 = THEME.SuccessColor
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 11
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.TextYAlignment = Enum.TextYAlignment.Center
statusLabel.Parent = statusBar

-- ==========================================
-- GLOBAL FUNCTIONS FOR SCRIPT
-- ==========================================

_G.TestingHub = {
    version = "2.0",
    enabled = true,
    games = GamesDatabase,

    GetGame = function(gameName)
        for _, gameData in ipairs(GamesDatabase) do
            if gameData.name == gameName then
                return gameData
            end
        end
        return nil
    end,

    GetFeatures = function(gameName)
        local game = _G.TestingHub.GetGame(gameName)
        if game then
            return game.features
        end
        return {}
    end,

    PrintStatus = function()
        print("=== TESTING HUB STATUS ===")
        print("Version: " .. _G.TestingHub.version)
        print("Enabled: " .. tostring(_G.TestingHub.enabled))
        print("Games Available: " .. #_G.TestingHub.games)
        print("========================")
    end,

    Destroy = function()
        screenGui:Destroy()
    end
}

-- Print startup message
print("╔════════════════════════════════════════╗")
print("║     ROBLOX TESTING HUB v2.0 LOADED     ║")
print("║  " .. #GamesDatabase .. " Games Ready for Testing")
print("║  Access via: _G.TestingHub")
print("╚════════════════════════════════════════╝")

-- ==========================================
-- AUTO-UPDATE MONITORING
-- ==========================================

local updateCounter = 0
RunService.Heartbeat:Connect(function()
    updateCounter = updateCounter + 1

    if updateCounter % 60 == 0 then
        -- Update status periodically
        local playerCount = #Players:GetPlayers()
        statusLabel.Text = "✓ Ready | Games: " .. #GamesDatabase .. " | Players: " .. playerCount
    end
end)

-- ==========================================
-- SCRIPT END
-- ==========================================

print("All systems initialized. Testing Hub is ready to use!")
print("Drag by the title bar to move the window.")
print("Type: _G.TestingHub:PrintStatus() to see hub information.")
