-- ════════════════════════════════════════════════════════════════════════════════════════
-- ROBLOX TESTING HUB v4.0 - GAMES DATABASE MODULE
-- ════════════════════════════════════════════════════════════════════════════════════════
-- Comprehensive database of 25+ games with features, sliders, and presets
-- ════════════════════════════════════════════════════════════════════════════════════════

local GamesDatabase = {}

GamesDatabase.games = {
    -- SHOOTERS (1-5)
    {
        id = 1,
        name = "Arsenal",
        icon = "🎯",
        description = "Fast-paced FPS shooter with weapon variety",
        category = "Shooter",
        features = {
            "Aimbot", "ESP", "Speed Boost", "Infinite Ammo", "No Recoil",
            "Kill Aura", "Anti-Aim", "Weapon Selector", "Damage Multiplier",
            "Crosshair Customizer", "Headshot Only", "Silent Aim", "Auto Reload",
            "Bullet Tracer", "Prediction Engine", "Hit Detection",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Damage Boost", min = 1, max = 10, default = 1},
            {name = "FOV", min = 60, max = 120, default = 100},
            {name = "Sensitivity", min = 0.1, max = 5, default = 1},
        },
        presets = {"Aggressive", "Balanced", "Stealth", "Speedrun"}
    },
    {
        id = 2,
        name = "Hypershot",
        icon = "💥",
        description = "Ultra-fast paced shooter gameplay",
        category = "Shooter",
        features = {
            "Aimbot", "Wallhack ESP", "Speed Mod", "Infinite Health",
            "Weapon Unlocker", "Instant Reload", "Anti-Knockback", "Crosshair Mod",
            "Kill Counter", "Enemy Radar", "No Spread", "Bullet Drop Remover",
            "Invisibility Toggle", "Auto Headshot", "Prediction System",
            "Lag Compensation",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Sensitivity", min = 0.1, max = 3, default = 1},
            {name = "Zoom Level", min = 1, max = 10, default = 1},
        },
        presets = {"Pro", "Casual", "Competitive", "Test"}
    },
    {
        id = 3,
        name = "Bloxstrike",
        icon = "🎮",
        description = "Counter-Strike style competitive FPS",
        category = "Shooter",
        features = {
            "Weapon Selector", "Infinite Ammo", "No Spread", "Wallhack",
            "Aimbot", "Money Generator", "Bomb Timer", "Round Manager",
            "Radar Hacker", "Economy Viewer", "Smoke Remover", "Player Tracker",
            "Weapon Skins", "Anti-Ban", "Position Revealer", "Sound Hacker",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Sensitivity", min = 0.1, max = 3, default = 1},
            {name = "Zoom Level", min = 1, max = 10, default = 1},
        },
        presets = {"Competitive", "Casual", "Speedrun", "TeamCoord"}
    },
    {
        id = 4,
        name = "Redliners",
        icon = "🎯",
        description = "Competitive FPS with fast-paced combat",
        category = "Shooter",
        features = {
            "Aimbot Assist", "Crosshair Customizer", "Map Wallhack", "Enemy Locator",
            "Damage Booster", "Ammo Manager", "Anti-Flinch", "Performance Enhancer",
            "Radar Overlay", "Sound Spoofer", "Hitbox Viewer", "Sensitivity Manager",
            "FPS Optimizer", "Player Stats", "Killstreak Tracker", "Match Analyzer",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Sensitivity", min = 0.1, max = 3, default = 1},
            {name = "FOV", min = 60, max = 120, default = 100},
        },
        presets = {"Pro", "Casual", "Competitive", "Stream"}
    },
    {
        id = 5,
        name = "Project Slayers",
        icon = "⚔️",
        description = "Demon Slayer inspired combat game",
        category = "Shooter",
        features = {
            "Auto Farm", "Infinite Stamina", "Speed Boost", "Damage Multiplier",
            "Clan Enhancer", "Level Up Auto", "Stat Booster", "Breathing Hack",
            "Demon Hunt Auto", "Loot Collector", "Boss Finder", "Teleport",
            "God Mode", "Movement Speed", "Attack Speed", "Invincibility",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
            {name = "Stamina Boost", min = 1, max = 5, default = 1},
        },
        presets = {"Farmer", "PvP", "Speedrun", "Casual"}
    },

    -- PVP GAMES (6-10)
    {
        id = 6,
        name = "Rivals",
        icon = "🥊",
        description = "Intense 1v1 fighting game",
        category = "PvP",
        features = {
            "Combo Generator", "One-Hit Kill", "Speed Hack", "Hitbox Expander",
            "Auto Parry", "God Mode", "Teleport to Player", "Stats Viewer",
            "Health Multiplier", "Stun Lock", "Auto Block", "Perfect Guard",
            "Animation Changer", "Sound Remover", "Range Extender", "Super Armor",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
            {name = "Attack Speed", min = 1, max = 5, default = 1},
        },
        presets = {"ComboMaster", "Tank", "Speed", "ParryMaster"}
    },
    {
        id = 7,
        name = "Combat Arena",
        icon = "⚔️",
        description = "Hardcore PvP combat arena",
        category = "PvP",
        features = {
            "Auto Block", "Damage Multiplier", "Speed Boost", "Heal Self",
            "Teleport Enemy", "Stun Lock", "Invincibility", "Stat Multiplier",
            "Weapon Changer", "Animation Exploit", "Knockback Reducer",
            "Health Stealer", "Range Expander", "Combo Detector", "Ultimate Charge",
            "Stat Viewer",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
            {name = "Health Boost", min = 1, max = 5, default = 1},
        },
        presets = {"Tank", "DamageDealer", "SpeedRunner", "Balanced"}
    },
    {
        id = 8,
        name = "Your Bizarre Adventure",
        icon = "👻",
        description = "JoJo's inspired stand-based fighting",
        category = "PvP",
        features = {
            "Stand Unlocker", "Infinite Money", "Speed Hack", "Damage Boost",
            "Auto Farm", "Level Up", "Spec Completer", "Item Duplicator",
            "PvP Destroyer", "Teleport", "God Mode", "Stat Booster",
            "Arrow Finder", "Requiem Auto", "Ability Enhancer", "Combo Master",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
        },
        presets = {"StandMaster", "Farmer", "PvP", "Speedrun"}
    },
    {
        id = 9,
        name = "Slap Battles",
        icon = "👋",
        description = "Competitive slapping game",
        category = "PvP",
        features = {
            "Infinite Slaps", "Damage Booster", "Speed Multiplier", "Glove Unlocker",
            "Money Farmer", "Auto Glove Spin", "God Mode", "Teleport",
            "Knockback Modifier", "Attack Speed", "Range Expander", "Sound Silencer",
            "Combo Counter", "Victory Predictor", "Stats Viewer", "Ability Manager",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Slap Damage", min = 1, max = 10, default = 1},
            {name = "Knockback", min = 1, max = 10, default = 1},
        },
        presets = {"Aggressive", "Balanced", "Defensive", "Speedrun"}
    },
    {
        id = 10,
        name = "A Bizarre Day",
        icon = "🌀",
        description = "JoJo's fighting game in Roblox",
        category = "PvP",
        features = {
            "Stand Changer", "Skill Unlocker", "Money Multiplier", "Auto Farm",
            "Damage Booster", "Speed Hack", "Teleport", "God Mode",
            "Level Up", "Item Duplicator", "Barrage Enhancer", "Heal Self",
            "Stat Modifier", "Ability Multiplier", "Enemy Finder", "PvP Helper",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
        },
        presets = {"Fighter", "Farmer", "Speedrun", "Casual"}
    },

    -- SIMULATORS (11-17)
    {
        id = 11,
        name = "Jailbreak",
        icon = "🚔",
        description = "Cops vs Robbers heist simulator",
        category = "Simulator",
        features = {
            "Auto Rob", "Cop Bypass", "Infinite Money", "Car Spawner",
            "Teleport", "No Arrest", "Keycard Bypass", "Wanted Remover",
            "Speed Hack", "Gravity Controller", "Money Farm Bot", "Escape TP",
            "Safe Finder", "Vehicle Controller", "Helicopter Spawner", "Bank TP",
        },
        sliders = {
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Walk Speed", min = 16, max = 50, default = 16},
        },
        presets = {"MoneyGrinder", "CopEscapist", "Speedrunner", "Balanced"}
    },
    {
        id = 12,
        name = "Steal a Brainrot",
        icon = "🧠",
        description = "Epic heist and robbery game",
        category = "Simulator",
        features = {
            "Auto Stealth", "Guard Bypass", "Infinite Cash", "Teleport Safe",
            "No Detection", "Speed Run", "Blueprint Viewer", "Escape TP",
            "Item Duplicator", "Security Jammer", "Alarm Disabler", "Inventory Mgr",
            "Path Finder", "Time Freezer", "Invisibility", "Hack Tool",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Cash Multiplier", min = 1, max = 10, default = 1},
            {name = "Walk Speed", min = 16, max = 50, default = 16},
        },
        presets = {"SilentThief", "SpeedHeist", "CashGrabber", "Ghost"}
    },
    {
        id = 13,
        name = "Bee Swarm Simulator",
        icon = "🐝",
        description = "Bee farming with honey production",
        category = "Simulator",
        features = {
            "Auto Farm", "Infinite Honey", "Bee Spawner", "Egg Hatcher",
            "Gift Claimer", "Amulet Wearer", "Auto Conversion", "Quest Auto",
            "Hive Organizer", "Pollen Collector", "Jelly Converter", "Ticket Farmer",
            "Event Completer", "Mutation Trigger", "Bee Leveler", "Flower TP",
        },
        sliders = {
            {name = "Honey Multiplier", min = 1, max = 10, default = 1},
            {name = "Farm Speed", min = 1, max = 5, default = 1},
            {name = "Pollen Boost", min = 1, max = 10, default = 1},
        },
        presets = {"SweetFarmer", "SpeedFarmer", "Collector", "EventHunter"}
    },
    {
        id = 14,
        name = "One Tap",
        icon = "🖱️",
        description = "Incremental clicker game",
        category = "Simulator",
        features = {
            "Auto Clicker", "Click Multiplier", "Currency Boost", "Prestige Auto",
            "Upgrade Buyer", "Pet Summon", "Rebirth Helper", "Stats Display",
            "Offline Earnings", "Combo Counter", "DPS Multiplier", "Prestige Calc",
            "Achievement Unlocker", "Speed Up Multiplier", "Event Completer", "Mega",
        },
        sliders = {
            {name = "Click Speed", min = 1, max = 100, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
            {name = "Idle Multiplier", min = 1, max = 10, default = 1},
        },
        presets = {"ActivePlayer", "IdleFarmer", "SpeedClicker", "Balanced"}
    },
    {
        id = 15,
        name = "Grow a Garden",
        icon = "🌻",
        description = "Farming simulation with crops",
        category = "Simulator",
        features = {
            "Auto Plant", "Instant Grow", "Sell Optimizer", "Currency Mult",
            "Seed Unlocker", "Combo Counter", "Growth Speedup", "Auto Harvest",
            "Fertilizer Auto", "Garden Planner", "Weed Remover", "Weather Changer",
            "Crop Mutation", "Income Tracker", "Season Controller", "Plot Expander",
        },
        sliders = {
            {name = "Growth Speed", min = 1, max = 10, default = 1},
            {name = "Income Multiplier", min = 1, max = 10, default = 1},
            {name = "Plant Yield", min = 1, max = 5, default = 1},
        },
        presets = {"Farmer", "Speedrunner", "Collector", "Casual"}
    },
    {
        id = 16,
        name = "Slime RNG",
        icon = "🧩",
        description = "Gacha collecting game",
        category = "Simulator",
        features = {
            "Free Summons", "Luck Multiplier", "Currency Generator", "Auto Summon",
            "Rare Drop Simulator", "Pet Leveler", "Stat Booster", "Event Opener",
            "Pull Simulator", "Guarantee Trigger", "Reroll Helper", "Fusion Auto",
            "Tier List Viewer", "Collection Completer", "Rarity Changer", "Bundle Buy",
        },
        sliders = {
            {name = "Luck Multiplier", min = 1, max = 10, default = 1},
            {name = "Summon Multiplier", min = 1, max = 5, default = 1},
            {name = "Experience Boost", min = 1, max = 10, default = 1},
        },
        presets = {"Collector", "Battler", "SpeedSummoner", "F2P"}
    },
    {
        id = 17,
        name = "Pet Simulator X",
        icon = "🐾",
        description = "Pet collection and battling",
        category = "Simulator",
        features = {
            "Infinite Money", "Pet Unlocker", "Auto Hatch", "Egg Duplicator",
            "Level Up Auto", "Stat Booster", "Damage Multiplier", "Speed Hack",
            "Teleport", "God Mode", "Item Duplicator", "Rank Booster",
            "Power Leveler", "Shiny Trigger", "Secret Finder", "Quest Auto",
        },
        sliders = {
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
            {name = "Level Up Speed", min = 1, max = 5, default = 1},
            {name = "Experience Boost", min = 1, max = 10, default = 1},
        },
        presets = {"Collector", "Battler", "Speedrun", "F2P"}
    },

    -- PARKOUR GAMES (18-20)
    {
        id = 18,
        name = "Tower of Hell",
        icon = "🏢",
        description = "Extreme parkour obstacle course",
        category = "Parkour",
        features = {
            "Noclip", "Speed Boost", "No Fall Damage", "Auto Checkpoint",
            "Jump Boost", "Clip Through Walls", "Time Display", "Teleport Checkpoints",
            "Gravity Toggle", "Platform Maker", "Jump Height Mult", "Anti-Ragdoll",
            "Glitch Finder", "Speed Runner", "Platform Visualizer", "Checkpoint Logger",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Jump Height", min = 1, max = 10, default = 1},
            {name = "Gravity", min = 0, max = 2, default = 1},
        },
        presets = {"Speedrunner", "Casual", "Challenge", "Exploration"}
    },
    {
        id = 19,
        name = "Break Your Bones",
        icon = "🦴",
        description = "Hardcore parkour challenge",
        category = "Parkour",
        features = {
            "Speed Multiplier", "Jump Height Boost", "No Fall Damage", "Wall Run",
            "Checkpoint Teleporter", "Gravity Controller", "Animation Changer",
            "Leaderboard Modifier", "Grapple Modifier", "Slide Speed Boost",
            "Double Jump", "Platform Spawner", "Recovery Helper", "Time Tracker",
            "Combo Counter", "Skill Visualizer",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Jump Height", min = 1, max = 10, default = 1},
            {name = "Gravity", min = 0, max = 2, default = 1},
        },
        presets = {"Speedrunner", "Casual", "Challenge", "Exploration"}
    },
    {
        id = 20,
        name = "Blade Ball",
        icon = "⚽",
        description = "Dodging and physics game",
        category = "Parkour",
        features = {
            "Auto Dodge", "Speed Controller", "Ball Tracker", "Impact Multiplier",
            "Knockback Reducer", "Visual Enhancement", "Game Time Changer", "Size Mod",
            "Ball Predictor", "Freeze Ball", "Bounce Modifier", "Health Regen",
            "Anti-Stun", "Momentum Keeper", "Shield Generator", "Slow Time",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Ball Size", min = 0.5, max = 2, default = 1},
            {name = "Dodge Speed", min = 1, max = 10, default = 1},
        },
        presets = {"Defensive", "Aggressive", "Balanced", "Speedrun"}
    },

    -- ADVENTURE/SURVIVAL (21-25)
    {
        id = 21,
        name = "Natural Disasters Survival",
        icon = "🌪️",
        description = "Survive natural disasters",
        category = "Survival",
        features = {
            "Disaster Timer", "Safe Zone Finder", "Speed Boost", "No Damage",
            "Player Locator", "Platform Teleporter", "Gravity Modifier", "Invincibility",
            "Disaster Predictor", "Platform Spawner", "Oxygen Controller", "Health Mgr",
            "Countdown Warning", "Evacuation Helper", "Shelter Finder", "Leaderboard",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Health Boost", min = 1, max = 5, default = 1},
            {name = "Disaster Speed", min = 0.5, max = 2, default = 1},
        },
        presets = {"SurvivalExpert", "Speedrunner", "Explorer", "Casual"}
    },
    {
        id = 22,
        name = "Flee the Facility",
        icon = "🏃",
        description = "Horror escape game",
        category = "Horror",
        features = {
            "Scientist Finder", "Escape Door Locator", "Speed Hack", "Invisible",
            "Anti-Chase", "Safe Zone Teleporter", "Keycard Finder", "Player Tracker",
            "Scientist Detector", "Door Opener", "Stun Immunity", "Sprint Infinite",
            "Sound Muter", "Victory Predictor", "Object Finder", "Map Revealer",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Sprint Multiplier", min = 1, max = 5, default = 1},
            {name = "Visibility Range", min = 10, max = 500, default = 100},
        },
        presets = {"Speedrunner", "StealthMaster", "Survivor", "Casual"}
    },
    {
        id = 23,
        name = "Da Hood",
        icon = "🏘️",
        description = "Urban roleplay game",
        category = "Social",
        features = {
            "Infinite Money", "God Mode", "Speed Hack", "Teleport Spawner",
            "Weapon Spawner", "Anti-Ragdoll", "Combat ESP", "Outfit Changer",
            "Tag Tagger", "Bullet Time", "Auto Farm", "Hitbox Modifier",
            "Sound Spoofer", "Police Bypass", "Stat Booster", "Respect Mult",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
        },
        presets = {"Gangster", "Cop", "Speedrunner", "Farmer"}
    },
    {
        id = 24,
        name = "Murder Mystery 2",
        icon = "🔪",
        description = "Deductive party game",
        category = "Social",
        features = {
            "Murder/Sheriff Changer", "Knife Bypass", "Gun Finder", "Wallhack",
            "Auto Win", "Player Nametags", "Teleport to Knife", "Game Detector",
            "Death Notifier", "Role Announcer", "Innocent Finder", "Safe Zone",
            "Auto Hide", "Victory Predictor", "Radar System", "Sound Notifier",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Kill Distance", min = 1, max = 50, default = 5},
            {name = "Visibility Range", min = 10, max = 500, default = 100},
        },
        presets = {"Detective", "Murderer", "Innocent", "Speedrun"}
    },
    {
        id = 25,
        name = "Demonfall",
        icon = "😈",
        description = "Demon Slayer combat game",
        category = "Adventure",
        features = {
            "Auto Farm", "Infinite Money", "Speed Boost", "Damage Multiplier",
            "Clan Enhancer", "Level Up Auto", "Stat Booster", "Breathing Hack",
            "Demon Hunt Auto", "Loot Collector", "Boss Finder", "Teleport",
            "God Mode", "Movement Speed", "Attack Speed", "Invincibility",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
        },
        presets = {"Farmer", "PvP", "Speedrun", "Casual"}
    },

    -- EXTENDED GAMES (26-35+)
    {
        id = 26,
        name = "Anime Adventures",
        icon = "🎬",
        description = "Anime-themed tower defense game",
        category = "Adventure",
        features = {
            "Auto Farm", "Infinite Gold", "Unit Leveler", "Wave Skipper",
            "Stat Booster", "Ability Enhancer", "Damage Multiplier", "Speed Hack",
            "Unit Unlocker", "Tower Builder", "Map Selector", "Difficulty Changer",
            "Enemy Spawner", "Health Regen", "God Mode", "Auto Battle",
        },
        sliders = {
            {name = "Gold Multiplier", min = 1, max = 10, default = 1},
            {name = "Unit Level", min = 1, max = 100, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
        },
        presets = {"Farmer", "Speedrun", "HighDifficulty", "Casual"}
    },
    {
        id = 27,
        name = "Blox Fruits",
        icon = "🍎",
        description = "Pirate adventure with Devil Fruits",
        category = "Adventure",
        features = {
            "Infinite Money", "Fruit Unlocker", "Level Up Auto", "Stat Booster",
            "Teleport to NPCs", "Quest Auto", "Boss Finder", "God Mode",
            "Speed Hack", "Bounty Multiplier", "Skill Enhancer", "Island Teleport",
            "Raid Helper", "Enemy Radar", "Item Duplicator", "Ability Manager",
        },
        sliders = {
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
            {name = "Level Up Speed", min = 1, max = 5, default = 1},
            {name = "Bounty Multiplier", min = 1, max = 10, default = 1},
        },
        presets = {"PvP", "PvE", "Speedrun", "Farmer"}
    },
    {
        id = 28,
        name = "Sea Piece",
        icon = "🌊",
        description = "Pirate-themed anime adventure",
        category = "Adventure",
        features = {
            "Auto Farm", "Infinite Money", "Speed Boost", "Damage Multiplier",
            "Ability Unlocker", "Level Up Auto", "Quest Helper", "Boss Finder",
            "Teleport System", "God Mode", "Enemy Radar", "Ship Controller",
            "Item Collector", "Stat Booster", "Skill Enhancer", "Crew Manager",
        },
        sliders = {
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
        },
        presets = {"Farmer", "PvP", "Speedrun", "Explorer"}
    },
    {
        id = 29,
        name = "Fisch",
        icon = "🎣",
        description = "Fishing simulation game",
        category = "Simulator",
        features = {
            "Auto Fish", "Perfect Catch Simulator", "Fish Multiplier", "Money Boost",
            "Location Unlocker", "Enchantment Auto", "Boat Upgrader", "Quest Auto",
            "Catch Tracker", "Rarity Booster", "Size Modifier", "Weight Faker",
            "Trophy Finder", "Time Controller", "Weather Changer", "Luck Boost",
        },
        sliders = {
            {name = "Fish Multiplier", min = 1, max = 10, default = 1},
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
            {name = "Catch Speed", min = 1, max = 10, default = 1},
        },
        presets = {"Farmer", "Collector", "Speedrun", "Casual"}
    },
    {
        id = 30,
        name = "Kaizen",
        icon = "🥋",
        description = "Martial arts combat training game",
        category = "PvP",
        features = {
            "Infinite Money", "Level Up Auto", "Stat Booster", "Combat Enhancer",
            "Technique Unlocker", "Speed Hack", "Damage Multiplier", "God Mode",
            "Teleport", "Enemy Spawner", "Tournament Helper", "Combo Counter",
            "Energy Regenerator", "Achievement Unlocker", "Ranking Booster", "Training Bot",
        },
        sliders = {
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
        },
        presets = {"Fighter", "Farmer", "Tournament", "Casual"}
    },
    {
        id = 31,
        name = "Sols RNG",
        icon = "🎰",
        description = "Gacha and RNG collecting game",
        category = "Simulator",
        features = {
            "Free Summons", "Luck Multiplier", "Currency Generator", "Auto Summon",
            "Rare Trigger", "Stat Booster", "Event Opener", "Pull Helper",
            "Pity System", "Reroll Helper", "Fusion Auto", "Tier Viewer",
            "Collection Helper", "Exchange Booster", "Bundle Buy", "Premium Chest",
        },
        sliders = {
            {name = "Luck Multiplier", min = 1, max = 20, default = 1},
            {name = "Summon Speed", min = 1, max = 10, default = 1},
            {name = "Experience Boost", min = 1, max = 10, default = 1},
        },
        presets = {"Collector", "Speedrun", "PvP", "F2P"}
    },
    {
        id = 32,
        name = "Pressure",
        icon = "💨",
        description = "Horror survival underwater game",
        category = "Horror",
        features = {
            "Speed Hack", "Infinite Oxygen", "No Damage", "Entity Locator",
            "Safe Zone Finder", "Depth Controller", "Pressure Modifier", "Light Range",
            "Invisibility", "God Mode", "Sound Remover", "Map Viewer",
            "Entity Detector", "Escape Helper", "Radar System", "Flashlight Controller",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Oxygen Consumption", min = 0, max = 1, default = 1},
            {name = "Visibility Range", min = 10, max = 500, default = 100},
        },
        presets = {"Speedrunner", "Survivor", "Explorer", "Casual"}
    },
    {
        id = 33,
        name = "Brookhaven RP",
        icon = "🏠",
        description = "Roleplay community game",
        category = "Social",
        features = {
            "Speed Hack", "Infinite Money", "House Teleporter", "Furniture Spawner",
            "Outfit Changer", "Pet Spawner", "Vehicle Spawner", "Admin Panel",
            "Chat Modifier", "Name Changer", "Size Modifier", "Animation Unlocker",
            "Noclip", "Gravity Toggle", "Item Spawner", "Sound Manager",
        },
        sliders = {
            {name = "Speed Multiplier", min = 1, max = 5, default = 1},
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
            {name = "Size Modifier", min = 0.5, max = 3, default = 1},
        },
        presets = {"Roleplay", "Explorer", "Builder", "Casual"}
    },
    {
        id = 34,
        name = "Adopt Me",
        icon = "🍼",
        description = "Pet adoption and roleplay game",
        category = "Social",
        features = {
            "Infinite Money", "Adopt Unlocker", "Pet Leveler", "Item Spawner",
            "House Teleporter", "Egg Hatcher", "Pet Namer", "Stat Booster",
            "Growth Speedup", "Potion Auto", "Aura Unlocker", "Glow Modifier",
            "Age Modifier", "Neon Trigger", "Mega Neon Helper", "Trade Manipulator",
        },
        sliders = {
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
            {name = "Growth Speed", min = 1, max = 10, default = 1},
            {name = "Level Up Speed", min = 1, max = 5, default = 1},
        },
        presets = {"Collector", "Trader", "Builder", "Casual"}
    },
    {
        id = 35,
        name = "Anime Fighters Simulator",
        icon = "👊",
        description = "Fighting game with anime characters",
        category = "PvP",
        features = {
            "Infinite Money", "Auto Farm", "Level Up Auto", "Stat Booster",
            "Character Unlocker", "Damage Multiplier", "Speed Hack", "God Mode",
            "Quest Helper", "Tournament Auto", "Ability Enhancer", "Enemy Spawner",
            "Experience Booster", "Ranking Helper", "Achievement Unlocker", "Reroll Helper",
        },
        sliders = {
            {name = "Money Multiplier", min = 1, max = 10, default = 1},
            {name = "Damage Multiplier", min = 1, max = 10, default = 1},
            {name = "Farm Speed", min = 1, max = 10, default = 1},
        },
        presets = {"Farmer", "PvP", "Speedrun", "Casual"}
    },
}

function GamesDatabase:GetAllGames()
    return self.games
end

function GamesDatabase:GetGame(gameName)
    for _, game in ipairs(self.games) do
        if game.name == gameName then
            return game
        end
    end
    return nil
end

function GamesDatabase:GetGameById(gameId)
    for _, game in ipairs(self.games) do
        if game.id == gameId then
            return game
        end
    end
    return nil
end

function GamesDatabase:GetGamesByCategory(category)
    local result = {}
    for _, game in ipairs(self.games) do
        if game.category == category then
            table.insert(result, game)
        end
    end
    return result
end

function GamesDatabase:GetCategories()
    local categories = {}
    local seen = {}
    for _, game in ipairs(self.games) do
        if not seen[game.category] then
            table.insert(categories, game.category)
            seen[game.category] = true
        end
    end
    return categories
end

function GamesDatabase:GetGameCount()
    return #self.games
end

function GamesDatabase:SearchGames(query)
    local lowerQuery = string.lower(query)
    local results = {}
    for _, game in ipairs(self.games) do
        if string.find(string.lower(game.name), lowerQuery, 1, true) or
           string.find(string.lower(game.description), lowerQuery, 1, true) then
            table.insert(results, game)
        end
    end
    return results
end

function GamesDatabase:GetGameFeatures(gameName)
    local game = self:GetGame(gameName)
    if game then
        return game.features
    end
    return {}
end

function GamesDatabase:GetGameSliders(gameName)
    local game = self:GetGame(gameName)
    if game then
        return game.sliders
    end
    return {}
end

function GamesDatabase:GetGamePresets(gameName)
    local game = self:GetGame(gameName)
    if game then
        return game.presets
    end
    return {}
end

return GamesDatabase
