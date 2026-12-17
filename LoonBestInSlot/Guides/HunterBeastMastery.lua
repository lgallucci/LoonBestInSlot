function LBIS:LoadHunterBeastMastery()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Hunter"], LBIS.L["Beast Mastery"], LBIS.L["PreRaid"], "https://mythicsim.com/wow-forever/bis/hunter")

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
    LBIS:AddItem(specPreRaid, "18421", LBIS.L["Head"], "Alt") --Backwood Helm
    LBIS:AddItem(specPreRaid, "226887", LBIS.L["Head"], "Alt") --Beastmaster's Cap
    LBIS:AddItem(specPreRaid, "11124", LBIS.L["Head"], "Alt") --Helm of Exile
    LBIS:AddItem(specPreRaid, "16677", LBIS.L["Head"], "Alt") --Beaststalker's Cap
    LBIS:AddItem(specPreRaid, "17715", LBIS.L["Head"], "Alt") --Eye of Theradras
    LBIS:AddItem(specPreRaid, "20134", LBIS.L["Head"], "Alt") --Skyfury Helm
    LBIS:AddItem(specPreRaid, "271956", LBIS.L["Shoulder"], "BIS") --Theramore Epaulets
    LBIS:AddItem(specPreRaid, "272105", LBIS.L["Shoulder"], "Alt") --Darkspear Pauldrons
    LBIS:AddItem(specPreRaid, "20055", LBIS.L["Shoulder"], "Alt") --Highlander's Chain Pauldrons
    LBIS:AddItem(specPreRaid, "18720", LBIS.L["Shoulder"], "Alt") --Shroud of the Nathrezim
    LBIS:AddItem(specPreRaid, "18686", LBIS.L["Shoulder"], "Alt") --Bone Golem Shoulders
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
    LBIS:AddItem(specPreRaid, "13120", LBIS.L["Wrist"], "Alt") --Deepfury Bracers
    LBIS:AddItem(specPreRaid, "252570", LBIS.L["Wrist"], "Alt") --Stalker's Mail Bracers
    LBIS:AddItem(specPreRaid, "16710", LBIS.L["Wrist"], "Alt") --Shadowcraft Bracers
    LBIS:AddItem(specPreRaid, "8302", LBIS.L["Wrist"], "Alt") --Hero's Bracers
    LBIS:AddItem(specPreRaid, "13107", LBIS.L["Wrist"], "Alt") --Magiskull Cuffs
    LBIS:AddItem(specPreRaid, "22343", LBIS.L["Hands"], "BIS") --Handguards of Savagery
    LBIS:AddItem(specPreRaid, "8305", LBIS.L["Hands"], "Alt") --Hero's Gauntlets
    LBIS:AddItem(specPreRaid, "14615", LBIS.L["Hands"], "Alt") --Bloodmail Gauntlets
    LBIS:AddItem(specPreRaid, "226883", LBIS.L["Hands"], "Alt") --Beastmaster's Gauntlets
    LBIS:AddItem(specPreRaid, "271945", LBIS.L["Hands"], "Alt") --Theramore Handwraps
    LBIS:AddItem(specPreRaid, "867", LBIS.L["Hands"], "Alt") --Gloves of Holy Might
    LBIS:AddItem(specPreRaid, "272097", LBIS.L["Hands"], "Alt") --Raider Handwraps
    LBIS:AddItem(specPreRaid, "272397", LBIS.L["Waist"], "BIS") --Ranger's Belt
    LBIS:AddItem(specPreRaid, "18393", LBIS.L["Waist"], "Alt") --Warpwood Binding
    LBIS:AddItem(specPreRaid, "280011", LBIS.L["Waist"], "Alt") --Deeproar Cord
    LBIS:AddItem(specPreRaid, "22232", LBIS.L["Waist"], "Alt") --Marksman's Girdle
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "Alt") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "20046", LBIS.L["Waist"], "Alt") --Highlander's Lizardhide Girdle
    LBIS:AddItem(specPreRaid, "20171", LBIS.L["Waist"], "Alt") --Defiler's Lizardhide Girdle
    LBIS:AddItem(specPreRaid, "22748", LBIS.L["Legs"], "BIS") --Sentinel's Chain Leggings
    LBIS:AddItem(specPreRaid, "22673", LBIS.L["Legs"], "Alt") --Outrider's Chain Leggings
    LBIS:AddItem(specPreRaid, "18736", LBIS.L["Legs"], "Alt") --Plaguehound Leggings
    LBIS:AddItem(specPreRaid, "16678", LBIS.L["Legs"], "Alt") --Beaststalker's Pants
    LBIS:AddItem(specPreRaid, "12903", LBIS.L["Legs"], "Alt") --Legguards of the Chromatic Defier
    LBIS:AddItem(specPreRaid, "18524", LBIS.L["Legs"], "Alt") --Leggings of Destruction
    LBIS:AddItem(specPreRaid, "226882", LBIS.L["Legs"], "Alt") --Beastmaster's Pants
    LBIS:AddItem(specPreRaid, "13967", LBIS.L["Feet"], "BIS") --Windreaver Greaves
    LBIS:AddItem(specPreRaid, "226881", LBIS.L["Feet"], "Alt") --Beastmaster's Treads
    LBIS:AddItem(specPreRaid, "13402", LBIS.L["Feet"], "Alt") --Timmy's Galoshes
    LBIS:AddItem(specPreRaid, "16711", LBIS.L["Feet"], "Alt") --Shadowcraft Boots
    LBIS:AddItem(specPreRaid, "13284", LBIS.L["Feet"], "Alt") --Swiftdart Battleboots
    LBIS:AddItem(specPreRaid, "11627", LBIS.L["Feet"], "Alt") --Fleetfoot Greaves
    LBIS:AddItem(specPreRaid, "22340", LBIS.L["Neck"], "BIS") --Pendant of Celerity
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "Alt") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "Alt") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "1443", LBIS.L["Neck"], "Alt") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(specPreRaid, "18317", LBIS.L["Neck"], "Alt") --Tempest Talisman
    LBIS:AddItem(specPreRaid, "19098", LBIS.L["Neck"], "Alt") --Stormpike Sage's Pendant
    LBIS:AddItem(specPreRaid, "19096", LBIS.L["Neck"], "Alt") --Frostwolf Advisor's Pendant
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "BIS") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "18314", LBIS.L["Ring"], "Alt") --Ring of Demonic Guile
    LBIS:AddItem(specPreRaid, "22326", LBIS.L["Ring"], "Alt") --Amalgam's Band
    LBIS:AddItem(specPreRaid, "18103", LBIS.L["Ring"], "Alt") --Band of Rumination
    LBIS:AddItem(specPreRaid, "13098", LBIS.L["Ring"], "Alt") --Painweaver Band
    LBIS:AddItem(specPreRaid, "275685", LBIS.L["Ring"], "Alt") --Stormwind Intelligence Seal
    LBIS:AddItem(specPreRaid, "275831", LBIS.L["Ring"], "Alt") --Highfeather Bangle
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "18371", LBIS.L["Trinket"], "BIS") --Mindtap Talisman
    LBIS:AddItem(specPreRaid, "11832", LBIS.L["Trinket"], "Alt") --Burst of Knowledge
    LBIS:AddItem(specPreRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specPreRaid, "18473", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specPreRaid, "18520", LBIS.L["Main Hand"], "BIS") --Barbarous Blade
    LBIS:AddItem(specPreRaid, "13285", LBIS.L["Main Hand"], "Alt") --The Blackrock Slicer
    LBIS:AddItem(specPreRaid, "13348", LBIS.L["Main Hand"], "Alt") --Demonshear
    LBIS:AddItem(specPreRaid, "1263", LBIS.L["Main Hand"], "Alt") --Brain Hacker
    LBIS:AddItem(specPreRaid, "20069", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "12583", LBIS.L["Main Hand"], "Alt") --Blackhand Doomsaw
    LBIS:AddItem(specPreRaid, "20220", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "12651", LBIS.L["Ranged"], "BIS") --Blackcrow
    LBIS:AddItem(specPreRaid, "280020", LBIS.L["Ranged"], "Alt") --Deep Jungle Rifle
    LBIS:AddItem(specPreRaid, "18680", LBIS.L["Ranged"], "Alt") --Ancient Bone Bow
    LBIS:AddItem(specPreRaid, "16996", LBIS.L["Ranged"], "Alt") --Gorewood Bow
    LBIS:AddItem(specPreRaid, "2099", LBIS.L["Ranged"], "Alt") --Dwarven Hand Cannon
    LBIS:AddItem(specPreRaid, "18388", LBIS.L["Ranged"], "Alt") --Stoneshatter
end
