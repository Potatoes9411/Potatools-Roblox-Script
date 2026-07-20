-- ════════════════════════════════════════════════════════════════════════════════════════
-- ROBLOX TESTING HUB v4.0 - NOTIFICATION SYSTEM
-- ════════════════════════════════════════════════════════════════════════════════════════
-- Real-time notifications and alerts for the testing framework
-- ════════════════════════════════════════════════════════════════════════════════════════

local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local NotificationSystem = {}

-- Notification queue and settings
NotificationSystem.notifications = {}
NotificationSystem.maxNotifications = 5
NotificationSystem.notificationDuration = 5
NotificationSystem.screenGui = nil

-- ════════════════════════════════════════════════════════════════════════════════════════
-- INITIALIZATION
-- ════════════════════════════════════════════════════════════════════════════════════════

function NotificationSystem:Initialize()
    if self.screenGui then
        return
    end

    self.screenGui = Instance.new("ScreenGui")
    self.screenGui.Name = "NotificationSystemGui"
    self.screenGui.ResetOnSpawn = false
    self.screenGui.DisplayOrder = 998
    self.screenGui.Parent = CoreGui
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- NOTIFICATION TYPES
-- ════════════════════════════════════════════════════════════════════════════════════════

function NotificationSystem:Notify(title, message, duration, notificationType)
    duration = duration or self.notificationDuration
    notificationType = notificationType or "INFO"

    self:Initialize()

    -- Remove oldest notification if at max
    if #self.notifications >= self.maxNotifications then
        local oldest = self.notifications[1]
        if oldest.frame then
            oldest.frame:Destroy()
        end
        table.remove(self.notifications, 1)
    end

    local notification = self:CreateNotificationFrame(title, message, notificationType, duration)
    table.insert(self.notifications, notification)

    return notification
end

function NotificationSystem:Success(title, message, duration)
    return self:Notify(title, message, duration, "SUCCESS")
end

function NotificationSystem:Error(title, message, duration)
    return self:Notify(title, message, duration, "ERROR")
end

function NotificationSystem:Warning(title, message, duration)
    return self:Notify(title, message, duration, "WARNING")
end

function NotificationSystem:Info(title, message, duration)
    return self:Notify(title, message, duration, "INFO")
end

function NotificationSystem:Debug(title, message, duration)
    return self:Notify(title, message, duration, "DEBUG")
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- NOTIFICATION FRAME CREATION
-- ════════════════════════════════════════════════════════════════════════════════════════

function NotificationSystem:GetNotificationColor(notificationType)
    local colors = {
        SUCCESS = Color3.fromRGB(0, 200, 0),
        ERROR = Color3.fromRGB(255, 50, 50),
        WARNING = Color3.fromRGB(255, 165, 0),
        INFO = Color3.fromRGB(100, 150, 255),
        DEBUG = Color3.fromRGB(150, 150, 255),
    }
    return colors[notificationType] or colors.INFO
end

function NotificationSystem:GetNotificationIcon(notificationType)
    local icons = {
        SUCCESS = "✓",
        ERROR = "❌",
        WARNING = "⚠️",
        INFO = "ℹ️",
        DEBUG = "🔧",
    }
    return icons[notificationType] or "•"
end

function NotificationSystem:CreateNotificationFrame(title, message, notificationType, duration)
    local yPosition = (#self.notifications) * 110

    local frame = Instance.new("Frame")
    frame.Name = "Notification"
    frame.Size = UDim2.new(0, 350, 0, 100)
    frame.Position = UDim2.new(1, -370, 0, 20 + yPosition)
    frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    frame.BorderSizePixel = 0
    frame.Parent = self.screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = frame

    -- Color accent
    local colorAccent = Instance.new("Frame")
    colorAccent.Size = UDim2.new(0, 5, 1, 0)
    colorAccent.BackgroundColor3 = self:GetNotificationColor(notificationType)
    colorAccent.BorderSizePixel = 0
    colorAccent.Parent = frame

    -- Title
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Text = self:GetNotificationIcon(notificationType) .. " " .. title
    titleLabel.Size = UDim2.new(1, -10, 0, 25)
    titleLabel.Position = UDim2.new(0, 10, 0, 5)
    titleLabel.BackgroundTransparency = 1
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextSize = 14
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = frame

    -- Message
    local messageLabel = Instance.new("TextLabel")
    messageLabel.Text = message
    messageLabel.Size = UDim2.new(1, -10, 1, -35)
    messageLabel.Position = UDim2.new(0, 10, 0, 30)
    messageLabel.BackgroundTransparency = 1
    messageLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    messageLabel.Font = Enum.Font.Gotham
    messageLabel.TextSize = 12
    messageLabel.TextXAlignment = Enum.TextXAlignment.Left
    messageLabel.TextYAlignment = Enum.TextYAlignment.Top
    messageLabel.TextWrapped = true
    messageLabel.Parent = frame

    -- Close button
    local closeButton = Instance.new("TextButton")
    closeButton.Size = UDim2.new(0, 20, 0, 20)
    closeButton.Position = UDim2.new(1, -25, 0, 5)
    closeButton.BackgroundTransparency = 0.5
    closeButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeButton.Text = "✕"
    closeButton.Font = Enum.Font.GothamBold
    closeButton.TextSize = 12
    closeButton.BorderSizePixel = 0
    closeButton.Parent = frame

    local notification = {
        frame = frame,
        title = title,
        message = message,
        type = notificationType,
        createdAt = os.time(),
        duration = duration,
    }

    -- Auto-remove after duration
    local startTime = os.time()
    local connection
    connection = RunService.Heartbeat:Connect(function()
        if os.time() - startTime >= duration then
            connection:Disconnect()
            self:RemoveNotification(notification)
        end
    end)

    -- Close button functionality
    closeButton.MouseButton1Click:Connect(function()
        connection:Disconnect()
        self:RemoveNotification(notification)
    end)

    return notification
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- NOTIFICATION MANAGEMENT
-- ════════════════════════════════════════════════════════════════════════════════════════

function NotificationSystem:RemoveNotification(notification)
    if notification.frame then
        local tweenInfo = TweenInfo.new(
            0.3,
            Enum.EasingStyle.Quad,
            Enum.EasingDirection.In
        )
        local tween = TweenService:Create(notification.frame, tweenInfo, {
            Position = UDim2.new(1, -370, 0, notification.frame.AbsolutePosition.Y)
        })

        tween:Play()
        tween.Completed:Connect(function()
            notification.frame:Destroy()
        end)
    end

    for i, notif in ipairs(self.notifications) do
        if notif == notification then
            table.remove(self.notifications, i)
            break
        end
    end
end

function NotificationSystem:ClearAllNotifications()
    for i = #self.notifications, 1, -1 do
        local notif = self.notifications[i]
        if notif.frame then
            notif.frame:Destroy()
        end
        table.remove(self.notifications, i)
    end
end

function NotificationSystem:GetNotificationCount()
    return #self.notifications
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- TOAST NOTIFICATIONS
-- ════════════════════════════════════════════════════════════════════════════════════════

function NotificationSystem:Toast(message, duration)
    duration = duration or 3

    self:Initialize()

    local frame = Instance.new("Frame")
    frame.Name = "Toast"
    frame.Size = UDim2.new(0, 300, 0, 50)
    frame.Position = UDim2.new(0.5, -150, 1, -70)
    frame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    frame.BorderSizePixel = 0
    frame.Parent = self.screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = frame

    local label = Instance.new("TextLabel")
    label.Text = message
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.Gotham
    label.TextSize = 14
    label.Parent = frame

    local startTime = os.time()
    local connection
    connection = RunService.Heartbeat:Connect(function()
        if os.time() - startTime >= duration then
            connection:Disconnect()
            frame:Destroy()
        end
    end)
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- PROMPT NOTIFICATIONS
-- ════════════════════════════════════════════════════════════════════════════════════════

function NotificationSystem:Confirm(title, message, callback)
    self:Initialize()

    local frame = Instance.new("Frame")
    frame.Name = "ConfirmDialog"
    frame.Size = UDim2.new(0, 400, 0, 150)
    frame.Position = UDim2.new(0.5, -200, 0.5, -75)
    frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    frame.BorderSizePixel = 0
    frame.Parent = self.screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = frame

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Text = title
    titleLabel.Size = UDim2.new(1, 0, 0, 30)
    titleLabel.BackgroundTransparency = 1
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextSize = 14
    titleLabel.Parent = frame

    local messageLabel = Instance.new("TextLabel")
    messageLabel.Text = message
    messageLabel.Size = UDim2.new(1, -10, 0, 60)
    messageLabel.Position = UDim2.new(0, 5, 0, 35)
    messageLabel.BackgroundTransparency = 1
    messageLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    messageLabel.Font = Enum.Font.Gotham
    messageLabel.TextSize = 12
    messageLabel.TextWrapped = true
    messageLabel.Parent = frame

    local yesButton = Instance.new("TextButton")
    yesButton.Text = "Yes"
    yesButton.Size = UDim2.new(0, 80, 0, 30)
    yesButton.Position = UDim2.new(0, 50, 1, -40)
    yesButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    yesButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    yesButton.Font = Enum.Font.GothamBold
    yesButton.BorderSizePixel = 0
    yesButton.Parent = frame

    local noButton = Instance.new("TextButton")
    noButton.Text = "No"
    noButton.Size = UDim2.new(0, 80, 0, 30)
    noButton.Position = UDim2.new(1, -130, 1, -40)
    noButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    noButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    noButton.Font = Enum.Font.GothamBold
    noButton.BorderSizePixel = 0
    noButton.Parent = frame

    yesButton.MouseButton1Click:Connect(function()
        frame:Destroy()
        if callback then callback(true) end
    end)

    noButton.MouseButton1Click:Connect(function()
        frame:Destroy()
        if callback then callback(false) end
    end)
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- PROGRESS NOTIFICATIONS
-- ════════════════════════════════════════════════════════════════════════════════════════

function NotificationSystem:Progress(title, currentValue, maxValue)
    self:Initialize()

    local frame = Instance.new("Frame")
    frame.Name = "ProgressNotification"
    frame.Size = UDim2.new(0, 350, 0, 100)
    frame.Position = UDim2.new(1, -370, 0, 20)
    frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    frame.BorderSizePixel = 0
    frame.Parent = self.screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = frame

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Text = title
    titleLabel.Size = UDim2.new(1, -10, 0, 25)
    titleLabel.Position = UDim2.new(0, 10, 0, 5)
    titleLabel.BackgroundTransparency = 1
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextSize = 14
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = frame

    local progressBar = Instance.new("Frame")
    progressBar.Size = UDim2.new(1, -10, 0, 20)
    progressBar.Position = UDim2.new(0, 5, 0, 35)
    progressBar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    progressBar.BorderSizePixel = 0
    progressBar.Parent = frame

    local progressBarCorner = Instance.new("UICorner")
    progressBarCorner.CornerRadius = UDim.new(0, 5)
    progressBarCorner.Parent = progressBar

    local progressFill = Instance.new("Frame")
    local percentage = (currentValue / maxValue)
    progressFill.Size = UDim2.new(percentage, 0, 1, 0)
    progressFill.BackgroundColor3 = Color3.fromRGB(0, 150, 200)
    progressFill.BorderSizePixel = 0
    progressFill.Parent = progressBar

    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(0, 5)
    fillCorner.Parent = progressFill

    local percentageLabel = Instance.new("TextLabel")
    percentageLabel.Text = math.floor(percentage * 100) .. "%"
    percentageLabel.Size = UDim2.new(1, -10, 0, 20)
    percentageLabel.Position = UDim2.new(0, 5, 0, 35)
    percentageLabel.BackgroundTransparency = 1
    percentageLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    percentageLabel.Font = Enum.Font.GothamBold
    percentageLabel.TextSize = 12
    percentageLabel.Parent = frame

    return frame
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- STATUS BAR NOTIFICATIONS
-- ════════════════════════════════════════════════════════════════════════════════════════

function NotificationSystem:PrintNotificationStats()
    print("╔════════════════════════════════════════════════════════════════════╗")
    print("║              NOTIFICATION SYSTEM STATISTICS")
    print("╠════════════════════════════════════════════════════════════════════╣")
    print("║ Active Notifications: " .. self:GetNotificationCount() .. "/" .. self.maxNotifications)
    print("║ Default Duration: " .. self.notificationDuration .. " seconds")
    print("║ System Status: ACTIVE")
    print("╚════════════════════════════════════════════════════════════════════╝")
end

return NotificationSystem
