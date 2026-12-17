function LBIS:LoadDruidCat()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Druid"], LBIS.L["Cat"], LBIS.L["PreRaid"], "https://mythicsim.com/wow-forever/bis/feral-druid")

    LBIS:AddEnchant(specPreRaid, "22840", LBIS.L["Head"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specPreRaid, "15402", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(specPreRaid, "15400", LBIS.L["Head"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(specPreRaid, "22599", LBIS.L["Shoulder"]) --Chromatic Mantle of the Dawn
    LBIS:AddEnchant(specPreRaid, "22597", LBIS.L["Shoulder"]) --Nature Mantle of the Dawn
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20015", LBIS.L["Back"]) --Enchant Cloak - Superior Defense
    LBIS:AddEnchant(specPreRaid, "13882", LBIS.L["Back"]) --Enchant Cloak - Lesser Agility
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "19057", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"]) --Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "13941", LBIS.L["Chest"]) --Enchant Chest - Stats
    LBIS:AddEnchant(specPreRaid, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(specPreRaid, "1248500", LBIS.L["Wrist"]) --Enchant Bracer - Greater Agility
    LBIS:AddEnchant(specPreRaid, "20011", LBIS.L["Wrist"]) --Enchant Bracer - Superior Stamina
    LBIS:AddEnchant(specPreRaid, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(specPreRaid, "13815", LBIS.L["Hands"]) --Enchant Gloves - Agility
    LBIS:AddEnchant(specPreRaid, "1254772", LBIS.L["Legs"]) --Forceful Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed
    LBIS:AddEnchant(specPreRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility
    LBIS:AddEnchant(specPreRaid, "13935", LBIS.L["Feet"]) --Enchant Boots - Agility
    LBIS:AddEnchant(specPreRaid, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(specPreRaid, "1249019", LBIS.L["Neck"]) --Enchant Necklace - Strength
    LBIS:AddEnchant(specPreRaid, "20030", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Superior Impact

    LBIS:AddItem(specPreRaid, "12587", LBIS.L["Head"], "BIS") --Eye of Rend
    LBIS:AddItem(specPreRaid, "252482", LBIS.L["Head"], "Alt") --Blue Suede Hat
    LBIS:AddItem(specPreRaid, "252485", LBIS.L["Head"], "Alt") --Warbear Helm
    LBIS:AddItem(specPreRaid, "11925", LBIS.L["Head"], "Alt") --Ghostshroud
    LBIS:AddItem(specPreRaid, "11735", LBIS.L["Head"], "Alt") --Ragefury Eyepatch
    LBIS:AddItem(specPreRaid, "226801", LBIS.L["Head"], "Alt") --Feralheart Faceguard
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
    LBIS:AddItem(specPreRaid, "272698", LBIS.L["Back"], "Alt") --Premier Sergeant's Cloak
    LBIS:AddItem(specPreRaid, "20068", LBIS.L["Back"], "Alt") --Deathguard's Cloak
    LBIS:AddItem(specPreRaid, "272578", LBIS.L["Back"], "Alt") --Premier Sergeant's Cloak
    LBIS:AddItem(specPreRaid, "252484", LBIS.L["Chest"], "BIS") --Timbermaw Tunic
    LBIS:AddItem(specPreRaid, "252483", LBIS.L["Chest"], "Alt") --Dawn Armor
    LBIS:AddItem(specPreRaid, "12757", LBIS.L["Chest"], "Alt") --Breastplate of Bloodthirst
    LBIS:AddItem(specPreRaid, "226795", LBIS.L["Chest"], "Alt") --Feralheart Tunic
    LBIS:AddItem(specPreRaid, "287020", LBIS.L["Chest"], "Alt") --Defias Enforcer's Chest
    LBIS:AddItem(specPreRaid, "16721", LBIS.L["Chest"], "Alt") --Shadowcraft Tunic
    LBIS:AddItem(specPreRaid, "19587", LBIS.L["Wrist"], "BIS") --Forest Stalker's Bracers
    LBIS:AddItem(specPreRaid, "18375", LBIS.L["Wrist"], "Alt") --Bracers of the Eclipse
    LBIS:AddItem(specPreRaid, "13120", LBIS.L["Wrist"], "Alt") --Deepfury Bracers
    LBIS:AddItem(specPreRaid, "22204", LBIS.L["Wrist"], "Alt") --Wristguards of Renown
    LBIS:AddItem(specPreRaid, "226788", LBIS.L["Wrist"], "Alt") --Feralheart Bands
    LBIS:AddItem(specPreRaid, "252539", LBIS.L["Wrist"], "Alt") --Prowler's Leather Bracers
    LBIS:AddItem(specPreRaid, "271948", LBIS.L["Hands"], "BIS") --Theramore Gloves
    LBIS:AddItem(specPreRaid, "272099", LBIS.L["Hands"], "Alt") --Raider Gloves
    LBIS:AddItem(specPreRaid, "19049", LBIS.L["Hands"], "Alt") --Timbermaw Brawlers
    LBIS:AddItem(specPreRaid, "21319", LBIS.L["Hands"], "Alt") --Gloves of the Pathfinder
    LBIS:AddItem(specPreRaid, "226793", LBIS.L["Hands"], "Alt") --Feralheart Fists
    LBIS:AddItem(specPreRaid, "16712", LBIS.L["Hands"], "Alt") --Shadowcraft Gloves
    LBIS:AddItem(specPreRaid, "252548", LBIS.L["Hands"], "Alt") --Skulker's Leather Gauntlets
    LBIS:AddItem(specPreRaid, "272396", LBIS.L["Waist"], "BIS") --Shifter's Belt
    LBIS:AddItem(specPreRaid, "13252", LBIS.L["Waist"], "Alt") --Cloudrunner Girdle
    LBIS:AddItem(specPreRaid, "252474", LBIS.L["Waist"], "Alt") --Skulker's Leather Waistguard
    LBIS:AddItem(specPreRaid, "260196", LBIS.L["Waist"], "Alt") --Belt of Shadows
    LBIS:AddItem(specPreRaid, "226789", LBIS.L["Waist"], "Alt") --Feralheart Girdle
    LBIS:AddItem(specPreRaid, "252473", LBIS.L["Waist"], "Alt") --Prowler's Leather Waistguard
    LBIS:AddItem(specPreRaid, "15065", LBIS.L["Legs"], "BIS") --Warbear Woolies
    LBIS:AddItem(specPreRaid, "22749", LBIS.L["Legs"], "Alt") --Sentinel's Leather Pants
    LBIS:AddItem(specPreRaid, "18736", LBIS.L["Legs"], "Alt") --Plaguehound Leggings
    LBIS:AddItem(specPreRaid, "8300", LBIS.L["Legs"], "Alt") --Traveler's Leggings
    LBIS:AddItem(specPreRaid, "9652", LBIS.L["Legs"], "Alt") --Gryphon Rider's Leggings
    LBIS:AddItem(specPreRaid, "8262", LBIS.L["Legs"], "Alt") --Serpentskin Leggings
    LBIS:AddItem(specPreRaid, "22740", LBIS.L["Legs"], "Alt") --Outrider's Leather Pants
    LBIS:AddItem(specPreRaid, "12553", LBIS.L["Feet"], "BIS") --Swiftwalker Boots
    LBIS:AddItem(specPreRaid, "16711", LBIS.L["Feet"], "Alt") --Shadowcraft Boots
    LBIS:AddItem(specPreRaid, "252469", LBIS.L["Feet"], "Alt") --Skulker's Leather Boots
    LBIS:AddItem(specPreRaid, "252468", LBIS.L["Feet"], "Alt") --Prowler's Leather Boots
    LBIS:AddItem(specPreRaid, "12470", LBIS.L["Feet"], "Alt") --Sandstalker Ankleguards
    LBIS:AddItem(specPreRaid, "226794", LBIS.L["Feet"], "Alt") --Feralheart Walkers
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "BIS") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "Alt") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "22340", LBIS.L["Neck"], "Alt") --Pendant of Celerity
    LBIS:AddItem(specPreRaid, "13089", LBIS.L["Neck"], "Alt") --Skibi's Pendant
    LBIS:AddItem(specPreRaid, "22150", LBIS.L["Neck"], "Alt") --Beads of Ogre Might
    LBIS:AddItem(specPreRaid, "277202", LBIS.L["Neck"], "Alt") --Artifact Seeker's Pendant
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "BIS") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "19514", LBIS.L["Ring"], "Alt") --Protector's Band
    LBIS:AddItem(specPreRaid, "22255", LBIS.L["Ring"], "Alt") --Magma Forged Band
    LBIS:AddItem(specPreRaid, "284282", LBIS.L["Ring"], "Alt") --Queen Guard's Royal Seal
    LBIS:AddItem(specPreRaid, "2246", LBIS.L["Ring"], "Alt") --Myrmidon's Signet
    LBIS:AddItem(specPreRaid, "12548", LBIS.L["Ring"], "Alt") --Magni's Will
    LBIS:AddItem(specPreRaid, "19510", LBIS.L["Ring"], "Alt") --Legionnaire's Band
    LBIS:AddItem(specPreRaid, "18500", LBIS.L["Ring"], "Alt") --Tarnished Elven Ring
    LBIS:AddItem(specPreRaid, "280065", LBIS.L["Trinket"], "BIS") --Behemoth Bones
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "19289", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specPreRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specPreRaid, "270275", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Medallion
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
end
