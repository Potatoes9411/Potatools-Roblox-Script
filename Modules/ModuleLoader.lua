-- ════════════════════════════════════════════════════════════════════════════════════════
-- ROBLOX TESTING HUB v5.0 - ADVANCED MODULE LOADER
-- ════════════════════════════════════════════════════════════════════════════════════════
-- HTTP module loading, caching, version management, dependency resolution
-- ════════════════════════════════════════════════════════════════════════════════════════

local ModuleLoader = {
    cache = {},
    moduleInfo = {},
    versions = {},
    dependencies = {},
    sources = {},
    loadOrder = {},
    stats = {
        loaded = 0,
        failed = 0,
        cached = 0,
    },
}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- MODULE SOURCE MANAGEMENT
-- ════════════════════════════════════════════════════════════════════════════════════════

function ModuleLoader:RegisterSource(sourceName, baseURL, metadata)
    self.sources[sourceName] = {
        baseURL = baseURL,
        metadata = metadata or {},
        registered = os.time(),
        active = true,
    }
    return true
end

function ModuleLoader:GetSource(sourceName)
    return self.sources[sourceName]
end

function ModuleLoader:ListSources()
    local list = {}
    for name, source in pairs(self.sources) do
        if source.active then
            table.insert(list, {name = name, url = source.baseURL})
        end
    end
    return list
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- MODULE LOADING & CACHING
-- ════════════════════════════════════════════════════════════════════════════════════════

function ModuleLoader:LoadFromFile(path)
    local success, content = pcall(readfile, path)
    if success then
        return self:CreateModule(path, content)
    end
    return false, "Failed to read file: " .. path
end

function ModuleLoader:LoadFromHTTP(url)
    local success, content = pcall(game.HttpGet, game:GetService("HttpService"), url)
    if success then
        return self:CreateModule(url, content)
    end
    return false, "Failed to fetch from HTTP: " .. url
end

function ModuleLoader:LoadFromSource(moduleName, sourceName)
    local source = self:GetSource(sourceName)
    if not source then
        return false, "Source not found: " .. sourceName
    end

    local url = source.baseURL .. "/" .. moduleName .. ".lua"
    return self:LoadFromHTTP(url)
end

function ModuleLoader:CreateModule(moduleName, moduleCode)
    if self.cache[moduleName] then
        self.stats.cached = self.stats.cached + 1
        return self.cache[moduleName], "Module cached"
    end

    local success, result = pcall(function()
        local env = setmetatable({}, {__index = _G})
        env.script = {Name = moduleName}
        local fn, err = load(moduleCode, moduleName, "t", env)
        if not fn then error(err) end
        return fn()
    end)

    if success then
        self.cache[moduleName] = result
        self.moduleInfo[moduleName] = {
            name = moduleName,
            loaded = os.time(),
            size = #moduleCode,
            source = "LOADED",
        }
        table.insert(self.loadOrder, moduleName)
        self.stats.loaded = self.stats.loaded + 1
        return result, "Module loaded successfully"
    else
        self.stats.failed = self.stats.failed + 1
        return nil, "Module load error: " .. tostring(result)
    end
end

function ModuleLoader:GetModule(moduleName)
    return self.cache[moduleName]
end

function ModuleLoader:UnloadModule(moduleName)
    self.cache[moduleName] = nil
    self.moduleInfo[moduleName] = nil
    return true
end

function ModuleLoader:ReloadModule(moduleName)
    self:UnloadModule(moduleName)
    local info = self.moduleInfo[moduleName]
    if info then
        if info.source == "FILE" then
            return self:LoadFromFile(info.path)
        elseif info.source == "HTTP" then
            return self:LoadFromHTTP(info.url)
        end
    end
    return false, "Cannot reload module - source unknown"
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- DEPENDENCY MANAGEMENT
-- ════════════════════════════════════════════════════════════════════════════════════════

function ModuleLoader:SetDependencies(moduleName, dependencies)
    self.dependencies[moduleName] = dependencies or {}
    return true
end

function ModuleLoader:GetDependencies(moduleName)
    return self.dependencies[moduleName] or {}
end

function ModuleLoader:ResolveDependencies(moduleName)
    local deps = self:GetDependencies(moduleName)
    local resolved = {}

    for _, depName in ipairs(deps) do
        local dep = self:GetModule(depName)
        if dep then
            table.insert(resolved, {name = depName, module = dep})
        else
            return false, "Missing dependency: " .. depName .. " for " .. moduleName
        end
    end

    return true, resolved
end

function ModuleLoader:CheckCircularDependencies()
    local function hasCycle(moduleName, visited, path)
        if visited[moduleName] then
            return true, table.concat(path, " -> ")
        end

        visited[moduleName] = true
        table.insert(path, moduleName)

        for _, depName in ipairs(self:GetDependencies(moduleName)) do
            local cycle, cycleStr = hasCycle(depName, visited, path)
            if cycle then return cycle, cycleStr end
        end

        table.remove(path)
        return false
    end

    for moduleName in pairs(self.dependencies) do
        local cycle, cycleStr = hasCycle(moduleName, {}, {})
        if cycle then
            return false, "Circular dependency detected: " .. cycleStr
        end
    end

    return true
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- VERSION MANAGEMENT
-- ════════════════════════════════════════════════════════════════════════════════════════

function ModuleLoader:SetVersion(moduleName, version)
    self.versions[moduleName] = version
    return true
end

function ModuleLoader:GetVersion(moduleName)
    return self.versions[moduleName] or "1.0.0"
end

function ModuleLoader:CheckCompatibility(moduleName, requiredVersion)
    local current = self:GetVersion(moduleName)
    local currentParts = self:ParseVersion(current)
    local requiredParts = self:ParseVersion(requiredVersion)

    if currentParts.major > requiredParts.major then
        return true
    elseif currentParts.major < requiredParts.major then
        return false
    end

    if currentParts.minor > requiredParts.minor then
        return true
    elseif currentParts.minor < requiredParts.minor then
        return false
    end

    return currentParts.patch >= requiredParts.patch
end

function ModuleLoader:ParseVersion(version)
    local major, minor, patch = string.match(version, "(%d+)%.(%d+)%.(%d+)")
    return {
        major = tonumber(major) or 0,
        minor = tonumber(minor) or 0,
        patch = tonumber(patch) or 0,
    }
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- MODULE INSPECTION & MANAGEMENT
-- ════════════════════════════════════════════════════════════════════════════════════════

function ModuleLoader:GetModuleInfo(moduleName)
    return self.moduleInfo[moduleName]
end

function ModuleLoader:ListLoadedModules()
    local list = {}
    for name in pairs(self.cache) do
        table.insert(list, {
            name = name,
            version = self:GetVersion(name),
            dependencies = self:GetDependencies(name),
        })
    end
    return list
end

function ModuleLoader:GetLoadedCount()
    local count = 0
    for _ in pairs(self.cache) do count = count + 1 end
    return count
end

function ModuleLoader:GetStats()
    return {
        loaded = self.stats.loaded,
        failed = self.stats.failed,
        cached = self.stats.cached,
        totalModules = self:GetLoadedCount(),
        sources = self:CountSources(),
    }
end

function ModuleLoader:CountSources()
    local count = 0
    for _, source in pairs(self.sources) do
        if source.active then count = count + 1 end
    end
    return count
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- MODULE VALIDATION & SAFETY
-- ════════════════════════════════════════════════════════════════════════════════════════

function ModuleLoader:ValidateModule(moduleName)
    local module = self:GetModule(moduleName)
    if not module then return false, "Module not found" end

    if type(module) ~= "table" then return false, "Module is not a table" end

    return true
end

function ModuleLoader:SafeCall(moduleName, functionName, ...)
    local module = self:GetModule(moduleName)
    if not module then return false, "Module not found" end

    local fn = module[functionName]
    if not fn or type(fn) ~= "function" then
        return false, "Function not found: " .. functionName
    end

    local success, result = pcall(fn, ...)
    return success, result
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- STATUS & REPORTING
-- ════════════════════════════════════════════════════════════════════════════════════════

function ModuleLoader:PrintStatus()
    local stats = self:GetStats()
    print("\n" .. string.rep("═", 80))
    print("  MODULE LOADER STATUS")
    print(string.rep("═", 80))
    print("  Loaded: " .. stats.loaded)
    print("  Failed: " .. stats.failed)
    print("  Cached: " .. stats.cached)
    print("  Total Modules: " .. stats.totalModules)
    print("  Sources: " .. stats.sources)
    print(string.rep("═", 80) .. "\n")
end

function ModuleLoader:PrintModules()
    local modules = self:ListLoadedModules()
    print("\n" .. string.rep("═", 80))
    print("  LOADED MODULES")
    print(string.rep("═", 80))
    for i, mod in ipairs(modules) do
        print(string.format("  %d. %s (v%s)", i, mod.name, mod.version))
        if #mod.dependencies > 0 then
            print("     Deps: " .. table.concat(mod.dependencies, ", "))
        end
    end
    print(string.rep("═", 80) .. "\n")
end

function ModuleLoader:PrintSources()
    local sources = self:ListSources()
    print("\n" .. string.rep("═", 80))
    print("  REGISTERED SOURCES")
    print(string.rep("═", 80))
    for _, source in ipairs(sources) do
        print("  " .. source.name .. ": " .. source.url)
    end
    print(string.rep("═", 80) .. "\n")
end

return ModuleLoader
