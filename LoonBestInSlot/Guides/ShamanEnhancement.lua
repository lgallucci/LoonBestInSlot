function LBIS:LoadShamanEnhancement()
    local spec0 = LBIS:RegisterSpec(LBIS.L["Shaman"], LBIS.L["Enhancement"], "0", "https://www.wowhead.com/forever/guide/classes/shaman/enhancement/bis-gear")

    LBIS:AddEnchant(spec0, "20034", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(spec0, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(spec0, "1249019", LBIS.L["Neck"]) --Formula: Enchant Necklace - Strength
    LBIS:AddEnchant(spec0, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(spec0, "20025", LBIS.L["Chest"]) --Formula: Enchant Chest - Greater Stats
    LBIS:AddEnchant(spec0, "20010", LBIS.L["Wrist"]) --Formula: Enchant Bracer - Superior Strength
    LBIS:AddEnchant(spec0, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(spec0, "20023", LBIS.L["Feet"]) --Formula: Enchant Boots - Greater Agility

    LBIS:AddItem(spec0, "227021", LBIS.L["Head"], "BIS") --Face of The Five Thunders
    LBIS:AddItem(spec0, "252605", LBIS.L["Head"], "Alt") --Black Dragonscale Helm
    LBIS:AddItem(spec0, "20134", LBIS.L["Head"], "Alt") --Skyfury Helm
    LBIS:AddItem(spec0, "12587", LBIS.L["Head"], "Alt") --Eye of Rend
    LBIS:AddItem(spec0, "227003", LBIS.L["Shoulder"], "BIS") --Pauldrons of The Five Thunders
    LBIS:AddItem(spec0, "277117", LBIS.L["Shoulder"], "Alt") --Savage Gladiator Shoulders
    LBIS:AddItem(spec0, "14503", LBIS.L["Shoulder"], "Alt") --Death's Clutch
    LBIS:AddItem(spec0, "19050", LBIS.L["Shoulder"], "Alt") --Mantle of the Timbermaw
    LBIS:AddItem(spec0, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(spec0, "272414", LBIS.L["Back"], "Alt") --Howler's Furs
    LBIS:AddItem(spec0, "13340", LBIS.L["Back"], "Alt") --Cape of the Black Baron
    LBIS:AddItem(spec0, "18496", LBIS.L["Back"], "Alt") --Heliotrope Cloak
    LBIS:AddItem(spec0, "227024", LBIS.L["Chest"], "BIS") --Chain of The Five Thunders
    LBIS:AddItem(spec0, "252484", LBIS.L["Chest"], "Alt") --Timbermaw Tunic
    LBIS:AddItem(spec0, "11726", LBIS.L["Chest"], "Alt") --Savage Gladiator Chain
    LBIS:AddItem(spec0, "13944", LBIS.L["Chest"], "Alt") --Tombstone Breastplate
    LBIS:AddItem(spec0, "227017", LBIS.L["Wrist"], "BIS") --Bands of The Five Thunders
    LBIS:AddItem(spec0, "12966", LBIS.L["Wrist"], "Alt") --Blackmist Armguards
    LBIS:AddItem(spec0, "16714", LBIS.L["Wrist"], "Alt") --Wildheart Bracers
    LBIS:AddItem(spec0, "227006", LBIS.L["Hands"], "BIS") --Gauntlets of The Five Thunders
    LBIS:AddItem(spec0, "14615", LBIS.L["Hands"], "Alt") --Bloodmail Gauntlets
    LBIS:AddItem(spec0, "20133", LBIS.L["Hands"], "Alt") --Skyfury Gauntlets
    LBIS:AddItem(spec0, "15063", LBIS.L["Hands"], "Alt") --Devilsaur Gauntlets
    LBIS:AddItem(spec0, "227018", LBIS.L["Waist"], "BIS") --Girdle of The Five Thunders
    LBIS:AddItem(spec0, "18405", LBIS.L["Waist"], "Alt") --Belt of the Archmage
    LBIS:AddItem(spec0, "272410", LBIS.L["Waist"], "Alt") --Windseeker's Belt
    LBIS:AddItem(spec0, "13956", LBIS.L["Waist"], "Alt") --Clutch of Andros
    LBIS:AddItem(spec0, "252486", LBIS.L["Legs"], "BIS") --Ironfeather Leggings
    LBIS:AddItem(spec0, "252606", LBIS.L["Legs"], "Alt") --Pristine Scorpid Leggings
    LBIS:AddItem(spec0, "14612", LBIS.L["Legs"], "Alt") --Bloodmail Legguards
    LBIS:AddItem(spec0, "15062", LBIS.L["Legs"], "Alt") --Devilsaur Leggings
    LBIS:AddItem(spec0, "14616", LBIS.L["Feet"], "BIS") --Bloodmail Boots
    LBIS:AddItem(spec0, "227023", LBIS.L["Feet"], "Alt") --Treads of The Five Thunders
    LBIS:AddItem(spec0, "22240", LBIS.L["Feet"], "Alt") --Greaves of Withering Despair
    LBIS:AddItem(spec0, "22231", LBIS.L["Feet"], "Alt") --Kayser's Boots of Precision
    LBIS:AddItem(spec0, "22403", LBIS.L["Neck"], "BIS") --Nacreous Shell Necklace
    LBIS:AddItem(spec0, "22150", LBIS.L["Neck"], "Alt") --Beads of Ogre Might
    LBIS:AddItem(spec0, "15411", LBIS.L["Neck"], "Alt") --Mark of Fordring
    LBIS:AddItem(spec0, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(spec0, "272406", LBIS.L["Ring"], "Alt") --Channeler's Ring
    LBIS:AddItem(spec0, "17713", LBIS.L["Ring"], "Alt") --Blackstone Ring
    LBIS:AddItem(spec0, "18314", LBIS.L["Ring"], "Alt") --Ring of Demonic Guile
    LBIS:AddItem(spec0, "13965", LBIS.L["Trinket"], "BIS") --Blackhand's Breadth
    LBIS:AddItem(spec0, "22321", LBIS.L["Trinket"], "Alt") --Heart of Wyrmthalak
    LBIS:AddItem(spec0, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(spec0, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(spec0, "19323", LBIS.L["Two Hand"], "BIS") --The Unstoppable Force
    LBIS:AddItem(spec0, "1263", LBIS.L["Two Hand"], "Alt") --Brain Hacker
    LBIS:AddItem(spec0, "280056", LBIS.L["Two Hand"], "Alt") --Flameslash Crescent
    LBIS:AddItem(spec0, "280018", LBIS.L["Two Hand"], "Alt") --Hammer of Thundering Hooves
    LBIS:AddItem(spec0, "13285", LBIS.L["Two Hand"], "Alt") --The Blackrock Slicer
    LBIS:AddItem(spec0, "12969", LBIS.L["Two Hand"], "Alt") --Seeping Willow
    LBIS:AddItem(spec0, "272432", LBIS.L["Ranged"], "BIS") --Totem of the Maelstrom
    LBIS:AddItem(spec0, "23199", LBIS.L["Ranged"], "Alt") --Totem of the Storm
    LBIS:AddItem(spec0, "22395", LBIS.L["Ranged"], "Alt") --Totem of Rage
end
