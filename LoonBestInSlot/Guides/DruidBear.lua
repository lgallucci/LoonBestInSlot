function LBIS:LoadDruidBear()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Druid"], LBIS.L["Bear"], LBIS.L["PreRaid"])
    local specRaid = LBIS:RegisterSpec(LBIS.L["Druid"], LBIS.L["Bear"], LBIS.L["Raid"])

    LBIS:AddEnchant(specPreRaid, "15397", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Strength)
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "20010", LBIS.L["Wrist"]) --Enchant Bracer - Superior Strength
    LBIS:AddEnchant(specPreRaid, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(specPreRaid, "1254772", LBIS.L["Feet"]) --Forceful Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1249019", LBIS.L["Neck"]) --Enchant Necklace - Strength
    LBIS:AddEnchant(specPreRaid, "20034", LBIS.L["Main Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(specRaid, "15397", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Strength)
    LBIS:AddEnchant(specRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specRaid, "20010", LBIS.L["Wrist"]) --Enchant Bracer - Superior Strength
    LBIS:AddEnchant(specRaid, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(specRaid, "1254772", LBIS.L["Feet"]) --Forceful Rugged Armor Kit
    LBIS:AddEnchant(specRaid, "1249019", LBIS.L["Neck"]) --Enchant Necklace - Strength
    LBIS:AddEnchant(specRaid, "20034", LBIS.L["Main Hand"]) --Enchant Weapon - Crusader

    LBIS:AddItem(specPreRaid, "287019", LBIS.L["Head"], "BIS") --Defias Enforcer's Mask
    LBIS:AddItem(specPreRaid, "9375", LBIS.L["Head"], "Alt") --Expert Goldminer's Helmet
    LBIS:AddItem(specPreRaid, "12587", LBIS.L["Head"], "Alt") --Eye of Rend
    LBIS:AddItem(specPreRaid, "226792", LBIS.L["Head"], "Alt") --Feralheart Cap
    LBIS:AddItem(specPreRaid, "11735", LBIS.L["Head"], "Alt") --Ragefury Eyepatch
    LBIS:AddItem(specPreRaid, "19984", LBIS.L["Head"], "Alt") --Ebon Mask
    LBIS:AddItem(specPreRaid, "19058", LBIS.L["Shoulder"], "BIS") --Golden Mantle of the Dawn
    LBIS:AddItem(specPreRaid, "12082", LBIS.L["Shoulder"], "Alt") --Wyrmhide Spaulders
    LBIS:AddItem(specPreRaid, "16995", LBIS.L["Shoulder"], "Alt") --Duskwing Mantle
    LBIS:AddItem(specPreRaid, "281538", LBIS.L["Shoulder"], "Alt") --Matriarch's Mantle
    LBIS:AddItem(specPreRaid, "271954", LBIS.L["Shoulder"], "Alt") --Theramore Shoulders
    LBIS:AddItem(specPreRaid, "13340", LBIS.L["Back"], "BIS") --Cape of the Black Baron
    LBIS:AddItem(specPreRaid, "20068", LBIS.L["Back"], "Alt") --Deathguard's Cloak
    LBIS:AddItem(specPreRaid, "20073", LBIS.L["Back"], "Alt") --Cloak of the Honor Guard
    LBIS:AddItem(specPreRaid, "22337", LBIS.L["Back"], "Alt") --Shroud of Domination
    LBIS:AddItem(specPreRaid, "284866", LBIS.L["Back"], "Alt") --Windserpent Scaled Cloak
    LBIS:AddItem(specPreRaid, "11626", LBIS.L["Back"], "Alt") --Blackveil Cape
    LBIS:AddItem(specPreRaid, "252484", LBIS.L["Chest"], "BIS") --Timbermaw Tunic
    LBIS:AddItem(specPreRaid, "12757", LBIS.L["Chest"], "Alt") --Breastplate of Bloodthirst
    LBIS:AddItem(specPreRaid, "252483", LBIS.L["Chest"], "Alt") --Dawn Armor
    LBIS:AddItem(specPreRaid, "226795", LBIS.L["Chest"], "Alt") --Feralheart Tunic
    LBIS:AddItem(specPreRaid, "13944", LBIS.L["Chest"], "Alt") --Tombstone Breastplate
    LBIS:AddItem(specPreRaid, "16721", LBIS.L["Chest"], "Alt") --Shadowcraft Tunic
    LBIS:AddItem(specPreRaid, "12966", LBIS.L["Wrist"], "BIS") --Blackmist Armguards
    LBIS:AddItem(specPreRaid, "19587", LBIS.L["Wrist"], "Alt") --Forest Stalker's Bracers
    LBIS:AddItem(specPreRaid, "274599", LBIS.L["Wrist"], "Alt") --Oathbound Bracers
    LBIS:AddItem(specPreRaid, "18375", LBIS.L["Wrist"], "Alt") --Bracers of the Eclipse
    LBIS:AddItem(specPreRaid, "22204", LBIS.L["Wrist"], "Alt") --Wristguards of Renown
    LBIS:AddItem(specPreRaid, "226788", LBIS.L["Wrist"], "Alt") --Feralheart Bands
    LBIS:AddItem(specPreRaid, "16712", LBIS.L["Hands"], "BIS") --Shadowcraft Gloves
    LBIS:AddItem(specPreRaid, "19049", LBIS.L["Hands"], "Alt") --Timbermaw Brawlers
    LBIS:AddItem(specPreRaid, "271948", LBIS.L["Hands"], "Alt") --Theramore Gloves
    LBIS:AddItem(specPreRaid, "272099", LBIS.L["Hands"], "Alt") --Raider Gloves
    LBIS:AddItem(specPreRaid, "21278", LBIS.L["Hands"], "Alt") --Stormshroud Gloves
    LBIS:AddItem(specPreRaid, "15063", LBIS.L["Hands"], "Alt") --Devilsaur Gauntlets
    LBIS:AddItem(specPreRaid, "16713", LBIS.L["Waist"], "BIS") --Shadowcraft Belt
    LBIS:AddItem(specPreRaid, "226789", LBIS.L["Waist"], "Alt") --Feralheart Girdle
    LBIS:AddItem(specPreRaid, "272396", LBIS.L["Waist"], "Alt") --Shifter's Belt
    LBIS:AddItem(specPreRaid, "20045", LBIS.L["Waist"], "Alt") --Highlander's Leather Girdle
    LBIS:AddItem(specPreRaid, "20190", LBIS.L["Waist"], "Alt") --Defiler's Leather Girdle
    LBIS:AddItem(specPreRaid, "13252", LBIS.L["Waist"], "Alt") --Cloudrunner Girdle
    LBIS:AddItem(specPreRaid, "15065", LBIS.L["Legs"], "BIS") --Warbear Woolies
    LBIS:AddItem(specPreRaid, "12963", LBIS.L["Legs"], "Alt") --Blademaster Leggings
    LBIS:AddItem(specPreRaid, "15062", LBIS.L["Legs"], "Alt") --Devilsaur Leggings
    LBIS:AddItem(specPreRaid, "18736", LBIS.L["Legs"], "Alt") --Plaguehound Leggings
    LBIS:AddItem(specPreRaid, "22741", LBIS.L["Legs"], "Alt") --Outrider's Lizardhide Pants
    LBIS:AddItem(specPreRaid, "22750", LBIS.L["Legs"], "Alt") --Sentinel's Lizardhide Pants
    LBIS:AddItem(specPreRaid, "16711", LBIS.L["Feet"], "BIS") --Shadowcraft Boots
    LBIS:AddItem(specPreRaid, "252468", LBIS.L["Feet"], "Alt") --Prowler's Leather Boots
    LBIS:AddItem(specPreRaid, "252469", LBIS.L["Feet"], "Alt") --Skulker's Leather Boots
    LBIS:AddItem(specPreRaid, "12553", LBIS.L["Feet"], "Alt") --Swiftwalker Boots
    LBIS:AddItem(specPreRaid, "226794", LBIS.L["Feet"], "Alt") --Feralheart Walkers
    LBIS:AddItem(specPreRaid, "280078", LBIS.L["Feet"], "Alt") --Apprentice's Protective Treads
    LBIS:AddItem(specPreRaid, "22150", LBIS.L["Neck"], "BIS") --Beads of Ogre Might
    LBIS:AddItem(specPreRaid, "276740", LBIS.L["Neck"], "Alt") --Sentimental Locket
    LBIS:AddItem(specPreRaid, "12103", LBIS.L["Neck"], "Alt") --Star of Mystaria
    LBIS:AddItem(specPreRaid, "22340", LBIS.L["Neck"], "Alt") --Pendant of Celerity
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "Alt") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "Alt") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "22255", LBIS.L["Ring"], "BIS") --Magma Forged Band
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "2246", LBIS.L["Ring"], "Alt") --Myrmidon's Signet
    LBIS:AddItem(specPreRaid, "271908", LBIS.L["Ring"], "Alt") --Theramore Signet
    LBIS:AddItem(specPreRaid, "272064", LBIS.L["Ring"], "Alt") --Insurgent's Band
    LBIS:AddItem(specPreRaid, "12544", LBIS.L["Ring"], "Alt") --Thrall's Resolve
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "Alt") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "17713", LBIS.L["Ring"], "Alt") --Blackstone Ring
    LBIS:AddItem(specPreRaid, "18500", LBIS.L["Ring"], "Alt") --Tarnished Elven Ring
    LBIS:AddItem(specPreRaid, "284102", LBIS.L["Ring"], "Alt") --Signet of the Soulless Rider
    LBIS:AddItem(specPreRaid, "12548", LBIS.L["Ring"], "Alt") --Magni's Will
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "BIS") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "19120", LBIS.L["Trinket"], "Alt") --Rune of the Guard Captain
    LBIS:AddItem(specPreRaid, "270275", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Medallion
    LBIS:AddItem(specPreRaid, "19289", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specPreRaid, "19323", LBIS.L["Main Hand"], "BIS") --The Unstoppable Force
    LBIS:AddItem(specPreRaid, "250619", LBIS.L["Main Hand"], "Alt") --Legionite Glaive
    LBIS:AddItem(specPreRaid, "18420", LBIS.L["Main Hand"], "Alt") --Bonecrusher
    LBIS:AddItem(specPreRaid, "280018", LBIS.L["Main Hand"], "Alt") --Hammer of Thundering Hooves
    LBIS:AddItem(specPreRaid, "12583", LBIS.L["Main Hand"], "Alt") --Blackhand Doomsaw
    LBIS:AddItem(specPreRaid, "287046", LBIS.L["Main Hand"], "Alt") --Pylon Poker
    LBIS:AddItem(specPreRaid, "272428", LBIS.L["Ranged"], "BIS") --Enraged Idol
    LBIS:AddItem(specPreRaid, "22397", LBIS.L["Ranged"], "Alt") --Idol of Ferocity
    LBIS:AddItem(specPreRaid, "22398", LBIS.L["Ranged"], "Alt") --Idol of Rejuvenation
    LBIS:AddItem(specPreRaid, "220606", LBIS.L["Ranged"], "Alt") --Idol of the Dream
    LBIS:AddItem(specPreRaid, "249396", LBIS.L["Ranged"], "Alt") --Mystic Mushroom
    LBIS:AddItem(specPreRaid, "249441", LBIS.L["Ranged"], "Alt") --Talons of Wrath

    LBIS:AddItem(specRaid, "278488", LBIS.L["Head"], "BIS") --Thaloruun, Crown of the Wild King
    LBIS:AddItem(specRaid, "226792", LBIS.L["Head"], "Alt") --Feralheart Cap
    LBIS:AddItem(specRaid, "12587", LBIS.L["Head"], "Alt") --Eye of Rend
    LBIS:AddItem(specRaid, "278273", LBIS.L["Head"], "Alt") --Roostkeeper's Visage
    LBIS:AddItem(specRaid, "278237", LBIS.L["Head"], "Alt") --Mask of Festering Madness
    LBIS:AddItem(specRaid, "11735", LBIS.L["Head"], "Alt") --Ragefury Eyepatch
    LBIS:AddItem(specRaid, "273890", LBIS.L["Shoulder"], "BIS") --Grovekeeper Mantle
    LBIS:AddItem(specRaid, "278660", LBIS.L["Shoulder"], "Alt") --Twin Fang Mantle
    LBIS:AddItem(specRaid, "271955", LBIS.L["Shoulder"], "Alt") --Theramore Pauldrons
    LBIS:AddItem(specRaid, "272105", LBIS.L["Shoulder"], "Alt") --Darkspear Pauldrons
    LBIS:AddItem(specRaid, "20059", LBIS.L["Shoulder"], "Alt") --Highlander's Leather Shoulders
    LBIS:AddItem(specRaid, "20194", LBIS.L["Shoulder"], "Alt") --Defiler's Leather Shoulders
    LBIS:AddItem(specRaid, "278446", LBIS.L["Back"], "BIS") --Cloak of the Verdant Conclave
    LBIS:AddItem(specRaid, "278412", LBIS.L["Back"], "Alt") --Cloak of the Unerring
    LBIS:AddItem(specRaid, "18204", LBIS.L["Back"], "Alt") --Eskhandar's Pelt
    LBIS:AddItem(specRaid, "278215", LBIS.L["Back"], "Alt") --Drape of the Black Thorn
    LBIS:AddItem(specRaid, "278962", LBIS.L["Back"], "Alt") --Omenfur Pelt
    LBIS:AddItem(specRaid, "278259", LBIS.L["Back"], "Alt") --Phantom Commander Cloak
    LBIS:AddItem(specRaid, "278509", LBIS.L["Chest"], "BIS") --Vest of the Lightless Sky
    LBIS:AddItem(specRaid, "278935", LBIS.L["Chest"], "Alt") --Scarletfang Vest
    LBIS:AddItem(specRaid, "252484", LBIS.L["Chest"], "Alt") --Timbermaw Tunic
    LBIS:AddItem(specRaid, "12757", LBIS.L["Chest"], "Alt") --Breastplate of Bloodthirst
    LBIS:AddItem(specRaid, "252483", LBIS.L["Chest"], "Alt") --Dawn Armor
    LBIS:AddItem(specRaid, "278449", LBIS.L["Chest"], "Alt") --Tunic of the Restless
    LBIS:AddItem(specRaid, "278300", LBIS.L["Wrist"], "BIS") --Astral Bindings
    LBIS:AddItem(specRaid, "19587", LBIS.L["Wrist"], "Alt") --Forest Stalker's Bracers
    LBIS:AddItem(specRaid, "278435", LBIS.L["Wrist"], "Alt") --Bands of the Abyss
    LBIS:AddItem(specRaid, "18375", LBIS.L["Wrist"], "Alt") --Bracers of the Eclipse
    LBIS:AddItem(specRaid, "278502", LBIS.L["Wrist"], "Alt") --Stillwind's Bindings
    LBIS:AddItem(specRaid, "22204", LBIS.L["Wrist"], "Alt") --Wristguards of Renown
    LBIS:AddItem(specRaid, "278464", LBIS.L["Hands"], "BIS") --Gloves of Bitter Service
    LBIS:AddItem(specRaid, "278390", LBIS.L["Hands"], "Alt") --Godhunter Grips
    LBIS:AddItem(specRaid, "280991", LBIS.L["Hands"], "Alt") --Grovekeeper Gauntlets
    LBIS:AddItem(specRaid, "19049", LBIS.L["Hands"], "Alt") --Timbermaw Brawlers
    LBIS:AddItem(specRaid, "21278", LBIS.L["Hands"], "Alt") --Stormshroud Gloves
    LBIS:AddItem(specRaid, "271948", LBIS.L["Hands"], "Alt") --Theramore Gloves
    LBIS:AddItem(specRaid, "278616", LBIS.L["Waist"], "BIS") --Winterhide Cinch
    LBIS:AddItem(specRaid, "278308", LBIS.L["Waist"], "Alt") --Moonsplitter Cord
    LBIS:AddItem(specRaid, "272396", LBIS.L["Waist"], "Alt") --Shifter's Belt
    LBIS:AddItem(specRaid, "20045", LBIS.L["Waist"], "Alt") --Highlander's Leather Girdle
    LBIS:AddItem(specRaid, "20190", LBIS.L["Waist"], "Alt") --Defiler's Leather Girdle
    LBIS:AddItem(specRaid, "226789", LBIS.L["Waist"], "Alt") --Feralheart Girdle
    LBIS:AddItem(specRaid, "278294", LBIS.L["Legs"], "BIS") --Dusksong Dungarees
    LBIS:AddItem(specRaid, "278958", LBIS.L["Legs"], "Alt") --Greatbear Legguards
    LBIS:AddItem(specRaid, "273896", LBIS.L["Legs"], "Alt") --Grovekeeper Leggings
    LBIS:AddItem(specRaid, "278319", LBIS.L["Legs"], "Alt") --Leggings of the White Summit
    LBIS:AddItem(specRaid, "15065", LBIS.L["Legs"], "Alt") --Warbear Woolies
    LBIS:AddItem(specRaid, "15062", LBIS.L["Legs"], "Alt") --Devilsaur Leggings
    LBIS:AddItem(specRaid, "280996", LBIS.L["Feet"], "BIS") --Grovekeeper Sandals
    LBIS:AddItem(specRaid, "278211", LBIS.L["Feet"], "Alt") --Grovewalker Treads
    LBIS:AddItem(specRaid, "278930", LBIS.L["Feet"], "Alt") --Stillwater Striders
    LBIS:AddItem(specRaid, "278480", LBIS.L["Feet"], "Alt") --Foreststalker Treads
    LBIS:AddItem(specRaid, "280990", LBIS.L["Feet"], "Alt") --Grovekeeper Treads
    LBIS:AddItem(specRaid, "278409", LBIS.L["Feet"], "Alt") --Ashleaf Treads
    LBIS:AddItem(specRaid, "278475", LBIS.L["Neck"], "BIS") --Gorget of Remorse
    LBIS:AddItem(specRaid, "18404", LBIS.L["Neck"], "Alt") --Onyxia Tooth Pendant
    LBIS:AddItem(specRaid, "278298", LBIS.L["Neck"], "Alt") --Skywarden Pendant
    LBIS:AddItem(specRaid, "278933", LBIS.L["Neck"], "Alt") --Riptide Pendant
    LBIS:AddItem(specRaid, "278271", LBIS.L["Neck"], "Alt") --Seed of Unreason
    LBIS:AddItem(specRaid, "278323", LBIS.L["Neck"], "Alt") --Great Bear's Mark
    LBIS:AddItem(specRaid, "278433", LBIS.L["Ring"], "BIS") --Loop of Lingering Echoes
    LBIS:AddItem(specRaid, "278311", LBIS.L["Ring"], "BIS") --Ring of Last Light
    LBIS:AddItem(specRaid, "278921", LBIS.L["Ring"], "Alt") --Ring of Violet Diamonds
    LBIS:AddItem(specRaid, "278506", LBIS.L["Ring"], "Alt") --Ring of Root and Star
    LBIS:AddItem(specRaid, "12548", LBIS.L["Ring"], "Alt") --Magni's Will
    LBIS:AddItem(specRaid, "19510", LBIS.L["Ring"], "Alt") --Legionnaire's Band
    LBIS:AddItem(specRaid, "19514", LBIS.L["Ring"], "Alt") --Protector's Band
    LBIS:AddItem(specRaid, "19325", LBIS.L["Ring"], "Alt") --Don Julio's Band
    LBIS:AddItem(specRaid, "278426", LBIS.L["Ring"], "Alt") --Gloomrunner's Ring
    LBIS:AddItem(specRaid, "272408", LBIS.L["Ring"], "Alt") --Cutthroat's Signet
    LBIS:AddItem(specRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specRaid, "19289", LBIS.L["Trinket"], "BIS") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specRaid, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(specRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specRaid, "19120", LBIS.L["Trinket"], "Alt") --Rune of the Guard Captain
    LBIS:AddItem(specRaid, "270275", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Medallion
    LBIS:AddItem(specRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specRaid, "278477", LBIS.L["Main Hand"], "BIS") --Sorlandris, Branch of a Thousand Shapes
    LBIS:AddItem(specRaid, "278427", LBIS.L["Main Hand"], "Alt") --Worldspine Maul
    LBIS:AddItem(specRaid, "278614", LBIS.L["Main Hand"], "Alt") --Strataspike
    LBIS:AddItem(specRaid, "280206", LBIS.L["Main Hand"], "Alt") --Abysswalker Greathammer
    LBIS:AddItem(specRaid, "278202", LBIS.L["Main Hand"], "Alt") --Dreampiercer
    LBIS:AddItem(specRaid, "278228", LBIS.L["Main Hand"], "Alt") --Halberd of Regret
    LBIS:AddItem(specRaid, "272428", LBIS.L["Ranged"], "BIS") --Enraged Idol
    LBIS:AddItem(specRaid, "22397", LBIS.L["Ranged"], "Alt") --Idol of Ferocity
    LBIS:AddItem(specRaid, "22398", LBIS.L["Ranged"], "Alt") --Idol of Rejuvenation
    LBIS:AddItem(specRaid, "220606", LBIS.L["Ranged"], "Alt") --Idol of the Dream
    LBIS:AddItem(specRaid, "249396", LBIS.L["Ranged"], "Alt") --Mystic Mushroom
    LBIS:AddItem(specRaid, "278460", LBIS.L["Ranged"], "Alt") --Idol of the Wild Court
end
