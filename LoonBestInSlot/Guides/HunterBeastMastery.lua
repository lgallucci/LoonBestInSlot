function LBIS:LoadHunterBeastMastery()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Hunter"], LBIS.L["Beast Mastery"], LBIS.L["PreRaid"])
    local specRaid = LBIS:RegisterSpec(LBIS.L["Hunter"], LBIS.L["Beast Mastery"], LBIS.L["Raid"])

    LBIS:AddEnchant(specPreRaid, "15402", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Agility)
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(specPreRaid, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(specPreRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility
    LBIS:AddEnchant(specPreRaid, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(specPreRaid, "27837", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Agility
    LBIS:AddEnchant(specPreRaid, "1306546", LBIS.L["Ranged"]) --SAF-T Ultra Precision Scope
    LBIS:AddEnchant(specRaid, "15402", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Agility)
    LBIS:AddEnchant(specRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specRaid, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(specRaid, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(specRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility
    LBIS:AddEnchant(specRaid, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(specRaid, "27837", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Agility
    LBIS:AddEnchant(specRaid, "1306546", LBIS.L["Ranged"]) --SAF-T Ultra Precision Scope

    LBIS:AddItem(specPreRaid, "252605", LBIS.L["Head"], "BIS") --Black Dragonscale Helm
    LBIS:AddItem(specPreRaid, "18421", LBIS.L["Head"], "Alt") --Backwood Helm
    LBIS:AddItem(specPreRaid, "226887", LBIS.L["Head"], "Alt") --Beastmaster's Cap
    LBIS:AddItem(specPreRaid, "11124", LBIS.L["Head"], "Alt") --Helm of Exile
    LBIS:AddItem(specPreRaid, "17715", LBIS.L["Head"], "Alt") --Eye of Theradras
    LBIS:AddItem(specPreRaid, "16677", LBIS.L["Head"], "Alt") --Beaststalker's Cap
    LBIS:AddItem(specPreRaid, "20134", LBIS.L["Head"], "Alt") --Skyfury Helm
    LBIS:AddItem(specPreRaid, "271956", LBIS.L["Shoulder"], "BIS") --Theramore Epaulets
    LBIS:AddItem(specPreRaid, "272105", LBIS.L["Shoulder"], "Alt") --Darkspear Pauldrons
    LBIS:AddItem(specPreRaid, "20055", LBIS.L["Shoulder"], "Alt") --Highlander's Chain Pauldrons
    LBIS:AddItem(specPreRaid, "18686", LBIS.L["Shoulder"], "Alt") --Bone Golem Shoulders
    LBIS:AddItem(specPreRaid, "18720", LBIS.L["Shoulder"], "Alt") --Shroud of the Nathrezim
    LBIS:AddItem(specPreRaid, "18742", LBIS.L["Shoulder"], "Alt") --Stratholme Militia Shoulderguard
    LBIS:AddItem(specPreRaid, "13116", LBIS.L["Shoulder"], "Alt") --Spaulders of the Unseen
    LBIS:AddItem(specPreRaid, "20158", LBIS.L["Shoulder"], "Alt") --Defiler's Chain Pauldrons
    LBIS:AddItem(specPreRaid, "272414", LBIS.L["Back"], "BIS") --Howler's Furs
    LBIS:AddItem(specPreRaid, "13340", LBIS.L["Back"], "Alt") --Cape of the Black Baron
    LBIS:AddItem(specPreRaid, "18496", LBIS.L["Back"], "Alt") --Heliotrope Cloak
    LBIS:AddItem(specPreRaid, "272698", LBIS.L["Back"], "Alt") --Premier Sergeant's Cloak
    LBIS:AddItem(specPreRaid, "20073", LBIS.L["Back"], "Alt") --Cloak of the Honor Guard
    LBIS:AddItem(specPreRaid, "13122", LBIS.L["Back"], "Alt") --Dark Phantom Cape
    LBIS:AddItem(specPreRaid, "272578", LBIS.L["Back"], "Alt") --Premier Sergeant's Cloak
    LBIS:AddItem(specPreRaid, "20068", LBIS.L["Back"], "Alt") --Deathguard's Cloak
    LBIS:AddItem(specPreRaid, "252483", LBIS.L["Chest"], "BIS") --Dawn Armor
    LBIS:AddItem(specPreRaid, "226886", LBIS.L["Chest"], "Alt") --Beastmaster's Tunic
    LBIS:AddItem(specPreRaid, "12757", LBIS.L["Chest"], "Alt") --Breastplate of Bloodthirst
    LBIS:AddItem(specPreRaid, "15141", LBIS.L["Chest"], "Alt") --Onyxia Scale Breastplate
    LBIS:AddItem(specPreRaid, "16721", LBIS.L["Chest"], "Alt") --Shadowcraft Tunic
    LBIS:AddItem(specPreRaid, "18530", LBIS.L["Chest"], "Alt") --Ogre Forged Hauberk
    LBIS:AddItem(specPreRaid, "16681", LBIS.L["Wrist"], "BIS") --Beaststalker's Bindings
    LBIS:AddItem(specPreRaid, "13135", LBIS.L["Wrist"], "Alt") --Lordly Armguards
    LBIS:AddItem(specPreRaid, "287030", LBIS.L["Wrist"], "Alt") --Blackmaw Bindings
    LBIS:AddItem(specPreRaid, "252570", LBIS.L["Wrist"], "Alt") --Stalker's Mail Bracers
    LBIS:AddItem(specPreRaid, "13120", LBIS.L["Wrist"], "Alt") --Deepfury Bracers
    LBIS:AddItem(specPreRaid, "16710", LBIS.L["Wrist"], "Alt") --Shadowcraft Bracers
    LBIS:AddItem(specPreRaid, "22343", LBIS.L["Hands"], "BIS") --Handguards of Savagery
    LBIS:AddItem(specPreRaid, "8305", LBIS.L["Hands"], "Alt") --Hero's Gauntlets
    LBIS:AddItem(specPreRaid, "271945", LBIS.L["Hands"], "Alt") --Theramore Handwraps
    LBIS:AddItem(specPreRaid, "867", LBIS.L["Hands"], "Alt") --Gloves of Holy Might
    LBIS:AddItem(specPreRaid, "280026", LBIS.L["Hands"], "Alt") --Albinofur Grips
    LBIS:AddItem(specPreRaid, "14551", LBIS.L["Hands"], "Alt") --Edgemaster's Handguards
    LBIS:AddItem(specPreRaid, "272097", LBIS.L["Hands"], "Alt") --Raider Handwraps
    LBIS:AddItem(specPreRaid, "16994", LBIS.L["Hands"], "Alt") --Duskwing Gloves
    LBIS:AddItem(specPreRaid, "272397", LBIS.L["Waist"], "BIS") --Ranger's Belt
    LBIS:AddItem(specPreRaid, "18393", LBIS.L["Waist"], "Alt") --Warpwood Binding
    LBIS:AddItem(specPreRaid, "280011", LBIS.L["Waist"], "Alt") --Deeproar Cord
    LBIS:AddItem(specPreRaid, "20046", LBIS.L["Waist"], "Alt") --Highlander's Lizardhide Girdle
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "Alt") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "22232", LBIS.L["Waist"], "Alt") --Marksman's Girdle
    LBIS:AddItem(specPreRaid, "20171", LBIS.L["Waist"], "Alt") --Defiler's Lizardhide Girdle
    LBIS:AddItem(specPreRaid, "22748", LBIS.L["Legs"], "BIS") --Sentinel's Chain Leggings
    LBIS:AddItem(specPreRaid, "22673", LBIS.L["Legs"], "Alt") --Outrider's Chain Leggings
    LBIS:AddItem(specPreRaid, "18736", LBIS.L["Legs"], "Alt") --Plaguehound Leggings
    LBIS:AddItem(specPreRaid, "16678", LBIS.L["Legs"], "Alt") --Beaststalker's Pants
    LBIS:AddItem(specPreRaid, "18524", LBIS.L["Legs"], "Alt") --Leggings of Destruction
    LBIS:AddItem(specPreRaid, "12903", LBIS.L["Legs"], "Alt") --Legguards of the Chromatic Defier
    LBIS:AddItem(specPreRaid, "226882", LBIS.L["Legs"], "Alt") --Beastmaster's Pants
    LBIS:AddItem(specPreRaid, "13967", LBIS.L["Feet"], "BIS") --Windreaver Greaves
    LBIS:AddItem(specPreRaid, "226881", LBIS.L["Feet"], "Alt") --Beastmaster's Treads
    LBIS:AddItem(specPreRaid, "13402", LBIS.L["Feet"], "Alt") --Timmy's Galoshes
    LBIS:AddItem(specPreRaid, "13284", LBIS.L["Feet"], "Alt") --Swiftdart Battleboots
    LBIS:AddItem(specPreRaid, "11627", LBIS.L["Feet"], "Alt") --Fleetfoot Greaves
    LBIS:AddItem(specPreRaid, "16675", LBIS.L["Feet"], "Alt") --Beaststalker's Boots
    LBIS:AddItem(specPreRaid, "22340", LBIS.L["Neck"], "BIS") --Pendant of Celerity
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "Alt") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "1443", LBIS.L["Neck"], "Alt") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(specPreRaid, "18317", LBIS.L["Neck"], "Alt") --Tempest Talisman
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "Alt") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "14558", LBIS.L["Neck"], "Alt") --Lady Maye's Pendant
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "BIS") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "18314", LBIS.L["Ring"], "Alt") --Ring of Demonic Guile
    LBIS:AddItem(specPreRaid, "22326", LBIS.L["Ring"], "Alt") --Amalgam's Band
    LBIS:AddItem(specPreRaid, "18103", LBIS.L["Ring"], "Alt") --Band of Rumination
    LBIS:AddItem(specPreRaid, "13098", LBIS.L["Ring"], "Alt") --Painweaver Band
    LBIS:AddItem(specPreRaid, "275831", LBIS.L["Ring"], "Alt") --Highfeather Bangle
    LBIS:AddItem(specPreRaid, "275685", LBIS.L["Ring"], "Alt") --Stormwind Intelligence Seal
    LBIS:AddItem(specPreRaid, "18371", LBIS.L["Trinket"], "BIS") --Mindtap Talisman
    LBIS:AddItem(specPreRaid, "11832", LBIS.L["Trinket"], "BIS") --Burst of Knowledge
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "Alt") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "11819", LBIS.L["Trinket"], "Alt") --Second Wind
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specPreRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specPreRaid, "18520", LBIS.L["Main Hand"], "BIS") --Barbarous Blade
    LBIS:AddItem(specPreRaid, "13000", LBIS.L["Main Hand"], "Alt") --Staff of Hale Magefire
    LBIS:AddItem(specPreRaid, "13348", LBIS.L["Main Hand"], "Alt") --Demonshear
    LBIS:AddItem(specPreRaid, "1263", LBIS.L["Main Hand"], "Alt") --Brain Hacker
    LBIS:AddItem(specPreRaid, "13285", LBIS.L["Main Hand"], "Alt") --The Blackrock Slicer
    LBIS:AddItem(specPreRaid, "20069", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "20220", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "12651", LBIS.L["Ranged"], "BIS") --Blackcrow
    LBIS:AddItem(specPreRaid, "16996", LBIS.L["Ranged"], "Alt") --Gorewood Bow
    LBIS:AddItem(specPreRaid, "2099", LBIS.L["Ranged"], "Alt") --Dwarven Hand Cannon
    LBIS:AddItem(specPreRaid, "18388", LBIS.L["Ranged"], "Alt") --Stoneshatter
    LBIS:AddItem(specPreRaid, "280020", LBIS.L["Ranged"], "Alt") --Deep Jungle Rifle
    LBIS:AddItem(specPreRaid, "280083", LBIS.L["Ranged"], "Alt") --Truesight Rifle

    LBIS:AddItem(specRaid, "252605", LBIS.L["Head"], "BIS") --Black Dragonscale Helm
    LBIS:AddItem(specRaid, "278247", LBIS.L["Head"], "Alt") --Hood of Twisted Renewal
    LBIS:AddItem(specRaid, "280898", LBIS.L["Head"], "Alt") --Wildstalker's Helm
    LBIS:AddItem(specRaid, "278488", LBIS.L["Head"], "Alt") --Thaloruun, Crown of the Wild King
    LBIS:AddItem(specRaid, "278280", LBIS.L["Head"], "Alt") --Tempestwing Circlet
    LBIS:AddItem(specRaid, "279515", LBIS.L["Head"], "Alt") --Howling Peak Helm
    LBIS:AddItem(specRaid, "280897", LBIS.L["Shoulder"], "BIS") --Wildstalker's Spaulders
    LBIS:AddItem(specRaid, "271956", LBIS.L["Shoulder"], "Alt") --Theramore Epaulets
    LBIS:AddItem(specRaid, "272105", LBIS.L["Shoulder"], "Alt") --Darkspear Pauldrons
    LBIS:AddItem(specRaid, "278263", LBIS.L["Shoulder"], "Alt") --Spritewing Mantle
    LBIS:AddItem(specRaid, "20055", LBIS.L["Shoulder"], "Alt") --Highlander's Chain Pauldrons
    LBIS:AddItem(specRaid, "20158", LBIS.L["Shoulder"], "Alt") --Defiler's Chain Pauldrons
    LBIS:AddItem(specRaid, "18204", LBIS.L["Back"], "BIS") --Eskhandar's Pelt
    LBIS:AddItem(specRaid, "278962", LBIS.L["Back"], "Alt") --Omenfur Pelt
    LBIS:AddItem(specRaid, "278259", LBIS.L["Back"], "Alt") --Phantom Commander Cloak
    LBIS:AddItem(specRaid, "272414", LBIS.L["Back"], "Alt") --Howler's Furs
    LBIS:AddItem(specRaid, "278215", LBIS.L["Back"], "Alt") --Drape of the Black Thorn
    LBIS:AddItem(specRaid, "278539", LBIS.L["Back"], "Alt") --Astral Veil
    LBIS:AddItem(specRaid, "278935", LBIS.L["Chest"], "BIS") --Scarletfang Vest
    LBIS:AddItem(specRaid, "252483", LBIS.L["Chest"], "Alt") --Dawn Armor
    LBIS:AddItem(specRaid, "278275", LBIS.L["Chest"], "Alt") --Cuirass of the Broken Oath
    LBIS:AddItem(specRaid, "278544", LBIS.L["Chest"], "Alt") --Wildfang Chainmail
    LBIS:AddItem(specRaid, "280896", LBIS.L["Chest"], "Alt") --Wildstalker's Breastplate
    LBIS:AddItem(specRaid, "278509", LBIS.L["Chest"], "Alt") --Vest of the Lightless Sky
    LBIS:AddItem(specRaid, "278499", LBIS.L["Wrist"], "BIS") --Kindred Bands
    LBIS:AddItem(specRaid, "278542", LBIS.L["Wrist"], "Alt") --Dreamsap Wristguards
    LBIS:AddItem(specRaid, "278502", LBIS.L["Wrist"], "Alt") --Stillwind's Bindings
    LBIS:AddItem(specRaid, "278473", LBIS.L["Wrist"], "Alt") --Sky-Shorn Bracers
    LBIS:AddItem(specRaid, "278321", LBIS.L["Wrist"], "Alt") --Snowdrift Bindings
    LBIS:AddItem(specRaid, "278435", LBIS.L["Wrist"], "Alt") --Bands of the Abyss
    LBIS:AddItem(specRaid, "278205", LBIS.L["Hands"], "BIS") --Longwatch Handguards
    LBIS:AddItem(specRaid, "280893", LBIS.L["Hands"], "Alt") --Wildstalker's Gauntlets
    LBIS:AddItem(specRaid, "279485", LBIS.L["Hands"], "Alt") --Gloves of Unbound Thought
    LBIS:AddItem(specRaid, "278496", LBIS.L["Hands"], "Alt") --Starbreaker Gauntlets
    LBIS:AddItem(specRaid, "271948", LBIS.L["Hands"], "Alt") --Theramore Gloves
    LBIS:AddItem(specRaid, "272099", LBIS.L["Hands"], "Alt") --Raider Gloves
    LBIS:AddItem(specRaid, "278308", LBIS.L["Waist"], "BIS") --Moonsplitter Cord
    LBIS:AddItem(specRaid, "278256", LBIS.L["Waist"], "Alt") --Belt of Endless Marches
    LBIS:AddItem(specRaid, "272397", LBIS.L["Waist"], "Alt") --Ranger's Belt
    LBIS:AddItem(specRaid, "278616", LBIS.L["Waist"], "Alt") --Winterhide Cinch
    LBIS:AddItem(specRaid, "278295", LBIS.L["Waist"], "Alt") --Girdle of Soothing Winds
    LBIS:AddItem(specRaid, "18393", LBIS.L["Waist"], "Alt") --Warpwood Binding
    LBIS:AddItem(specRaid, "278436", LBIS.L["Legs"], "BIS") --Leggings of Borrowed Flesh
    LBIS:AddItem(specRaid, "280895", LBIS.L["Legs"], "Alt") --Wildstalker's Legguards
    LBIS:AddItem(specRaid, "278294", LBIS.L["Legs"], "Alt") --Dusksong Dungarees
    LBIS:AddItem(specRaid, "22673", LBIS.L["Legs"], "Alt") --Outrider's Chain Leggings
    LBIS:AddItem(specRaid, "22748", LBIS.L["Legs"], "Alt") --Sentinel's Chain Leggings
    LBIS:AddItem(specRaid, "16678", LBIS.L["Legs"], "Alt") --Beaststalker's Pants
    LBIS:AddItem(specRaid, "280894", LBIS.L["Feet"], "BIS") --Wildstalker's Greaves
    LBIS:AddItem(specRaid, "226881", LBIS.L["Feet"], "Alt") --Beastmaster's Treads
    LBIS:AddItem(specRaid, "278930", LBIS.L["Feet"], "Alt") --Stillwater Striders
    LBIS:AddItem(specRaid, "13967", LBIS.L["Feet"], "Alt") --Windreaver Greaves
    LBIS:AddItem(specRaid, "278211", LBIS.L["Feet"], "Alt") --Grovewalker Treads
    LBIS:AddItem(specRaid, "278919", LBIS.L["Feet"], "Alt") --Pulsewalker Boots
    LBIS:AddItem(specRaid, "278271", LBIS.L["Neck"], "BIS") --Seed of Unreason
    LBIS:AddItem(specRaid, "15411", LBIS.L["Neck"], "Alt") --Mark of Fordring
    LBIS:AddItem(specRaid, "1443", LBIS.L["Neck"], "Alt") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(specRaid, "18205", LBIS.L["Neck"], "Alt") --Eskhandar's Collar
    LBIS:AddItem(specRaid, "18317", LBIS.L["Neck"], "Alt") --Tempest Talisman
    LBIS:AddItem(specRaid, "19491", LBIS.L["Neck"], "Alt") --Amulet of the Darkmoon
    LBIS:AddItem(specRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specRaid, "278433", LBIS.L["Ring"], "BIS") --Loop of Lingering Echoes
    LBIS:AddItem(specRaid, "18314", LBIS.L["Ring"], "Alt") --Ring of Demonic Guile
    LBIS:AddItem(specRaid, "278311", LBIS.L["Ring"], "Alt") --Ring of Last Light
    LBIS:AddItem(specRaid, "278426", LBIS.L["Ring"], "Alt") --Gloomrunner's Ring
    LBIS:AddItem(specRaid, "22326", LBIS.L["Ring"], "Alt") --Amalgam's Band
    LBIS:AddItem(specRaid, "18403", LBIS.L["Ring"], "Alt") --Dragonslayer's Signet
    LBIS:AddItem(specRaid, "18103", LBIS.L["Ring"], "Alt") --Band of Rumination
    LBIS:AddItem(specRaid, "278921", LBIS.L["Ring"], "Alt") --Ring of Violet Diamonds
    LBIS:AddItem(specRaid, "278547", LBIS.L["Ring"], "Alt") --Nighthunt Signet
    LBIS:AddItem(specRaid, "18371", LBIS.L["Trinket"], "BIS") --Mindtap Talisman
    LBIS:AddItem(specRaid, "11832", LBIS.L["Trinket"], "BIS") --Burst of Knowledge
    LBIS:AddItem(specRaid, "22321", LBIS.L["Trinket"], "Alt") --Heart of Wyrmthalak
    LBIS:AddItem(specRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specRaid, "11819", LBIS.L["Trinket"], "Alt") --Second Wind
    LBIS:AddItem(specRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specRaid, "280074", LBIS.L["Trinket"], "Alt") --Scalding Flamehoof
    LBIS:AddItem(specRaid, "278614", LBIS.L["Main Hand"], "BIS") --Strataspike
    LBIS:AddItem(specRaid, "278669", LBIS.L["Main Hand"], "Alt") --Blackmaw Chopper
    LBIS:AddItem(specRaid, "278664", LBIS.L["Main Hand"], "Alt") --Gallowsbough
    LBIS:AddItem(specRaid, "278661", LBIS.L["Main Hand"], "Alt") --Hexcalibur
    LBIS:AddItem(specRaid, "228166", LBIS.L["Main Hand"], "Alt") --Key to the Kingdom
    LBIS:AddItem(specRaid, "278478", LBIS.L["Main Hand"], "Alt") --Temerabor, Greatsword of Reckoning
    LBIS:AddItem(specRaid, "278666", LBIS.L["Ranged"], "BIS") --Crystalstring Hornbow
    LBIS:AddItem(specRaid, "278219", LBIS.L["Ranged"], "Alt") --Featherstorm Longbow
    LBIS:AddItem(specRaid, "280020", LBIS.L["Ranged"], "Alt") --Deep Jungle Rifle
    LBIS:AddItem(specRaid, "12651", LBIS.L["Ranged"], "Alt") --Blackcrow
    LBIS:AddItem(specRaid, "2099", LBIS.L["Ranged"], "Alt") --Dwarven Hand Cannon
    LBIS:AddItem(specRaid, "18388", LBIS.L["Ranged"], "Alt") --Stoneshatter
end
