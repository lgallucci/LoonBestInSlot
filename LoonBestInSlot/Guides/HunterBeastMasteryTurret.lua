function LBIS:LoadHunterBeastMasteryTurret()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Hunter"], LBIS.L["Beast Mastery Turret"], LBIS.L["PreRaid"], "https://mythicsim.com/wow-forever/bis/hunter-turret")

    LBIS:AddEnchant(specPreRaid, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(specPreRaid, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(specPreRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility
    LBIS:AddEnchant(specPreRaid, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(specPreRaid, "27837", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Agility
    LBIS:AddEnchant(specPreRaid, "12460", LBIS.L["Ranged"]) --Sniper Scope

    LBIS:AddItem(specPreRaid, "252605", LBIS.L["Head"], "BIS") --Black Dragonscale Helm
    LBIS:AddItem(specPreRaid, "226887", LBIS.L["Head"], "Alt") --Beastmaster's Cap
    LBIS:AddItem(specPreRaid, "18421", LBIS.L["Head"], "Alt") --Backwood Helm
    LBIS:AddItem(specPreRaid, "13404", LBIS.L["Head"], "Alt") --Mask of the Unforgiven
    LBIS:AddItem(specPreRaid, "11839", LBIS.L["Head"], "Alt") --Chief Architect's Monocle
    LBIS:AddItem(specPreRaid, "12549", LBIS.L["Head"], "Alt") --Braincage
    LBIS:AddItem(specPreRaid, "271956", LBIS.L["Shoulder"], "BIS") --Theramore Epaulets
    LBIS:AddItem(specPreRaid, "272105", LBIS.L["Shoulder"], "Alt") --Darkspear Pauldrons
    LBIS:AddItem(specPreRaid, "20055", LBIS.L["Shoulder"], "Alt") --Highlander's Chain Pauldrons
    LBIS:AddItem(specPreRaid, "13374", LBIS.L["Shoulder"], "Alt") --Soulstealer Mantle
    LBIS:AddItem(specPreRaid, "12927", LBIS.L["Shoulder"], "Alt") --Truestrike Shoulders
    LBIS:AddItem(specPreRaid, "18686", LBIS.L["Shoulder"], "Alt") --Bone Golem Shoulders
    LBIS:AddItem(specPreRaid, "14503", LBIS.L["Shoulder"], "Alt") --Death's Clutch
    LBIS:AddItem(specPreRaid, "20158", LBIS.L["Shoulder"], "Alt") --Defiler's Chain Pauldrons
    LBIS:AddItem(specPreRaid, "272414", LBIS.L["Back"], "BIS") --Howler's Furs
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "Alt") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "13340", LBIS.L["Back"], "Alt") --Cape of the Black Baron
    LBIS:AddItem(specPreRaid, "18496", LBIS.L["Back"], "Alt") --Heliotrope Cloak
    LBIS:AddItem(specPreRaid, "272698", LBIS.L["Back"], "Alt") --Premier Sergeant's Cloak
    LBIS:AddItem(specPreRaid, "284866", LBIS.L["Back"], "Alt") --Windserpent Scaled Cloak
    LBIS:AddItem(specPreRaid, "272578", LBIS.L["Back"], "Alt") --Premier Sergeant's Cloak
    LBIS:AddItem(specPreRaid, "252483", LBIS.L["Chest"], "BIS") --Dawn Armor
    LBIS:AddItem(specPreRaid, "226886", LBIS.L["Chest"], "Alt") --Beastmaster's Tunic
    LBIS:AddItem(specPreRaid, "15141", LBIS.L["Chest"], "Alt") --Onyxia Scale Breastplate
    LBIS:AddItem(specPreRaid, "16721", LBIS.L["Chest"], "Alt") --Shadowcraft Tunic
    LBIS:AddItem(specPreRaid, "12757", LBIS.L["Chest"], "Alt") --Breastplate of Bloodthirst
    LBIS:AddItem(specPreRaid, "280084", LBIS.L["Chest"], "Alt") --Furbolg Rib Protector
    LBIS:AddItem(specPreRaid, "16681", LBIS.L["Wrist"], "BIS") --Beaststalker's Bindings
    LBIS:AddItem(specPreRaid, "13120", LBIS.L["Wrist"], "Alt") --Deepfury Bracers
    LBIS:AddItem(specPreRaid, "16710", LBIS.L["Wrist"], "Alt") --Shadowcraft Bracers
    LBIS:AddItem(specPreRaid, "12966", LBIS.L["Wrist"], "Alt") --Blackmist Armguards
    LBIS:AddItem(specPreRaid, "22343", LBIS.L["Hands"], "BIS") --Handguards of Savagery
    LBIS:AddItem(specPreRaid, "271945", LBIS.L["Hands"], "Alt") --Theramore Handwraps
    LBIS:AddItem(specPreRaid, "867", LBIS.L["Hands"], "Alt") --Gloves of Holy Might
    LBIS:AddItem(specPreRaid, "12632", LBIS.L["Hands"], "Alt") --Storm Gauntlets
    LBIS:AddItem(specPreRaid, "280026", LBIS.L["Hands"], "Alt") --Albinofur Grips
    LBIS:AddItem(specPreRaid, "10760", LBIS.L["Hands"], "Alt") --Swine Fists
    LBIS:AddItem(specPreRaid, "272097", LBIS.L["Hands"], "Alt") --Raider Handwraps
    LBIS:AddItem(specPreRaid, "16994", LBIS.L["Hands"], "Alt") --Duskwing Gloves
    LBIS:AddItem(specPreRaid, "272397", LBIS.L["Waist"], "BIS") --Ranger's Belt
    LBIS:AddItem(specPreRaid, "18393", LBIS.L["Waist"], "Alt") --Warpwood Binding
    LBIS:AddItem(specPreRaid, "13956", LBIS.L["Waist"], "Alt") --Clutch of Andros
    LBIS:AddItem(specPreRaid, "20046", LBIS.L["Waist"], "Alt") --Highlander's Lizardhide Girdle
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "Alt") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "226888", LBIS.L["Waist"], "Alt") --Beastmaster's Belt
    LBIS:AddItem(specPreRaid, "20171", LBIS.L["Waist"], "Alt") --Defiler's Lizardhide Girdle
    LBIS:AddItem(specPreRaid, "22748", LBIS.L["Legs"], "BIS") --Sentinel's Chain Leggings
    LBIS:AddItem(specPreRaid, "22673", LBIS.L["Legs"], "Alt") --Outrider's Chain Leggings
    LBIS:AddItem(specPreRaid, "18736", LBIS.L["Legs"], "Alt") --Plaguehound Leggings
    LBIS:AddItem(specPreRaid, "16678", LBIS.L["Legs"], "Alt") --Beaststalker's Pants
    LBIS:AddItem(specPreRaid, "226882", LBIS.L["Legs"], "Alt") --Beastmaster's Pants
    LBIS:AddItem(specPreRaid, "18524", LBIS.L["Legs"], "Alt") --Leggings of Destruction
    LBIS:AddItem(specPreRaid, "12903", LBIS.L["Legs"], "Alt") --Legguards of the Chromatic Defier
    LBIS:AddItem(specPreRaid, "13967", LBIS.L["Feet"], "BIS") --Windreaver Greaves
    LBIS:AddItem(specPreRaid, "226881", LBIS.L["Feet"], "Alt") --Beastmaster's Treads
    LBIS:AddItem(specPreRaid, "14616", LBIS.L["Feet"], "Alt") --Bloodmail Boots
    LBIS:AddItem(specPreRaid, "22231", LBIS.L["Feet"], "Alt") --Kayser's Boots of Precision
    LBIS:AddItem(specPreRaid, "16711", LBIS.L["Feet"], "Alt") --Shadowcraft Boots
    LBIS:AddItem(specPreRaid, "13402", LBIS.L["Feet"], "Alt") --Timmy's Galoshes
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "BIS") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "22403", LBIS.L["Neck"], "Alt") --Nacreous Shell Necklace
    LBIS:AddItem(specPreRaid, "18317", LBIS.L["Neck"], "Alt") --Tempest Talisman
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "Alt") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "18381", LBIS.L["Neck"], "Alt") --Evil Eye Pendant
    LBIS:AddItem(specPreRaid, "19538", LBIS.L["Neck"], "Alt") --Sentinel's Medallion
    LBIS:AddItem(specPreRaid, "19534", LBIS.L["Neck"], "Alt") --Scout's Medallion
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "BIS") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "18314", LBIS.L["Ring"], "Alt") --Ring of Demonic Guile
    LBIS:AddItem(specPreRaid, "272406", LBIS.L["Ring"], "Alt") --Channeler's Ring
    LBIS:AddItem(specPreRaid, "18500", LBIS.L["Ring"], "Alt") --Tarnished Elven Ring
    LBIS:AddItem(specPreRaid, "17713", LBIS.L["Ring"], "Alt") --Blackstone Ring
    LBIS:AddItem(specPreRaid, "280015", LBIS.L["Ring"], "Alt") --Venomvessel Ring
    LBIS:AddItem(specPreRaid, "18371", LBIS.L["Trinket"], "BIS") --Mindtap Talisman
    LBIS:AddItem(specPreRaid, "11832", LBIS.L["Trinket"], "BIS") --Burst of Knowledge
    LBIS:AddItem(specPreRaid, "270275", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Medallion
    LBIS:AddItem(specPreRaid, "13213", LBIS.L["Trinket"], "Alt") --Smolderweb's Eye
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "Alt") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "249469", LBIS.L["Trinket"], "Alt") --Frozen Heart of the Mountain
    LBIS:AddItem(specPreRaid, "11819", LBIS.L["Trinket"], "Alt") --Second Wind
    LBIS:AddItem(specPreRaid, "19120", LBIS.L["Trinket"], "Alt") --Rune of the Guard Captain
    LBIS:AddItem(specPreRaid, "274419", LBIS.L["Main Hand"], "BIS") --Bear Poking Stick
    LBIS:AddItem(specPreRaid, "20556", LBIS.L["Main Hand"], "Alt") --Wildstaff
    LBIS:AddItem(specPreRaid, "22335", LBIS.L["Main Hand"], "Alt") --Lord Valthalak's Staff of Command
    LBIS:AddItem(specPreRaid, "18725", LBIS.L["Main Hand"], "Alt") --Peacemaker
    LBIS:AddItem(specPreRaid, "18353", LBIS.L["Main Hand"], "Alt") --Stoneflower Staff
    LBIS:AddItem(specPreRaid, "13052", LBIS.L["Main Hand"], "Alt") --Warmonger
    LBIS:AddItem(specPreRaid, "13023", LBIS.L["Ranged"], "BIS") --Eaglehorn Long Bow
    LBIS:AddItem(specPreRaid, "12653", LBIS.L["Ranged"], "Alt") --Riphook
    LBIS:AddItem(specPreRaid, "18323", LBIS.L["Ranged"], "Alt") --Satyr's Bow
    LBIS:AddItem(specPreRaid, "13146", LBIS.L["Ranged"], "Alt") --Shell Launcher Shotgun
end
