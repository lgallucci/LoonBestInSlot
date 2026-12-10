function LBIS:LoadWarriorFury()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Warrior"], LBIS.L["Fury"], "PreRaid", "https://www.wowhead.com/forever/guide/classes/warrior/fury/bis-gear")

    LBIS:AddEnchant(specPreRaid, "20034", LBIS.L["Neck"].."~"..LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(specPreRaid, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specPreRaid, "22599", LBIS.L["Shoulder"]) --Chromatic Mantle of the Dawn
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "20013", LBIS.L["Hands"]) --Enchant Gloves - Greater Strength
    LBIS:AddEnchant(specPreRaid, "20010", LBIS.L["Wrist"]) --Enchant Bracer - Superior Strength
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed

    LBIS:AddItem(specPreRaid, "12640", LBIS.L["Head"], "BIS") --Lionheart Helm
    LBIS:AddItem(specPreRaid, "12587", LBIS.L["Head"], "Alt") --Eye of Rend
    LBIS:AddItem(specPreRaid, "20521", LBIS.L["Head"], "Alt") --Fury Visor
    LBIS:AddItem(specPreRaid, "11735", LBIS.L["Head"], "Alt") --Ragefury Eyepatch
    LBIS:AddItem(specPreRaid, "22241", LBIS.L["Shoulder"], "BIS") --Dark Warder's Pauldrons
    LBIS:AddItem(specPreRaid, "12927", LBIS.L["Shoulder"], "Alt") --Truestrike Shoulders
    LBIS:AddItem(specPreRaid, "14503", LBIS.L["Shoulder"], "Alt") --Death's Clutch
    LBIS:AddItem(specPreRaid, "20517", LBIS.L["Shoulder"], "Alt") --Razorsteel Shoulders
    LBIS:AddItem(specPreRaid, "272414", LBIS.L["Back"], "BIS") --Howler's Furs
    LBIS:AddItem(specPreRaid, "13340", LBIS.L["Back"], "Alt") --Cape of the Black Baron
    LBIS:AddItem(specPreRaid, "11626", LBIS.L["Back"], "Alt") --Blackveil Cape
    LBIS:AddItem(specPreRaid, "22337", LBIS.L["Back"], "Alt") --Shroud of Domination
    LBIS:AddItem(specPreRaid, "252484", LBIS.L["Chest"], "BIS") --Timbermaw Tunic
    LBIS:AddItem(specPreRaid, "252483", LBIS.L["Chest"], "Alt") --Dawn Armor
    LBIS:AddItem(specPreRaid, "11726", LBIS.L["Chest"], "Alt") --Savage Gladiator Chain
    LBIS:AddItem(specPreRaid, "13944", LBIS.L["Chest"], "Alt") --Tombstone Breastplate
    LBIS:AddItem(specPreRaid, "12936", LBIS.L["Wrist"], "BIS") --Battleborn Armbraces
    LBIS:AddItem(specPreRaid, "19578", LBIS.L["Wrist"], "BIS") --Berserker Bracers
    LBIS:AddItem(specPreRaid, "13400", LBIS.L["Wrist"], "Alt") --Vambraces of the Sadist
    LBIS:AddItem(specPreRaid, "18375", LBIS.L["Wrist"], "Alt") --Bracers of the Eclipse
    LBIS:AddItem(specPreRaid, "272095", LBIS.L["Hands"], "BIS") --Raider Gauntlets
    LBIS:AddItem(specPreRaid, "15063", LBIS.L["Hands"], "BIS") --Devilsaur Gauntlets
    LBIS:AddItem(specPreRaid, "226861", LBIS.L["Hands"], "Alt") --Gauntlets of Heroism
    LBIS:AddItem(specPreRaid, "19049", LBIS.L["Hands"], "Alt") --Timbermaw Brawlers
    LBIS:AddItem(specPreRaid, "272403", LBIS.L["Waist"], "BIS") --Valiant's Waistguard
    LBIS:AddItem(specPreRaid, "272791", LBIS.L["Waist"], "Alt") --Premier Knight-Captain's Plate Girdle
    LBIS:AddItem(specPreRaid, "13959", LBIS.L["Waist"], "Alt") --Omokk's Girth Restrainer
    LBIS:AddItem(specPreRaid, "15062", LBIS.L["Legs"], "BIS") --Devilsaur Leggings
    LBIS:AddItem(specPreRaid, "22651", LBIS.L["Legs"], "BIS") --Outrider's Plate Legguards
    LBIS:AddItem(specPreRaid, "22672", LBIS.L["Legs"], "BIS") --Sentinel's Plate Legguards
    LBIS:AddItem(specPreRaid, "13498", LBIS.L["Legs"], "Alt") --Handcrafted Mastersmith Leggings
    LBIS:AddItem(specPreRaid, "226859", LBIS.L["Legs"], "Alt") --Legplates of Heroism
    LBIS:AddItem(specPreRaid, "287033", LBIS.L["Feet"], "BIS") --Furbolg Berserker's Boots
    LBIS:AddItem(specPreRaid, "226857", LBIS.L["Feet"], "BIS") --Battleboots of Heroism
    LBIS:AddItem(specPreRaid, "12555", LBIS.L["Feet"], "Alt") --Battlechaser's Greaves
    LBIS:AddItem(specPreRaid, "13967", LBIS.L["Feet"], "Alt") --Windreaver Greaves
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "BIS") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "BIS") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "22150", LBIS.L["Neck"], "Alt") --Beads of Ogre Might
    LBIS:AddItem(specPreRaid, "12929", LBIS.L["Neck"], "Alt") --Emberfury Talisman
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "BIS") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "12548", LBIS.L["Ring"], "Alt") --Magni's Will
    LBIS:AddItem(specPreRaid, "13098", LBIS.L["Ring"], "Alt") --Painweaver Band
    LBIS:AddItem(specPreRaid, "17713", LBIS.L["Ring"], "Alt") --Blackstone Ring
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "BIS") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "13209", LBIS.L["Trinket"], "Alt") --Seal of the Dawn
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specPreRaid, "260205", LBIS.L["Trinket"], "Alt") --Highborne Research Tablet
    LBIS:AddItem(specPreRaid, "22384", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "BIS") --Persuader
    LBIS:AddItem(specPreRaid, "11684", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "BIS") --Ironfoe
    LBIS:AddItem(specPreRaid, "12940", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Dal'Rend's Sacred Charge
    LBIS:AddItem(specPreRaid, "19104", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Stormstrike Hammer
    LBIS:AddItem(specPreRaid, "19103", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Frostbite
    LBIS:AddItem(specPreRaid, "6622", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Sword of Zeal
    LBIS:AddItem(specPreRaid, "13361", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Skullforge Reaver
    LBIS:AddItem(specPreRaid, "647", LBIS.L["Two Hand"], "BIS") --Destiny
    LBIS:AddItem(specPreRaid, "12592", LBIS.L["Two Hand"], "BIS") --Blackblade of Shahram
    LBIS:AddItem(specPreRaid, "19323", LBIS.L["Two Hand"], "Alt") --The Unstoppable Force
    LBIS:AddItem(specPreRaid, "13505", LBIS.L["Two Hand"], "Alt") --Runeblade of Baron Rivendare
    LBIS:AddItem(specPreRaid, "18520", LBIS.L["Two Hand"], "Alt") --Barbarous Blade
    LBIS:AddItem(specPreRaid, "871", LBIS.L["Off Hand"], "BIS") --Flurry Axe
    LBIS:AddItem(specPreRaid, "12939", LBIS.L["Off Hand"], "Alt") --Dal'Rend's Tribal Guardian
    LBIS:AddItem(specPreRaid, "15806", LBIS.L["Off Hand"], "Alt") --Mirah's Song
    LBIS:AddItem(specPreRaid, "19107", LBIS.L["Ranged"], "BIS") --Bloodseeker
    LBIS:AddItem(specPreRaid, "12651", LBIS.L["Ranged"], "BIS") --Blackcrow
    LBIS:AddItem(specPreRaid, "18323", LBIS.L["Ranged"], "Alt") --Satyr's Bow
    LBIS:AddItem(specPreRaid, "280020", LBIS.L["Ranged"], "Alt") --Deep Jungle Rifle
end
