-- ════════════════════════════════════════════════════════════════════════════════════════
-- ROBLOX TESTING HUB v4.0 - UI MODULE
-- ════════════════════════════════════════════════════════════════════════════════════════
-- Comprehensive UI creation and management for the testing hub interface
-- ════════════════════════════════════════════════════════════════════════════════════════

local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local UI = {}

-- Store references to UI elements
UI.screenGui = nil
UI.mainFrame = nil
UI.isMinimized = false
UI.dragToggle = false
UI.dragStart = nil
UI.dragStartPos = nil

function UI:Create(Config, Systems, GamesDatabase, Utilities)
    -- Create main ScreenGui
    self.screenGui = Instance.new("ScreenGui")
    self.screenGui.Name = "TestingHubGui"
    self.screenGui.ResetOnSpawn = false
    self.screenGui.DisplayOrder = 999
    self.screenGui.Parent = CoreGui

    -- Create main window frame
    self.mainFrame = Instance.new("Frame")
    self.mainFrame.Name = "MainFrame"
    self.mainFrame.Size = UDim2.new(0, Config.GUI.MainWindow.Width, 0, Config.GUI.MainWindow.Height)
    self.mainFrame.Position = UDim2.new(0.5, -Config.GUI.MainWindow.Width/2, 0.5, -Config.GUI.MainWindow.Height/2)
    self.mainFrame.BackgroundColor3 = Config.Theme.DarkBG
    self.mainFrame.BorderSizePixel = 0
    self.mainFrame.Parent = self.screenGui

    local mainCorner = Instance.new("UICorner")
    mainCorner.CornerRadius = UDim.new(0, Config.GUI.CornerRadius)
    mainCorner.Parent = self.mainFrame

    -- Create title bar
    self:CreateTitleBar(Config, Systems)

    -- Create content frame
    self:CreateContentArea(Config, Systems, GamesDatabase, Utilities)

    -- Create status bar
    self:CreateStatusBar(Config, Systems)

    -- Setup dragging
    self:SetupDragging(Config)

    Systems.LogSystem:Log("UI Created Successfully", "SUCCESS")
end

function UI:CreateTitleBar(Config, Systems)
    local titleBar = Instance.new("Frame")
    titleBar.Name = "TitleBar"
    titleBar.Size = UDim2.new(1, 0, 0, 60)
    titleBar.BackgroundColor3 = Config.Theme.LightBG
    titleBar.BorderSizePixel = 0
    titleBar.Parent = self.mainFrame

    local titleCorner = Instance.new("UICorner")
    titleCorner.CornerRadius = UDim.new(0, Config.GUI.CornerRadius)
    titleCorner.Parent = titleBar

    -- Title text
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Text = "⚙️ TESTING HUB v" .. Config.Hub.Version
    titleLabel.Size = UDim2.new(1, -130, 0, 35)
    titleLabel.BackgroundTransparency = 1
    titleLabel.TextColor3 = Config.Theme.AccentColor
    titleLabel.TextSize = Config.UIDefaults.TitleTextSize
    titleLabel.Font = Config.UIDefaults.BoldFont
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.TextYAlignment = Enum.TextYAlignment.Center
    titleLabel.Parent = titleBar

    -- Subtitle
    local subtitleLabel = Instance.new("TextLabel")
    subtitleLabel.Text = GamesDatabase:GetGameCount() .. " Games | Professional Testing Framework"
    subtitleLabel.Size = UDim2.new(1, -130, 0, 20)
    subtitleLabel.Position = UDim2.new(0, 15, 0, 35)
    subtitleLabel.BackgroundTransparency = 1
    subtitleLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
    subtitleLabel.TextSize = Config.UIDefaults.SubtitleTextSize
    subtitleLabel.Font = Config.UIDefaults.Font
    subtitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    subtitleLabel.Parent = titleBar

    -- Minimize button
    local minimizeButton = Instance.new("TextButton")
    minimizeButton.Name = "MinimizeButton"
    minimizeButton.Size = UDim2.new(0, 40, 0, 40)
    minimizeButton.Position = UDim2.new(1, -95, 0, 10)
    minimizeButton.BackgroundColor3 = Config.Theme.WarningColor
    minimizeButton.TextColor3 = Config.Theme.TextColor
    minimizeButton.Text = "−"
    minimizeButton.Font = Config.UIDefaults.BoldFont
    minimizeButton.TextSize = 20
    minimizeButton.BorderSizePixel = 0
    minimizeButton.Parent = titleBar

    local minCorner = Instance.new("UICorner")
    minCorner.CornerRadius = UDim.new(0, 5)
    minCorner.Parent = minimizeButton

    minimizeButton.MouseButton1Click:Connect(function()
        self.isMinimized = not self.isMinimized
        if self.isMinimized then
            self.mainFrame.Size = UDim2.new(0, Config.GUI.MainWindow.Width, 0, 60)
            minimizeButton.Text = "+"
            Systems.LogSystem:Log("Window minimized", "INFO")
        else
            self.mainFrame.Size = UDim2.new(0, Config.GUI.MainWindow.Width, 0, Config.GUI.MainWindow.Height)
            minimizeButton.Text = "−"
            Systems.LogSystem:Log("Window restored", "INFO")
        end
    end)

    -- Close button
    local closeButton = Instance.new("TextButton")
    closeButton.Name = "CloseButton"
    closeButton.Size = UDim2.new(0, 40, 0, 40)
    closeButton.Position = UDim2.new(1, -45, 0, 10)
    closeButton.BackgroundColor3 = Config.Theme.ErrorColor
    closeButton.TextColor3 = Config.Theme.TextColor
    closeButton.Text = "✕"
    closeButton.Font = Config.UIDefaults.BoldFont
    closeButton.TextSize = 18
    closeButton.BorderSizePixel = 0
    closeButton.Parent = titleBar

    local closeCorner = Instance.new("UICorner")
    closeCorner.CornerRadius = UDim.new(0, 5)
    closeCorner.Parent = closeButton

    closeButton.MouseButton1Click:Connect(function()
        Systems.LogSystem:Log("Hub closed", "WARNING")
        self.screenGui:Destroy()
    end)

    -- Store titlebar for dragging
    self.titleBar = titleBar
end

function UI:CreateContentArea(Config, Systems, GamesDatabase, Utilities)
    local contentFrame = Instance.new("Frame")
    contentFrame.Name = "ContentFrame"
    contentFrame.Size = UDim2.new(1, 0, 1, -65)
    contentFrame.Position = UDim2.new(0, 0, 0, 60)
    contentFrame.BackgroundColor3 = Config.Theme.DarkBG
    contentFrame.BorderSizePixel = 0
    contentFrame.Parent = self.mainFrame

    -- Left panel - Games list
    local leftPanel = Instance.new("Frame")
    leftPanel.Name = "LeftPanel"
    leftPanel.Size = UDim2.new(0, Config.GUI.LeftPanel.Width, 1, 0)
    leftPanel.BackgroundColor3 = Config.Theme.LightBG
    leftPanel.BorderSizePixel = 0
    leftPanel.Parent = contentFrame

    -- Games title
    local gamesTitle = Instance.new("TextLabel")
    gamesTitle.Text = "📋 GAMES (" .. GamesDatabase:GetGameCount() .. ")"
    gamesTitle.Size = UDim2.new(1, 0, 0, 35)
    gamesTitle.BackgroundColor3 = Config.Theme.DarkBG
    gamesTitle.TextColor3 = Config.Theme.AccentColor
    gamesTitle.Font = Config.UIDefaults.BoldFont
    gamesTitle.TextSize = Config.UIDefaults.DefaultTextSize
    gamesTitle.BorderSizePixel = 0
    gamesTitle.Parent = leftPanel

    -- Search box
    local searchBox = Instance.new("TextBox")
    searchBox.Name = "SearchBox"
    searchBox.Size = UDim2.new(1, -10, 0, 35)
    searchBox.Position = UDim2.new(0, 5, 0, 40)
    searchBox.BackgroundColor3 = Config.Theme.LightBG
    searchBox.TextColor3 = Config.Theme.TextColor
    searchBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
    searchBox.PlaceholderText = "🔍 Search games..."
    searchBox.Font = Config.UIDefaults.Font
    searchBox.TextSize = Config.UIDefaults.DefaultTextSize
    searchBox.BorderSizePixel = 0
    searchBox.Parent = leftPanel

    local searchCorner = Instance.new("UICorner")
    searchCorner.CornerRadius = UDim.new(0, 5)
    searchCorner.Parent = searchBox

    -- Games scroll
    local gamesScroll = Instance.new("ScrollingFrame")
    gamesScroll.Name = "GamesScroll"
    gamesScroll.Size = UDim2.new(1, 0, 1, -85)
    gamesScroll.Position = UDim2.new(0, 0, 0, 85)
    gamesScroll.BackgroundTransparency = 1
    gamesScroll.BorderSizePixel = 0
    gamesScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    gamesScroll.Parent = leftPanel

    local gamesLayout = Instance.new("UIListLayout")
    gamesLayout.FillDirection = Enum.FillDirection.Vertical
    gamesLayout.SortOrder = Enum.SortOrder.LayoutOrder
    gamesLayout.Padding = UDim.new(0, 5)
    gamesLayout.Parent = gamesScroll

    -- Right panel - Details
    local rightPanel = Instance.new("Frame")
    rightPanel.Name = "RightPanel"
    rightPanel.Size = UDim2.new(1, -Config.GUI.LeftPanel.Width, 1, 0)
    rightPanel.Position = UDim2.new(0, Config.GUI.LeftPanel.Width, 0, 0)
    rightPanel.BackgroundColor3 = Config.Theme.DarkBG
    rightPanel.BorderSizePixel = 0
    rightPanel.Parent = contentFrame

    -- Tab bar
    local tabBar = Instance.new("Frame")
    tabBar.Name = "TabBar"
    tabBar.Size = UDim2.new(1, 0, 0, Config.GUI.TabHeight)
    tabBar.BackgroundColor3 = Config.Theme.LightBG
    tabBar.BorderSizePixel = 0
    tabBar.Parent = rightPanel

    local tabLayout = Instance.new("UIListLayout")
    tabLayout.FillDirection = Enum.FillDirection.Horizontal
    tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
    tabLayout.Parent = tabBar

    -- Details scroll
    local detailsScroll = Instance.new("ScrollingFrame")
    detailsScroll.Name = "DetailsScroll"
    detailsScroll.Size = UDim2.new(1, 0, 1, -Config.GUI.TabHeight)
    detailsScroll.Position = UDim2.new(0, 0, 0, Config.GUI.TabHeight)
    detailsScroll.BackgroundTransparency = 1
    detailsScroll.BorderSizePixel = 0
    detailsScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    detailsScroll.Parent = rightPanel

    local detailsLayout = Instance.new("UIListLayout")
    detailsLayout.FillDirection = Enum.FillDirection.Vertical
    detailsLayout.SortOrder = Enum.SortOrder.LayoutOrder
    detailsLayout.Padding = UDim.new(0, Config.GUI.Padding)
    detailsLayout.Parent = detailsScroll

    -- Create game buttons
    for _, game in ipairs(GamesDatabase:GetAllGames()) do
        local gameButton = Instance.new("TextButton")
        gameButton.Name = game.name
        gameButton.Size = UDim2.new(1, -10, 0, Config.GUI.ButtonHeight)
        gameButton.Position = UDim2.new(0, 5, 0, 0)
        gameButton.BackgroundColor3 = Config.Theme.LightBG
        gameButton.TextColor3 = Config.Theme.TextColor
        gameButton.Text = game.icon .. " " .. game.name
        gameButton.Font = Config.UIDefaults.BoldFont
        gameButton.TextSize = Config.UIDefaults.DefaultTextSize
        gameButton.BorderSizePixel = 0
        gameButton.Parent = gamesScroll

        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 5)
        corner.Parent = gameButton

        gameButton.MouseEnter:Connect(function()
            gameButton.BackgroundColor3 = Config.Theme.AccentColor
        end)

        gameButton.MouseLeave:Connect(function()
            gameButton.BackgroundColor3 = Config.Theme.LightBG
        end)

        gameButton.MouseButton1Click:Connect(function()
            self:ShowGameDetails(game, Config, Systems, detailsScroll, detailsLayout, tabBar)
        end)
    end

    wait()
    gamesScroll.CanvasSize = UDim2.new(0, 0, 0, gamesLayout.AbsoluteContentSize.Y + 20)

    -- Search functionality
    searchBox.Changed:Connect(function(property)
        if property == "Text" then
            local searchText = string.lower(searchBox.Text)
            for _, button in ipairs(gamesScroll:GetChildren()) do
                if button:IsA("TextButton") then
                    local match = string.find(string.lower(button.Name), searchText, 1, true) or searchText == ""
                    button.Visible = match
                end
            end
        end
    end)
end

function UI:ShowGameDetails(game, Config, Systems, detailsScroll, detailsLayout, tabBar)
    -- Clear previous
    for _, child in ipairs(detailsScroll:GetChildren()) do
        if child ~= detailsLayout then
            child:Destroy()
        end
    end

    for _, child in ipairs(tabBar:GetChildren()) do
        if child ~= tabBar:FindFirstChildOfClass("UIListLayout") then
            child:Destroy()
        end
    end

    -- Create tabs
    local tabs = {
        {name = "Features", icon = "✨"},
        {name = "Settings", icon = "⚙️"},
        {name = "Presets", icon = "🎯"},
        {name = "Config", icon = "💾"},
    }

    for tabIndex, tab in ipairs(tabs) do
        local tabButton = Instance.new("TextButton")
        tabButton.Size = UDim2.new(0.25, 0, 1, 0)
        tabButton.BackgroundColor3 = tabIndex == 1 and Config.Theme.AccentColor or Config.Theme.LightBG
        tabButton.TextColor3 = Config.Theme.TextColor
        tabButton.Text = tab.icon .. " " .. tab.name
        tabButton.Font = Config.UIDefaults.BoldFont
        tabButton.TextSize = 11
        tabButton.BorderSizePixel = 0
        tabButton.Parent = tabBar

        tabButton.MouseButton1Click:Connect(function()
            for _, btn in ipairs(tabBar:GetChildren()) do
                if btn:IsA("TextButton") then
                    btn.BackgroundColor3 = Config.Theme.LightBG
                end
            end
            tabButton.BackgroundColor3 = Config.Theme.AccentColor
            self:ShowTabContent(tab.name, game, Config, Systems, detailsScroll, detailsLayout)
        end)
    end

    -- Show first tab
    self:ShowTabContent("Features", game, Config, Systems, detailsScroll, detailsLayout)
end

function UI:ShowTabContent(tabName, game, Config, Systems, detailsScroll, detailsLayout)
    for _, child in ipairs(detailsScroll:GetChildren()) do
        if child ~= detailsLayout then
            child:Destroy()
        end
    end

    if tabName == "Features" then
        -- Game header
        local headerFrame = Instance.new("Frame")
        headerFrame.Size = UDim2.new(1, 0, 0, 120)
        headerFrame.BackgroundColor3 = Config.Theme.LightBG
        headerFrame.BorderSizePixel = 0
        headerFrame.Parent = detailsScroll

        local headerCorner = Instance.new("UICorner")
        headerCorner.CornerRadius = UDim.new(0, 8)
        headerCorner.Parent = headerFrame

        local gameTitle = Instance.new("TextLabel")
        gameTitle.Text = game.icon .. " " .. game.name
        gameTitle.Size = UDim2.new(1, -10, 0, 40)
        gameTitle.Position = UDim2.new(0, 5, 0, 5)
        gameTitle.BackgroundTransparency = 1
        gameTitle.TextColor3 = Config.Theme.AccentColor
        gameTitle.Font = Config.UIDefaults.BoldFont
        gameTitle.TextSize = Config.UIDefaults.TitleTextSize
        gameTitle.TextXAlignment = Enum.TextXAlignment.Left
        gameTitle.Parent = headerFrame

        local categoryLabel = Instance.new("TextLabel")
        categoryLabel.Text = "📁 " .. game.category .. " | 🎮 " .. #game.features .. " Features"
        categoryLabel.Size = UDim2.new(1, -10, 0, 20)
        categoryLabel.Position = UDim2.new(0, 5, 0, 48)
        categoryLabel.BackgroundTransparency = 1
        categoryLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
        categoryLabel.Font = Config.UIDefaults.Font
        categoryLabel.TextSize = Config.UIDefaults.SmallTextSize
        categoryLabel.TextXAlignment = Enum.TextXAlignment.Left
        categoryLabel.Parent = headerFrame

        local descLabel = Instance.new("TextLabel")
        descLabel.Text = "📝 " .. game.description
        descLabel.Size = UDim2.new(1, -10, 0, 50)
        descLabel.Position = UDim2.new(0, 5, 0, 70)
        descLabel.BackgroundTransparency = 1
        descLabel.TextColor3 = Config.Theme.TextColor
        descLabel.Font = Config.UIDefaults.Font
        descLabel.TextSize = Config.UIDefaults.DefaultTextSize
        descLabel.TextWrapped = true
        descLabel.TextXAlignment = Enum.TextXAlignment.Left
        descLabel.Parent = headerFrame

        headerFrame.LayoutOrder = 1

        -- Features title
        local featuresTitleFrame = Instance.new("Frame")
        featuresTitleFrame.Size = UDim2.new(1, 0, 0, 35)
        featuresTitleFrame.BackgroundColor3 = Config.Theme.DarkBG
        featuresTitleFrame.BorderSizePixel = 0
        featuresTitleFrame.Parent = detailsScroll
        featuresTitleFrame.LayoutOrder = 2

        local featuresTitle = Instance.new("TextLabel")
        featuresTitle.Text = "✨ FEATURES (" .. #game.features .. ")"
        featuresTitle.Size = UDim2.new(1, 0, 1, 0)
        featuresTitle.BackgroundTransparency = 1
        featuresTitle.TextColor3 = Config.Theme.AccentColor
        featuresTitle.Font = Config.UIDefaults.BoldFont
        featuresTitle.TextSize = Config.UIDefaults.DefaultTextSize
        featuresTitle.TextXAlignment = Enum.TextXAlignment.Left
        featuresTitle.Parent = featuresTitleFrame

        -- Feature toggles
        local featureStates = {}
        for featureIndex, feature in ipairs(game.features) do
            local Utilities = require(script.Parent:FindFirstChild("Utilities") or error("Utilities not found"))
            local toggle = Utilities:CreateToggle(feature, detailsScroll, function(state)
                featureStates[feature] = state
            end, Config.Theme)
            toggle.container.LayoutOrder = 100 + featureIndex
        end

        wait()
        detailsScroll.CanvasSize = UDim2.new(0, 0, 0, detailsLayout.AbsoluteContentSize.Y + 30)

    elseif tabName == "Settings" then
        local settingsTitle = Instance.new("TextLabel")
        settingsTitle.Text = "⚙️ GAME SETTINGS"
        settingsTitle.Size = UDim2.new(1, 0, 0, 35)
        settingsTitle.BackgroundColor3 = Config.Theme.DarkBG
        settingsTitle.TextColor3 = Config.Theme.AccentColor
        settingsTitle.Font = Config.UIDefaults.BoldFont
        settingsTitle.TextSize = Config.UIDefaults.DefaultTextSize
        settingsTitle.BorderSizePixel = 0
        settingsTitle.Parent = detailsScroll

        if game.sliders then
            for sliderIndex, sliderData in ipairs(game.sliders) do
                local Utilities = require(script.Parent:FindFirstChild("Utilities") or error("Utilities not found"))
                local slider = Utilities:CreateSlider(
                    sliderData.name,
                    detailsScroll,
                    sliderData.min,
                    sliderData.max,
                    sliderData.default,
                    function(value)
                        Systems.FeatureManager:SetFeatureValue(game.name, sliderData.name, value)
                    end,
                    Config.Theme
                )
                slider.container.LayoutOrder = 100 + sliderIndex
            end
        end

    elseif tabName == "Presets" then
        local presetsTitle = Instance.new("TextLabel")
        presetsTitle.Text = "🎯 PRESETS"
        presetsTitle.Size = UDim2.new(1, 0, 0, 35)
        presetsTitle.BackgroundColor3 = Config.Theme.DarkBG
        presetsTitle.TextColor3 = Config.Theme.AccentColor
        presetsTitle.Font = Config.UIDefaults.BoldFont
        presetsTitle.TextSize = Config.UIDefaults.DefaultTextSize
        presetsTitle.BorderSizePixel = 0
        presetsTitle.Parent = detailsScroll

        if game.presets then
            for presetIndex, preset in ipairs(game.presets) do
                local Utilities = require(script.Parent:FindFirstChild("Utilities") or error("Utilities not found"))
                local presetBtn = Utilities:CreateButton(
                    "📌 " .. preset,
                    detailsScroll,
                    function()
                        Systems.LogSystem:Log("Preset loaded: " .. preset, "SUCCESS")
                    end,
                    1,
                    Config.Theme.HighlightColor,
                    Config.Theme
                )
                presetBtn.LayoutOrder = 100 + presetIndex
            end
        end

    elseif tabName == "Config" then
        local configTitle = Instance.new("TextLabel")
        configTitle.Text = "💾 CONFIGURATION"
        configTitle.Size = UDim2.new(1, 0, 0, 35)
        configTitle.BackgroundColor3 = Config.Theme.DarkBG
        configTitle.TextColor3 = Config.Theme.AccentColor
        configTitle.Font = Config.UIDefaults.BoldFont
        configTitle.TextSize = Config.UIDefaults.DefaultTextSize
        configTitle.BorderSizePixel = 0
        configTitle.Parent = detailsScroll

        local Utilities = require(script.Parent:FindFirstChild("Utilities") or error("Utilities not found"))

        local saveBtn = Utilities:CreateButton(
            "💾 Save Configuration",
            detailsScroll,
            function()
                local config = Systems.ConfigurationSystem:SaveConfig(game.name, {})
                Systems.LogSystem:Log("Configuration saved", "SUCCESS")
            end,
            1,
            nil,
            Config.Theme
        )
        saveBtn.LayoutOrder = 101

        local loadBtn = Utilities:CreateButton(
            "📂 Load Configuration",
            detailsScroll,
            function()
                Systems.ConfigurationSystem:LoadConfig(game.name)
            end,
            1,
            nil,
            Config.Theme
        )
        loadBtn.LayoutOrder = 102
    end
end

function UI:CreateStatusBar(Config, Systems)
    local statusBar = Instance.new("Frame")
    statusBar.Size = UDim2.new(1, 0, 0, 35)
    statusBar.Position = UDim2.new(0, 0, 1, -35)
    statusBar.BackgroundColor3 = Config.Theme.LightBG
    statusBar.BorderSizePixel = 0
    statusBar.Parent = self.mainFrame

    local statusLabel = Instance.new("TextLabel")
    statusLabel.Text = "✓ Ready | Status: Online"
    statusLabel.Size = UDim2.new(1, -10, 1, 0)
    statusLabel.Position = UDim2.new(0, 10, 0, 0)
    statusLabel.BackgroundTransparency = 1
    statusLabel.TextColor3 = Config.Theme.SuccessColor
    statusLabel.Font = Config.UIDefaults.Font
    statusLabel.TextSize = Config.UIDefaults.DefaultTextSize
    statusLabel.TextXAlignment = Enum.TextXAlignment.Left
    statusLabel.TextYAlignment = Enum.TextYAlignment.Center
    statusLabel.Parent = statusBar

    self.statusLabel = statusLabel
end

function UI:SetupDragging(Config)
    self.titleBar.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            self.dragToggle = true
            self.dragStart = input.Position
            self.dragStartPos = self.mainFrame.Position
        end
    end)

    self.titleBar.InputEnded:Connect(function(input, gameProcessed)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            self.dragToggle = false
        end
    end)

    UserInputService.InputChanged:Connect(function(input, gameProcessed)
        if self.dragToggle and input.UserInputType == Enum.UserInputType.Mouse then
            local delta = input.Position - self.dragStart
            self.mainFrame.Position = self.dragStartPos + UDim2.new(0, delta.X, 0, delta.Y)
        end
    end)
end

return UI
