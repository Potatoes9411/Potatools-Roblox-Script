-- ════════════════════════════════════════════════════════════════════════════════════════
-- ROBLOX TESTING HUB v4.0 - EXTENDED GAMES DATABASE
-- ════════════════════════════════════════════════════════════════════════════════════════
-- Comprehensive database of 35+ games with extensive features
-- ════════════════════════════════════════════════════════════════════════════════════════

local ExtendedGamesDatabase = {}

-- Load base database
local GamesDatabase = require(script.Parent:FindFirstChild("GamesDatabase") or error("GamesDatabase not found"))

-- Additional games to extend the database
local AdditionalGames = {
    {
        id = 26,
        name = "Anime Fighters Simulator",
        icon = "⚔️",
        description = "Anime-style fighting and leveling simulator",
        category = "Simulator",
        features = {
            "Auto Farm", "Infinite Money", "Speed Hack", "Damage Boost",
            "Level Up Auto", "Stat Booster", "Character Unlocker", "Skill Mastery",
            "Auto Quest", "Teleport", "God Mode", "Item Duplicator",
            "Experience Multiplier", "Chest Opener", "Boss Finder", "Rank Booster",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
            {name = "Experience Boost", min = 1, max = 10, default = 1},
        },
        presets = {"Farmer", "Fighter", "Speedrun", "Casual"}
    },
    {
        id = 27,
        name = "Anime Adventures",
        icon = "🎌",
        description = "Adventure game with anime-inspired content",
        category = "Adventure",
        features = {
            "Auto Farm", "Wave Skip", "Infinite Currency", "Speed Hack",
            "Damage Multiplier", "Health Boost", "Ability Unlocker", "Level Jump",
            "Auto Quest", "Teleport", "God Mode", "Item Finder",
            "Boss Killer", "Stage Completer", "Character Upgrade", "Stat Max",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
            {name = "Currency Multiplier", min = 1, max = 10, default = 1},
        },
        presets = {"Farmer", "Speedrunner", "Adventure", "Challenge"}
    },
    {
        id = 28,
        name = "Blox Fruits",
        icon = "🍎",
        description = "One Piece inspired game with fruits and combat",
        category = "Adventure",
        features = {
            "Auto Farm", "Fruit Finder", "Infinite Money", "Level Up",
            "Stat Booster", "Teleport", "God Mode", "Speed Hack",
            "Damage Boost", "Enemy Finder", "Boss Killer", "Quest Auto",
            "Ability Enhancer", "Skill Mastery", "Weapon Unlocker", "Raid Helper",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
        },
        presets = {"Farmer", "PvP", "Speedrun", "Casual"}
    },
    {
        id = 29,
        name = "Sea Piece",
        icon = "⛵",
        description = "One Piece inspired pirate adventure",
        category = "Adventure",
        features = {
            "Auto Farm", "Ship Teleport", "Infinite Beli", "Level Skip",
            "Devil Fruit Finder", "Speed Hack", "Damage Boost", "God Mode",
            "Quest Completer", "Boss Killer", "Crew Helper", "Stat Maxer",
            "Island Teleporter", "Ability Enhancer", "Weapon Finder", "Raid Auto",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
        },
        presets = {"Farmer", "Pirate", "Speedrun", "Casual"}
    },
    {
        id = 30,
        name = "Fisch",
        icon = "🎣",
        description = "Fishing simulator with progression",
        category = "Simulator",
        features = {
            "Auto Fish", "Instant Catch", "Infinite Bait", "Speed Hack",
            "Money Multiplier", "Level Jump", "Rod Unlocker", "Fish Spawner",
            "Quest Skipper", "Achievement Unlocker", "Stat Booster", "Teleporter",
            "Rare Finder", "Quality Enhancer", "Size Multiplier", "XP Boost",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
            {name = "Fish Size Multiplier", min = 1, max = 5, default = 1},
        },
        presets = {"Casual", "Farmer", "Speedrun", "Collector"}
    },
    {
        id = 31,
        name = "Kaizen",
        icon = "🥋",
        description = "Martial arts training and fighting game",
        category = "Fighting",
        features = {
            "Auto Train", "Stat Maxer", "Speed Hack", "Damage Multiplier",
            "Technique Unlocker", "Level Jump", "Money Generator", "God Mode",
            "Teleport", "Dojo Master", "Combo Enhancer", "Ability Booster",
            "Quest Skipper", "Tournament Solver", "Rank Booster", "Item Finder",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
            {name = "Training Speed", min = 1, max = 5, default = 1},
        },
        presets = {"Farmer", "Fighter", "Speedrun", "Casual"}
    },
    {
        id = 32,
        name = "Sols RNG",
        icon = "🎰",
        description = "Gacha game with randomized summons",
        category = "Simulator",
        features = {
            "Free Summons", "Luck Multiplier", "Currency Generator", "Auto Pull",
            "Rare Trigger", "Pet Leveler", "Stat Booster", "Event Opener",
            "Guarantee Skip", "Reroll Helper", "Fusion Auto", "Tier Viewer",
            "Collection Helper", "Duplicate Remover", "Shine Trigger", "Ascend Auto",
        },
        sliders = {
            {name = "Luck Multiplier", min = 1, max = 10, default = 1},
            {name = "Summon Speed", min = 1, max = 5, default = 1},
            {name = "Experience Boost", min = 1, max = 10, default = 1},
        },
        presets = {"Collector", "Battler", "Speedrun", "F2P"}
    },
    {
        id = 33,
        name = "Pressure",
        icon = "💨",
        description = "Horror submarine escape game",
        category = "Horror",
        features = {
            "Teleport", "Speed Hack", "God Mode", "Invisible Mode",
            "Creature Finder", "Safe Zone Locator", "Air Hacker", "Pressure Manager",
            "Door Opener", "Escape Helper", "Damage Reducer", "Time Freeze",
            "Map Revealer", "Damage Immunity", "Resource Multiplier", "Victory Helper",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Visibility Range", min = 10, max = 500, default = 100},
            {name = "Air Consumption", min = 0.1, max = 5, default = 1},
        },
        presets = {"Speedrunner", "Survivor", "Casual", "Explorer"}
    },
    {
        id = 34,
        name = "Brookhaven",
        icon = "🏘️",
        description = "Open-ended roleplay game",
        category = "Social",
        features = {
            "House Teleporter", "Money Generator", "Speed Hack", "Outfit Changer",
            "Vehicle Spawner", "Teleport Locations", "God Mode", "Invisible Toggle",
            "Job Completer", "Stat Booster", "Item Spawner", "No Fall Damage",
            "Animation Changer", "Size Modifier", "Color Changer", "Property Manager",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
            {name = "Walk Speed", min = 16, max = 50, default = 16},
        },
        presets = {"Rich", "Worker", "Speedrun", "Casual"}
    },
    {
        id = 35,
        name = "Adopt Me",
        icon = "🐶",
        description = "Pet adoption and raising simulator",
        category = "Simulator",
        features = {
            "Pet Generator", "Money Duplicator", "Egg Hatcher", "Level Jump",
            "Food Multiplier", "Task Skipper", "Vehicle Spawner", "Home Expander",
            "Stat Booster", "Rare Pet Trigger", "Neon Transformer", "Mega Enabler",
            "Item Duplicator", "Family Helper", "Trade Manipulator", "Age Multiplier",
        },
        sliders = {
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
            {name = "Pet Speed", min = 1, max = 5, default = 1},
            {name = "Growth Speed", min = 1, max = 5, default = 1},
        },
        presets = {"Collector", "Breeder", "Speedrun", "Casual"}
    },
}

-- Merge databases
function ExtendedGamesDatabase:GetAllGames()
    local allGames = {}

    -- Add base games
    for _, game in ipairs(GamesDatabase:GetAllGames()) do
        table.insert(allGames, game)
    end

    -- Add additional games
    for _, game in ipairs(AdditionalGames) do
        table.insert(allGames, game)
    end

    return allGames
end

function ExtendedGamesDatabase:GetGame(gameName)
    -- Try base database first
    local game = GamesDatabase:GetGame(gameName)
    if game then return game end

    -- Try additional games
    for _, g in ipairs(AdditionalGames) do
        if g.name == gameName then
            return g
        end
    end

    return nil
end

function ExtendedGamesDatabase:GetGamesByCategory(category)
    local result = {}
    for _, game in ipairs(self:GetAllGames()) do
        if game.category == category then
            table.insert(result, game)
        end
    end
    return result
end

function ExtendedGamesDatabase:GetGameCount()
    return #self:GetAllGames()
end

function ExtendedGamesDatabase:GetCategories()
    local categories = {}
    local seen = {}
    for _, game in ipairs(self:GetAllGames()) do
        if not seen[game.category] then
            table.insert(categories, game.category)
            seen[game.category] = true
        end
    end
    return categories
end

function ExtendedGamesDatabase:SearchGames(query)
    local lowerQuery = string.lower(query)
    local results = {}
    for _, game in ipairs(self:GetAllGames()) do
        if string.find(string.lower(game.name), lowerQuery, 1, true) or
           string.find(string.lower(game.description), lowerQuery, 1, true) then
            table.insert(results, game)
        end
    end
    return results
end

function ExtendedGamesDatabase:GetGameFeatures(gameName)
    local game = self:GetGame(gameName)
    if game then
        return game.features
    end
    return {}
end

function ExtendedGamesDatabase:GetGameSliders(gameName)
    local game = self:GetGame(gameName)
    if game then
        return game.sliders
    end
    return {}
end

function ExtendedGamesDatabase:GetGamePresets(gameName)
    local game = self:GetGame(gameName)
    if game then
        return game.presets
    end
    return {}
end

function ExtendedGamesDatabase:GetGamesByName(pattern)
    local results = {}
    for _, game in ipairs(self:GetAllGames()) do
        if string.find(game.name:lower(), pattern:lower()) then
            table.insert(results, game)
        end
    end
    return results
end

function ExtendedGamesDatabase:GetRandomGame()
    local games = self:GetAllGames()
    return games[math.random(1, #games)]
end

function ExtendedGamesDatabase:PrintGameList()
    print("╔════════════════════════════════════════════════════════════════════╗")
    print("║              AVAILABLE GAMES - " .. self:GetGameCount() .. " TOTAL")
    print("╠════════════════════════════════════════════════════════════════════╣")

    local categories = self:GetCategories()
    table.sort(categories)

    for _, category in ipairs(categories) do
        print("║ [" .. category .. "]")
        local games = self:GetGamesByCategory(category)
        for _, game in ipairs(games) do
            local featureCount = #game.features
            print("║   " .. game.icon .. " " .. game.name .. " (" .. featureCount .. " features)")
        end
    end

    print("╚════════════════════════════════════════════════════════════════════╝")
end

function ExtendedGamesDatabase:PrintCategoryStats()
    print("╔════════════════════════════════════════════════════════════════════╗")
    print("║              GAMES BY CATEGORY STATISTICS")
    print("╠════════════════════════════════════════════════════════════════════╣")

    local categories = self:GetCategories()
    table.sort(categories)

    local totalFeatures = 0
    for _, category in ipairs(categories) do
        local games = self:GetGamesByCategory(category)
        local categoryFeatures = 0
        for _, game in ipairs(games) do
            categoryFeatures = categoryFeatures + #game.features
        end
        totalFeatures = totalFeatures + categoryFeatures
        print("║ " .. category .. ": " .. #games .. " games | " .. categoryFeatures .. " features")
    end

    print("╠════════════════════════════════════════════════════════════════════╣")
    print("║ TOTAL: " .. self:GetGameCount() .. " games | " .. totalFeatures .. " features")
    print("╚════════════════════════════════════════════════════════════════════╝")
end

return ExtendedGamesDatabase
