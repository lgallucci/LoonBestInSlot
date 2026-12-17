function LBIS:LoadWarriorArms()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Warrior"], LBIS.L["Arms"], LBIS.L["PreRaid"], "https://mythicsim.com/wow-forever/bis/arms-warrior")

    LBIS:AddEnchant(specPreRaid, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specPreRaid, "15397", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(specPreRaid, "22599", LBIS.L["Shoulder"]) --Chromatic Mantle of the Dawn
    LBIS:AddEnchant(specPreRaid, "22597", LBIS.L["Shoulder"]) --Nature Mantle of the Dawn
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "13941", LBIS.L["Chest"]) --Enchant Chest - Stats
    LBIS:AddEnchant(specPreRaid, "20010", LBIS.L["Wrist"]) --Enchant Bracer - Superior Strength
    LBIS:AddEnchant(specPreRaid, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(specPreRaid, "20013", LBIS.L["Hands"]) --Enchant Gloves - Greater Strength
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed
    LBIS:AddEnchant(specPreRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility
    LBIS:AddEnchant(specPreRaid, "1249019", LBIS.L["Neck"]) --Enchant Necklace - Strength
    LBIS:AddEnchant(specPreRaid, "20034", LBIS.L["Main Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(specPreRaid, "20030", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Superior Impact
    LBIS:AddEnchant(specPreRaid, "7218", LBIS.L["Main Hand"]) --Iron Counterweight

    LBIS:AddItem(specPreRaid, "12640", LBIS.L["Head"], "BIS") --Lionheart Helm
    LBIS:AddItem(specPreRaid, "20521", LBIS.L["Head"], "Alt") --Fury Visor
    LBIS:AddItem(specPreRaid, "12587", LBIS.L["Head"], "Alt") --Eye of Rend
    LBIS:AddItem(specPreRaid, "11735", LBIS.L["Head"], "Alt") --Ragefury Eyepatch
    LBIS:AddItem(specPreRaid, "226860", LBIS.L["Head"], "Alt") --Crown of Heroism
    LBIS:AddItem(specPreRaid, "252605", LBIS.L["Head"], "Alt") --Black Dragonscale Helm
    LBIS:AddItem(specPreRaid, "20134", LBIS.L["Head"], "Alt") --Skyfury Helm
    LBIS:AddItem(specPreRaid, "12927", LBIS.L["Shoulder"], "BIS") --Truestrike Shoulders
    LBIS:AddItem(specPreRaid, "271955", LBIS.L["Shoulder"], "Alt") --Theramore Pauldrons
    LBIS:AddItem(specPreRaid, "20057", LBIS.L["Shoulder"], "Alt") --Highlander's Plate Spaulders
    LBIS:AddItem(specPreRaid, "22241", LBIS.L["Shoulder"], "Alt") --Dark Warder's Pauldrons
    LBIS:AddItem(specPreRaid, "19058", LBIS.L["Shoulder"], "Alt") --Golden Mantle of the Dawn
    LBIS:AddItem(specPreRaid, "13955", LBIS.L["Shoulder"], "Alt") --Stoneform Shoulders
    LBIS:AddItem(specPreRaid, "272105", LBIS.L["Shoulder"], "Alt") --Darkspear Pauldrons
    LBIS:AddItem(specPreRaid, "20212", LBIS.L["Shoulder"], "Alt") --Defiler's Plate Spaulders
    LBIS:AddItem(specPreRaid, "16995", LBIS.L["Shoulder"], "Alt") --Duskwing Mantle
    LBIS:AddItem(specPreRaid, "13340", LBIS.L["Back"], "BIS") --Cape of the Black Baron
    LBIS:AddItem(specPreRaid, "20073", LBIS.L["Back"], "Alt") --Cloak of the Honor Guard
    LBIS:AddItem(specPreRaid, "11626", LBIS.L["Back"], "Alt") --Blackveil Cape
    LBIS:AddItem(specPreRaid, "22337", LBIS.L["Back"], "Alt") --Shroud of Domination
    LBIS:AddItem(specPreRaid, "18496", LBIS.L["Back"], "Alt") --Heliotrope Cloak
    LBIS:AddItem(specPreRaid, "272698", LBIS.L["Back"], "Alt") --Premier Sergeant's Cloak
    LBIS:AddItem(specPreRaid, "20068", LBIS.L["Back"], "Alt") --Deathguard's Cloak
    LBIS:AddItem(specPreRaid, "272578", LBIS.L["Back"], "Alt") --Premier Sergeant's Cloak
    LBIS:AddItem(specPreRaid, "252484", LBIS.L["Chest"], "BIS") --Timbermaw Tunic
    LBIS:AddItem(specPreRaid, "11726", LBIS.L["Chest"], "Alt") --Savage Gladiator Chain
    LBIS:AddItem(specPreRaid, "252483", LBIS.L["Chest"], "Alt") --Dawn Armor
    LBIS:AddItem(specPreRaid, "15141", LBIS.L["Chest"], "Alt") --Onyxia Scale Breastplate
    LBIS:AddItem(specPreRaid, "13944", LBIS.L["Chest"], "Alt") --Tombstone Breastplate
    LBIS:AddItem(specPreRaid, "12757", LBIS.L["Chest"], "Alt") --Breastplate of Bloodthirst
    LBIS:AddItem(specPreRaid, "19587", LBIS.L["Wrist"], "BIS") --Forest Stalker's Bracers
    LBIS:AddItem(specPreRaid, "13400", LBIS.L["Wrist"], "Alt") --Vambraces of the Sadist
    LBIS:AddItem(specPreRaid, "18375", LBIS.L["Wrist"], "Alt") --Bracers of the Eclipse
    LBIS:AddItem(specPreRaid, "18533", LBIS.L["Wrist"], "Alt") --Gordok Bracers of Power
    LBIS:AddItem(specPreRaid, "22204", LBIS.L["Wrist"], "Alt") --Wristguards of Renown
    LBIS:AddItem(specPreRaid, "250581", LBIS.L["Wrist"], "Alt") --Officer's Wristguards
    LBIS:AddItem(specPreRaid, "271940", LBIS.L["Hands"], "BIS") --Theramore Gauntlets
    LBIS:AddItem(specPreRaid, "272095", LBIS.L["Hands"], "Alt") --Raider Gauntlets
    LBIS:AddItem(specPreRaid, "226861", LBIS.L["Hands"], "Alt") --Gauntlets of Heroism
    LBIS:AddItem(specPreRaid, "19049", LBIS.L["Hands"], "Alt") --Timbermaw Brawlers
    LBIS:AddItem(specPreRaid, "15063", LBIS.L["Hands"], "Alt") --Devilsaur Gauntlets
    LBIS:AddItem(specPreRaid, "13162", LBIS.L["Hands"], "Alt") --Reiver Claws
    LBIS:AddItem(specPreRaid, "14615", LBIS.L["Hands"], "Alt") --Bloodmail Gauntlets
    LBIS:AddItem(specPreRaid, "272403", LBIS.L["Waist"], "BIS") --Valiant's Waistguard
    LBIS:AddItem(specPreRaid, "20041", LBIS.L["Waist"], "Alt") --Highlander's Plate Girdle
    LBIS:AddItem(specPreRaid, "13959", LBIS.L["Waist"], "Alt") --Omokk's Girth Restrainer
    LBIS:AddItem(specPreRaid, "18393", LBIS.L["Waist"], "Alt") --Warpwood Binding
    LBIS:AddItem(specPreRaid, "252473", LBIS.L["Waist"], "Alt") --Prowler's Leather Waistguard
    LBIS:AddItem(specPreRaid, "13252", LBIS.L["Waist"], "Alt") --Cloudrunner Girdle
    LBIS:AddItem(specPreRaid, "20204", LBIS.L["Waist"], "Alt") --Defiler's Plate Girdle
    LBIS:AddItem(specPreRaid, "22672", LBIS.L["Legs"], "BIS") --Sentinel's Plate Legguards
    LBIS:AddItem(specPreRaid, "22673", LBIS.L["Legs"], "Alt") --Outrider's Chain Leggings
    LBIS:AddItem(specPreRaid, "15065", LBIS.L["Legs"], "Alt") --Warbear Woolies
    LBIS:AddItem(specPreRaid, "14554", LBIS.L["Legs"], "Alt") --Cloudkeeper Legplates
    LBIS:AddItem(specPreRaid, "15062", LBIS.L["Legs"], "Alt") --Devilsaur Leggings
    LBIS:AddItem(specPreRaid, "226859", LBIS.L["Legs"], "Alt") --Legplates of Heroism
    LBIS:AddItem(specPreRaid, "13498", LBIS.L["Legs"], "Alt") --Handcrafted Mastersmith Leggings
    LBIS:AddItem(specPreRaid, "226857", LBIS.L["Feet"], "BIS") --Battleboots of Heroism
    LBIS:AddItem(specPreRaid, "287033", LBIS.L["Feet"], "Alt") --Furbolg Berserker's Boots
    LBIS:AddItem(specPreRaid, "280078", LBIS.L["Feet"], "Alt") --Apprentice's Protective Treads
    LBIS:AddItem(specPreRaid, "12555", LBIS.L["Feet"], "Alt") --Battlechaser's Greaves
    LBIS:AddItem(specPreRaid, "275618", LBIS.L["Feet"], "Alt") --Scalegut Treaders
    LBIS:AddItem(specPreRaid, "20048", LBIS.L["Feet"], "Alt") --Highlander's Plate Greaves
    LBIS:AddItem(specPreRaid, "20208", LBIS.L["Feet"], "Alt") --Defiler's Plate Greaves
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "BIS") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "Alt") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "12929", LBIS.L["Neck"], "Alt") --Emberfury Talisman
    LBIS:AddItem(specPreRaid, "18317", LBIS.L["Neck"], "Alt") --Tempest Talisman
    LBIS:AddItem(specPreRaid, "13089", LBIS.L["Neck"], "Alt") --Skibi's Pendant
    LBIS:AddItem(specPreRaid, "277202", LBIS.L["Neck"], "Alt") --Artifact Seeker's Pendant
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "BIS") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "12548", LBIS.L["Ring"], "Alt") --Magni's Will
    LBIS:AddItem(specPreRaid, "19514", LBIS.L["Ring"], "Alt") --Protector's Band
    LBIS:AddItem(specPreRaid, "13098", LBIS.L["Ring"], "Alt") --Painweaver Band
    LBIS:AddItem(specPreRaid, "284282", LBIS.L["Ring"], "Alt") --Queen Guard's Royal Seal
    LBIS:AddItem(specPreRaid, "2246", LBIS.L["Ring"], "Alt") --Myrmidon's Signet
    LBIS:AddItem(specPreRaid, "19510", LBIS.L["Ring"], "Alt") --Legionnaire's Band
    LBIS:AddItem(specPreRaid, "22255", LBIS.L["Ring"], "Alt") --Magma Forged Band
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "19289", LBIS.L["Trinket"], "BIS") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specPreRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specPreRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "647", LBIS.L["Main Hand"], "BIS") --Destiny
    LBIS:AddItem(specPreRaid, "12790", LBIS.L["Main Hand"], "Alt") --Arcanite Champion
    LBIS:AddItem(specPreRaid, "13348", LBIS.L["Main Hand"], "Alt") --Demonshear
    LBIS:AddItem(specPreRaid, "13285", LBIS.L["Main Hand"], "Alt") --The Blackrock Slicer
    LBIS:AddItem(specPreRaid, "12651", LBIS.L["Ranged"], "BIS") --Blackcrow
    LBIS:AddItem(specPreRaid, "2100", LBIS.L["Ranged"], "Alt") --Precisely Calibrated Boomstick
    LBIS:AddItem(specPreRaid, "280083", LBIS.L["Ranged"], "Alt") --Truesight Rifle
    LBIS:AddItem(specPreRaid, "287070", LBIS.L["Ranged"], "Alt") --Skypierce Javelin
    LBIS:AddItem(specPreRaid, "12653", LBIS.L["Ranged"], "Alt") --Riphook
    LBIS:AddItem(specPreRaid, "18680", LBIS.L["Ranged"], "Alt") --Ancient Bone Bow
end
