function LBIS:LoadRogueSubtlety()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Rogue"], LBIS.L["Subtlety"], LBIS.L["PreRaid"])
    local specRaid = LBIS:RegisterSpec(LBIS.L["Rogue"], LBIS.L["Subtlety"], LBIS.L["Raid"])

    LBIS:AddEnchant(specPreRaid, "15402", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Agility)
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(specPreRaid, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(specPreRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility
    LBIS:AddEnchant(specPreRaid, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(specPreRaid, "20034", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(specRaid, "15402", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Agility)
    LBIS:AddEnchant(specRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specRaid, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(specRaid, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(specRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility
    LBIS:AddEnchant(specRaid, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(specRaid, "20034", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(specRaid, "23800", LBIS.L["Off Hand"]) --Enchant Weapon - Agility

    LBIS:AddItem(specPreRaid, "226829", LBIS.L["Head"], "BIS") --Darkmantle Cap
    LBIS:AddItem(specPreRaid, "19984", LBIS.L["Head"], "Alt") --Ebon Mask
    LBIS:AddItem(specPreRaid, "12587", LBIS.L["Head"], "Alt") --Eye of Rend
    LBIS:AddItem(specPreRaid, "11735", LBIS.L["Head"], "Alt") --Ragefury Eyepatch
    LBIS:AddItem(specPreRaid, "13404", LBIS.L["Head"], "Alt") --Mask of the Unforgiven
    LBIS:AddItem(specPreRaid, "252482", LBIS.L["Head"], "Alt") --Blue Suede Hat
    LBIS:AddItem(specPreRaid, "226826", LBIS.L["Shoulder"], "BIS") --Darkmantle Spaulders
    LBIS:AddItem(specPreRaid, "271955", LBIS.L["Shoulder"], "Alt") --Theramore Pauldrons
    LBIS:AddItem(specPreRaid, "272105", LBIS.L["Shoulder"], "Alt") --Darkspear Pauldrons
    LBIS:AddItem(specPreRaid, "20059", LBIS.L["Shoulder"], "Alt") --Highlander's Leather Shoulders
    LBIS:AddItem(specPreRaid, "20194", LBIS.L["Shoulder"], "Alt") --Defiler's Leather Shoulders
    LBIS:AddItem(specPreRaid, "12927", LBIS.L["Shoulder"], "Alt") --Truestrike Shoulders
    LBIS:AddItem(specPreRaid, "13340", LBIS.L["Back"], "BIS") --Cape of the Black Baron
    LBIS:AddItem(specPreRaid, "272414", LBIS.L["Back"], "Alt") --Howler's Furs
    LBIS:AddItem(specPreRaid, "20068", LBIS.L["Back"], "Alt") --Deathguard's Cloak
    LBIS:AddItem(specPreRaid, "20073", LBIS.L["Back"], "Alt") --Cloak of the Honor Guard
    LBIS:AddItem(specPreRaid, "11626", LBIS.L["Back"], "Alt") --Blackveil Cape
    LBIS:AddItem(specPreRaid, "22269", LBIS.L["Back"], "Alt") --Shadow Prowler's Cloak
    LBIS:AddItem(specPreRaid, "252483", LBIS.L["Chest"], "BIS") --Dawn Armor
    LBIS:AddItem(specPreRaid, "252484", LBIS.L["Chest"], "Alt") --Timbermaw Tunic
    LBIS:AddItem(specPreRaid, "12757", LBIS.L["Chest"], "Alt") --Breastplate of Bloodthirst
    LBIS:AddItem(specPreRaid, "226825", LBIS.L["Chest"], "Alt") --Darkmantle Tunic
    LBIS:AddItem(specPreRaid, "16721", LBIS.L["Chest"], "Alt") --Shadowcraft Tunic
    LBIS:AddItem(specPreRaid, "12603", LBIS.L["Chest"], "Alt") --Nightbrace Tunic
    LBIS:AddItem(specPreRaid, "226830", LBIS.L["Wrist"], "BIS") --Darkmantle Bracers
    LBIS:AddItem(specPreRaid, "19587", LBIS.L["Wrist"], "Alt") --Forest Stalker's Bracers
    LBIS:AddItem(specPreRaid, "18375", LBIS.L["Wrist"], "Alt") --Bracers of the Eclipse
    LBIS:AddItem(specPreRaid, "13120", LBIS.L["Wrist"], "Alt") --Deepfury Bracers
    LBIS:AddItem(specPreRaid, "22204", LBIS.L["Wrist"], "Alt") --Wristguards of Renown
    LBIS:AddItem(specPreRaid, "16710", LBIS.L["Wrist"], "Alt") --Shadowcraft Bracers
    LBIS:AddItem(specPreRaid, "15063", LBIS.L["Hands"], "BIS") --Devilsaur Gauntlets
    LBIS:AddItem(specPreRaid, "271948", LBIS.L["Hands"], "Alt") --Theramore Gloves
    LBIS:AddItem(specPreRaid, "272099", LBIS.L["Hands"], "Alt") --Raider Gloves
    LBIS:AddItem(specPreRaid, "19049", LBIS.L["Hands"], "Alt") --Timbermaw Brawlers
    LBIS:AddItem(specPreRaid, "226828", LBIS.L["Hands"], "Alt") --Darkmantle Grips
    LBIS:AddItem(specPreRaid, "14640", LBIS.L["Hands"], "Alt") --Cadaverous Gloves
    LBIS:AddItem(specPreRaid, "272395", LBIS.L["Waist"], "BIS") --Assassin's Waistguard
    LBIS:AddItem(specPreRaid, "20045", LBIS.L["Waist"], "Alt") --Highlander's Leather Girdle
    LBIS:AddItem(specPreRaid, "20190", LBIS.L["Waist"], "Alt") --Defiler's Leather Girdle
    LBIS:AddItem(specPreRaid, "226832", LBIS.L["Waist"], "Alt") --Darkmantle Belt
    LBIS:AddItem(specPreRaid, "13252", LBIS.L["Waist"], "Alt") --Cloudrunner Girdle
    LBIS:AddItem(specPreRaid, "252474", LBIS.L["Waist"], "Alt") --Skulker's Leather Waistguard
    LBIS:AddItem(specPreRaid, "15062", LBIS.L["Legs"], "BIS") --Devilsaur Leggings
    LBIS:AddItem(specPreRaid, "22740", LBIS.L["Legs"], "Alt") --Outrider's Leather Pants
    LBIS:AddItem(specPreRaid, "22749", LBIS.L["Legs"], "Alt") --Sentinel's Leather Pants
    LBIS:AddItem(specPreRaid, "18736", LBIS.L["Legs"], "Alt") --Plaguehound Leggings
    LBIS:AddItem(specPreRaid, "15065", LBIS.L["Legs"], "Alt") --Warbear Woolies
    LBIS:AddItem(specPreRaid, "12963", LBIS.L["Legs"], "Alt") --Blademaster Leggings
    LBIS:AddItem(specPreRaid, "226831", LBIS.L["Feet"], "BIS") --Darkmantle Footpads
    LBIS:AddItem(specPreRaid, "12553", LBIS.L["Feet"], "Alt") --Swiftwalker Boots
    LBIS:AddItem(specPreRaid, "16711", LBIS.L["Feet"], "Alt") --Shadowcraft Boots
    LBIS:AddItem(specPreRaid, "280078", LBIS.L["Feet"], "Alt") --Apprentice's Protective Treads
    LBIS:AddItem(specPreRaid, "13210", LBIS.L["Feet"], "Alt") --Pads of the Dread Wolf
    LBIS:AddItem(specPreRaid, "12470", LBIS.L["Feet"], "Alt") --Sandstalker Ankleguards
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "BIS") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "Alt") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "22150", LBIS.L["Neck"], "Alt") --Beads of Ogre Might
    LBIS:AddItem(specPreRaid, "22340", LBIS.L["Neck"], "Alt") --Pendant of Celerity
    LBIS:AddItem(specPreRaid, "11933", LBIS.L["Neck"], "Alt") --Imperial Jewel
    LBIS:AddItem(specPreRaid, "13089", LBIS.L["Neck"], "Alt") --Skibi's Pendant
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "BIS") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "17713", LBIS.L["Ring"], "Alt") --Blackstone Ring
    LBIS:AddItem(specPreRaid, "18500", LBIS.L["Ring"], "Alt") --Tarnished Elven Ring
    LBIS:AddItem(specPreRaid, "19510", LBIS.L["Ring"], "Alt") --Legionnaire's Band
    LBIS:AddItem(specPreRaid, "19514", LBIS.L["Ring"], "Alt") --Protector's Band
    LBIS:AddItem(specPreRaid, "13098", LBIS.L["Ring"], "Alt") --Painweaver Band
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "19289", LBIS.L["Trinket"], "BIS") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specPreRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specPreRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specPreRaid, "19120", LBIS.L["Trinket"], "Alt") --Rune of the Guard Captain
    LBIS:AddItem(specPreRaid, "12590", LBIS.L["Main Hand"], "BIS") --Felstriker
    LBIS:AddItem(specPreRaid, "1728", LBIS.L["Main Hand"], "Alt") --Teebu's Blazing Longsword
    LBIS:AddItem(specPreRaid, "22384", LBIS.L["Main Hand"], "Alt") --Persuader
    LBIS:AddItem(specPreRaid, "12783", LBIS.L["Main Hand"], "Alt") --Heartseeker
    LBIS:AddItem(specPreRaid, "6622", LBIS.L["Main Hand"], "Alt") --Sword of Zeal
    LBIS:AddItem(specPreRaid, "10847", LBIS.L["Main Hand"], "Alt") --Dragon's Call
    LBIS:AddItem(specPreRaid, "18392", LBIS.L["Off Hand"], "BIS") --Distracting Dagger
    LBIS:AddItem(specPreRaid, "13368", LBIS.L["Off Hand"], "Alt") --Bonescraper
    LBIS:AddItem(specPreRaid, "14555", LBIS.L["Off Hand"], "Alt") --Alcor's Sunrazor
    LBIS:AddItem(specPreRaid, "14024", LBIS.L["Off Hand"], "Alt") --Frightalon
    LBIS:AddItem(specPreRaid, "280021", LBIS.L["Off Hand"], "Alt") --Tooth of the Matriarch
    LBIS:AddItem(specPreRaid, "5267", LBIS.L["Off Hand"], "Alt") --Scarlet Kris
    LBIS:AddItem(specPreRaid, "2100", LBIS.L["Ranged"], "BIS") --Precisely Calibrated Boomstick
    LBIS:AddItem(specPreRaid, "280020", LBIS.L["Ranged"], "Alt") --Deep Jungle Rifle
    LBIS:AddItem(specPreRaid, "12653", LBIS.L["Ranged"], "Alt") --Riphook
    LBIS:AddItem(specPreRaid, "18323", LBIS.L["Ranged"], "Alt") --Satyr's Bow
    LBIS:AddItem(specPreRaid, "12651", LBIS.L["Ranged"], "Alt") --Blackcrow
    LBIS:AddItem(specPreRaid, "18680", LBIS.L["Ranged"], "Alt") --Ancient Bone Bow

    LBIS:AddItem(specRaid, "278488", LBIS.L["Head"], "BIS") --Thaloruun, Crown of the Wild King
    LBIS:AddItem(specRaid, "278237", LBIS.L["Head"], "Alt") --Mask of Festering Madness
    LBIS:AddItem(specRaid, "278972", LBIS.L["Head"], "Alt") --Hood of Fractured Halls
    LBIS:AddItem(specRaid, "280877", LBIS.L["Head"], "Alt") --Grimstitch Mask
    LBIS:AddItem(specRaid, "226829", LBIS.L["Head"], "Alt") --Darkmantle Cap
    LBIS:AddItem(specRaid, "19984", LBIS.L["Head"], "Alt") --Ebon Mask
    LBIS:AddItem(specRaid, "280876", LBIS.L["Shoulder"], "BIS") --Grimstitch Spaulders
    LBIS:AddItem(specRaid, "271955", LBIS.L["Shoulder"], "Alt") --Theramore Pauldrons
    LBIS:AddItem(specRaid, "272105", LBIS.L["Shoulder"], "Alt") --Darkspear Pauldrons
    LBIS:AddItem(specRaid, "20059", LBIS.L["Shoulder"], "Alt") --Highlander's Leather Shoulders
    LBIS:AddItem(specRaid, "20194", LBIS.L["Shoulder"], "Alt") --Defiler's Leather Shoulders
    LBIS:AddItem(specRaid, "278660", LBIS.L["Shoulder"], "Alt") --Twin Fang Mantle
    LBIS:AddItem(specRaid, "278259", LBIS.L["Back"], "BIS") --Phantom Commander Cloak
    LBIS:AddItem(specRaid, "278215", LBIS.L["Back"], "Alt") --Drape of the Black Thorn
    LBIS:AddItem(specRaid, "18204", LBIS.L["Back"], "Alt") --Eskhandar's Pelt
    LBIS:AddItem(specRaid, "13340", LBIS.L["Back"], "Alt") --Cape of the Black Baron
    LBIS:AddItem(specRaid, "278962", LBIS.L["Back"], "Alt") --Omenfur Pelt
    LBIS:AddItem(specRaid, "20068", LBIS.L["Back"], "Alt") --Deathguard's Cloak
    LBIS:AddItem(specRaid, "280879", LBIS.L["Chest"], "BIS") --Grimstitch Chestpiece
    LBIS:AddItem(specRaid, "278935", LBIS.L["Chest"], "Alt") --Scarletfang Vest
    LBIS:AddItem(specRaid, "278509", LBIS.L["Chest"], "Alt") --Vest of the Lightless Sky
    LBIS:AddItem(specRaid, "252483", LBIS.L["Chest"], "Alt") --Dawn Armor
    LBIS:AddItem(specRaid, "252484", LBIS.L["Chest"], "Alt") --Timbermaw Tunic
    LBIS:AddItem(specRaid, "12757", LBIS.L["Chest"], "Alt") --Breastplate of Bloodthirst
    LBIS:AddItem(specRaid, "278948", LBIS.L["Wrist"], "BIS") --Destructive Bindings
    LBIS:AddItem(specRaid, "278977", LBIS.L["Wrist"], "Alt") --Nightwarden Bindings
    LBIS:AddItem(specRaid, "278502", LBIS.L["Wrist"], "Alt") --Stillwind's Bindings
    LBIS:AddItem(specRaid, "278435", LBIS.L["Wrist"], "Alt") --Bands of the Abyss
    LBIS:AddItem(specRaid, "19587", LBIS.L["Wrist"], "Alt") --Forest Stalker's Bracers
    LBIS:AddItem(specRaid, "18375", LBIS.L["Wrist"], "Alt") --Bracers of the Eclipse
    LBIS:AddItem(specRaid, "280875", LBIS.L["Hands"], "BIS") --Grimstitch Gloves
    LBIS:AddItem(specRaid, "280209", LBIS.L["Hands"], "Alt") --Gloves of Stolen Divinity
    LBIS:AddItem(specRaid, "279503", LBIS.L["Hands"], "Alt") --Talons of the Iron Raven
    LBIS:AddItem(specRaid, "271948", LBIS.L["Hands"], "Alt") --Theramore Gloves
    LBIS:AddItem(specRaid, "272099", LBIS.L["Hands"], "Alt") --Raider Gloves
    LBIS:AddItem(specRaid, "278390", LBIS.L["Hands"], "Alt") --Godhunter Grips
    LBIS:AddItem(specRaid, "278308", LBIS.L["Waist"], "BIS") --Moonsplitter Cord
    LBIS:AddItem(specRaid, "278965", LBIS.L["Waist"], "Alt") --Lover's Guile
    LBIS:AddItem(specRaid, "272395", LBIS.L["Waist"], "Alt") --Assassin's Waistguard
    LBIS:AddItem(specRaid, "20045", LBIS.L["Waist"], "Alt") --Highlander's Leather Girdle
    LBIS:AddItem(specRaid, "20190", LBIS.L["Waist"], "Alt") --Defiler's Leather Girdle
    LBIS:AddItem(specRaid, "278497", LBIS.L["Waist"], "Alt") --Cord of Ancient Burden
    LBIS:AddItem(specRaid, "280872", LBIS.L["Legs"], "BIS") --Grimstitch Pants
    LBIS:AddItem(specRaid, "278294", LBIS.L["Legs"], "Alt") --Dusksong Dungarees
    LBIS:AddItem(specRaid, "18736", LBIS.L["Legs"], "Alt") --Plaguehound Leggings
    LBIS:AddItem(specRaid, "15062", LBIS.L["Legs"], "Alt") --Devilsaur Leggings
    LBIS:AddItem(specRaid, "22740", LBIS.L["Legs"], "Alt") --Outrider's Leather Pants
    LBIS:AddItem(specRaid, "22749", LBIS.L["Legs"], "Alt") --Sentinel's Leather Pants
    LBIS:AddItem(specRaid, "280878", LBIS.L["Feet"], "BIS") --Grimstitch Boots
    LBIS:AddItem(specRaid, "278930", LBIS.L["Feet"], "Alt") --Stillwater Striders
    LBIS:AddItem(specRaid, "278480", LBIS.L["Feet"], "Alt") --Foreststalker Treads
    LBIS:AddItem(specRaid, "278211", LBIS.L["Feet"], "Alt") --Grovewalker Treads
    LBIS:AddItem(specRaid, "278503", LBIS.L["Feet"], "Alt") --Boots of Hidden Tracks
    LBIS:AddItem(specRaid, "226831", LBIS.L["Feet"], "Alt") --Darkmantle Footpads
    LBIS:AddItem(specRaid, "279498", LBIS.L["Neck"], "BIS") --Locket of Forbidden Love
    LBIS:AddItem(specRaid, "278271", LBIS.L["Neck"], "Alt") --Seed of Unreason
    LBIS:AddItem(specRaid, "15411", LBIS.L["Neck"], "Alt") --Mark of Fordring
    LBIS:AddItem(specRaid, "18404", LBIS.L["Neck"], "Alt") --Onyxia Tooth Pendant
    LBIS:AddItem(specRaid, "19491", LBIS.L["Neck"], "Alt") --Amulet of the Darkmoon
    LBIS:AddItem(specRaid, "278298", LBIS.L["Neck"], "Alt") --Skywarden Pendant
    LBIS:AddItem(specRaid, "280212", LBIS.L["Ring"], "BIS") --Band of Fallen Ambition
    LBIS:AddItem(specRaid, "278433", LBIS.L["Ring"], "BIS") --Loop of Lingering Echoes
    LBIS:AddItem(specRaid, "278945", LBIS.L["Ring"], "Alt") --The Uncertain Circle
    LBIS:AddItem(specRaid, "278311", LBIS.L["Ring"], "Alt") --Ring of Last Light
    LBIS:AddItem(specRaid, "278426", LBIS.L["Ring"], "Alt") --Gloomrunner's Ring
    LBIS:AddItem(specRaid, "272408", LBIS.L["Ring"], "Alt") --Cutthroat's Signet
    LBIS:AddItem(specRaid, "19510", LBIS.L["Ring"], "Alt") --Legionnaire's Band
    LBIS:AddItem(specRaid, "19325", LBIS.L["Ring"], "Alt") --Don Julio's Band
    LBIS:AddItem(specRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specRaid, "19289", LBIS.L["Trinket"], "BIS") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specRaid, "278939", LBIS.L["Trinket"], "Alt") --The Hanging Thread
    LBIS:AddItem(specRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specRaid, "278218", LBIS.L["Main Hand"], "BIS") --Rumination
    LBIS:AddItem(specRaid, "17068", LBIS.L["Main Hand"], "Alt") --Deathbringer
    LBIS:AddItem(specRaid, "278224", LBIS.L["Main Hand"], "Alt") --Yjn'raathma, Sword of the Still Wind
    LBIS:AddItem(specRaid, "278670", LBIS.L["Main Hand"], "Alt") --Edge of Obsession
    LBIS:AddItem(specRaid, "278555", LBIS.L["Main Hand"], "Alt") --Deepscar Knucklebreaker
    LBIS:AddItem(specRaid, "17075", LBIS.L["Main Hand"], "Alt") --Vis'kag the Bloodletter
    LBIS:AddItem(specRaid, "18202", LBIS.L["Off Hand"], "BIS") --Eskhandar's Left Claw
    LBIS:AddItem(specRaid, "278461", LBIS.L["Off Hand"], "Alt") --Secare'alas, Edge of Shattering Skies
    LBIS:AddItem(specRaid, "278447", LBIS.L["Off Hand"], "Alt") --Sacred Glade Talwar
    LBIS:AddItem(specRaid, "13368", LBIS.L["Off Hand"], "Alt") --Bonescraper
    LBIS:AddItem(specRaid, "278220", LBIS.L["Off Hand"], "Alt") --Stormwraith's Talon
    LBIS:AddItem(specRaid, "280207", LBIS.L["Off Hand"], "Alt") --Amalgamation Splitter
    LBIS:AddItem(specRaid, "278666", LBIS.L["Ranged"], "BIS") --Crystalstring Hornbow
    LBIS:AddItem(specRaid, "2100", LBIS.L["Ranged"], "Alt") --Precisely Calibrated Boomstick
    LBIS:AddItem(specRaid, "228165", LBIS.L["Ranged"], "Alt") --Dragonslayer's Javelin
    LBIS:AddItem(specRaid, "12653", LBIS.L["Ranged"], "Alt") --Riphook
    LBIS:AddItem(specRaid, "278260", LBIS.L["Ranged"], "Alt") --Wraithfang Knives
    LBIS:AddItem(specRaid, "280020", LBIS.L["Ranged"], "Alt") --Deep Jungle Rifle
end
