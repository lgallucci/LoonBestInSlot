function LBIS:LoadWarriorArms()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Warrior"], LBIS.L["Arms"], "PreRaid", "https://www.wowhead.com/forever/guide/classes/warrior/arms/bis-gear")

    LBIS:AddEnchant(specPreRaid, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specPreRaid, "15397", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(specPreRaid, "1249019", LBIS.L["Neck"]) --Enchant Necklace - Strength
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
    LBIS:AddEnchant(specPreRaid, "20034", LBIS.L["Two Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(specPreRaid, "20030", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Superior Impact
    LBIS:AddEnchant(specPreRaid, "7218", LBIS.L["Two Hand"]) --Iron Counterweight

    LBIS:AddItem(specPreRaid, "12640", LBIS.L["Head"], "BIS") --Lionheart Helm
    LBIS:AddItem(specPreRaid, "20521", LBIS.L["Head"], "Alt") --Fury Visor
    LBIS:AddItem(specPreRaid, "12587", LBIS.L["Head"], "Alt") --Eye of Rend
    LBIS:AddItem(specPreRaid, "13404", LBIS.L["Head"], "Alt") --Mask of the Unforgiven
    LBIS:AddItem(specPreRaid, "22241", LBIS.L["Shoulder"], "BIS") --Dark Warder's Pauldrons
    LBIS:AddItem(specPreRaid, "271956", LBIS.L["Shoulder"], "Alt") --Theramore Epaulets
    LBIS:AddItem(specPreRaid, "272106", LBIS.L["Shoulder"], "Alt") --Darkspear Epaulets
    LBIS:AddItem(specPreRaid, "272637", LBIS.L["Shoulder"], "Alt") --Premier Mortarplate Shoulders
    LBIS:AddItem(specPreRaid, "12927", LBIS.L["Shoulder"], "Alt") --Truestrike Shoulders
    LBIS:AddItem(specPreRaid, "275737", LBIS.L["Shoulder"], "Alt") --Hermit's Pauldron
    LBIS:AddItem(specPreRaid, "20517", LBIS.L["Shoulder"], "Alt") --Razorsteel Shoulders
    LBIS:AddItem(specPreRaid, "272414", LBIS.L["Back"], "BIS") --Howler's Furs
    LBIS:AddItem(specPreRaid, "13340", LBIS.L["Back"], "Alt") --Cape of the Black Baron
    LBIS:AddItem(specPreRaid, "22337", LBIS.L["Back"], "Alt") --Shroud of Domination
    LBIS:AddItem(specPreRaid, "252484", LBIS.L["Chest"], "BIS") --Timbermaw Tunic
    LBIS:AddItem(specPreRaid, "226862", LBIS.L["Chest"], "Alt") --Breastplate of Heroism
    LBIS:AddItem(specPreRaid, "11726", LBIS.L["Chest"], "Alt") --Savage Gladiator Chain
    LBIS:AddItem(specPreRaid, "13944", LBIS.L["Chest"], "Alt") --Tombstone Breastplate
    LBIS:AddItem(specPreRaid, "280073", LBIS.L["Chest"], "Alt") --Burnished Pridescales
    LBIS:AddItem(specPreRaid, "13400", LBIS.L["Wrist"], "BIS") --Vambraces of the Sadist
    LBIS:AddItem(specPreRaid, "12936", LBIS.L["Wrist"], "Alt") --Battleborn Armbraces
    LBIS:AddItem(specPreRaid, "280061", LBIS.L["Wrist"], "Alt") --Spike Crested Bracers
    LBIS:AddItem(specPreRaid, "280010", LBIS.L["Wrist"], "Alt") --Gargantuan Wristguards
    LBIS:AddItem(specPreRaid, "15063", LBIS.L["Hands"], "BIS") --Devilsaur Gauntlets
    LBIS:AddItem(specPreRaid, "271940", LBIS.L["Hands"], "BIS") --Theramore Gauntlets
    LBIS:AddItem(specPreRaid, "272095", LBIS.L["Hands"], "BIS") --Raider Gauntlets
    LBIS:AddItem(specPreRaid, "226861", LBIS.L["Hands"], "Alt") --Gauntlets of Heroism
    LBIS:AddItem(specPreRaid, "18722", LBIS.L["Hands"], "Alt") --Death Grips
    LBIS:AddItem(specPreRaid, "272403", LBIS.L["Waist"], "BIS") --Valiant's Waistguard
    LBIS:AddItem(specPreRaid, "20041", LBIS.L["Waist"], "Alt") --Highlander's Plate Girdle
    LBIS:AddItem(specPreRaid, "20204", LBIS.L["Waist"], "Alt") --Defiler's Plate Girdle
    LBIS:AddItem(specPreRaid, "13142", LBIS.L["Waist"], "Alt") --Brigam Girdle
    LBIS:AddItem(specPreRaid, "13959", LBIS.L["Waist"], "Alt") --Omokk's Girth Restrainer
    LBIS:AddItem(specPreRaid, "15062", LBIS.L["Legs"], "BIS") --Devilsaur Leggings
    LBIS:AddItem(specPreRaid, "22672", LBIS.L["Legs"], "BIS") --Sentinel's Plate Legguards
    LBIS:AddItem(specPreRaid, "22651", LBIS.L["Legs"], "BIS") --Outrider's Plate Legguards
    LBIS:AddItem(specPreRaid, "226859", LBIS.L["Legs"], "Alt") --Legplates of Heroism
    LBIS:AddItem(specPreRaid, "280024", LBIS.L["Legs"], "Alt") --Legplates of Reinforced Crystal
    LBIS:AddItem(specPreRaid, "12963", LBIS.L["Legs"], "Alt") --Blademaster Leggings
    LBIS:AddItem(specPreRaid, "21995", LBIS.L["Feet"], "BIS") --Boots of Heroism
    LBIS:AddItem(specPreRaid, "272477", LBIS.L["Feet"], "Alt") --Premier Mortarplate Boots
    LBIS:AddItem(specPreRaid, "14616", LBIS.L["Feet"], "Alt") --Bloodmail Boots
    LBIS:AddItem(specPreRaid, "287033", LBIS.L["Feet"], "Alt") --Furbolg Berserker's Boots
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "BIS") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "BIS") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "22150", LBIS.L["Neck"], "Alt") --Beads of Ogre Might
    LBIS:AddItem(specPreRaid, "11933", LBIS.L["Neck"], "Alt") --Imperial Jewel
    LBIS:AddItem(specPreRaid, "17044", LBIS.L["Neck"], "Alt") --Will of the Martyr
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "BIS") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "12548", LBIS.L["Ring"], "Alt") --Magni's Will
    LBIS:AddItem(specPreRaid, "17713", LBIS.L["Ring"], "Alt") --Blackstone Ring
    LBIS:AddItem(specPreRaid, "13098", LBIS.L["Ring"], "Alt") --Painweaver Band
    LBIS:AddItem(specPreRaid, "2246", LBIS.L["Ring"], "Alt") --Myrmidon's Signet
    LBIS:AddItem(specPreRaid, "22255", LBIS.L["Ring"], "Alt") --Magma Forged Band
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "BIS") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "11815", LBIS.L["Trinket"], "BIS") --Hand of Justice
    LBIS:AddItem(specPreRaid, "19289", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specPreRaid, "13209", LBIS.L["Trinket"], "Alt") --Seal of the Dawn
    LBIS:AddItem(specPreRaid, "13382", LBIS.L["Trinket"], "Alt") --Cannonball Runner
    LBIS:AddItem(specPreRaid, "647", LBIS.L["Two Hand"], "BIS") --Destiny
    LBIS:AddItem(specPreRaid, "12592", LBIS.L["Two Hand"], "Alt") --Blackblade of Shahram
    LBIS:AddItem(specPreRaid, "13505", LBIS.L["Two Hand"], "Alt") --Runeblade of Baron Rivendare
    LBIS:AddItem(specPreRaid, "19323", LBIS.L["Two Hand"], "Alt") --The Unstoppable Force
    LBIS:AddItem(specPreRaid, "1263", LBIS.L["Two Hand"], "Alt") --Brain Hacker
    LBIS:AddItem(specPreRaid, "18520", LBIS.L["Two Hand"], "Alt") --Barbarous Blade
    LBIS:AddItem(specPreRaid, "13163", LBIS.L["Two Hand"], "Alt") --Relentless Scythe
    LBIS:AddItem(specPreRaid, "19106", LBIS.L["Two Hand"], "Alt") --Ice Barbed Spear
    LBIS:AddItem(specPreRaid, "280056", LBIS.L["Two Hand"], "Alt") --Flameslash Crescent
end
