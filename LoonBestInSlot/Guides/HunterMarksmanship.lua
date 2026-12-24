function LBIS:LoadHunterMarksmanship()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Hunter"], LBIS.L["Marksmanship"], LBIS.L["PreRaid"])
    local specRaid = LBIS:RegisterSpec(LBIS.L["Hunter"], LBIS.L["Marksmanship"], LBIS.L["Raid"])

    LBIS:AddEnchant(specPreRaid, "15402", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Agility)
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(specPreRaid, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(specPreRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility
    LBIS:AddEnchant(specPreRaid, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(specPreRaid, "23800", LBIS.L["Main Hand"]) --Enchant Weapon - Agility
    LBIS:AddEnchant(specPreRaid, "23804", LBIS.L["Off Hand"]) --Enchant Weapon - Mighty Intellect
    LBIS:AddEnchant(specPreRaid, "1306546", LBIS.L["Ranged"]) --SAF-T Ultra Precision Scope
    LBIS:AddEnchant(specRaid, "15402", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Agility)
    LBIS:AddEnchant(specRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specRaid, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(specRaid, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(specRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility
    LBIS:AddEnchant(specRaid, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(specRaid, "23800", LBIS.L["Main Hand"]) --Enchant Weapon - Agility
    LBIS:AddEnchant(specRaid, "23804", LBIS.L["Off Hand"]) --Enchant Weapon - Mighty Intellect
    LBIS:AddEnchant(specRaid, "1306546", LBIS.L["Ranged"]) --SAF-T Ultra Precision Scope

    LBIS:AddItem(specPreRaid, "252605", LBIS.L["Head"], "BIS") --Black Dragonscale Helm
    LBIS:AddItem(specPreRaid, "16677", LBIS.L["Head"], "Alt") --Beaststalker's Cap
    LBIS:AddItem(specPreRaid, "18421", LBIS.L["Head"], "Alt") --Backwood Helm
    LBIS:AddItem(specPreRaid, "226887", LBIS.L["Head"], "Alt") --Beastmaster's Cap
    LBIS:AddItem(specPreRaid, "280019", LBIS.L["Head"], "Alt") --Dinofrill Casque
    LBIS:AddItem(specPreRaid, "13359", LBIS.L["Head"], "Alt") --Crown of Tyranny
    LBIS:AddItem(specPreRaid, "271956", LBIS.L["Shoulder"], "BIS") --Theramore Epaulets
    LBIS:AddItem(specPreRaid, "272105", LBIS.L["Shoulder"], "Alt") --Darkspear Pauldrons
    LBIS:AddItem(specPreRaid, "20059", LBIS.L["Shoulder"], "Alt") --Highlander's Leather Shoulders
    LBIS:AddItem(specPreRaid, "18742", LBIS.L["Shoulder"], "Alt") --Stratholme Militia Shoulderguard
    LBIS:AddItem(specPreRaid, "18686", LBIS.L["Shoulder"], "Alt") --Bone Golem Shoulders
    LBIS:AddItem(specPreRaid, "13358", LBIS.L["Shoulder"], "Alt") --Wyrmtongue Shoulders
    LBIS:AddItem(specPreRaid, "13116", LBIS.L["Shoulder"], "Alt") --Spaulders of the Unseen
    LBIS:AddItem(specPreRaid, "20194", LBIS.L["Shoulder"], "Alt") --Defiler's Leather Shoulders
    LBIS:AddItem(specPreRaid, "13340", LBIS.L["Back"], "BIS") --Cape of the Black Baron
    LBIS:AddItem(specPreRaid, "20073", LBIS.L["Back"], "Alt") --Cloak of the Honor Guard
    LBIS:AddItem(specPreRaid, "18496", LBIS.L["Back"], "Alt") --Heliotrope Cloak
    LBIS:AddItem(specPreRaid, "22269", LBIS.L["Back"], "Alt") --Shadow Prowler's Cloak
    LBIS:AddItem(specPreRaid, "12552", LBIS.L["Back"], "Alt") --Blisterbane Wrap
    LBIS:AddItem(specPreRaid, "13122", LBIS.L["Back"], "Alt") --Dark Phantom Cape
    LBIS:AddItem(specPreRaid, "20068", LBIS.L["Back"], "Alt") --Deathguard's Cloak
    LBIS:AddItem(specPreRaid, "252483", LBIS.L["Chest"], "BIS") --Dawn Armor
    LBIS:AddItem(specPreRaid, "12757", LBIS.L["Chest"], "Alt") --Breastplate of Bloodthirst
    LBIS:AddItem(specPreRaid, "226886", LBIS.L["Chest"], "Alt") --Beastmaster's Tunic
    LBIS:AddItem(specPreRaid, "16674", LBIS.L["Chest"], "Alt") --Beaststalker's Tunic
    LBIS:AddItem(specPreRaid, "18530", LBIS.L["Chest"], "Alt") --Ogre Forged Hauberk
    LBIS:AddItem(specPreRaid, "16721", LBIS.L["Chest"], "Alt") --Shadowcraft Tunic
    LBIS:AddItem(specPreRaid, "16681", LBIS.L["Wrist"], "BIS") --Beaststalker's Bindings
    LBIS:AddItem(specPreRaid, "13120", LBIS.L["Wrist"], "Alt") --Deepfury Bracers
    LBIS:AddItem(specPreRaid, "16710", LBIS.L["Wrist"], "Alt") --Shadowcraft Bracers
    LBIS:AddItem(specPreRaid, "287030", LBIS.L["Wrist"], "Alt") --Blackmaw Bindings
    LBIS:AddItem(specPreRaid, "18296", LBIS.L["Wrist"], "Alt") --Marksman Bands
    LBIS:AddItem(specPreRaid, "18709", LBIS.L["Wrist"], "Alt") --Arena Wristguards
    LBIS:AddItem(specPreRaid, "22343", LBIS.L["Hands"], "BIS") --Handguards of Savagery
    LBIS:AddItem(specPreRaid, "18387", LBIS.L["Hands"], "Alt") --Brightspark Gloves
    LBIS:AddItem(specPreRaid, "13395", LBIS.L["Hands"], "Alt") --Skul's Fingerbone Claws
    LBIS:AddItem(specPreRaid, "8305", LBIS.L["Hands"], "Alt") --Hero's Gauntlets
    LBIS:AddItem(specPreRaid, "226883", LBIS.L["Hands"], "Alt") --Beastmaster's Gauntlets
    LBIS:AddItem(specPreRaid, "867", LBIS.L["Hands"], "Alt") --Gloves of Holy Might
    LBIS:AddItem(specPreRaid, "272397", LBIS.L["Waist"], "BIS") --Ranger's Belt
    LBIS:AddItem(specPreRaid, "18393", LBIS.L["Waist"], "Alt") --Warpwood Binding
    LBIS:AddItem(specPreRaid, "20043", LBIS.L["Waist"], "Alt") --Highlander's Chain Girdle
    LBIS:AddItem(specPreRaid, "22232", LBIS.L["Waist"], "Alt") --Marksman's Girdle
    LBIS:AddItem(specPreRaid, "22325", LBIS.L["Waist"], "Alt") --Belt of the Trickster
    LBIS:AddItem(specPreRaid, "226888", LBIS.L["Waist"], "Alt") --Beastmaster's Belt
    LBIS:AddItem(specPreRaid, "20171", LBIS.L["Waist"], "Alt") --Defiler's Lizardhide Girdle
    LBIS:AddItem(specPreRaid, "16678", LBIS.L["Legs"], "BIS") --Beaststalker's Pants
    LBIS:AddItem(specPreRaid, "18524", LBIS.L["Legs"], "Alt") --Leggings of Destruction
    LBIS:AddItem(specPreRaid, "18736", LBIS.L["Legs"], "Alt") --Plaguehound Leggings
    LBIS:AddItem(specPreRaid, "13130", LBIS.L["Legs"], "Alt") --Windrunner Legguards
    LBIS:AddItem(specPreRaid, "16709", LBIS.L["Legs"], "Alt") --Shadowcraft Pants
    LBIS:AddItem(specPreRaid, "13967", LBIS.L["Feet"], "BIS") --Windreaver Greaves
    LBIS:AddItem(specPreRaid, "16675", LBIS.L["Feet"], "Alt") --Beaststalker's Boots
    LBIS:AddItem(specPreRaid, "226881", LBIS.L["Feet"], "Alt") --Beastmaster's Treads
    LBIS:AddItem(specPreRaid, "16711", LBIS.L["Feet"], "Alt") --Shadowcraft Boots
    LBIS:AddItem(specPreRaid, "280078", LBIS.L["Feet"], "Alt") --Apprentice's Protective Treads
    LBIS:AddItem(specPreRaid, "13402", LBIS.L["Feet"], "Alt") --Timmy's Galoshes
    LBIS:AddItem(specPreRaid, "22340", LBIS.L["Neck"], "BIS") --Pendant of Celerity
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "Alt") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "Alt") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "18317", LBIS.L["Neck"], "Alt") --Tempest Talisman
    LBIS:AddItem(specPreRaid, "18381", LBIS.L["Neck"], "Alt") --Evil Eye Pendant
    LBIS:AddItem(specPreRaid, "19538", LBIS.L["Neck"], "Alt") --Sentinel's Medallion
    LBIS:AddItem(specPreRaid, "19534", LBIS.L["Neck"], "Alt") --Scout's Medallion
    LBIS:AddItem(specPreRaid, "18500", LBIS.L["Ring"], "BIS") --Tarnished Elven Ring
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "BIS") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "13098", LBIS.L["Ring"], "Alt") --Painweaver Band
    LBIS:AddItem(specPreRaid, "22326", LBIS.L["Ring"], "Alt") --Amalgam's Band
    LBIS:AddItem(specPreRaid, "18701", LBIS.L["Ring"], "Alt") --Innervating Band
    LBIS:AddItem(specPreRaid, "275831", LBIS.L["Ring"], "Alt") --Highfeather Bangle
    LBIS:AddItem(specPreRaid, "9533", LBIS.L["Ring"], "Alt") --Masons Fraternity Ring
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "BIS") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specPreRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specPreRaid, "18473", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specPreRaid, "19289", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specPreRaid, "270275", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Medallion
    LBIS:AddItem(specPreRaid, "19120", LBIS.L["Trinket"], "Alt") --Rune of the Guard Captain
    LBIS:AddItem(specPreRaid, "19992", LBIS.L["Trinket"], "Alt") --Devilsaur Tooth
    LBIS:AddItem(specPreRaid, "280068", LBIS.L["Main Hand"], "BIS") --Bloody Claws of Attack
    LBIS:AddItem(specPreRaid, "811", LBIS.L["Main Hand"], "Alt") --Axe of the Deep Woods
    LBIS:AddItem(specPreRaid, "19554", LBIS.L["Main Hand"], "Alt") --Protector's Sword
    LBIS:AddItem(specPreRaid, "14576", LBIS.L["Main Hand"], "Alt") --Ebon Hilt of Marduk
    LBIS:AddItem(specPreRaid, "9478", LBIS.L["Main Hand"], "Alt") --Ripsaw
    LBIS:AddItem(specPreRaid, "13361", LBIS.L["Main Hand"], "Alt") --Skullforge Reaver
    LBIS:AddItem(specPreRaid, "19103", LBIS.L["Main Hand"], "Alt") --Frostbite
    LBIS:AddItem(specPreRaid, "19550", LBIS.L["Main Hand"], "Alt") --Legionnaire's Sword
    LBIS:AddItem(specPreRaid, "12590", LBIS.L["Off Hand"], "BIS") --Felstriker
    LBIS:AddItem(specPreRaid, "18347", LBIS.L["Off Hand"], "Alt") --Well Balanced Axe
    LBIS:AddItem(specPreRaid, "19100", LBIS.L["Off Hand"], "Alt") --Electrified Dagger
    LBIS:AddItem(specPreRaid, "19546", LBIS.L["Off Hand"], "Alt") --Sentinel's Blade
    LBIS:AddItem(specPreRaid, "18737", LBIS.L["Off Hand"], "Alt") --Bone Slicing Hatchet
    LBIS:AddItem(specPreRaid, "15806", LBIS.L["Off Hand"], "Alt") --Mirah's Song
    LBIS:AddItem(specPreRaid, "19099", LBIS.L["Off Hand"], "Alt") --Glacial Blade
    LBIS:AddItem(specPreRaid, "19542", LBIS.L["Off Hand"], "Alt") --Scout's Blade
    LBIS:AddItem(specPreRaid, "18680", LBIS.L["Ranged"], "BIS") --Ancient Bone Bow
    LBIS:AddItem(specPreRaid, "18755", LBIS.L["Ranged"], "Alt") --Xorothian Firestick
    LBIS:AddItem(specPreRaid, "280020", LBIS.L["Ranged"], "Alt") --Deep Jungle Rifle
    LBIS:AddItem(specPreRaid, "280083", LBIS.L["Ranged"], "Alt") --Truesight Rifle
    LBIS:AddItem(specPreRaid, "13040", LBIS.L["Ranged"], "Alt") --Heartseeking Crossbow
    LBIS:AddItem(specPreRaid, "18738", LBIS.L["Ranged"], "Alt") --Carapace Spine Crossbow

    LBIS:AddItem(specRaid, "252605", LBIS.L["Head"], "BIS") --Black Dragonscale Helm
    LBIS:AddItem(specRaid, "280898", LBIS.L["Head"], "Alt") --Wildstalker's Helm
    LBIS:AddItem(specRaid, "278488", LBIS.L["Head"], "Alt") --Thaloruun, Crown of the Wild King
    LBIS:AddItem(specRaid, "278302", LBIS.L["Head"], "Alt") --Crown of the Crescent Hunt
    LBIS:AddItem(specRaid, "279515", LBIS.L["Head"], "Alt") --Howling Peak Helm
    LBIS:AddItem(specRaid, "278237", LBIS.L["Head"], "Alt") --Mask of Festering Madness
    LBIS:AddItem(specRaid, "280897", LBIS.L["Shoulder"], "BIS") --Wildstalker's Spaulders
    LBIS:AddItem(specRaid, "271956", LBIS.L["Shoulder"], "Alt") --Theramore Epaulets
    LBIS:AddItem(specRaid, "272105", LBIS.L["Shoulder"], "Alt") --Darkspear Pauldrons
    LBIS:AddItem(specRaid, "278925", LBIS.L["Shoulder"], "Alt") --Skullforged Pauldrons
    LBIS:AddItem(specRaid, "278410", LBIS.L["Shoulder"], "Alt") --Spaulders of the King's Hunt
    LBIS:AddItem(specRaid, "20059", LBIS.L["Shoulder"], "Alt") --Highlander's Leather Shoulders
    LBIS:AddItem(specRaid, "278259", LBIS.L["Back"], "BIS") --Phantom Commander Cloak
    LBIS:AddItem(specRaid, "278215", LBIS.L["Back"], "Alt") --Drape of the Black Thorn
    LBIS:AddItem(specRaid, "13340", LBIS.L["Back"], "Alt") --Cape of the Black Baron
    LBIS:AddItem(specRaid, "278917", LBIS.L["Back"], "Alt") --Drape of the Black March
    LBIS:AddItem(specRaid, "278962", LBIS.L["Back"], "Alt") --Omenfur Pelt
    LBIS:AddItem(specRaid, "18204", LBIS.L["Back"], "Alt") --Eskhandar's Pelt
    LBIS:AddItem(specRaid, "252483", LBIS.L["Chest"], "BIS") --Dawn Armor
    LBIS:AddItem(specRaid, "278275", LBIS.L["Chest"], "Alt") --Cuirass of the Broken Oath
    LBIS:AddItem(specRaid, "278935", LBIS.L["Chest"], "Alt") --Scarletfang Vest
    LBIS:AddItem(specRaid, "280896", LBIS.L["Chest"], "Alt") --Wildstalker's Breastplate
    LBIS:AddItem(specRaid, "278509", LBIS.L["Chest"], "Alt") --Vest of the Lightless Sky
    LBIS:AddItem(specRaid, "226886", LBIS.L["Chest"], "Alt") --Beastmaster's Tunic
    LBIS:AddItem(specRaid, "278499", LBIS.L["Wrist"], "BIS") --Kindred Bands
    LBIS:AddItem(specRaid, "278977", LBIS.L["Wrist"], "Alt") --Nightwarden Bindings
    LBIS:AddItem(specRaid, "278435", LBIS.L["Wrist"], "Alt") --Bands of the Abyss
    LBIS:AddItem(specRaid, "278473", LBIS.L["Wrist"], "Alt") --Sky-Shorn Bracers
    LBIS:AddItem(specRaid, "278502", LBIS.L["Wrist"], "Alt") --Stillwind's Bindings
    LBIS:AddItem(specRaid, "278321", LBIS.L["Wrist"], "Alt") --Snowdrift Bindings
    LBIS:AddItem(specRaid, "278205", LBIS.L["Hands"], "BIS") --Longwatch Handguards
    LBIS:AddItem(specRaid, "280893", LBIS.L["Hands"], "Alt") --Wildstalker's Gauntlets
    LBIS:AddItem(specRaid, "280209", LBIS.L["Hands"], "Alt") --Gloves of Stolen Divinity
    LBIS:AddItem(specRaid, "278923", LBIS.L["Hands"], "Alt") --Grips of Tortured Worlds
    LBIS:AddItem(specRaid, "278655", LBIS.L["Hands"], "Alt") --Felclaw Gauntlets
    LBIS:AddItem(specRaid, "271948", LBIS.L["Hands"], "Alt") --Theramore Gloves
    LBIS:AddItem(specRaid, "278308", LBIS.L["Waist"], "BIS") --Moonsplitter Cord
    LBIS:AddItem(specRaid, "278951", LBIS.L["Waist"], "Alt") --Darklash Girdle
    LBIS:AddItem(specRaid, "278256", LBIS.L["Waist"], "Alt") --Belt of Endless Marches
    LBIS:AddItem(specRaid, "272397", LBIS.L["Waist"], "Alt") --Ranger's Belt
    LBIS:AddItem(specRaid, "278965", LBIS.L["Waist"], "Alt") --Lover's Guile
    LBIS:AddItem(specRaid, "18393", LBIS.L["Waist"], "Alt") --Warpwood Binding
    LBIS:AddItem(specRaid, "278436", LBIS.L["Legs"], "BIS") --Leggings of Borrowed Flesh
    LBIS:AddItem(specRaid, "22673", LBIS.L["Legs"], "Alt") --Outrider's Chain Leggings
    LBIS:AddItem(specRaid, "22748", LBIS.L["Legs"], "Alt") --Sentinel's Chain Leggings
    LBIS:AddItem(specRaid, "280895", LBIS.L["Legs"], "Alt") --Wildstalker's Legguards
    LBIS:AddItem(specRaid, "278294", LBIS.L["Legs"], "Alt") --Dusksong Dungarees
    LBIS:AddItem(specRaid, "278553", LBIS.L["Legs"], "Alt") --Prestor's Stride
    LBIS:AddItem(specRaid, "280894", LBIS.L["Feet"], "BIS") --Wildstalker's Greaves
    LBIS:AddItem(specRaid, "278444", LBIS.L["Feet"], "Alt") --Boots of Emerald Lightning
    LBIS:AddItem(specRaid, "278930", LBIS.L["Feet"], "Alt") --Stillwater Striders
    LBIS:AddItem(specRaid, "278919", LBIS.L["Feet"], "Alt") --Pulsewalker Boots
    LBIS:AddItem(specRaid, "278480", LBIS.L["Feet"], "Alt") --Foreststalker Treads
    LBIS:AddItem(specRaid, "226881", LBIS.L["Feet"], "Alt") --Beastmaster's Treads
    LBIS:AddItem(specRaid, "279498", LBIS.L["Neck"], "BIS") --Locket of Forbidden Love
    LBIS:AddItem(specRaid, "278271", LBIS.L["Neck"], "Alt") --Seed of Unreason
    LBIS:AddItem(specRaid, "278298", LBIS.L["Neck"], "Alt") --Skywarden Pendant
    LBIS:AddItem(specRaid, "18404", LBIS.L["Neck"], "Alt") --Onyxia Tooth Pendant
    LBIS:AddItem(specRaid, "15411", LBIS.L["Neck"], "Alt") --Mark of Fordring
    LBIS:AddItem(specRaid, "18205", LBIS.L["Neck"], "Alt") --Eskhandar's Collar
    LBIS:AddItem(specRaid, "278433", LBIS.L["Ring"], "BIS") --Loop of Lingering Echoes
    LBIS:AddItem(specRaid, "280212", LBIS.L["Ring"], "BIS") --Band of Fallen Ambition
    LBIS:AddItem(specRaid, "278945", LBIS.L["Ring"], "Alt") --The Uncertain Circle
    LBIS:AddItem(specRaid, "18403", LBIS.L["Ring"], "Alt") --Dragonslayer's Signet
    LBIS:AddItem(specRaid, "278426", LBIS.L["Ring"], "Alt") --Gloomrunner's Ring
    LBIS:AddItem(specRaid, "22326", LBIS.L["Ring"], "Alt") --Amalgam's Band
    LBIS:AddItem(specRaid, "13098", LBIS.L["Ring"], "Alt") --Painweaver Band
    LBIS:AddItem(specRaid, "272408", LBIS.L["Ring"], "Alt") --Cutthroat's Signet
    LBIS:AddItem(specRaid, "278311", LBIS.L["Ring"], "Alt") --Ring of Last Light
    LBIS:AddItem(specRaid, "278981", LBIS.L["Ring"], "Alt") --Signet of Darkhallow
    LBIS:AddItem(specRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specRaid, "13965", LBIS.L["Trinket"], "BIS") --Blackhand's Breadth
    LBIS:AddItem(specRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specRaid, "278939", LBIS.L["Trinket"], "Alt") --The Hanging Thread
    LBIS:AddItem(specRaid, "18473", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specRaid, "19289", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specRaid, "19120", LBIS.L["Trinket"], "Alt") --Rune of the Guard Captain
    LBIS:AddItem(specRaid, "17068", LBIS.L["Main Hand"], "BIS") --Deathbringer
    LBIS:AddItem(specRaid, "278224", LBIS.L["Main Hand"], "Alt") --Yjn'raathma, Sword of the Still Wind
    LBIS:AddItem(specRaid, "278227", LBIS.L["Main Hand"], "Alt") --Dreadmire Hatchet
    LBIS:AddItem(specRaid, "17075", LBIS.L["Main Hand"], "Alt") --Vis'kag the Bloodletter
    LBIS:AddItem(specRaid, "278218", LBIS.L["Main Hand"], "Alt") --Rumination
    LBIS:AddItem(specRaid, "19103", LBIS.L["Main Hand"], "Alt") --Frostbite
    LBIS:AddItem(specRaid, "278670", LBIS.L["Off Hand"], "BIS") --Edge of Obsession
    LBIS:AddItem(specRaid, "18347", LBIS.L["Off Hand"], "Alt") --Well Balanced Axe
    LBIS:AddItem(specRaid, "12590", LBIS.L["Off Hand"], "Alt") --Felstriker
    LBIS:AddItem(specRaid, "19099", LBIS.L["Off Hand"], "Alt") --Glacial Blade
    LBIS:AddItem(specRaid, "19100", LBIS.L["Off Hand"], "Alt") --Electrified Dagger
    LBIS:AddItem(specRaid, "19542", LBIS.L["Off Hand"], "Alt") --Scout's Blade
    LBIS:AddItem(specRaid, "278219", LBIS.L["Ranged"], "BIS") --Featherstorm Longbow
    LBIS:AddItem(specRaid, "278666", LBIS.L["Ranged"], "Alt") --Crystalstring Hornbow
    LBIS:AddItem(specRaid, "18680", LBIS.L["Ranged"], "Alt") --Ancient Bone Bow
    LBIS:AddItem(specRaid, "18755", LBIS.L["Ranged"], "Alt") --Xorothian Firestick
    LBIS:AddItem(specRaid, "280083", LBIS.L["Ranged"], "Alt") --Truesight Rifle
    LBIS:AddItem(specRaid, "280020", LBIS.L["Ranged"], "Alt") --Deep Jungle Rifle
end
