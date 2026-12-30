function LBIS:LoadDruidCat()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Druid"], LBIS.L["Cat"], LBIS.L["PreRaid"])
    local specRaid = LBIS:RegisterSpec(LBIS.L["Druid"], LBIS.L["Cat"], LBIS.L["Raid"])

    LBIS:AddEnchant(specPreRaid, "15402", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Agility)
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(specPreRaid, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(specPreRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility
    LBIS:AddEnchant(specPreRaid, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(specPreRaid, "20034", LBIS.L["Main Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(specRaid, "15402", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Agility)
    LBIS:AddEnchant(specRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specRaid, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(specRaid, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(specRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility
    LBIS:AddEnchant(specRaid, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(specRaid, "20030", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Superior Impact
    LBIS:AddEnchant(specRaid, "20034", LBIS.L["Main Hand"]) --Enchant Weapon - Crusader

    LBIS:AddItem(specPreRaid, "12587", LBIS.L["Head"], "BIS") --Eye of Rend
    LBIS:AddItem(specPreRaid, "252482", LBIS.L["Head"], "Alt") --Blue Suede Hat
    LBIS:AddItem(specPreRaid, "252485", LBIS.L["Head"], "Alt") --Warbear Helm
    LBIS:AddItem(specPreRaid, "11925", LBIS.L["Head"], "Alt") --Ghostshroud
    LBIS:AddItem(specPreRaid, "11735", LBIS.L["Head"], "Alt") --Ragefury Eyepatch
    LBIS:AddItem(specPreRaid, "13404", LBIS.L["Head"], "Alt") --Mask of the Unforgiven
    LBIS:AddItem(specPreRaid, "271955", LBIS.L["Shoulder"], "BIS") --Theramore Pauldrons
    LBIS:AddItem(specPreRaid, "272105", LBIS.L["Shoulder"], "Alt") --Darkspear Pauldrons
    LBIS:AddItem(specPreRaid, "20059", LBIS.L["Shoulder"], "Alt") --Highlander's Leather Shoulders
    LBIS:AddItem(specPreRaid, "22241", LBIS.L["Shoulder"], "Alt") --Dark Warder's Pauldrons
    LBIS:AddItem(specPreRaid, "226790", LBIS.L["Shoulder"], "Alt") --Feralheart Epaulets
    LBIS:AddItem(specPreRaid, "14503", LBIS.L["Shoulder"], "Alt") --Death's Clutch
    LBIS:AddItem(specPreRaid, "16708", LBIS.L["Shoulder"], "Alt") --Shadowcraft Spaulders
    LBIS:AddItem(specPreRaid, "20194", LBIS.L["Shoulder"], "Alt") --Defiler's Leather Shoulders
    LBIS:AddItem(specPreRaid, "13340", LBIS.L["Back"], "BIS") --Cape of the Black Baron
    LBIS:AddItem(specPreRaid, "11626", LBIS.L["Back"], "Alt") --Blackveil Cape
    LBIS:AddItem(specPreRaid, "272414", LBIS.L["Back"], "Alt") --Howler's Furs
    LBIS:AddItem(specPreRaid, "20073", LBIS.L["Back"], "Alt") --Cloak of the Honor Guard
    LBIS:AddItem(specPreRaid, "22269", LBIS.L["Back"], "Alt") --Shadow Prowler's Cloak
    LBIS:AddItem(specPreRaid, "22337", LBIS.L["Back"], "Alt") --Shroud of Domination
    LBIS:AddItem(specPreRaid, "20068", LBIS.L["Back"], "Alt") --Deathguard's Cloak
    LBIS:AddItem(specPreRaid, "252484", LBIS.L["Chest"], "BIS") --Timbermaw Tunic
    LBIS:AddItem(specPreRaid, "252483", LBIS.L["Chest"], "Alt") --Dawn Armor
    LBIS:AddItem(specPreRaid, "12757", LBIS.L["Chest"], "Alt") --Breastplate of Bloodthirst
    LBIS:AddItem(specPreRaid, "226795", LBIS.L["Chest"], "Alt") --Feralheart Tunic
    LBIS:AddItem(specPreRaid, "287020", LBIS.L["Chest"], "Alt") --Defias Enforcer's Chest
    LBIS:AddItem(specPreRaid, "13944", LBIS.L["Chest"], "Alt") --Tombstone Breastplate
    LBIS:AddItem(specPreRaid, "19587", LBIS.L["Wrist"], "BIS") --Forest Stalker's Bracers
    LBIS:AddItem(specPreRaid, "13120", LBIS.L["Wrist"], "Alt") --Deepfury Bracers
    LBIS:AddItem(specPreRaid, "18375", LBIS.L["Wrist"], "Alt") --Bracers of the Eclipse
    LBIS:AddItem(specPreRaid, "22204", LBIS.L["Wrist"], "Alt") --Wristguards of Renown
    LBIS:AddItem(specPreRaid, "226788", LBIS.L["Wrist"], "Alt") --Feralheart Bands
    LBIS:AddItem(specPreRaid, "16710", LBIS.L["Wrist"], "Alt") --Shadowcraft Bracers
    LBIS:AddItem(specPreRaid, "271948", LBIS.L["Hands"], "BIS") --Theramore Gloves
    LBIS:AddItem(specPreRaid, "272099", LBIS.L["Hands"], "Alt") --Raider Gloves
    LBIS:AddItem(specPreRaid, "19049", LBIS.L["Hands"], "Alt") --Timbermaw Brawlers
    LBIS:AddItem(specPreRaid, "21319", LBIS.L["Hands"], "Alt") --Gloves of the Pathfinder
    LBIS:AddItem(specPreRaid, "226793", LBIS.L["Hands"], "Alt") --Feralheart Fists
    LBIS:AddItem(specPreRaid, "252548", LBIS.L["Hands"], "Alt") --Skulker's Leather Gauntlets
    LBIS:AddItem(specPreRaid, "16712", LBIS.L["Hands"], "Alt") --Shadowcraft Gloves
    LBIS:AddItem(specPreRaid, "272396", LBIS.L["Waist"], "BIS") --Shifter's Belt
    LBIS:AddItem(specPreRaid, "13252", LBIS.L["Waist"], "Alt") --Cloudrunner Girdle
    LBIS:AddItem(specPreRaid, "252474", LBIS.L["Waist"], "Alt") --Skulker's Leather Waistguard
    LBIS:AddItem(specPreRaid, "260196", LBIS.L["Waist"], "Alt") --Belt of Shadows
    LBIS:AddItem(specPreRaid, "226789", LBIS.L["Waist"], "Alt") --Feralheart Girdle
    LBIS:AddItem(specPreRaid, "20045", LBIS.L["Waist"], "Alt") --Highlander's Leather Girdle
    LBIS:AddItem(specPreRaid, "20190", LBIS.L["Waist"], "Alt") --Defiler's Leather Girdle
    LBIS:AddItem(specPreRaid, "15065", LBIS.L["Legs"], "BIS") --Warbear Woolies
    LBIS:AddItem(specPreRaid, "22749", LBIS.L["Legs"], "Alt") --Sentinel's Leather Pants
    LBIS:AddItem(specPreRaid, "18736", LBIS.L["Legs"], "Alt") --Plaguehound Leggings
    LBIS:AddItem(specPreRaid, "8300", LBIS.L["Legs"], "Alt") --Traveler's Leggings
    LBIS:AddItem(specPreRaid, "9652", LBIS.L["Legs"], "Alt") --Gryphon Rider's Leggings
    LBIS:AddItem(specPreRaid, "15062", LBIS.L["Legs"], "Alt") --Devilsaur Leggings
    LBIS:AddItem(specPreRaid, "22740", LBIS.L["Legs"], "Alt") --Outrider's Leather Pants
    LBIS:AddItem(specPreRaid, "12553", LBIS.L["Feet"], "BIS") --Swiftwalker Boots
    LBIS:AddItem(specPreRaid, "16711", LBIS.L["Feet"], "Alt") --Shadowcraft Boots
    LBIS:AddItem(specPreRaid, "12470", LBIS.L["Feet"], "Alt") --Sandstalker Ankleguards
    LBIS:AddItem(specPreRaid, "252469", LBIS.L["Feet"], "Alt") --Skulker's Leather Boots
    LBIS:AddItem(specPreRaid, "252468", LBIS.L["Feet"], "Alt") --Prowler's Leather Boots
    LBIS:AddItem(specPreRaid, "280078", LBIS.L["Feet"], "Alt") --Apprentice's Protective Treads
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "BIS") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "Alt") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "13089", LBIS.L["Neck"], "Alt") --Skibi's Pendant
    LBIS:AddItem(specPreRaid, "22340", LBIS.L["Neck"], "Alt") --Pendant of Celerity
    LBIS:AddItem(specPreRaid, "22150", LBIS.L["Neck"], "Alt") --Beads of Ogre Might
    LBIS:AddItem(specPreRaid, "277202", LBIS.L["Neck"], "Alt") --Artifact Seeker's Pendant
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "BIS") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "19514", LBIS.L["Ring"], "Alt") --Protector's Band
    LBIS:AddItem(specPreRaid, "18500", LBIS.L["Ring"], "Alt") --Tarnished Elven Ring
    LBIS:AddItem(specPreRaid, "22255", LBIS.L["Ring"], "Alt") --Magma Forged Band
    LBIS:AddItem(specPreRaid, "284282", LBIS.L["Ring"], "Alt") --Queen Guard's Royal Seal
    LBIS:AddItem(specPreRaid, "12548", LBIS.L["Ring"], "Alt") --Magni's Will
    LBIS:AddItem(specPreRaid, "19510", LBIS.L["Ring"], "Alt") --Legionnaire's Band
    LBIS:AddItem(specPreRaid, "2246", LBIS.L["Ring"], "Alt") --Myrmidon's Signet
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "BIS") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "280065", LBIS.L["Trinket"], "BIS") --Behemoth Bones
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "Alt") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "19289", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specPreRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specPreRaid, "270275", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Medallion
    LBIS:AddItem(specPreRaid, "280060", LBIS.L["Trinket"], "Alt") --Lucky Shovelnose Tuft
    LBIS:AddItem(specPreRaid, "19120", LBIS.L["Trinket"], "Alt") --Rune of the Guard Captain
    LBIS:AddItem(specPreRaid, "19323", LBIS.L["Main Hand"], "BIS") --The Unstoppable Force
    LBIS:AddItem(specPreRaid, "250619", LBIS.L["Main Hand"], "Alt") --Legionite Glaive
    LBIS:AddItem(specPreRaid, "18420", LBIS.L["Main Hand"], "Alt") --Bonecrusher
    LBIS:AddItem(specPreRaid, "280018", LBIS.L["Main Hand"], "Alt") --Hammer of Thundering Hooves
    LBIS:AddItem(specPreRaid, "22314", LBIS.L["Main Hand"], "Alt") --Huntsman's Harpoon
    LBIS:AddItem(specPreRaid, "287046", LBIS.L["Main Hand"], "Alt") --Pylon Poker
    LBIS:AddItem(specPreRaid, "220606", LBIS.L["Ranged"], "BIS") --Idol of the Dream
    LBIS:AddItem(specPreRaid, "22397", LBIS.L["Ranged"], "Alt") --Idol of Ferocity
    LBIS:AddItem(specPreRaid, "272427", LBIS.L["Ranged"], "Alt") --Howling Idol
    LBIS:AddItem(specPreRaid, "22398", LBIS.L["Ranged"], "Alt") --Idol of Rejuvenation
    LBIS:AddItem(specPreRaid, "23198", LBIS.L["Ranged"], "Alt") --Idol of Brutality
    LBIS:AddItem(specPreRaid, "249396", LBIS.L["Ranged"], "Alt") --Mystic Mushroom

    LBIS:AddItem(specRaid, "278488", LBIS.L["Head"], "BIS") --Thaloruun, Crown of the Wild King
    LBIS:AddItem(specRaid, "278972", LBIS.L["Head"], "Alt") --Hood of Fractured Halls
    LBIS:AddItem(specRaid, "278237", LBIS.L["Head"], "Alt") --Mask of Festering Madness
    LBIS:AddItem(specRaid, "280992", LBIS.L["Head"], "Alt") --Grovekeeper Antlers
    LBIS:AddItem(specRaid, "12587", LBIS.L["Head"], "Alt") --Eye of Rend
    LBIS:AddItem(specRaid, "278936", LBIS.L["Head"], "Alt") --Mask of the Dreadmother
    LBIS:AddItem(specRaid, "271955", LBIS.L["Shoulder"], "BIS") --Theramore Pauldrons
    LBIS:AddItem(specRaid, "272105", LBIS.L["Shoulder"], "Alt") --Darkspear Pauldrons
    LBIS:AddItem(specRaid, "278660", LBIS.L["Shoulder"], "Alt") --Twin Fang Mantle
    LBIS:AddItem(specRaid, "20059", LBIS.L["Shoulder"], "Alt") --Highlander's Leather Shoulders
    LBIS:AddItem(specRaid, "20194", LBIS.L["Shoulder"], "Alt") --Defiler's Leather Shoulders
    LBIS:AddItem(specRaid, "22241", LBIS.L["Shoulder"], "Alt") --Dark Warder's Pauldrons
    LBIS:AddItem(specRaid, "278412", LBIS.L["Back"], "BIS") --Cloak of the Unerring
    LBIS:AddItem(specRaid, "278962", LBIS.L["Back"], "Alt") --Omenfur Pelt
    LBIS:AddItem(specRaid, "278259", LBIS.L["Back"], "Alt") --Phantom Commander Cloak
    LBIS:AddItem(specRaid, "18204", LBIS.L["Back"], "Alt") --Eskhandar's Pelt
    LBIS:AddItem(specRaid, "13340", LBIS.L["Back"], "Alt") --Cape of the Black Baron
    LBIS:AddItem(specRaid, "278514", LBIS.L["Back"], "Alt") --Shroud of Bygone Thrones
    LBIS:AddItem(specRaid, "252484", LBIS.L["Chest"], "BIS") --Timbermaw Tunic
    LBIS:AddItem(specRaid, "278509", LBIS.L["Chest"], "Alt") --Vest of the Lightless Sky
    LBIS:AddItem(specRaid, "252483", LBIS.L["Chest"], "Alt") --Dawn Armor
    LBIS:AddItem(specRaid, "12757", LBIS.L["Chest"], "Alt") --Breastplate of Bloodthirst
    LBIS:AddItem(specRaid, "278935", LBIS.L["Chest"], "Alt") --Scarletfang Vest
    LBIS:AddItem(specRaid, "278429", LBIS.L["Chest"], "Alt") --Dreambound Husk
    LBIS:AddItem(specRaid, "19587", LBIS.L["Wrist"], "BIS") --Forest Stalker's Bracers
    LBIS:AddItem(specRaid, "278948", LBIS.L["Wrist"], "Alt") --Destructive Bindings
    LBIS:AddItem(specRaid, "278435", LBIS.L["Wrist"], "Alt") --Bands of the Abyss
    LBIS:AddItem(specRaid, "278977", LBIS.L["Wrist"], "Alt") --Nightwarden Bindings
    LBIS:AddItem(specRaid, "18375", LBIS.L["Wrist"], "Alt") --Bracers of the Eclipse
    LBIS:AddItem(specRaid, "22204", LBIS.L["Wrist"], "Alt") --Wristguards of Renown
    LBIS:AddItem(specRaid, "279503", LBIS.L["Hands"], "BIS") --Talons of the Iron Raven
    LBIS:AddItem(specRaid, "280209", LBIS.L["Hands"], "Alt") --Gloves of Stolen Divinity
    LBIS:AddItem(specRaid, "278390", LBIS.L["Hands"], "Alt") --Godhunter Grips
    LBIS:AddItem(specRaid, "271948", LBIS.L["Hands"], "Alt") --Theramore Gloves
    LBIS:AddItem(specRaid, "272099", LBIS.L["Hands"], "Alt") --Raider Gloves
    LBIS:AddItem(specRaid, "19049", LBIS.L["Hands"], "Alt") --Timbermaw Brawlers
    LBIS:AddItem(specRaid, "278308", LBIS.L["Waist"], "BIS") --Moonsplitter Cord
    LBIS:AddItem(specRaid, "278965", LBIS.L["Waist"], "Alt") --Lover's Guile
    LBIS:AddItem(specRaid, "272396", LBIS.L["Waist"], "Alt") --Shifter's Belt
    LBIS:AddItem(specRaid, "278497", LBIS.L["Waist"], "Alt") --Cord of Ancient Burden
    LBIS:AddItem(specRaid, "278616", LBIS.L["Waist"], "Alt") --Winterhide Cinch
    LBIS:AddItem(specRaid, "13252", LBIS.L["Waist"], "Alt") --Cloudrunner Girdle
    LBIS:AddItem(specRaid, "278294", LBIS.L["Legs"], "BIS") --Dusksong Dungarees
    LBIS:AddItem(specRaid, "15065", LBIS.L["Legs"], "Alt") --Warbear Woolies
    LBIS:AddItem(specRaid, "22740", LBIS.L["Legs"], "Alt") --Outrider's Leather Pants
    LBIS:AddItem(specRaid, "22749", LBIS.L["Legs"], "Alt") --Sentinel's Leather Pants
    LBIS:AddItem(specRaid, "278958", LBIS.L["Legs"], "Alt") --Greatbear Legguards
    LBIS:AddItem(specRaid, "280989", LBIS.L["Legs"], "Alt") --Grovekeeper Leggings
    LBIS:AddItem(specRaid, "278930", LBIS.L["Feet"], "BIS") --Stillwater Striders
    LBIS:AddItem(specRaid, "280996", LBIS.L["Feet"], "Alt") --Grovekeeper Sandals
    LBIS:AddItem(specRaid, "278480", LBIS.L["Feet"], "Alt") --Foreststalker Treads
    LBIS:AddItem(specRaid, "278211", LBIS.L["Feet"], "Alt") --Grovewalker Treads
    LBIS:AddItem(specRaid, "278503", LBIS.L["Feet"], "Alt") --Boots of Hidden Tracks
    LBIS:AddItem(specRaid, "12553", LBIS.L["Feet"], "Alt") --Swiftwalker Boots
    LBIS:AddItem(specRaid, "279498", LBIS.L["Neck"], "BIS") --Locket of Forbidden Love
    LBIS:AddItem(specRaid, "19491", LBIS.L["Neck"], "Alt") --Amulet of the Darkmoon
    LBIS:AddItem(specRaid, "278933", LBIS.L["Neck"], "Alt") --Riptide Pendant
    LBIS:AddItem(specRaid, "278475", LBIS.L["Neck"], "Alt") --Gorget of Remorse
    LBIS:AddItem(specRaid, "278271", LBIS.L["Neck"], "Alt") --Seed of Unreason
    LBIS:AddItem(specRaid, "15411", LBIS.L["Neck"], "Alt") --Mark of Fordring
    LBIS:AddItem(specRaid, "280212", LBIS.L["Ring"], "BIS") --Band of Fallen Ambition
    LBIS:AddItem(specRaid, "278945", LBIS.L["Ring"], "BIS") --The Uncertain Circle
    LBIS:AddItem(specRaid, "278311", LBIS.L["Ring"], "Alt") --Ring of Last Light
    LBIS:AddItem(specRaid, "278433", LBIS.L["Ring"], "Alt") --Loop of Lingering Echoes
    LBIS:AddItem(specRaid, "278426", LBIS.L["Ring"], "Alt") --Gloomrunner's Ring
    LBIS:AddItem(specRaid, "272408", LBIS.L["Ring"], "Alt") --Cutthroat's Signet
    LBIS:AddItem(specRaid, "19510", LBIS.L["Ring"], "Alt") --Legionnaire's Band
    LBIS:AddItem(specRaid, "19514", LBIS.L["Ring"], "Alt") --Protector's Band
    LBIS:AddItem(specRaid, "19325", LBIS.L["Ring"], "Alt") --Don Julio's Band
    LBIS:AddItem(specRaid, "13965", LBIS.L["Trinket"], "BIS") --Blackhand's Breadth
    LBIS:AddItem(specRaid, "280065", LBIS.L["Trinket"], "BIS") --Behemoth Bones
    LBIS:AddItem(specRaid, "22321", LBIS.L["Trinket"], "Alt") --Heart of Wyrmthalak
    LBIS:AddItem(specRaid, "19289", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specRaid, "278939", LBIS.L["Trinket"], "Alt") --The Hanging Thread
    LBIS:AddItem(specRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specRaid, "280060", LBIS.L["Trinket"], "Alt") --Lucky Shovelnose Tuft
    LBIS:AddItem(specRaid, "278477", LBIS.L["Main Hand"], "BIS") --Sorlandris, Branch of a Thousand Shapes
    LBIS:AddItem(specRaid, "278614", LBIS.L["Main Hand"], "Alt") --Strataspike
    LBIS:AddItem(specRaid, "278427", LBIS.L["Main Hand"], "Alt") --Worldspine Maul
    LBIS:AddItem(specRaid, "278228", LBIS.L["Main Hand"], "Alt") --Halberd of Regret
    LBIS:AddItem(specRaid, "278678", LBIS.L["Main Hand"], "Alt") --Drazhuul, Harvester of Empires
    LBIS:AddItem(specRaid, "280206", LBIS.L["Main Hand"], "Alt") --Abysswalker Greathammer
    LBIS:AddItem(specRaid, "278969", LBIS.L["Ranged"], "BIS") --Idol of Primal Attraction
    LBIS:AddItem(specRaid, "220606", LBIS.L["Ranged"], "Alt") --Idol of the Dream
    LBIS:AddItem(specRaid, "22397", LBIS.L["Ranged"], "Alt") --Idol of Ferocity
    LBIS:AddItem(specRaid, "272427", LBIS.L["Ranged"], "Alt") --Howling Idol
    LBIS:AddItem(specRaid, "22398", LBIS.L["Ranged"], "Alt") --Idol of Rejuvenation
    LBIS:AddItem(specRaid, "23198", LBIS.L["Ranged"], "Alt") --Idol of Brutality
end
