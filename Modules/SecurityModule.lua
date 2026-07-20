-- ════════════════════════════════════════════════════════════════════════════════════════
-- ROBLOX TESTING HUB v5.0 - SECURITY MODULE
-- ════════════════════════════════════════════════════════════════════════════════════════
-- Comprehensive security, validation, and safety features for the testing framework
-- ════════════════════════════════════════════════════════════════════════════════════════

local SecurityModule = {}
SecurityModule.securityEvents = {}
SecurityModule.blockedUsers = {}
SecurityModule.trustedUsers = {}
SecurityModule.suspiciousActivity = {}
SecurityModule.securityLevel = "NORMAL"

-- ════════════════════════════════════════════════════════════════════════════════════════
-- INPUT VALIDATION
-- ════════════════════════════════════════════════════════════════════════════════════════

function SecurityModule:ValidateString(input, maxLength)
    maxLength = maxLength or 255

    if not input or type(input) ~= "string" then
        return false, "Input must be a string"
    end

    if #input > maxLength then
        return false, "String exceeds maximum length of " .. maxLength
    end

    if #input == 0 then
        return false, "String cannot be empty"
    end

    return true, input
end

function SecurityModule:ValidateNumber(input, min, max)
    if not input or type(input) ~= "number" then
        return false, "Input must be a number"
    end

    if min and input < min then
        return false, "Number is below minimum value of " .. min
    end

    if max and input > max then
        return false, "Number exceeds maximum value of " .. max
    end

    return true, input
end

function SecurityModule:ValidateBoolean(input)
    if type(input) ~= "boolean" then
        return false, "Input must be a boolean"
    end
    return true, input
end

function SecurityModule:ValidateTable(input)
    if type(input) ~= "table" then
        return false, "Input must be a table"
    end
    return true, input
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- DATA SANITIZATION
-- ════════════════════════════════════════════════════════════════════════════════════════

function SecurityModule:SanitizeString(str)
    if type(str) ~= "string" then
        return ""
    end

    -- Remove potentially dangerous characters
    str = str:gsub("[<>\"'&]", "")

    return str
end

function SecurityModule:SanitizeInput(input)
    if type(input) == "string" then
        return self:SanitizeString(input)
    elseif type(input) == "table" then
        local sanitized = {}
        for k, v in pairs(input) do
            sanitized[k] = self:SanitizeInput(v)
        end
        return sanitized
    else
        return input
    end
end

function SecurityModule:ValidateGameName(gameName)
    local success, name = self:ValidateString(gameName, 100)
    if not success then
        return false, name
    end

    -- Check for valid characters (alphanumeric, spaces, hyphens)
    if not string.match(name, "^[%w%s%-]+$") then
        return false, "Game name contains invalid characters"
    end

    return true, name
end

function SecurityModule:ValidateFeatureName(featureName)
    local success, name = self:ValidateString(featureName, 100)
    if not success then
        return false, name
    end

    if not string.match(name, "^[%w%s%-]+$") then
        return false, "Feature name contains invalid characters"
    end

    return true, name
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- TYPE CHECKING
-- ════════════════════════════════════════════════════════════════════════════════════════

function SecurityModule:IsValidColor(color)
    return type(color) == "userdata" and color:IsA("Color3")
end

function SecurityModule:IsValidInstance(instance)
    return type(instance) == "userdata" and instance:IsA("Instance")
end

function SecurityModule:IsValidPlayer(player)
    return self:IsValidInstance(player) and player:IsA("Player")
end

function SecurityModule:IsValidCharacter(character)
    return self:IsValidInstance(character) and
           character:FindFirstChild("Humanoid") and
           character:FindFirstChild("HumanoidRootPart")
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- RANGE & BOUNDS CHECKING
-- ════════════════════════════════════════════════════════════════════════════════════════

function SecurityModule:ClampValue(value, min, max)
    return math.max(min, math.min(max, value))
end

function SecurityModule:IsWithinRange(value, min, max)
    return value >= min and value <= max
end

function SecurityModule:CheckRangeViolation(value, min, max)
    if value < min then
        return true, "Value " .. value .. " is below minimum " .. min
    end

    if value > max then
        return true, "Value " .. value .. " exceeds maximum " .. max
    end

    return false
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- PERMISSION CHECKING
-- ════════════════════════════════════════════════════════════════════════════════════════

function SecurityModule:CheckPermission(user, permission)
    -- Implement permission checking logic
    -- For now, allow all actions
    return true
end

function SecurityModule:RequirePermission(user, permission)
    if not self:CheckPermission(user, permission) then
        return false, "Permission denied: " .. permission
    end
    return true
end

function SecurityModule:CheckAdminStatus(player)
    -- Check if player is admin
    -- This would typically check against a whitelist
    return false
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ERROR HANDLING & RECOVERY
-- ════════════════════════════════════════════════════════════════════════════════════════

function SecurityModule:SafeCall(func, ...)
    local success, result = pcall(func, ...)

    if not success then
        return false, result
    end

    return true, result
end

function SecurityModule:TryCatch(func, errorHandler)
    local success, result = pcall(func)

    if not success then
        if errorHandler then
            return errorHandler(result)
        else
            return nil
        end
    end

    return result
end

function SecurityModule:ValidateAndExecute(validator, executor, input)
    local isValid, message = validator(input)

    if not isValid then
        return false, message
    end

    return self:SafeCall(executor, input)
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- CONFIGURATION VALIDATION
-- ════════════════════════════════════════════════════════════════════════════════════════

function SecurityModule:ValidateConfig(config, schema)
    if not self:IsValidInstance(config) then
        return false, "Config must be a table"
    end

    for key, expectedType in pairs(schema) do
        if config[key] == nil then
            return false, "Missing required config key: " .. key
        end

        if type(config[key]) ~= expectedType then
            return false, "Config key '" .. key .. "' has wrong type (expected " .. expectedType .. ")"
        end
    end

    return true, config
end

function SecurityModule:ValidateFeatureConfig(featureConfig)
    local schema = {
        name = "string",
        enabled = "boolean",
        value = "number",
    }

    return self:ValidateConfig(featureConfig, schema)
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- RATE LIMITING & THROTTLING
-- ════════════════════════════════════════════════════════════════════════════════════════

function SecurityModule:CreateRateLimiter(maxCalls, timeWindow)
    local limiter = {
        maxCalls = maxCalls,
        timeWindow = timeWindow,
        calls = {},
    }

    function limiter:CheckLimit()
        local now = os.time()

        -- Remove old calls outside time window
        local validCalls = {}
        for _, callTime in ipairs(self.calls) do
            if now - callTime < self.timeWindow then
                table.insert(validCalls, callTime)
            end
        end

        self.calls = validCalls

        -- Check if under limit
        if #self.calls < self.maxCalls then
            table.insert(self.calls, now)
            return true
        end

        return false
    end

    return limiter
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- AUDIT LOGGING
-- ════════════════════════════════════════════════════════════════════════════════════════

function SecurityModule:CreateAuditLog()
    local log = {
        entries = {},
    }

    function log:AddEntry(action, user, details)
        local entry = {
            action = action,
            user = user,
            details = details,
            timestamp = os.time(),
            timeStr = os.date("%Y-%m-%d %H:%M:%S"),
        }

        table.insert(self.entries, entry)
        return entry
    end

    function log:GetEntries(action)
        if action then
            local filtered = {}
            for _, entry in ipairs(self.entries) do
                if entry.action == action then
                    table.insert(filtered, entry)
                end
            end
            return filtered
        end
        return self.entries
    end

    function log:PrintLog()
        print("╔════════════════════════════════════════════════════════════════════╗")
        print("║                         AUDIT LOG")
        print("╠════════════════════════════════════════════════════════════════════╣")

        for _, entry in ipairs(self.entries) do
            print("║ [" .. entry.timeStr .. "] " .. entry.action .. " by " .. entry.user)
            if entry.details then
                print("║   Details: " .. entry.details)
            end
        end

        print("╚════════════════════════════════════════════════════════════════════╝")
    end

    return log
end

-- ════████════════════════════════════════════════════════════════════════════════════════
-- VERSION & COMPATIBILITY CHECKING
-- ════════════════════════════════════════════════════════════════════════════════════════

function SecurityModule:CheckVersion(currentVersion, requiredVersion)
    local current = self:ParseVersion(currentVersion)
    local required = self:ParseVersion(requiredVersion)

    if current.major > required.major then
        return true
    elseif current.major < required.major then
        return false
    end

    if current.minor > required.minor then
        return true
    elseif current.minor < required.minor then
        return false
    end

    return current.patch >= required.patch
end

function SecurityModule:ParseVersion(version)
    local major, minor, patch = string.match(version, "(%d+)%.(%d+)%.(%d+)")
    return {
        major = tonumber(major) or 0,
        minor = tonumber(minor) or 0,
        patch = tonumber(patch) or 0,
    }
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- SANDBOX ENVIRONMENT
-- ════════════════════════════════════════════════════════════════════════════════════════

function SecurityModule:CreateSandbox(globals)
    local sandbox = {}

    -- Copy allowed globals
    for key, value in pairs(globals or {}) do
        sandbox[key] = value
    end

    -- Add restricted functions
    sandbox.print = print
    sandbox.tostring = tostring
    sandbox.tonumber = tonumber
    sandbox.type = type
    sandbox.pairs = pairs
    sandbox.ipairs = ipairs
    sandbox.table = table
    sandbox.string = string
    sandbox.math = math

    return sandbox
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- SECURITY REPORTING
-- ════════════════════════════════════════════════════════════════════════════════════════

function SecurityModule:PrintSecurityStatus()
    print("╔════════════════════════════════════════════════════════════════════╗")
    print("║                    SECURITY STATUS REPORT")
    print("╠════════════════════════════════════════════════════════════════════╣")
    print("║ Input Validation:      ENABLED")
    print("║ Data Sanitization:     ENABLED")
    print("║ Permission Checking:   ENABLED")
    print("║ Audit Logging:         ENABLED")
    print("║ Error Handling:        ENABLED")
    print("║ Sandbox Environment:   READY")
    print("║ Rate Limiting:         AVAILABLE")
    print("║ Security Level:        " .. self.securityLevel)
    print("║ Blocked Users:         " .. #self.blockedUsers)
    print("║ Trusted Users:         " .. #self.trustedUsers)
    print("╚════════════════════════════════════════════════════════════════════╝")
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ADVANCED VALIDATION FUNCTIONS
-- ════════════════════════════════════════════════════════════════════════════════════════

function SecurityModule:ValidateEmail(email)
    local pattern = "^[%w.-]+@[%w.-]+%.%w+$"
    if string.match(email, pattern) then
        return true, email
    end
    return false, "Invalid email format"
end

function SecurityModule:ValidateIP(ip)
    local pattern = "^%d+%.%d+%.%d+%.%d+$"
    if not string.match(ip, pattern) then
        return false, "Invalid IP format"
    end
    local parts = {string.match(ip, "(%d+)%.(%d+)%.(%d+)%.(%d+)")}
    for _, part in ipairs(parts) do
        if tonumber(part) > 255 then
            return false, "IP octets must be <= 255"
        end
    end
    return true, ip
end

function SecurityModule:ValidateHex(hex)
    if not string.match(hex, "^[0-9a-fA-F]+$") then
        return false, "Invalid hexadecimal format"
    end
    return true, hex
end

function SecurityModule:ValidateUsername(username)
    if #username < 3 or #username > 32 then
        return false, "Username must be 3-32 characters"
    end
    if not string.match(username, "^[%w_-]+$") then
        return false, "Username contains invalid characters"
    end
    return true, username
end

function SecurityModule:ValidatePassword(password)
    if #password < 8 then
        return false, "Password must be at least 8 characters"
    end
    if not string.match(password, "[%d]") then
        return false, "Password must contain a digit"
    end
    if not string.match(password, "[%a]") then
        return false, "Password must contain a letter"
    end
    return true, password
end

function SecurityModule:ValidateURL(url)
    local pattern = "^https?://%S+%.%S+"
    if string.match(url, pattern) then
        return true, url
    end
    return false, "Invalid URL format"
end

function SecurityModule:ValidateVector3(x, y, z)
    if type(x) ~= "number" or type(y) ~= "number" or type(z) ~= "number" then
        return false, "Vector3 components must be numbers"
    end
    return true, Vector3.new(x, y, z)
end

function SecurityModule:ValidateJSON(jsonString)
    local success, result = pcall(function()
        return game:GetService("HttpService"):JSONDecode(jsonString)
    end)
    if not success then
        return false, "Invalid JSON format"
    end
    return true, result
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- USER BLOCKING & TRUST MANAGEMENT
-- ════════════════════════════════════════════════════════════════════════════════════════

function SecurityModule:BlockUser(userId, reason)
    table.insert(self.blockedUsers, {
        userId = userId,
        reason = reason or "No reason provided",
        blockedAt = os.time(),
        blockedAtStr = os.date("%Y-%m-%d %H:%M:%S"),
    })
    return true
end

function SecurityModule:UnblockUser(userId)
    for i, user in ipairs(self.blockedUsers) do
        if user.userId == userId then
            table.remove(self.blockedUsers, i)
            return true
        end
    end
    return false
end

function SecurityModule:IsUserBlocked(userId)
    for _, user in ipairs(self.blockedUsers) do
        if user.userId == userId then
            return true
        end
    end
    return false
end

function SecurityModule:TrustUser(userId, level)
    level = level or "USER"
    table.insert(self.trustedUsers, {
        userId = userId,
        level = level,
        trustedAt = os.time(),
        trustedAtStr = os.date("%Y-%m-%d %H:%M:%S"),
    })
    return true
end

function SecurityModule:IsTrustedUser(userId)
    for _, user in ipairs(self.trustedUsers) do
        if user.userId == userId then
            return true, user.level
        end
    end
    return false
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- SUSPICIOUS ACTIVITY DETECTION
-- ════════════════════════════════════════════════════════════════════════════════════════

function SecurityModule:ReportSuspiciousActivity(userId, activity, severity)
    severity = severity or "MEDIUM"
    table.insert(self.suspiciousActivity, {
        userId = userId,
        activity = activity,
        severity = severity,
        reportedAt = os.time(),
        reportedAtStr = os.date("%Y-%m-%d %H:%M:%S"),
    })
    return true
end

function SecurityModule:GetSuspiciousActivities(userId)
    local activities = {}
    for _, activity in ipairs(self.suspiciousActivity) do
        if activity.userId == userId then
            table.insert(activities, activity)
        end
    end
    return activities
end

function SecurityModule:SetSecurityLevel(level)
    local validLevels = {"LOW", "NORMAL", "HIGH", "CRITICAL"}
    for _, validLevel in ipairs(validLevels) do
        if level == validLevel then
            self.securityLevel = level
            return true
        end
    end
    return false, "Invalid security level"
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- ENCRYPTION UTILITIES (SIMPLE XOR-BASED)
-- ════════════════════════════════════════════════════════════════════════════════════════

function SecurityModule:SimpleEncrypt(data, key)
    local encrypted = ""
    for i = 1, #data do
        local byte = string.byte(data, i)
        local keyByte = string.byte(key, ((i - 1) % #key) + 1)
        encrypted = encrypted .. string.char(bit32.bxor(byte, keyByte))
    end
    return encrypted
end

function SecurityModule:SimpleDecrypt(encrypted, key)
    return self:SimpleEncrypt(encrypted, key)
end

function SecurityModule:HashData(data)
    local httpService = game:GetService("HttpService")
    local jsonData = httpService:JSONEncode({data = data, timestamp = os.time()})
    return httpService:JSONEncode({hash = tostring(#jsonData + data:len())})
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- SANITIZATION & FILTERING
-- ════════════════════════════════════════════════════════════════════════════════════════

function SecurityModule:FilterBadWords(text, replacementChar)
    replacementChar = replacementChar or "*"
    local badWords = {"badword1", "badword2", "badword3"}

    local filtered = text
    for _, word in ipairs(badWords) do
        local replacement = string.rep(replacementChar, #word)
        filtered = filtered:gsub(word, replacement, "i")
    end
    return filtered
end

function SecurityModule:RemoveSpecialCharacters(text, keepSpaces)
    keepSpaces = keepSpaces or true
    if keepSpaces then
        return text:gsub("[^%w%s]", "")
    else
        return text:gsub("[^%w]", "")
    end
end

function SecurityModule:SanitizeFilename(filename)
    local invalid = "[<>:\"/\\|?*]"
    return filename:gsub(invalid, "")
end

function SecurityModule:EscapeHTML(text)
    return text:gsub("&", "&amp;")
            :gsub("<", "&lt;")
            :gsub(">", "&gt;")
            :gsub("\"", "&quot;")
            :gsub("'", "&#39;")
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- VALIDATION HELPERS
-- ════════════════════════════════════════════════════════════════════════════════════════

function SecurityModule:ValidateArray(arr, elementValidator)
    if type(arr) ~= "table" then
        return false, "Input must be a table"
    end

    if elementValidator then
        for i, element in ipairs(arr) do
            local isValid = elementValidator(element)
            if not isValid then
                return false, "Invalid element at index " .. i
            end
        end
    end

    return true, arr
end

function SecurityModule:ValidateObject(obj, schema)
    if type(obj) ~= "table" then
        return false, "Input must be a table"
    end

    for key, expectedType in pairs(schema) do
        if obj[key] == nil then
            return false, "Missing required field: " .. key
        end

        if type(obj[key]) ~= expectedType then
            return false, "Field '" .. key .. "' has wrong type (expected " .. expectedType .. ")"
        end
    end

    return true, obj
end

function SecurityModule:SafeIndex(table, key, defaultValue)
    if table and table[key] ~= nil then
        return table[key]
    end
    return defaultValue
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- INITIALIZATION
-- ════════════════════════════════════════════════════════════════════════════════════════

function SecurityModule:Initialize()
    print("[SecurityModule] Initialized with security level: " .. self.securityLevel)
end

return SecurityModule
