local Data = {}

Data.TILE_SIZE = 32
Data.MAX_DUNGEON_DEPTH = 6

Data.TILE = {
    VOID = 0,
    WALL = 1,
    FLOOR = 2,
    DOOR_CLOSED = 3,
    DOOR_OPEN = 4,
    STAIRS_DOWN = 5,
    STAIRS_UP = 6,
    GRASS = 7,
    ROAD = 8,
    WATER = 9,
    SHOP_WEAPON = 10,
    SHOP_ARMOR = 11,
    SHOP_GENERAL = 12,
    SHOP_TEMPLE = 13,
    SHOP_SAGE = 14,
    SHOP_BANK = 15,
    TRAP_HIDDEN = 16,
    TRAP_TRIGGERED = 17
}

-- Equipment slots
Data.SLOTS = {
    "weapon", "shield", "armor", "helm", "boots", "gloves", "amulet", "ring1", "ring2" }

-- Unidentified flavor names for potions and scrolls
Data.UNID_POTIONS = {
    "Bubbling Red Potion", "Glowing Blue Potion", "Murky Green Potion",
    "Golden Fizzy Potion", "Smoky Violet Potion", "Silver Shimmering Potion"
}

Data.UNID_SCROLLS = {
    "Scroll labeled 'KLAATU'", "Scroll labeled 'VERATA'", "Scroll labeled 'NIKTO'",
    "Scroll labeled 'AETHER'", "Scroll labeled 'IGNIS'", "Scroll labeled 'LUX'"
}

-- Item Templates
Data.ITEMS = {
    -- Weapons
    dagger = {
        id = "dagger", name = "Iron Dagger", category = "weapon", slot = "weapon",
        atk = 4, weight = 2, bulk = 1, value = 25, color = { 0.75, 0.78, 0.85 }, glyph = "/"
    },
    shortsword = {
        id = "shortsword", name = "Short Sword", category = "weapon", slot = "weapon",
        atk = 7, weight = 4, bulk = 2, value = 65, color = {0.82, 0.85, 0.92}, glyph = "/"
    },
    longsword = {
        id = "longsword", name = "Steel Longsword", category = "weapon", slot = "weapon",
        atk = 11, weight = 7, bulk = 3, value = 160, color = {0.88, 0.92, 1.0}, glyph = "/"
    },
    battleaxe = {
        id = "battleaxe", name = "Norse Battleaxe", category = "weapon", slot = "weapon",
        atk = 15, weight = 11, bulk = 4, value = 300, color = {0.85, 0.75, 0.60}, glyph = "P"
    },
    runeblade = {
        id = "runeblade", name = "Valkyrie Runeblade", category = "weapon", slot = "weapon",
        atk = 22, intBonus = 3, weight = 6, bulk = 3, value = 750, color = {0.45, 0.85, 1.0}, glyph = "/"
    },

    -- Shields
    buckler = {
        id = "buckler", name = "Wooden Buckler", category = "shield", slot = "shield",
        def = 2, weight = 3, bulk = 2, value = 35, color = {0.65, 0.45, 0.25}, glyph = ")"
    },
    kite_shield = {
        id = "kite_shield", name = "Steel Kite Shield", category = "shield", slot = "shield",
        def = 5, weight = 8, bulk = 4, value = 140, color = {0.75, 0.80, 0.88}, glyph = ")"
    },

    -- Armor
    leather_armor = {
        id = "leather_armor", name = "Leather Jerkin", category = "armor", slot = "armor",
        def = 3, weight = 6, bulk = 3, value = 50, color = {0.60, 0.40, 0.22}, glyph = "["
    },
    chainmail = {
        id = "chainmail", name = "Chainmail Hauberk", category = "armor", slot = "armor",
        def = 7, weight = 16, bulk = 6, value = 210, color = {0.72, 0.76, 0.82}, glyph = "["
    },
    plate_armor = {
        id = "plate_armor", name = "Jarl's Plate Mail", category = "armor", slot = "armor",
        def = 12, weight = 26, bulk = 9, value = 540, color = {0.85, 0.88, 0.95}, glyph = "["
    },

    -- Helm, Boots, Gloves
    iron_helm = {
        id = "iron_helm", name = "Horned Iron Helm", category = "helm", slot = "helm",
        def = 2, weight = 4, bulk = 2, value = 70, color = {0.74, 0.76, 0.80}, glyph = "^"
    },
    leather_boots = {
        id = "leather_boots", name = "Traveler's Boots", category = "boots", slot = "boots",
        def = 1, dexBonus = 1, weight = 3, bulk = 2, value = 55, color = {0.55, 0.38, 0.22}, glyph = "b"
    },
    gauntlets = {
        id = "gauntlets", name = "Steel Gauntlets", category = "gloves", slot = "gloves",
        def = 2, strBonus = 1, weight = 3, bulk = 1, value = 85, color = {0.76, 0.78, 0.84}, glyph = "g"
    },

    -- Jewelry
    amulet_life = {
        id = "amulet_life", name = "Amulet of Vitality", category = "amulet", slot = "amulet",
        conBonus = 3, weight = 1, bulk = 1, value = 240, color = {0.95, 0.35, 0.45}, glyph = '"'
    },
    ring_power = {
        id = "ring_power", name = "Ring of Might", category = "ring", slot = "ring1",
        strBonus = 2, atk = 2, weight = 1, bulk = 1, value = 220, color = {1.0, 0.80, 0.25}, glyph = "="
    },
    ring_arcana = {
        id = "ring_arcana", name = "Ring of Arcana", category = "ring", slot = "ring2",
        intBonus = 3, weight = 1, bulk = 1, value = 220, color = {0.40, 0.75, 1.0}, glyph = "="
    },

    -- Consumables: Potions
    pot_heal = {
        id = "pot_heal", name = "Potion of Healing", category = "potion",
        effect = "heal", power = 35, weight = 1, bulk = 1, value = 30,
        color = {0.95, 0.28, 0.32}, glyph = "!"
    },
    pot_mana = {
        id = "pot_mana", name = "Potion of Mana", category = "potion",
        effect = "mana", power = 30, weight = 1, bulk = 1, value = 35,
        color = {0.30, 0.55, 1.0}, glyph = "!"
    },
    pot_cure = {
        id = "pot_cure", name = "Potion of Cure Poison", category = "potion",
        effect = "cure", power = 1, weight = 1, bulk = 1, value = 40,
        color = {0.35, 0.90, 0.45}, glyph = "!"
    },
    pot_haste = {
        id = "pot_haste", name = "Potion of Haste", category = "potion",
        effect = "haste", power = 12, weight = 1, bulk = 1, value = 65,
        color = {1.0, 0.85, 0.25}, glyph = "!"
    },

    -- Consumables: Scrolls
    scr_identify = {
        id = "scr_identify", name = "Scroll of Identify", category = "scroll",
        effect = "identify", weight = 1, bulk = 1, value = 45,
        color = {0.92, 0.88, 0.70}, glyph = "?"
    },
    scr_teleport = {
        id = "scr_teleport", name = "Scroll of Phase Door", category = "scroll",
        effect = "teleport", weight = 1, bulk = 1, value = 55,
        color = {0.75, 0.65, 1.0}, glyph = "?"
    },
    scr_fireball = {
        id = "scr_fireball", name = "Scroll of Fireball", category = "scroll",
        effect = "fireball", power = 28, weight = 1, bulk = 1, value = 80,
        color = {1.0, 0.50, 0.20}, glyph = "?"
    },
    scr_enchant = {
        id = "scr_enchant", name = "Scroll of Enchant Weapon", category = "scroll",
        effect = "enchant", weight = 1, bulk = 1, value = 120,
        color = {0.45, 0.95, 0.85}, glyph = "?"
    },
    scr_map = {
        id = "scr_map", name = "Scroll of Magic Mapping", category = "scroll",
        effect = "map", weight = 1, bulk = 1, value = 60,
        color = {0.85, 0.78, 0.55}, glyph = "?"
    },

    -- Food
    ration = {
        id = "ration", name = "Travel Ration", category = "food",
        effect = "food", power = 15, weight = 2, bulk = 1, value = 12,
        color = {0.78, 0.58, 0.32}, glyph = "%"
    },

    -- Quest Artifact
    amulet_odin = {
        id = "amulet_odin", name = "Amulet of the Winds", category = "quest",
        weight = 1, bulk = 1, value = 5000, color = {1.0, 0.92, 0.35}, glyph = "*"
    }
}

-- Spells available in the Spellbook
Data.SPELLS = {
    {
        id = "magic_arrow", name = "Magic Arrow", mp = 4, minLevel = 1,
        desc = "Fires an arcane bolt at the nearest visible enemy (12 + INT dmg).",
        color = {0.40, 0.80, 1.0}
    },
    {
        id = "heal", name = "Heal Wounds", mp = 6, minLevel = 1,
        desc = "Restores 22 + INT*1.5 HP.",
        color = {0.35, 0.92, 0.50}
    },
    {
        id = "shield", name = "Arcane Shield", mp = 7, minLevel = 2,
        desc = "Grants +5 Defense for 15 turns.",
        color = {0.55, 0.75, 1.0}
    },
    {
        id = "phase_door", name = "Phase Door", mp = 8, minLevel = 2,
        desc = "Teleports you to a random safe tile on the current floor.",
        color = {0.78, 0.55, 1.0}
    },
    {
        id = "fireball", name = "Fireball", mp = 12, minLevel = 3,
        desc = "Blasts all visible enemies within 4 tiles for 24 + INT*1.5 dmg.",
        color = {1.0, 0.45, 0.20}
    },
    {
        id = "identify", name = "Identify", mp = 10, minLevel = 3,
        desc = "Identifies all unknown items in your inventory.",
        color = {1.0, 0.88, 0.40}
    }
}

-- Monster Bestiary (scaled by dungeon depth)
Data.MONSTERS = {
    { id = "rat",       name = "Giant Rat",      minDepth = 1, maxDepth = 2, hp = 14, atk = 4,  def = 1, xp = 12,  gold = 8,   glyph = "r", color = {0.65, 0.55, 0.45} },
    { id = "kobold",    name = "Kobold Scout",   minDepth = 1, maxDepth = 3, hp = 20, atk = 6,  def = 2, xp = 20,  gold = 16,  glyph = "k", color = {0.75, 0.50, 0.30} },
    { id = "goblin",    name = "Goblin Raider",  minDepth = 1, maxDepth = 4, hp = 26, atk = 8,  def = 3, xp = 30,  gold = 24,  glyph = "g", color = {0.40, 0.82, 0.35} },
    { id = "spider",    name = "Venom Spider",   minDepth = 2, maxDepth = 4, hp = 28, atk = 9,  def = 3, xp = 38,  gold = 20,  glyph = "s", color = {0.65, 0.30, 0.75}, poison = true },
    { id = "skeleton",  name = "Draugr",         minDepth = 2, maxDepth = 5, hp = 36, atk = 11, def = 5, xp = 50,  gold = 35,  glyph = "Z", color = {0.85, 0.88, 0.90} },
    { id = "orc",       name = "Orc Berserker",  minDepth = 3, maxDepth = 5, hp = 48, atk = 14, def = 6, xp = 70,  gold = 50,  glyph = "O", color = {0.35, 0.68, 0.30} },
    { id = "ogre",      name = "Frost Ogre",     minDepth = 4, maxDepth = 6, hp = 68, atk = 18, def = 8, xp = 110, gold = 85,  glyph = "T", color = {0.55, 0.78, 0.95} },
    { id = "dark_mage", name = "Dark Runemage",  minDepth = 4, maxDepth = 6, hp = 54, atk = 20, def = 6, xp = 130, gold = 110, glyph = "M", color = {0.82, 0.35, 0.95} },
    { id = "dragon",    name = "Wyrmling",       minDepth = 5, maxDepth = 6, hp = 92, atk = 24, def = 11, xp = 200, gold = 180, glyph = "D", color = {0.95, 0.30, 0.25} },
    { id = "hrungnir",  name = "Hrungnir, Lord of the Winds", minDepth = 6, maxDepth = 6, boss = true,
        hp = 180, atk = 28, def = 14, xp = 600, gold = 500, glyph = "H", color = {1.0, 0.85, 0.20} }
}

-- Town Shop Inventories
Data.SHOPS = {
    weapon = {
        title = "Bjorn's Weaponsmith",
        greeting = "Fine Norse steel! Buy a blade or sell your dungeon spoils.",
        stock = { "dagger", "shortsword", "longsword", "battleaxe", "runeblade" }
    },
    armor = {
        title = "Astrid's Armorer",
        greeting = "Iron and leather keep your ribs intact down there.",
        stock = { "buckler", "kite_shield", "leather_armor", "chainmail", "plate_armor", "iron_helm", "leather_boots", "gauntlets" }
    },
    general = {
        title = "Odin's General Store",
        greeting = "Potions, scrolls, and rations for the long descent.",
        stock = { "pot_heal", "pot_mana", "pot_cure", "pot_haste", "scr_identify", "scr_teleport", "scr_fireball", "scr_map", "ration" }
    },
    temple = {
        title = "Temple of the Allfather",
        greeting = "Seek healing, purification, or remove curses from your gear.",
        service = true
    },
    sage = {
        title = "Mimir's Sage Hall",
        greeting = "Bring me your mysterious relics and I shall reveal their true nature.",
        service = true
    },
    bank = {
        title = "Village Vault",
        greeting = "Store your gold safely so it doesn't weigh you down in the depths.",
        service = true
    }
}

return Data