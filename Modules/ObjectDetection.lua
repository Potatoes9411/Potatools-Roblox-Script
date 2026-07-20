-- ════════════════════════════════════════════════════════════════════════════════════════
-- ROBLOX TESTING HUB v5.0 - OBJECT DETECTION MODULE
-- ════════════════════════════════════════════════════════════════════════════════════════
-- Comprehensive object finding, tracking, and manipulation system
-- ════════════════════════════════════════════════════════════════════════════════════════

local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local ObjectDetection = {}
ObjectDetection.cache = {}
ObjectDetection.trackedObjects = {}
ObjectDetection.objectFilters = {}

-- ════════════════════════════════════════════════════════════════════════════════════════
-- OBJECT FINDING & DETECTION
-- ════════════════════════════════════════════════════════════════════════════════════════

function ObjectDetection:FindObjectByName(name, searchIn)
    searchIn = searchIn or Workspace
    return searchIn:FindFirstChild(name, true)
end

function ObjectDetection:FindObjectsByName(pattern, searchIn)
    searchIn = searchIn or Workspace
    local results = {}

    local function search(parent)
        for _, child in ipairs(parent:GetChildren()) do
            if string.find(child.Name:lower(), pattern:lower()) then
                table.insert(results, child)
            end
            search(child)
        end
    end

    search(searchIn)
    return results
end

function ObjectDetection:FindObjectsByClass(className, searchIn)
    searchIn = searchIn or Workspace
    local results = {}

    local function search(parent)
        for _, child in ipairs(parent:GetChildren()) do
            if child:IsA(className) then
                table.insert(results, child)
            end
            search(child)
        end
    end

    search(searchIn)
    return results
end

function ObjectDetection:FindObjectsByTag(tag, searchIn)
    searchIn = searchIn or Workspace
    local results = {}

    local function search(parent)
        for _, child in ipairs(parent:GetChildren()) do
            if child:FindFirstChild(tag) then
                table.insert(results, child)
            end
            search(child)
        end
    end

    search(searchIn)
    return results
end

function ObjectDetection:FindNearestObject(position, className, maxDistance)
    maxDistance = maxDistance or 100
    local nearest = nil
    local nearestDistance = maxDistance

    local objects = self:FindObjectsByClass(className or "BasePart")

    for _, object in ipairs(objects) do
        if object:IsA("BasePart") then
            local distance = (object.Position - position).Magnitude
            if distance < nearestDistance then
                nearest = object
                nearestDistance = distance
            end
        end
    end

    return nearest, nearestDistance
end

function ObjectDetection:FindObjectsInRadius(position, radius, className)
    local results = {}
    local objects = self:FindObjectsByClass(className or "BasePart")

    for _, object in ipairs(objects) do
        if object:IsA("BasePart") then
            local distance = (object.Position - position).Magnitude
            if distance <= radius then
                table.insert(results, {
                    object = object,
                    distance = distance,
                    position = object.Position
                })
            end
        end
    end

    table.sort(results, function(a, b)
        return a.distance < b.distance
    end)

    return results
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- OBJECT TRACKING
-- ════════════════════════════════════════════════════════════════════════════════════════

function ObjectDetection:TrackObject(object, id)
    id = id or tostring(object)
    self.trackedObjects[id] = {
        object = object,
        id = id,
        trackedAt = os.time(),
        lastPosition = object.Position or nil,
        lastCFrame = object.CFrame or nil,
    }
    return id
end

function ObjectDetection:UntrackObject(id)
    self.trackedObjects[id] = nil
end

function ObjectDetection:GetTrackedObject(id)
    return self.trackedObjects[id]
end

function ObjectDetection:UpdateTrackedObjects()
    for id, tracker in pairs(self.trackedObjects) do
        if tracker.object and tracker.object.Parent then
            if tracker.object:IsA("BasePart") then
                tracker.lastPosition = tracker.object.Position
                tracker.lastCFrame = tracker.object.CFrame
            end
        else
            self.trackedObjects[id] = nil
        end
    end
end

function ObjectDetection:GetAllTrackedObjects()
    return self.trackedObjects
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- OBJECT PROPERTIES & INSPECTION
-- ════════════════════════════════════════════════════════════════════════════════════════

function ObjectDetection:GetObjectInfo(object)
    if not object then return nil end

    local info = {
        name = object.Name,
        class = object.ClassName,
        parent = object.Parent and object.Parent.Name or "nil",
        children = #object:GetChildren(),
    }

    if object:IsA("BasePart") then
        info.position = object.Position,
        info.size = object.Size,
        info.rotation = object.Rotation,
        info.material = object.Material.Name,
        info.transparency = object.Transparency,
    end

    if object:FindFirstChild("Humanoid") then
        info.humanoid = {
            health = object.Humanoid.Health,
            maxHealth = object.Humanoid.MaxHealth,
            walkSpeed = object.Humanoid.WalkSpeed,
        }
    end

    return info
end

function ObjectDetection:GetObjectHierarchy(object, depth)
    depth = depth or 0
    local maxDepth = 5

    if depth > maxDepth then
        return nil
    end

    local hierarchy = {
        name = object.Name,
        class = object.ClassName,
        children = {}
    }

    for _, child in ipairs(object:GetChildren()) do
        table.insert(hierarchy.children, self:GetObjectHierarchy(child, depth + 1))
    end

    return hierarchy
end

function ObjectDetection:PrintObjectHierarchy(object, depth)
    depth = depth or 0
    local indent = string.rep("  ", depth)

    print(indent .. object.Name .. " (" .. object.ClassName .. ")")

    for _, child in ipairs(object:GetChildren()) do
        self:PrintObjectHierarchy(child, depth + 1)
    end
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- OBJECT FILTERING & VALIDATION
-- ════════════════════════════════════════════════════════════════════════════════════════

function ObjectDetection:AddFilter(filterName, filterFunction)
    self.objectFilters[filterName] = filterFunction
end

function ObjectDetection:RemoveFilter(filterName)
    self.objectFilters[filterName] = nil
end

function ObjectDetection:ApplyFilter(filterName, objects)
    local filter = self.objectFilters[filterName]
    if not filter then return objects end

    local filtered = {}
    for _, object in ipairs(objects) do
        if filter(object) then
            table.insert(filtered, object)
        end
    end

    return filtered
end

function ObjectDetection:FilterBySize(objects, minSize, maxSize)
    local filtered = {}

    for _, object in ipairs(objects) do
        if object:IsA("BasePart") then
            local size = object.Size.Magnitude
            if size >= minSize and size <= maxSize then
                table.insert(filtered, object)
            end
        end
    end

    return filtered
end

function ObjectDetection:FilterByMaterial(objects, material)
    local filtered = {}

    for _, object in ipairs(objects) do
        if object:IsA("BasePart") and object.Material == material then
            table.insert(filtered, object)
        end
    end

    return filtered
end

function ObjectDetection:FilterByTransparency(objects, transparency)
    local filtered = {}

    for _, object in ipairs(objects) do
        if object:IsA("BasePart") and object.Transparency == transparency then
            table.insert(filtered, object)
        end
    end

    return filtered
end

function ObjectDetection:FilterByColor(objects, color, tolerance)
    tolerance = tolerance or 0.1
    local filtered = {}

    for _, object in ipairs(objects) do
        if object:IsA("BasePart") then
            local diff = math.abs(object.Color.R - color.R) +
                        math.abs(object.Color.G - color.G) +
                        math.abs(object.Color.B - color.B)

            if diff < tolerance then
                table.insert(filtered, object)
            end
        end
    end

    return filtered
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- PART DETECTION FOR PLAYERS & CHARACTERS
-- ════════════════════════════════════════════════════════════════════════════════════════

function ObjectDetection:GetPlayerCharacters()
    local characters = {}
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Character then
            table.insert(characters, player.Character)
        end
    end
    return characters
end

function ObjectDetection:GetCharacterParts(character)
    local parts = {}

    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") then
            table.insert(parts, part)
        end
    end

    return parts
end

function ObjectDetection:FindCharacterByName(name)
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Name == name and player.Character then
            return player.Character
        end
    end
    return nil
end

function ObjectDetection:GetCharacterBounds(character)
    local parts = self:GetCharacterParts(character)
    if #parts == 0 then return nil end

    local minX, minY, minZ = math.huge, math.huge, math.huge
    local maxX, maxY, maxZ = -math.huge, -math.huge, -math.huge

    for _, part in ipairs(parts) do
        if part:IsA("BasePart") then
            local pos = part.Position
            minX = math.min(minX, pos.X)
            minY = math.min(minY, pos.Y)
            minZ = math.min(minZ, pos.Z)
            maxX = math.max(maxX, pos.X)
            maxY = math.max(maxY, pos.Y)
            maxZ = math.max(maxZ, pos.Z)
        end
    end

    return {
        minBound = Vector3.new(minX, minY, minZ),
        maxBound = Vector3.new(maxX, maxY, maxZ),
        center = Vector3.new((minX + maxX) / 2, (minY + maxY) / 2, (minZ + maxZ) / 2),
        size = Vector3.new(maxX - minX, maxY - minY, maxZ - minZ),
    }
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- OBJECT CACHING
-- ════════════════════════════════════════════════════════════════════════════════════════

function ObjectDetection:CacheObject(cacheKey, object)
    self.cache[cacheKey] = {
        object = object,
        cachedAt = os.time(),
    }
end

function ObjectDetection:GetCachedObject(cacheKey)
    local cached = self.cache[cacheKey]
    if cached and cached.object and cached.object.Parent then
        return cached.object
    else
        self.cache[cacheKey] = nil
        return nil
    end
end

function ObjectDetection:ClearCache()
    self.cache = {}
end

-- ════════════════════════════════════════════════════════════════════════════════════════
-- UTILITY FUNCTIONS
-- ════════════════════════════════════════════════════════════════════════════════════════

function ObjectDetection:IsValidObject(object)
    if not object then return false end
    return object.Parent ~= nil
end

function ObjectDetection:ObjectExists(object)
    return self:IsValidObject(object)
end

function ObjectDetection:GetObjectDistance(object1, object2)
    if not self:IsValidObject(object1) or not self:IsValidObject(object2) then
        return nil
    end

    if object1:IsA("BasePart") and object2:IsA("BasePart") then
        return (object1.Position - object2.Position).Magnitude
    end

    return nil
end

function ObjectDetection:GetWorldBounds()
    local terrain = Workspace.Terrain
    if terrain then
        local size = terrain.Size
        return {
            size = size,
            center = terrain.Position,
        }
    end
    return nil
end

function ObjectDetection:PrintDetectionStats()
    print("╔════════════════════════════════════════════════════════════════════╗")
    print("║         OBJECT DETECTION SYSTEM - STATISTICS")
    print("╠════════════════════════════════════════════════════════════════════╣")
    print("║ Tracked Objects: " .. #self:GetAllTrackedObjects())
    print("║ Cached Objects: " .. #self.cache)
    print("║ Active Filters: " .. #self.objectFilters)
    print("║ System Status: OPERATIONAL")
    print("╚════════════════════════════════════════════════════════════════════╝")
end

function ObjectDetection:Initialize()
    print("[ObjectDetection] Module initialized successfully")
end

return ObjectDetection
