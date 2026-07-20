-- ════════════════════════════════════════════════════════════════════════════════════════
-- ROBLOX TESTING HUB v5.0 - COMMAND SYSTEM MODULE
-- ════════════════════════════════════════════════════════════════════════════════════════
-- Advanced command parsing, execution, and scripting system
-- ════════════════════════════════════════════════════════════════════════════════════════

local CommandSystem = {
    commands = {},
    aliases = {},
    history = {},
    maxHistory = 100,
    permissions = {},
    executionLog = {},
    macros = {},
    scripts = {},
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- COMMAND REGISTRATION
-- ════════════════════════════════════════════════════════════════════════════════════════

function CommandSystem:Register(name, callback, options)
    options = options or {}
    self.commands[name] = {
        callback = callback,
        description = options.description or "No description",
        usage = options.usage or name,
        permission = options.permission or "USER",
        aliases = options.aliases or {},
        enabled = options.enabled ~= false,
        registered = os.time(),
    }

    for _, alias in ipairs(options.aliases or {}) do
        self.aliases[alias] = name
    end

    return true
end

function CommandSystem:GetCommand(name)
    local cmd = self.commands[name]
    if not cmd and self.aliases[name] then
        return self.commands[self.aliases[name]]
    end
    return cmd
end

function CommandSystem:ListCommands()
    local list = {}
    for name, cmd in pairs(self.commands) do
        if cmd.enabled then
            table.insert(list, {
                name = name,
                description = cmd.description,
                usage = cmd.usage,
            })
        end
    end
    return list
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- COMMAND EXECUTION
-- ════════════════════════════════════════════════════════════════════════════════════════

function CommandSystem:Parse(input)
    local parts = {}
    for part in string.gmatch(input, "[^ ]+") do
        table.insert(parts, part)
    end
    return parts
end

function CommandSystem:Execute(input, executor)
    executor = executor or "CONSOLE"
    local parts = self:Parse(input)
    if #parts == 0 then return false, "Empty command" end

    local cmdName = parts[1]
    local args = {select(2, unpack(parts))}

    local cmd = self:GetCommand(cmdName)
    if not cmd then
        return false, "Command not found: " .. cmdName
    end

    if not cmd.enabled then
        return false, "Command disabled: " .. cmdName
    end

    table.insert(self.history, {
        input = input,
        executor = executor,
        time = os.time(),
        command = cmdName,
    })

    if #self.history > self.maxHistory then
        table.remove(self.history, 1)
    end

    local success, result = pcall(cmd.callback, unpack(args))

    table.insert(self.executionLog, {
        command = cmdName,
        success = success,
        result = result,
        time = os.time(),
        executor = executor,
    })

    return success, result
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- MACRO & SCRIPT SYSTEM
-- ════════════════════════════════════════════════════════════════════════════════════════

function CommandSystem:CreateMacro(name, commands)
    self.macros[name] = {
        commands = commands,
        created = os.time(),
        executions = 0,
    }
    return true
end

function CommandSystem:ExecuteMacro(macroName)
    local macro = self.macros[macroName]
    if not macro then return false, "Macro not found" end

    for _, cmd in ipairs(macro.commands) do
        self:Execute(cmd, "MACRO")
    end

    macro.executions = macro.executions + 1
    return true
end

function CommandSystem:CreateScript(name, scriptCode)
    self.scripts[name] = {
        code = scriptCode,
        created = os.time(),
        executions = 0,
    }
    return true
end

function CommandSystem:ExecuteScript(scriptName, env)
    local script = self.scripts[scriptName]
    if not script then return false, "Script not found" end

    env = env or {}
    setfenv(0, env)

    local success, result = pcall(function()
        return load(script.code, scriptName, "t", env)()
    end)

    script.executions = script.executions + 1
    return success, result
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- PERMISSION SYSTEM
-- ════════════════════════════════════════════════════════════════════════════════════════

function CommandSystem:SetPermission(userId, level)
    self.permissions[userId] = level
    return true
end

function CommandSystem:GetPermission(userId)
    return self.permissions[userId] or "USER"
end

function CommandSystem:HasPermission(userId, requiredLevel)
    local levels = {ADMIN = 3, MOD = 2, USER = 1}
    local userLevel = levels[self:GetPermission(userId)] or 0
    local required = levels[requiredLevel] or 0
    return userLevel >= required
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- HISTORY & LOGGING
-- ════════════════════════════════════════════════════════════════════════════════════════

function CommandSystem:GetHistory(limit)
    limit = limit or 10
    local result = {}
    for i = math.max(1, #self.history - limit + 1), #self.history do
        table.insert(result, self.history[i])
    end
    return result
end

function CommandSystem:GetExecutionLog(limit)
    limit = limit or 10
    local result = {}
    for i = math.max(1, #self.executionLog - limit + 1), #self.executionLog do
        table.insert(result, self.executionLog[i])
    end
    return result
end

function CommandSystem:ClearHistory()
    self.history = {}
    return true
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- DEFAULT COMMANDS
-- ════════════════════════════════════════════════════════════════════════════════════════

function CommandSystem:InitializeDefaults()
    -- Help command
    self:Register("help", function(cmdName)
        if cmdName then
            local cmd = self:GetCommand(cmdName)
            if cmd then
                return string.format("Command: %s\nUsage: %s\nDescription: %s", cmdName, cmd.usage, cmd.description)
            end
            return "Command not found"
        end
        local commands = self:ListCommands()
        local list = {}
        for _, cmd in ipairs(commands) do
            table.insert(list, cmd.name .. " - " .. cmd.description)
        end
        return table.concat(list, "\n")
    end, {
        description = "Get help on commands",
        aliases = {"h", "?"}
    })

    -- History command
    self:Register("history", function(count)
        count = tonumber(count) or 10
        local hist = self:GetHistory(count)
        local list = {}
        for i, entry in ipairs(hist) do
            table.insert(list, i .. ". " .. entry.input)
        end
        return table.concat(list, "\n")
    end, {
        description = "View command history"
    })

    -- Clear command
    self:Register("clear", function()
        self:ClearHistory()
        return "History cleared"
    end, {
        description = "Clear command history"
    })

    return true
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- STATUS & UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════════════

function CommandSystem:GetStats()
    return {
        totalCommands = self:CountCommands(),
        totalMacros = self:CountMacros(),
        totalScripts = self:CountScripts(),
        historySize = #self.history,
        logSize = #self.executionLog,
    }
end

function CommandSystem:CountCommands()
    local count = 0
    for _ in pairs(self.commands) do count = count + 1 end
    return count
end

function CommandSystem:CountMacros()
    local count = 0
    for _ in pairs(self.macros) do count = count + 1 end
    return count
end

function CommandSystem:CountScripts()
    local count = 0
    for _ in pairs(self.scripts) do count = count + 1 end
    return count
end

function CommandSystem:PrintStatus()
    local stats = self:GetStats()
    print("\n" .. string.rep("═", 80))
    print("  COMMAND SYSTEM STATUS")
    print(string.rep("═", 80))
    print("  Commands: " .. stats.totalCommands)
    print("  Macros: " .. stats.totalMacros)
    print("  Scripts: " .. stats.totalScripts)
    print("  History: " .. stats.historySize .. " entries")
    print("  Execution Log: " .. stats.logSize .. " entries")
    print(string.rep("═", 80) .. "\n")
end

-- Initialize defaults
CommandSystem:InitializeDefaults()

return CommandSystem
