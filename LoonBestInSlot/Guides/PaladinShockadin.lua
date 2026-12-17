function LBIS:LoadPaladinShockadin()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Paladin"], LBIS.L["Shockadin"], LBIS.L["PreRaid"], "https://mythicsim.com/wow-forever/bis/shockadin-paladin")

    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "20014", LBIS.L["Back"]) --Enchant Cloak - Greater Resistance
    LBIS:AddEnchant(specPreRaid, "20028", LBIS.L["Chest"]) --Enchant Chest - Major Intellect
    LBIS:AddEnchant(specPreRaid, "23802", LBIS.L["Wrist"]) --Enchant Bracer - Healing Power
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Hands"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(specPreRaid, "1248805", LBIS.L["Main Hand"]) --Enchant Weapon - Revelation
    LBIS:AddEnchant(specPreRaid, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom
    LBIS:AddEnchant(specPreRaid, "1248636", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Mighty Healing Power

    LBIS:AddItem(specPreRaid, "250599", LBIS.L["Head"], "BIS") --Stalwart Helm
    LBIS:AddItem(specPreRaid, "252604", LBIS.L["Head"], "Alt") --Blue Dragonscale Helm
    LBIS:AddItem(specPreRaid, "22267", LBIS.L["Head"], "Alt") --Spellweaver's Turban
    LBIS:AddItem(specPreRaid, "226976", LBIS.L["Head"], "Alt") --Soulforge Greathelm
    LBIS:AddItem(specPreRaid, "252605", LBIS.L["Head"], "Alt") --Black Dragonscale Helm
    LBIS:AddItem(specPreRaid, "18727", LBIS.L["Head"], "Alt") --Crimson Felt Hat
    LBIS:AddItem(specPreRaid, "226969", LBIS.L["Shoulder"], "BIS") --Soulforge Spaulders
    LBIS:AddItem(specPreRaid, "19050", LBIS.L["Shoulder"], "Alt") --Mantle of the Timbermaw
    LBIS:AddItem(specPreRaid, "272958", LBIS.L["Shoulder"], "Alt") --Darkspear Shoulderguards
    LBIS:AddItem(specPreRaid, "18681", LBIS.L["Shoulder"], "Alt") --Burial Shawl
    LBIS:AddItem(specPreRaid, "18720", LBIS.L["Shoulder"], "Alt") --Shroud of the Nathrezim
    LBIS:AddItem(specPreRaid, "15067", LBIS.L["Shoulder"], "Alt") --Ironfeather Shoulders
    LBIS:AddItem(specPreRaid, "272957", LBIS.L["Shoulder"], "Alt") --Theramore Shoulderguards
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(specPreRaid, "11623", LBIS.L["Back"], "Alt") --Spritecaster Cape
    LBIS:AddItem(specPreRaid, "18496", LBIS.L["Back"], "Alt") --Heliotrope Cloak
    LBIS:AddItem(specPreRaid, "19121", LBIS.L["Back"], "Alt") --Deep Woodlands Cloak
    LBIS:AddItem(specPreRaid, "252483", LBIS.L["Chest"], "BIS") --Dawn Armor
    LBIS:AddItem(specPreRaid, "226973", LBIS.L["Chest"], "Alt") --Soulforge Breastplate
    LBIS:AddItem(specPreRaid, "226992", LBIS.L["Chest"], "Alt") --Soulforge Chestguards
    LBIS:AddItem(specPreRaid, "252484", LBIS.L["Chest"], "Alt") --Timbermaw Tunic
    LBIS:AddItem(specPreRaid, "15141", LBIS.L["Chest"], "Alt") --Onyxia Scale Breastplate
    LBIS:AddItem(specPreRaid, "13314", LBIS.L["Chest"], "Alt") --Alanna's Embrace
    LBIS:AddItem(specPreRaid, "12936", LBIS.L["Wrist"], "BIS") --Battleborn Armbraces
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "226970", LBIS.L["Wrist"], "Alt") --Soulforge Bracers
    LBIS:AddItem(specPreRaid, "18497", LBIS.L["Wrist"], "Alt") --Sublime Wristguards
    LBIS:AddItem(specPreRaid, "287030", LBIS.L["Wrist"], "Alt") --Blackmaw Bindings
    LBIS:AddItem(specPreRaid, "18458", LBIS.L["Wrist"], "Alt") --Modest Armguards
    LBIS:AddItem(specPreRaid, "226975", LBIS.L["Hands"], "BIS") --Soulforge Gauntlets
    LBIS:AddItem(specPreRaid, "18367", LBIS.L["Hands"], "Alt") --Gordok's Gauntlets
    LBIS:AddItem(specPreRaid, "13253", LBIS.L["Hands"], "Alt") --Hands of Power
    LBIS:AddItem(specPreRaid, "272101", LBIS.L["Hands"], "Alt") --Raider Handguards
    LBIS:AddItem(specPreRaid, "12632", LBIS.L["Hands"], "Alt") --Storm Gauntlets
    LBIS:AddItem(specPreRaid, "13344", LBIS.L["Hands"], "Alt") --Dracorian Gauntlets
    LBIS:AddItem(specPreRaid, "271950", LBIS.L["Hands"], "Alt") --Theramore Handguards
    LBIS:AddItem(specPreRaid, "226971", LBIS.L["Waist"], "BIS") --Soulforge Belt
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "Alt") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "20163", LBIS.L["Waist"], "Alt") --Defiler's Cloth Girdle
    LBIS:AddItem(specPreRaid, "18721", LBIS.L["Waist"], "Alt") --Barrage Girdle
    LBIS:AddItem(specPreRaid, "272404", LBIS.L["Waist"], "Alt") --Vindicator's Belt
    LBIS:AddItem(specPreRaid, "12606", LBIS.L["Waist"], "Alt") --Crystallized Girdle
    LBIS:AddItem(specPreRaid, "20047", LBIS.L["Waist"], "Alt") --Highlander's Cloth Girdle
    LBIS:AddItem(specPreRaid, "252486", LBIS.L["Legs"], "BIS") --Ironfeather Leggings
    LBIS:AddItem(specPreRaid, "250598", LBIS.L["Legs"], "Alt") --Champion's Legplates
    LBIS:AddItem(specPreRaid, "252606", LBIS.L["Legs"], "Alt") --Pristine Scorpid Leggings
    LBIS:AddItem(specPreRaid, "22741", LBIS.L["Legs"], "Alt") --Outrider's Lizardhide Pants
    LBIS:AddItem(specPreRaid, "12756", LBIS.L["Legs"], "Alt") --Leggings of Arcana
    LBIS:AddItem(specPreRaid, "252603", LBIS.L["Legs"], "Alt") --Red Dragonscale Leggings
    LBIS:AddItem(specPreRaid, "22753", LBIS.L["Legs"], "Alt") --Sentinel's Lamellar Legguards
    LBIS:AddItem(specPreRaid, "226974", LBIS.L["Feet"], "BIS") --Soulforge Warboots
    LBIS:AddItem(specPreRaid, "18102", LBIS.L["Feet"], "Alt") --Dragonrider Boots
    LBIS:AddItem(specPreRaid, "18322", LBIS.L["Feet"], "Alt") --Waterspout Boots
    LBIS:AddItem(specPreRaid, "11822", LBIS.L["Feet"], "Alt") --Omnicast Boots
    LBIS:AddItem(specPreRaid, "18692", LBIS.L["Feet"], "Alt") --Death Knight Sabatons
    LBIS:AddItem(specPreRaid, "252471", LBIS.L["Feet"], "Alt") --Skycaller's Leather Boots
    LBIS:AddItem(specPreRaid, "22403", LBIS.L["Neck"], "BIS") --Nacreous Shell Necklace
    LBIS:AddItem(specPreRaid, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(specPreRaid, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(specPreRaid, "20037", LBIS.L["Neck"], "Alt") --Arcane Crystal Pendant
    LBIS:AddItem(specPreRaid, "18317", LBIS.L["Neck"], "Alt") --Tempest Talisman
    LBIS:AddItem(specPreRaid, "1443", LBIS.L["Neck"], "Alt") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "BIS") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "272406", LBIS.L["Ring"], "Alt") --Channeler's Ring
    LBIS:AddItem(specPreRaid, "22433", LBIS.L["Ring"], "Alt") --Don Mauricio's Band of Domination
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "17045", LBIS.L["Ring"], "Alt") --Blood of the Martyr
    LBIS:AddItem(specPreRaid, "13345", LBIS.L["Ring"], "Alt") --Seal of Rivendare
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "20512", LBIS.L["Trinket"], "BIS") --Sanctified Orb
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "BIS") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "Alt") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specPreRaid, "219345", LBIS.L["Trinket"], "Alt") --Infernal Lasso
    LBIS:AddItem(specPreRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specPreRaid, "276744", LBIS.L["Trinket"], "Alt") --Zarla's Snack Pouch
    LBIS:AddItem(specPreRaid, "2801", LBIS.L["Main Hand"], "BIS") --Blade of Hanna
    LBIS:AddItem(specPreRaid, "22333", LBIS.L["Main Hand"], "Alt") --Hammer of Divine Might
    LBIS:AddItem(specPreRaid, "9449", LBIS.L["Main Hand"], "Alt") --Manual Crowd Pummeler
    LBIS:AddItem(specPreRaid, "14541", LBIS.L["Main Hand"], "Alt") --Barovian Family Sword
    LBIS:AddItem(specPreRaid, "18538", LBIS.L["Main Hand"], "Alt") --Treant's Bane
    LBIS:AddItem(specPreRaid, "13060", LBIS.L["Main Hand"], "Alt") --The Needler
    LBIS:AddItem(specPreRaid, "272435", LBIS.L["Ranged"], "BIS") --Libram of Law
    LBIS:AddItem(specPreRaid, "22400", LBIS.L["Ranged"], "Alt") --Libram of Truth
    LBIS:AddItem(specPreRaid, "23201", LBIS.L["Ranged"], "Alt") --Libram of Divinity
    LBIS:AddItem(specPreRaid, "249397", LBIS.L["Ranged"], "Alt") --Tenets of the Silver Hand
    LBIS:AddItem(specPreRaid, "272434", LBIS.L["Ranged"], "Alt") --Sentinel's Libram
    LBIS:AddItem(specPreRaid, "272436", LBIS.L["Ranged"], "Alt") --Libram of Economy
end
