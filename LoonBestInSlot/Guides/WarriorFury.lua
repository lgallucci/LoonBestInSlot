function LBIS:LoadWarriorFury()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Warrior"], LBIS.L["Fury"], LBIS.L["PreRaid"])
    local specRaid = LBIS:RegisterSpec(LBIS.L["Warrior"], LBIS.L["Fury"], LBIS.L["Raid"])

    LBIS:AddEnchant(specPreRaid, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "20010", LBIS.L["Wrist"]) --Enchant Bracer - Superior Strength
    LBIS:AddEnchant(specPreRaid, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(specPreRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility
    LBIS:AddEnchant(specPreRaid, "1249019", LBIS.L["Neck"]) --Enchant Necklace - Strength
    LBIS:AddEnchant(specPreRaid, "20034", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(specRaid, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specRaid, "20010", LBIS.L["Wrist"]) --Enchant Bracer - Superior Strength
    LBIS:AddEnchant(specRaid, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(specRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility
    LBIS:AddEnchant(specRaid, "1249019", LBIS.L["Neck"]) --Enchant Necklace - Strength
    LBIS:AddEnchant(specRaid, "20034", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Crusader

    LBIS:AddItem(specPreRaid, "12640", LBIS.L["Head"], "BIS") --Lionheart Helm
    LBIS:AddItem(specPreRaid, "20521", LBIS.L["Head"], "Alt") --Fury Visor
    LBIS:AddItem(specPreRaid, "12587", LBIS.L["Head"], "Alt") --Eye of Rend
    LBIS:AddItem(specPreRaid, "13404", LBIS.L["Head"], "Alt") --Mask of the Unforgiven
    LBIS:AddItem(specPreRaid, "250599", LBIS.L["Head"], "Alt") --Stalwart Helm
    LBIS:AddItem(specPreRaid, "13359", LBIS.L["Head"], "Alt") --Crown of Tyranny
    LBIS:AddItem(specPreRaid, "20134", LBIS.L["Head"], "Alt") --Skyfury Helm
    LBIS:AddItem(specPreRaid, "271956", LBIS.L["Shoulder"], "BIS") --Theramore Epaulets
    LBIS:AddItem(specPreRaid, "272105", LBIS.L["Shoulder"], "Alt") --Darkspear Pauldrons
    LBIS:AddItem(specPreRaid, "20057", LBIS.L["Shoulder"], "Alt") --Highlander's Plate Spaulders
    LBIS:AddItem(specPreRaid, "12927", LBIS.L["Shoulder"], "Alt") --Truestrike Shoulders
    LBIS:AddItem(specPreRaid, "22241", LBIS.L["Shoulder"], "Alt") --Dark Warder's Pauldrons
    LBIS:AddItem(specPreRaid, "14503", LBIS.L["Shoulder"], "Alt") --Death's Clutch
    LBIS:AddItem(specPreRaid, "287022", LBIS.L["Shoulder"], "Alt") --Spaulders of Containment
    LBIS:AddItem(specPreRaid, "20212", LBIS.L["Shoulder"], "Alt") --Defiler's Plate Spaulders
    LBIS:AddItem(specPreRaid, "272414", LBIS.L["Back"], "BIS") --Howler's Furs
    LBIS:AddItem(specPreRaid, "20073", LBIS.L["Back"], "Alt") --Cloak of the Honor Guard
    LBIS:AddItem(specPreRaid, "13340", LBIS.L["Back"], "Alt") --Cape of the Black Baron
    LBIS:AddItem(specPreRaid, "22337", LBIS.L["Back"], "Alt") --Shroud of Domination
    LBIS:AddItem(specPreRaid, "11626", LBIS.L["Back"], "Alt") --Blackveil Cape
    LBIS:AddItem(specPreRaid, "18328", LBIS.L["Back"], "Alt") --Shadewood Cloak
    LBIS:AddItem(specPreRaid, "20068", LBIS.L["Back"], "Alt") --Deathguard's Cloak
    LBIS:AddItem(specPreRaid, "252484", LBIS.L["Chest"], "BIS") --Timbermaw Tunic
    LBIS:AddItem(specPreRaid, "252483", LBIS.L["Chest"], "Alt") --Dawn Armor
    LBIS:AddItem(specPreRaid, "12757", LBIS.L["Chest"], "Alt") --Breastplate of Bloodthirst
    LBIS:AddItem(specPreRaid, "11726", LBIS.L["Chest"], "Alt") --Savage Gladiator Chain
    LBIS:AddItem(specPreRaid, "226862", LBIS.L["Chest"], "Alt") --Breastplate of Heroism
    LBIS:AddItem(specPreRaid, "15141", LBIS.L["Chest"], "Alt") --Onyxia Scale Breastplate
    LBIS:AddItem(specPreRaid, "12936", LBIS.L["Wrist"], "BIS") --Battleborn Armbraces
    LBIS:AddItem(specPreRaid, "19578", LBIS.L["Wrist"], "Alt") --Berserker Bracers
    LBIS:AddItem(specPreRaid, "13400", LBIS.L["Wrist"], "Alt") --Vambraces of the Sadist
    LBIS:AddItem(specPreRaid, "280061", LBIS.L["Wrist"], "Alt") --Spike Crested Bracers
    LBIS:AddItem(specPreRaid, "18375", LBIS.L["Wrist"], "Alt") --Bracers of the Eclipse
    LBIS:AddItem(specPreRaid, "18533", LBIS.L["Wrist"], "Alt") --Gordok Bracers of Power
    LBIS:AddItem(specPreRaid, "15063", LBIS.L["Hands"], "BIS") --Devilsaur Gauntlets
    LBIS:AddItem(specPreRaid, "271940", LBIS.L["Hands"], "Alt") --Theramore Gauntlets
    LBIS:AddItem(specPreRaid, "226861", LBIS.L["Hands"], "Alt") --Gauntlets of Heroism
    LBIS:AddItem(specPreRaid, "18722", LBIS.L["Hands"], "Alt") --Death Grips
    LBIS:AddItem(specPreRaid, "19049", LBIS.L["Hands"], "Alt") --Timbermaw Brawlers
    LBIS:AddItem(specPreRaid, "13162", LBIS.L["Hands"], "Alt") --Reiver Claws
    LBIS:AddItem(specPreRaid, "272095", LBIS.L["Hands"], "Alt") --Raider Gauntlets
    LBIS:AddItem(specPreRaid, "272403", LBIS.L["Waist"], "BIS") --Valiant's Waistguard
    LBIS:AddItem(specPreRaid, "20041", LBIS.L["Waist"], "Alt") --Highlander's Plate Girdle
    LBIS:AddItem(specPreRaid, "13959", LBIS.L["Waist"], "Alt") --Omokk's Girth Restrainer
    LBIS:AddItem(specPreRaid, "22232", LBIS.L["Waist"], "Alt") --Marksman's Girdle
    LBIS:AddItem(specPreRaid, "13142", LBIS.L["Waist"], "Alt") --Brigam Girdle
    LBIS:AddItem(specPreRaid, "13252", LBIS.L["Waist"], "Alt") --Cloudrunner Girdle
    LBIS:AddItem(specPreRaid, "20204", LBIS.L["Waist"], "Alt") --Defiler's Plate Girdle
    LBIS:AddItem(specPreRaid, "15062", LBIS.L["Legs"], "BIS") --Devilsaur Leggings
    LBIS:AddItem(specPreRaid, "22672", LBIS.L["Legs"], "Alt") --Sentinel's Plate Legguards
    LBIS:AddItem(specPreRaid, "14554", LBIS.L["Legs"], "Alt") --Cloudkeeper Legplates
    LBIS:AddItem(specPreRaid, "13498", LBIS.L["Legs"], "Alt") --Handcrafted Mastersmith Leggings
    LBIS:AddItem(specPreRaid, "15065", LBIS.L["Legs"], "Alt") --Warbear Woolies
    LBIS:AddItem(specPreRaid, "12963", LBIS.L["Legs"], "Alt") --Blademaster Leggings
    LBIS:AddItem(specPreRaid, "22651", LBIS.L["Legs"], "Alt") --Outrider's Plate Legguards
    LBIS:AddItem(specPreRaid, "226857", LBIS.L["Feet"], "BIS") --Battleboots of Heroism
    LBIS:AddItem(specPreRaid, "14616", LBIS.L["Feet"], "Alt") --Bloodmail Boots
    LBIS:AddItem(specPreRaid, "13967", LBIS.L["Feet"], "Alt") --Windreaver Greaves
    LBIS:AddItem(specPreRaid, "12555", LBIS.L["Feet"], "Alt") --Battlechaser's Greaves
    LBIS:AddItem(specPreRaid, "275618", LBIS.L["Feet"], "Alt") --Scalegut Treaders
    LBIS:AddItem(specPreRaid, "20048", LBIS.L["Feet"], "Alt") --Highlander's Plate Greaves
    LBIS:AddItem(specPreRaid, "20208", LBIS.L["Feet"], "Alt") --Defiler's Plate Greaves
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "BIS") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "Alt") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "22150", LBIS.L["Neck"], "Alt") --Beads of Ogre Might
    LBIS:AddItem(specPreRaid, "276740", LBIS.L["Neck"], "Alt") --Sentimental Locket
    LBIS:AddItem(specPreRaid, "22340", LBIS.L["Neck"], "Alt") --Pendant of Celerity
    LBIS:AddItem(specPreRaid, "277202", LBIS.L["Neck"], "Alt") --Artifact Seeker's Pendant
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "BIS") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "17713", LBIS.L["Ring"], "Alt") --Blackstone Ring
    LBIS:AddItem(specPreRaid, "19514", LBIS.L["Ring"], "Alt") --Protector's Band
    LBIS:AddItem(specPreRaid, "12548", LBIS.L["Ring"], "Alt") --Magni's Will
    LBIS:AddItem(specPreRaid, "284102", LBIS.L["Ring"], "Alt") --Signet of the Soulless Rider
    LBIS:AddItem(specPreRaid, "13098", LBIS.L["Ring"], "Alt") --Painweaver Band
    LBIS:AddItem(specPreRaid, "19510", LBIS.L["Ring"], "Alt") --Legionnaire's Band
    LBIS:AddItem(specPreRaid, "18500", LBIS.L["Ring"], "Alt") --Tarnished Elven Ring
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "19289", LBIS.L["Trinket"], "BIS") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specPreRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specPreRaid, "270275", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Medallion
    LBIS:AddItem(specPreRaid, "19120", LBIS.L["Trinket"], "Alt") --Rune of the Guard Captain
    LBIS:AddItem(specPreRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specPreRaid, "11684", LBIS.L["Main Hand"], "BIS") --Ironfoe
    LBIS:AddItem(specPreRaid, "1728", LBIS.L["Main Hand"], "Alt") --Teebu's Blazing Longsword
    LBIS:AddItem(specPreRaid, "22384", LBIS.L["Main Hand"], "Alt") --Persuader
    LBIS:AddItem(specPreRaid, "6622", LBIS.L["Main Hand"], "Alt") --Sword of Zeal
    LBIS:AddItem(specPreRaid, "2244", LBIS.L["Main Hand"], "Alt") --Krol Blade
    LBIS:AddItem(specPreRaid, "12940", LBIS.L["Main Hand"], "Alt") --Dal'Rend's Sacred Charge
    LBIS:AddItem(specPreRaid, "12590", LBIS.L["Off Hand"], "BIS") --Felstriker
    LBIS:AddItem(specPreRaid, "10847", LBIS.L["Off Hand"], "Alt") --Dragon's Call
    LBIS:AddItem(specPreRaid, "22322", LBIS.L["Off Hand"], "Alt") --The Jaw Breaker
    LBIS:AddItem(specPreRaid, "280012", LBIS.L["Off Hand"], "Alt") --Talon of Tor'Rel
    LBIS:AddItem(specPreRaid, "18392", LBIS.L["Off Hand"], "Alt") --Distracting Dagger
    LBIS:AddItem(specPreRaid, "14555", LBIS.L["Off Hand"], "Alt") --Alcor's Sunrazor
    LBIS:AddItem(specPreRaid, "12651", LBIS.L["Ranged"], "BIS") --Blackcrow
    LBIS:AddItem(specPreRaid, "18323", LBIS.L["Ranged"], "Alt") --Satyr's Bow
    LBIS:AddItem(specPreRaid, "280020", LBIS.L["Ranged"], "Alt") --Deep Jungle Rifle
    LBIS:AddItem(specPreRaid, "2100", LBIS.L["Ranged"], "Alt") --Precisely Calibrated Boomstick
    LBIS:AddItem(specPreRaid, "280083", LBIS.L["Ranged"], "Alt") --Truesight Rifle
    LBIS:AddItem(specPreRaid, "287070", LBIS.L["Ranged"], "Alt") --Skypierce Javelin

    LBIS:AddItem(specRaid, "278488", LBIS.L["Head"], "BIS") --Thaloruun, Crown of the Wild King
    LBIS:AddItem(specRaid, "12640", LBIS.L["Head"], "Alt") --Lionheart Helm
    LBIS:AddItem(specRaid, "280904", LBIS.L["Head"], "Alt") --Helm of Glory
    LBIS:AddItem(specRaid, "278972", LBIS.L["Head"], "Alt") --Hood of Fractured Halls
    LBIS:AddItem(specRaid, "278258", LBIS.L["Head"], "Alt") --Greathelm of the Colossus
    LBIS:AddItem(specRaid, "20521", LBIS.L["Head"], "Alt") --Fury Visor
    LBIS:AddItem(specRaid, "278915", LBIS.L["Shoulder"], "BIS") --Pauldrons of Shattered Summits
    LBIS:AddItem(specRaid, "278297", LBIS.L["Shoulder"], "Alt") --Thundercrest Pauldrons
    LBIS:AddItem(specRaid, "280903", LBIS.L["Shoulder"], "Alt") --Shoulders of Glory
    LBIS:AddItem(specRaid, "278613", LBIS.L["Shoulder"], "Alt") --Pit Lord Pauldrons
    LBIS:AddItem(specRaid, "278660", LBIS.L["Shoulder"], "Alt") --Twin Fang Mantle
    LBIS:AddItem(specRaid, "278968", LBIS.L["Shoulder"], "Alt") --Mantle of Desire
    LBIS:AddItem(specRaid, "18204", LBIS.L["Back"], "BIS") --Eskhandar's Pelt
    LBIS:AddItem(specRaid, "278412", LBIS.L["Back"], "Alt") --Cloak of the Unerring
    LBIS:AddItem(specRaid, "278962", LBIS.L["Back"], "Alt") --Omenfur Pelt
    LBIS:AddItem(specRaid, "278215", LBIS.L["Back"], "Alt") --Drape of the Black Thorn
    LBIS:AddItem(specRaid, "272414", LBIS.L["Back"], "Alt") --Howler's Furs
    LBIS:AddItem(specRaid, "278446", LBIS.L["Back"], "Alt") --Cloak of the Verdant Conclave
    LBIS:AddItem(specRaid, "278509", LBIS.L["Chest"], "BIS") --Vest of the Lightless Sky
    LBIS:AddItem(specRaid, "278935", LBIS.L["Chest"], "Alt") --Scarletfang Vest
    LBIS:AddItem(specRaid, "279486", LBIS.L["Chest"], "Alt") --Dynastic Breastplate
    LBIS:AddItem(specRaid, "252484", LBIS.L["Chest"], "Alt") --Timbermaw Tunic
    LBIS:AddItem(specRaid, "280902", LBIS.L["Chest"], "Alt") --Breastplate of Glory
    LBIS:AddItem(specRaid, "252483", LBIS.L["Chest"], "Alt") --Dawn Armor
    LBIS:AddItem(specRaid, "278948", LBIS.L["Wrist"], "BIS") --Destructive Bindings
    LBIS:AddItem(specRaid, "278685", LBIS.L["Wrist"], "Alt") --Armplates of Dominion
    LBIS:AddItem(specRaid, "278549", LBIS.L["Wrist"], "Alt") --Bracers of Royal Authority
    LBIS:AddItem(specRaid, "278977", LBIS.L["Wrist"], "Alt") --Nightwarden Bindings
    LBIS:AddItem(specRaid, "12936", LBIS.L["Wrist"], "Alt") --Battleborn Armbraces
    LBIS:AddItem(specRaid, "278499", LBIS.L["Wrist"], "Alt") --Kindred Bands
    LBIS:AddItem(specRaid, "278239", LBIS.L["Hands"], "BIS") --Grips of Fading Life
    LBIS:AddItem(specRaid, "278537", LBIS.L["Hands"], "Alt") --Great-Horn Gauntlets
    LBIS:AddItem(specRaid, "279503", LBIS.L["Hands"], "Alt") --Talons of the Iron Raven
    LBIS:AddItem(specRaid, "280209", LBIS.L["Hands"], "Alt") --Gloves of Stolen Divinity
    LBIS:AddItem(specRaid, "280899", LBIS.L["Hands"], "Alt") --Gauntlets of Glory
    LBIS:AddItem(specRaid, "278390", LBIS.L["Hands"], "Alt") --Godhunter Grips
    LBIS:AddItem(specRaid, "278308", LBIS.L["Waist"], "BIS") --Moonsplitter Cord
    LBIS:AddItem(specRaid, "278965", LBIS.L["Waist"], "Alt") --Lover's Guile
    LBIS:AddItem(specRaid, "278303", LBIS.L["Waist"], "Alt") --Shattering Star Girdle
    LBIS:AddItem(specRaid, "279517", LBIS.L["Waist"], "Alt") --Frost Giant Belt
    LBIS:AddItem(specRaid, "279497", LBIS.L["Waist"], "Alt") --Warbelt of the Wildlord
    LBIS:AddItem(specRaid, "278616", LBIS.L["Waist"], "Alt") --Winterhide Cinch
    LBIS:AddItem(specRaid, "278486", LBIS.L["Legs"], "BIS") --Mortal King Legguards
    LBIS:AddItem(specRaid, "22651", LBIS.L["Legs"], "Alt") --Outrider's Plate Legguards
    LBIS:AddItem(specRaid, "22672", LBIS.L["Legs"], "Alt") --Sentinel's Plate Legguards
    LBIS:AddItem(specRaid, "280901", LBIS.L["Legs"], "Alt") --Legplates of Glory
    LBIS:AddItem(specRaid, "278319", LBIS.L["Legs"], "Alt") --Leggings of the White Summit
    LBIS:AddItem(specRaid, "278932", LBIS.L["Legs"], "Alt") --Undertow Legplates
    LBIS:AddItem(specRaid, "278459", LBIS.L["Feet"], "BIS") --Direclaw Greaves
    LBIS:AddItem(specRaid, "280900", LBIS.L["Feet"], "Alt") --Greaves of Glory
    LBIS:AddItem(specRaid, "278211", LBIS.L["Feet"], "Alt") --Grovewalker Treads
    LBIS:AddItem(specRaid, "278930", LBIS.L["Feet"], "Alt") --Stillwater Striders
    LBIS:AddItem(specRaid, "278919", LBIS.L["Feet"], "Alt") --Pulsewalker Boots
    LBIS:AddItem(specRaid, "278961", LBIS.L["Feet"], "Alt") --Earthshaker Sabatons
    LBIS:AddItem(specRaid, "279498", LBIS.L["Neck"], "BIS") --Locket of Forbidden Love
    LBIS:AddItem(specRaid, "18205", LBIS.L["Neck"], "Alt") --Eskhandar's Collar
    LBIS:AddItem(specRaid, "278475", LBIS.L["Neck"], "Alt") --Gorget of Remorse
    LBIS:AddItem(specRaid, "278271", LBIS.L["Neck"], "Alt") --Seed of Unreason
    LBIS:AddItem(specRaid, "278933", LBIS.L["Neck"], "Alt") --Riptide Pendant
    LBIS:AddItem(specRaid, "18404", LBIS.L["Neck"], "Alt") --Onyxia Tooth Pendant
    LBIS:AddItem(specRaid, "280212", LBIS.L["Ring"], "BIS") --Band of Fallen Ambition
    LBIS:AddItem(specRaid, "278311", LBIS.L["Ring"], "BIS") --Ring of Last Light
    LBIS:AddItem(specRaid, "278426", LBIS.L["Ring"], "Alt") --Gloomrunner's Ring
    LBIS:AddItem(specRaid, "272408", LBIS.L["Ring"], "Alt") --Cutthroat's Signet
    LBIS:AddItem(specRaid, "278433", LBIS.L["Ring"], "Alt") --Loop of Lingering Echoes
    LBIS:AddItem(specRaid, "278945", LBIS.L["Ring"], "Alt") --The Uncertain Circle
    LBIS:AddItem(specRaid, "278395", LBIS.L["Ring"], "Alt") --Band of the Bound Wyrm
    LBIS:AddItem(specRaid, "19325", LBIS.L["Ring"], "Alt") --Don Julio's Band
    LBIS:AddItem(specRaid, "278921", LBIS.L["Ring"], "Alt") --Ring of Violet Diamonds
    LBIS:AddItem(specRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specRaid, "19289", LBIS.L["Trinket"], "BIS") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specRaid, "19120", LBIS.L["Trinket"], "Alt") --Rune of the Guard Captain
    LBIS:AddItem(specRaid, "270275", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Medallion
    LBIS:AddItem(specRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specRaid, "17068", LBIS.L["Main Hand"], "BIS") --Deathbringer
    LBIS:AddItem(specRaid, "11684", LBIS.L["Main Hand"], "Alt") --Ironfoe
    LBIS:AddItem(specRaid, "278218", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Rumination
    LBIS:AddItem(specRaid, "278555", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Deepscar Knucklebreaker
    LBIS:AddItem(specRaid, "17075", LBIS.L["Main Hand"], "Alt") --Vis'kag the Bloodletter
    LBIS:AddItem(specRaid, "278224", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Yjn'raathma, Sword of the Still Wind
    LBIS:AddItem(specRaid, "18202", LBIS.L["Off Hand"], "BIS") --Eskhandar's Left Claw
    LBIS:AddItem(specRaid, "278220", LBIS.L["Off Hand"], "Alt") --Stormwraith's Talon
    LBIS:AddItem(specRaid, "278447", LBIS.L["Off Hand"], "Alt") --Sacred Glade Talwar
    LBIS:AddItem(specRaid, "278666", LBIS.L["Ranged"], "BIS") --Crystalstring Hornbow
    LBIS:AddItem(specRaid, "278260", LBIS.L["Ranged"], "Alt") --Wraithfang Knives
    LBIS:AddItem(specRaid, "18323", LBIS.L["Ranged"], "Alt") --Satyr's Bow
    LBIS:AddItem(specRaid, "12651", LBIS.L["Ranged"], "Alt") --Blackcrow
    LBIS:AddItem(specRaid, "280020", LBIS.L["Ranged"], "Alt") --Deep Jungle Rifle
    LBIS:AddItem(specRaid, "228165", LBIS.L["Ranged"], "Alt") --Dragonslayer's Javelin
end
