-- ════════════════════════════════════════════════════════════════════════════════════════
-- ROBLOX TESTING HUB v5.0 - UTILITIES MODULE
-- ════════════════════════════════════════════════════════════════════════════════════════
-- Comprehensive helper functions, UI utilities, and animation utilities
-- ════════════════════════════════════════════════════════════════════════════════════════

local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local Utilities = {}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- STRING & TABLE UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function Utilities:Split(str, delimiter)
    delimiter = delimiter or " "
    local result = {}
    local pattern = "([^" .. delimiter .. "]+)"

    for part in str:gmatch(pattern) do
        table.insert(result, part)
    end

    return result
end

function Utilities:Trim(str)
    return str:match("^%s*(.-)%s*$")
end

function Utilities:StartsWith(str, prefix)
    return string.sub(str, 1, string.len(prefix)) == prefix
end

function Utilities:EndsWith(str, suffix)
    return suffix == "" or string.sub(str, -string.len(suffix)) == suffix
end

function Utilities:Replace(str, old, new)
    return str:gsub(old, new)
end

function Utilities:ToUpperCase(str)
    return str:upper()
end

function Utilities:ToLowerCase(str)
    return str:lower()
end

function Utilities:CountChars(str)
    return string.len(str)
end

function Utilities:ReverseString(str)
    return string.reverse(str)
end

function Utilities:Capitalize(str)
    return str:sub(1, 1):upper() .. str:sub(2):lower()
end

function Utilities:CamelToSnake(str)
    return str:gsub("([a-z0-9])([A-Z])", "%1_%2"):lower()
end

function Utilities:SnakeToCamel(str)
    return str:gsub("_([a-z0-9])", function(x)
        return x:upper()
    end)
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- TABLE UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function Utilities:GetTableSize(t)
    local count = 0
    for _ in pairs(t) do
        count = count + 1
    end
    return count
end

function Utilities:CopyTable(t)
    local copy = {}
    for k, v in pairs(t) do
        if type(v) == "table" then
            copy[k] = self:CopyTable(v)
        else
            copy[k] = v
        end
    end
    return copy
end

function Utilities:MergeTables(t1, t2)
    local result = self:CopyTable(t1)
    for k, v in pairs(t2) do
        result[k] = v
    end
    return result
end

function Utilities:TableToString(t, indent)
    indent = indent or 0
    local indentStr = string.rep("  ", indent)
    local result = "{\n"

    for k, v in pairs(t) do
        result = result .. indentStr .. "  [" .. tostring(k) .. "] = "
        if type(v) == "table" then
            result = result .. self:TableToString(v, indent + 1) .. ",\n"
        else
            result = result .. tostring(v) .. ",\n"
        end
    end

    result = result .. indentStr .. "}"
    return result
end

function Utilities:ContainsValue(t, value)
    for _, v in pairs(t) do
        if v == value then
            return true
        end
    end
    return false
end

function Utilities:GetTableKeys(t)
    local keys = {}
    for k, _ in pairs(t) do
        table.insert(keys, k)
    end
    return keys
end

function Utilities:GetTableValues(t)
    local values = {}
    for _, v in pairs(t) do
        table.insert(values, v)
    end
    return values
end

function Utilities:FilterTable(t, filterFunction)
    local result = {}
    for k, v in pairs(t) do
        if filterFunction(v, k) then
            table.insert(result, v)
        end
    end
    return result
end

function Utilities:MapTable(t, mapFunction)
    local result = {}
    for k, v in pairs(t) do
        result[k] = mapFunction(v, k)
    end
    return result
end

function Utilities:SortTable(t, sortFunction)
    local sorted = self:CopyTable(t)
    table.sort(sorted, sortFunction or function(a, b) return a < b end)
    return sorted
end

function Utilities:ReverseTable(t)
    local reversed = {}
    for i = #t, 1, -1 do
        table.insert(reversed, t[i])
    end
    return reversed
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- MATH UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function Utilities:Clamp(value, min, max)
    return math.max(min, math.min(max, value))
end

function Utilities:Lerp(a, b, t)
    return a + (b - a) * t
end

function Utilities:Distance(p1, p2)
    if p1 and p2 then
        return (p1 - p2).Magnitude
    end
    return 0
end

function Utilities:Angle(v1, v2)
    local dot = v1:Dot(v2)
    local mag = v1.Magnitude * v2.Magnitude
    return math.acos(math.clamp(dot / mag, -1, 1))
end

function Utilities:RandomRange(min, max)
    return math.random(min, max)
end

function Utilities:RandomFloat(min, max)
    return min + math.random() * (max - min)
end

function Utilities:RoundNumber(num, places)
    places = places or 0
    local multiplier = 10 ^ places
    return math.floor(num * multiplier + 0.5) / multiplier
end

function Utilities:Abs(num)
    return math.abs(num)
end

function Utilities:Min(a, b)
    return math.min(a, b)
end

function Utilities:Max(a, b)
    return math.max(a, b)
end

function Utilities:Power(base, exponent)
    return math.pow(base, exponent)
end

function Utilities:SquareRoot(num)
    return math.sqrt(num)
end

function Utilities:IsEven(num)
    return num % 2 == 0
end

function Utilities:IsOdd(num)
    return num % 2 == 1
end

function Utilities:PercentageTo(current, total)
    if total == 0 then return 0 end
    return (current / total) * 100
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- UI CREATION UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function Utilities:CreateButton(parent, text, size, position, callback)
    local button = Instance.new("TextButton")
    button.Text = text
    button.Size = size or UDim2.new(0, 100, 0, 50)
    button.Position = position or UDim2.new(0, 0, 0, 0)
    button.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Font = Enum.Font.Gotham
    button.Parent = parent

    if callback then
        button.MouseButton1Click:Connect(callback)
    end

    return button
end

function Utilities:CreateLabel(parent, text, size, position, textSize)
    local label = Instance.new("TextLabel")
    label.Text = text
    label.Size = size or UDim2.new(0, 200, 0, 50)
    label.Position = position or UDim2.new(0, 0, 0, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.Gotham
    label.TextSize = textSize or 14
    label.Parent = parent

    return label
end

function Utilities:CreateTextBox(parent, placeholder, size, position)
    local textBox = Instance.new("TextBox")
    textBox.PlaceholderText = placeholder
    textBox.Size = size or UDim2.new(0, 200, 0, 50)
    textBox.Position = position or UDim2.new(0, 0, 0, 0)
    textBox.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    textBox.Font = Enum.Font.Gotham
    textBox.Parent = parent

    return textBox
end

function Utilities:CreateToggle(parent, label, size, position, callback)
    local toggleContainer = Instance.new("Frame")
    toggleContainer.Size = size or UDim2.new(0, 150, 0, 30)
    toggleContainer.Position = position or UDim2.new(0, 0, 0, 0)
    toggleContainer.BackgroundTransparency = 1
    toggleContainer.Parent = parent

    local labelText = Instance.new("TextLabel")
    labelText.Text = label
    labelText.Size = UDim2.new(0, 100, 1, 0)
    labelText.Position = UDim2.new(0, 0, 0, 0)
    labelText.BackgroundTransparency = 1
    labelText.TextColor3 = Color3.fromRGB(255, 255, 255)
    labelText.Font = Enum.Font.Gotham
    labelText.Parent = toggleContainer

    local toggleButton = Instance.new("TextButton")
    toggleButton.Text = "OFF"
    toggleButton.Size = UDim2.new(0, 40, 1, 0)
    toggleButton.Position = UDim2.new(0, 100, 0, 0)
    toggleButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggleButton.Font = Enum.Font.Gotham
    toggleButton.Parent = toggleContainer

    local isToggled = false
    toggleButton.MouseButton1Click:Connect(function()
        isToggled = not isToggled
        toggleButton.Text = isToggled and "ON" or "OFF"
        toggleButton.BackgroundColor3 = isToggled and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(200, 0, 0)
        if callback then
            callback(isToggled)
        end
    end)

    return toggleContainer, toggleButton, isToggled
end

function Utilities:CreateSlider(parent, min, max, defaultValue, size, position, callback)
    local sliderContainer = Instance.new("Frame")
    sliderContainer.Size = size or UDim2.new(0, 200, 0, 30)
    sliderContainer.Position = position or UDim2.new(0, 0, 0, 0)
    sliderContainer.BackgroundTransparency = 1
    sliderContainer.Parent = parent

    local background = Instance.new("Frame")
    background.Size = UDim2.new(1, 0, 0, 8)
    background.Position = UDim2.new(0, 0, 0.5, -4)
    background.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    background.Parent = sliderContainer

    local thumb = Instance.new("Frame")
    thumb.Size = UDim2.new(0, 16, 0, 16)
    thumb.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
    thumb.Parent = sliderContainer

    local valueLabel = Instance.new("TextLabel")
    valueLabel.Text = tostring(defaultValue)
    valueLabel.Size = UDim2.new(0, 40, 1, 0)
    valueLabel.Position = UDim2.new(1, 5, 0, 0)
    valueLabel.BackgroundTransparency = 1
    valueLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    valueLabel.Font = Enum.Font.Gotham
    valueLabel.TextSize = 12
    valueLabel.Parent = sliderContainer

    local currentValue = defaultValue

    local function updateSlider(position)
        position = self:Clamp(position, 0, sliderContainer.AbsoluteSize.X)
        local percentage = position / sliderContainer.AbsoluteSize.X
        currentValue = math.floor(self:Lerp(min, max, percentage))

        thumb.Position = UDim2.new(0, position - 8, 0.5, -8)
        valueLabel.Text = tostring(currentValue)

        if callback then
            callback(currentValue)
        end
    end

    background.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            local position = UserInputService:GetMouseLocation().X - background.AbsolutePosition.X
            updateSlider(position)
        end
    end)

    return sliderContainer, thumb, currentValue
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ANIMATION UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function Utilities:Tween(object, tweenInfo, properties)
    local tween = TweenService:Create(object, tweenInfo, properties)
    tween:Play()
    return tween
end

function Utilities:FadeTo(object, targetAlpha, duration)
    local tweenInfo = TweenInfo.new(
        duration,
        Enum.EasingStyle.Quad,
        Enum.EasingDirection.Out
    )

    return self:Tween(object, tweenInfo, {
        BackgroundTransparency = targetAlpha
    })
end

function Utilities:MoveTo(object, targetPosition, duration)
    local tweenInfo = TweenInfo.new(
        duration,
        Enum.EasingStyle.Quad,
        Enum.EasingDirection.Out
    )

    return self:Tween(object, tweenInfo, {
        Position = targetPosition
    })
end

function Utilities:ResizeTo(object, targetSize, duration)
    local tweenInfo = TweenInfo.new(
        duration,
        Enum.EasingStyle.Quad,
        Enum.EasingDirection.Out
    )

    return self:Tween(object, tweenInfo, {
        Size = targetSize
    })
end

function Utilities:ColorTo(object, targetColor, duration)
    local tweenInfo = TweenInfo.new(
        duration,
        Enum.EasingStyle.Quad,
        Enum.EasingDirection.Out
    )

    return self:Tween(object, tweenInfo, {
        BackgroundColor3 = targetColor
    })
end

function Utilities:ScaleTo(object, targetScale, duration)
    local tweenInfo = TweenInfo.new(
        duration,
        Enum.EasingStyle.Quad,
        Enum.EasingDirection.Out
    )

    return self:Tween(object, tweenInfo, {
        Size = UDim2.new(object.Size.X.Scale * targetScale, 0, object.Size.Y.Scale * targetScale, 0)
    })
end

function Utilities:RotateTo(object, targetRotation, duration)
    local tweenInfo = TweenInfo.new(
        duration,
        Enum.EasingStyle.Quad,
        Enum.EasingDirection.Out
    )

    if object:IsA("BasePart") then
        return self:Tween(object, tweenInfo, {
            Rotation = targetRotation
        })
    end
end

function Utilities:PulseAnimation(object, duration)
    local tweenInfo1 = TweenInfo.new(
        duration / 2,
        Enum.EasingStyle.Quad,
        Enum.EasingDirection.Out
    )

    local tweenInfo2 = TweenInfo.new(
        duration / 2,
        Enum.EasingStyle.Quad,
        Enum.EasingDirection.Out
    )

    local tween1 = self:Tween(object, tweenInfo1, {
        Size = UDim2.new(object.Size.X.Scale * 1.1, 0, object.Size.Y.Scale * 1.1, 0)
    })

    tween1.Completed:Connect(function()
        self:Tween(object, tweenInfo2, {
            Size = object.Size
        })
    end)
end

function Utilities:FlashAnimation(object, duration, flashCount)
    flashCount = flashCount or 3
    local originalTransparency = object.BackgroundTransparency

    for i = 1, flashCount do
        local tweenInfo = TweenInfo.new(
            duration / (flashCount * 2),
            Enum.EasingStyle.Linear
        )

        self:Tween(object, tweenInfo, {
            BackgroundTransparency = 1
        })

        task.wait(duration / (flashCount * 2))

        self:Tween(object, tweenInfo, {
            BackgroundTransparency = originalTransparency
        })

        task.wait(duration / (flashCount * 2))
    end
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- JSON UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function Utilities:JSONEncode(data)
    local success, result = pcall(function()
        return game:GetService("HttpService"):JSONEncode(data)
    end)

    if success then
        return result
    else
        return nil
    end
end

function Utilities:JSONDecode(jsonString)
    local success, result = pcall(function()
        return game:GetService("HttpService"):JSONDecode(jsonString)
    end)

    if success then
        return result
    else
        return nil
    end
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- TIME UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function Utilities:GetCurrentTime()
    return os.time()
end

function Utilities:GetFormattedTime()
    return os.date("%Y-%m-%d %H:%M:%S")
end

function Utilities:GetTimestamp()
    return os.clock()
end

function Utilities:WaitSeconds(seconds)
    task.wait(seconds)
end

function Utilities:GetElapsedTime(startTime)
    return os.time() - startTime
end

function Utilities:GetFormattedElapsedTime(startTime)
    local elapsed = self:GetElapsedTime(startTime)
    local hours = math.floor(elapsed / 3600)
    local minutes = math.floor((elapsed % 3600) / 60)
    local seconds = elapsed % 60

    return string.format("%02d:%02d:%02d", hours, minutes, seconds)
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- VALIDATION UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function Utilities:IsValid(value)
    return value ~= nil
end

function Utilities:IsString(value)
    return type(value) == "string"
end

function Utilities:IsNumber(value)
    return type(value) == "number"
end

function Utilities:IsBoolean(value)
    return type(value) == "boolean"
end

function Utilities:IsTable(value)
    return type(value) == "table"
end

function Utilities:IsFunction(value)
    return type(value) == "function"
end

function Utilities:IsInteger(value)
    return self:IsNumber(value) and value == math.floor(value)
end

function Utilities:IsPositive(value)
    return self:IsNumber(value) and value > 0
end

function Utilities:IsNegative(value)
    return self:IsNumber(value) and value < 0
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- INITIALIZATION
-- ════════════════════════════════════════════════════════════════════════════════════════

function Utilities:Initialize()
    print("[Utilities] Module initialized successfully")
end

return Utilities

    button.MouseEnter:Connect(function()
        local hoverColor = color or theme.AccentColor
        button.BackgroundColor3 = Color3.new(
            math.min(hoverColor.R + 0.15, 1),
            math.min(hoverColor.G + 0.15, 1),
            math.min(hoverColor.B + 0.15, 1)
        )
    end)
    button.MouseLeave:Connect(function()
        button.BackgroundColor3 = color or theme.AccentColor
    end)

    return button
end

function Utilities:CreateToggle(text, parent, callback, theme)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -10, 0, 40)
    container.BackgroundColor3 = theme.LightBG
    container.BorderSizePixel = 0
    container.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 5)
    corner.Parent = container

    local label = Instance.new("TextLabel")
    label.Text = text
    label.Size = UDim2.new(1, -70, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = theme.TextColor
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container

    local toggleBg = Instance.new("Frame")
    toggleBg.Size = UDim2.new(0, 50, 0, 24)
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
    toggleButton.BackgroundColor3 = theme.TextColor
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
            toggleBg.BackgroundColor3 = theme.SuccessColor
            toggleButton.Position = UDim2.new(0, 50 - 22, 0.5, -10)
        else
            toggleBg.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
            toggleButton.Position = UDim2.new(0, 2, 0.5, -10)
        end
        if callback then callback(isToggled) end
    end

    toggleButton.MouseButton1Click:Connect(updateToggle)

    return {
        container = container,
        toggle = toggleButton,
        background = toggleBg,
        isToggled = function() return isToggled end,
        setValue = function(val) if val ~= isToggled then updateToggle() end end,
    }
end

function Utilities:CreateSlider(text, parent, min, max, default, callback, theme)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -10, 0, 75)
    container.BackgroundColor3 = theme.LightBG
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
    label.TextColor3 = theme.TextColor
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
    sliderFill.BackgroundColor3 = theme.AccentColor
    sliderFill.BorderSizePixel = 0
    sliderFill.Parent = sliderBg

    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(0, 3)
    fillCorner.Parent = sliderFill

    local sliderHandle = Instance.new("Frame")
    sliderHandle.Size = UDim2.new(0, 16, 0, 16)
    sliderHandle.Position = UDim2.new(0, -8, 0.5, -8)
    sliderHandle.BackgroundColor3 = theme.AccentColor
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
    valueLabel.TextColor3 = theme.AccentColor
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
        if callback then callback(value) end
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
        setValue = function(val) updateSlider((val - min) / (max - min)) end,
    }
end

function Utilities:CreateTextBox(placeholder, parent, callback, theme, multiline)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -10, 0, multiline and 80 or 40)
    container.BackgroundColor3 = theme.LightBG
    container.BorderSizePixel = 0
    container.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 5)
    corner.Parent = container

    local textBox = Instance.new("TextBox")
    textBox.Size = UDim2.new(1, -10, 1, -10)
    textBox.Position = UDim2.new(0, 5, 0, 5)
    textBox.BackgroundTransparency = 1
    textBox.TextColor3 = theme.TextColor
    textBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
    textBox.PlaceholderText = placeholder
    textBox.Text = ""
    textBox.Font = Enum.Font.Gotham
    textBox.TextSize = 13
    textBox.BorderSizePixel = 0
    textBox.MultiLine = multiline or false
    textBox.TextWrapped = multiline or false
    textBox.TextXAlignment = Enum.TextXAlignment.Left
    textBox.TextYAlignment = Enum.TextYAlignment.Top
    textBox.Parent = container

    textBox.FocusLost:Connect(function()
        if callback then callback(textBox.Text) end
    end)

    return {
        container = container,
        textBox = textBox,
        getValue = function() return textBox.Text end,
        setValue = function(val) textBox.Text = val end
    }
end

function Utilities:CreateDropdown(options, parent, callback, defaultIndex, theme)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -10, 0, 40)
    container.BackgroundColor3 = theme.LightBG
    container.BorderSizePixel = 0
    container.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 5)
    corner.Parent = container

    local currentValue = options[defaultIndex or 1]
    local isOpen = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 1, 0)
    button.BackgroundTransparency = 1
    button.Text = currentValue
    button.TextColor3 = theme.TextColor
    button.Font = Enum.Font.Gotham
    button.TextSize = 13
    button.Parent = container

    local dropdownMenu = Instance.new("Frame")
    dropdownMenu.Size = UDim2.new(1, 0, 0, 0)
    dropdownMenu.Position = UDim2.new(0, 0, 1, 5)
    dropdownMenu.BackgroundColor3 = theme.LightBG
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

    local function toggleDropdown()
        isOpen = not isOpen
        if isOpen then
            dropdownMenu.Visible = true
            local height = (#options * 40) + 5
            dropdownMenu.Size = UDim2.new(1, 0, 0, height)
        else
            dropdownMenu.Visible = false
            dropdownMenu.Size = UDim2.new(1, 0, 0, 0)
        end
    end

    button.MouseButton1Click:Connect(toggleDropdown)

    for i, option in ipairs(options) do
        local optionButton = Instance.new("TextButton")
        optionButton.Size = UDim2.new(1, 0, 0, 40)
        optionButton.BackgroundColor3 = theme.LightBG
        optionButton.TextColor3 = theme.TextColor
        optionButton.Text = option
        optionButton.Font = Enum.Font.Gotham
        optionButton.TextSize = 12
        optionButton.BorderSizePixel = 0
        optionButton.Parent = dropdownMenu

        optionButton.MouseButton1Click:Connect(function()
            currentValue = option
            button.Text = option
            if callback then callback(option, i) end
            toggleDropdown()
        end)

        optionButton.MouseEnter:Connect(function()
            optionButton.BackgroundColor3 = theme.AccentColor
        end)
        optionButton.MouseLeave:Connect(function()
            optionButton.BackgroundColor3 = theme.LightBG
        end)
    end

    return {
        container = container,
        getValue = function() return currentValue end,
    }
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- STRING UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function Utilities:FormatNumber(number)
    if number >= 1000000 then
        return string.format("%.2fM", number / 1000000)
    elseif number >= 1000 then
        return string.format("%.2fK", number / 1000)
    else
        return tostring(number)
    end
end

function Utilities:TruncateString(str, maxLength)
    if #str > maxLength then
        return str:sub(1, maxLength - 3) .. "..."
    end
    return str
end

function Utilities:SplitString(str, delimiter)
    local result = {}
    local pattern = string.format("([^%s]+)", delimiter)
    str:gsub(pattern, function(c) table.insert(result, c) end)
    return result
end

function Utilities:CapitalizeWords(str)
    return str:gsub("(%w)(%w*)", function(first, rest)
        return first:upper() .. rest:lower()
    end)
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- TABLE UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function Utilities:TableContains(table, value)
    for _, v in ipairs(table) do
        if v == value then
            return true
        end
    end
    return false
end

function Utilities:TableFind(table, value)
    for i, v in ipairs(table) do
        if v == value then
            return i
        end
    end
    return nil
end

function Utilities:TableSize(table)
    local count = 0
    for _ in pairs(table) do
        count = count + 1
    end
    return count
end

function Utilities:TableMerge(t1, t2)
    local result = {}
    for k, v in pairs(t1) do
        result[k] = v
    end
    for k, v in pairs(t2) do
        result[k] = v
    end
    return result
end

function Utilities:TableClone(table)
    local clone = {}
    for k, v in pairs(table) do
        if type(v) == "table" then
            clone[k] = self:TableClone(v)
        else
            clone[k] = v
        end
    end
    return clone
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- JSON UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function Utilities:EncodeJSON(data)
    local success, result = pcall(function()
        return HttpService:JSONEncode(data)
    end)
    return success and result or nil
end

function Utilities:DecodeJSON(jsonString)
    local success, result = pcall(function()
        return HttpService:JSONDecode(jsonString)
    end)
    return success and result or nil
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ANIMATION UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function Utilities:CreateTween(object, tweenInfo, properties)
    local tween = TweenService:Create(object, tweenInfo, properties)
    return tween
end

function Utilities:FadeIn(object, duration)
    duration = duration or 0.3
    local tweenInfo = TweenInfo.new(
        duration,
        Enum.EasingStyle.Quad,
        Enum.EasingDirection.Out
    )
    return self:CreateTween(object, tweenInfo, {BackgroundTransparency = 0})
end

function Utilities:FadeOut(object, duration)
    duration = duration or 0.3
    local tweenInfo = TweenInfo.new(
        duration,
        Enum.EasingStyle.Quad,
        Enum.EasingDirection.In
    )
    return self:CreateTween(object, tweenInfo, {BackgroundTransparency = 1})
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- TIME UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function Utilities:FormatTime(seconds)
    local hours = math.floor(seconds / 3600)
    local minutes = math.floor((seconds % 3600) / 60)
    local secs = seconds % 60
    return string.format("%02d:%02d:%02d", hours, minutes, secs)
end

function Utilities:GetTimestamp()
    return os.date("%Y-%m-%d %H:%M:%S")
end

function Utilities:GetTimeAgo(timestamp)
    local diff = os.time() - timestamp
    if diff < 60 then
        return "just now"
    elseif diff < 3600 then
        return math.floor(diff / 60) .. "m ago"
    elseif diff < 86400 then
        return math.floor(diff / 3600) .. "h ago"
    else
        return math.floor(diff / 86400) .. "d ago"
    end
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- MATH UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function Utilities:Clamp(value, min, max)
    return math.max(min, math.min(max, value))
end

function Utilities:Lerp(a, b, t)
    return a + (b - a) * t
end

function Utilities:Round(number, decimals)
    local multiplier = 10 ^ (decimals or 0)
    return math.floor(number * multiplier + 0.5) / multiplier
end

function Utilities:RandomInt(min, max)
    return math.random(min, max)
end

return Utilities
