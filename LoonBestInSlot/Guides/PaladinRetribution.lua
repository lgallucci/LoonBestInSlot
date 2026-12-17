function LBIS:LoadPaladinRetribution()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Paladin"], LBIS.L["Retribution"], "0", "https://mythicsim.com/wow-forever/bis/retribution-paladin")

    LBIS:AddEnchant(specPreRaid, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specPreRaid, "20010", LBIS.L["Wrist"]) --Enchant Bracer - Superior Strength
    LBIS:AddEnchant(specPreRaid, "1213622", LBIS.L["Hands"]) --Enchant Gloves - Holy Power
    LBIS:AddEnchant(specPreRaid, "20013", LBIS.L["Hands"]) --Enchant Gloves - Greater Strength
    LBIS:AddEnchant(specPreRaid, "13948", LBIS.L["Hands"]) --Enchant Gloves - Minor Haste
    LBIS:AddEnchant(specPreRaid, "15397", LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(specPreRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility
    LBIS:AddEnchant(specPreRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specPreRaid, "1249019", LBIS.L["Neck"]) --Enchant Necklace - Strength
    LBIS:AddEnchant(specPreRaid, "20034", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(specPreRaid, "7218", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Iron Counterweight
    LBIS:AddEnchant(specPreRaid, "1219580", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Spellblasting

    LBIS:AddItem(specPreRaid, "250599", LBIS.L["Head"], "BIS") --Stalwart Helm
    LBIS:AddItem(specPreRaid, "252605", LBIS.L["Head"], "Alt") --Black Dragonscale Helm
    LBIS:AddItem(specPreRaid, "252604", LBIS.L["Head"], "Alt") --Blue Dragonscale Helm
    LBIS:AddItem(specPreRaid, "226976", LBIS.L["Head"], "Alt") --Soulforge Greathelm
    LBIS:AddItem(specPreRaid, "252561", LBIS.L["Head"], "Alt") --Living Crown
    LBIS:AddItem(specPreRaid, "16686", LBIS.L["Head"], "Alt") --Magister's Crown
    LBIS:AddItem(specPreRaid, "226969", LBIS.L["Shoulder"], "BIS") --Soulforge Spaulders
    LBIS:AddItem(specPreRaid, "272957", LBIS.L["Shoulder"], "Alt") --Theramore Shoulderguards
    LBIS:AddItem(specPreRaid, "19050", LBIS.L["Shoulder"], "Alt") --Mantle of the Timbermaw
    LBIS:AddItem(specPreRaid, "18720", LBIS.L["Shoulder"], "Alt") --Shroud of the Nathrezim
    LBIS:AddItem(specPreRaid, "18681", LBIS.L["Shoulder"], "Alt") --Burial Shawl
    LBIS:AddItem(specPreRaid, "15067", LBIS.L["Shoulder"], "Alt") --Ironfeather Shoulders
    LBIS:AddItem(specPreRaid, "272958", LBIS.L["Shoulder"], "Alt") --Darkspear Shoulderguards
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "18496", LBIS.L["Back"], "Alt") --Heliotrope Cloak
    LBIS:AddItem(specPreRaid, "13376", LBIS.L["Back"], "Alt") --Royal Tribunal Cloak
    LBIS:AddItem(specPreRaid, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(specPreRaid, "18389", LBIS.L["Back"], "Alt") --Cloak of the Cosmos
    LBIS:AddItem(specPreRaid, "226973", LBIS.L["Chest"], "BIS") --Soulforge Breastplate
    LBIS:AddItem(specPreRaid, "226992", LBIS.L["Chest"], "Alt") --Soulforge Chestguards
    LBIS:AddItem(specPreRaid, "15141", LBIS.L["Chest"], "Alt") --Onyxia Scale Breastplate
    LBIS:AddItem(specPreRaid, "13314", LBIS.L["Chest"], "Alt") --Alanna's Embrace
    LBIS:AddItem(specPreRaid, "16666", LBIS.L["Chest"], "Alt") --Vest of Elements
    LBIS:AddItem(specPreRaid, "18373", LBIS.L["Chest"], "Alt") --Chestplate of Tranquility
    LBIS:AddItem(specPreRaid, "226970", LBIS.L["Wrist"], "BIS") --Soulforge Bracers
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "11962", LBIS.L["Wrist"], "Alt") --Manacle Cuffs
    LBIS:AddItem(specPreRaid, "18497", LBIS.L["Wrist"], "Alt") --Sublime Wristguards
    LBIS:AddItem(specPreRaid, "18458", LBIS.L["Wrist"], "Alt") --Modest Armguards
    LBIS:AddItem(specPreRaid, "16714", LBIS.L["Wrist"], "Alt") --Wildheart Bracers
    LBIS:AddItem(specPreRaid, "226975", LBIS.L["Hands"], "BIS") --Soulforge Gauntlets
    LBIS:AddItem(specPreRaid, "271950", LBIS.L["Hands"], "Alt") --Theramore Handguards
    LBIS:AddItem(specPreRaid, "18367", LBIS.L["Hands"], "Alt") --Gordok's Gauntlets
    LBIS:AddItem(specPreRaid, "13253", LBIS.L["Hands"], "Alt") --Hands of Power
    LBIS:AddItem(specPreRaid, "18387", LBIS.L["Hands"], "Alt") --Brightspark Gloves
    LBIS:AddItem(specPreRaid, "13344", LBIS.L["Hands"], "Alt") --Dracorian Gauntlets
    LBIS:AddItem(specPreRaid, "272101", LBIS.L["Hands"], "Alt") --Raider Handguards
    LBIS:AddItem(specPreRaid, "226971", LBIS.L["Waist"], "BIS") --Soulforge Belt
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "Alt") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "16723", LBIS.L["Waist"], "Alt") --Lightforge Belt
    LBIS:AddItem(specPreRaid, "12606", LBIS.L["Waist"], "Alt") --Crystallized Girdle
    LBIS:AddItem(specPreRaid, "20047", LBIS.L["Waist"], "Alt") --Highlander's Cloth Girdle
    LBIS:AddItem(specPreRaid, "18721", LBIS.L["Waist"], "Alt") --Barrage Girdle
    LBIS:AddItem(specPreRaid, "20163", LBIS.L["Waist"], "Alt") --Defiler's Cloth Girdle
    LBIS:AddItem(specPreRaid, "252486", LBIS.L["Legs"], "BIS") --Ironfeather Leggings
    LBIS:AddItem(specPreRaid, "250598", LBIS.L["Legs"], "Alt") --Champion's Legplates
    LBIS:AddItem(specPreRaid, "252606", LBIS.L["Legs"], "Alt") --Pristine Scorpid Leggings
    LBIS:AddItem(specPreRaid, "252603", LBIS.L["Legs"], "Alt") --Red Dragonscale Leggings
    LBIS:AddItem(specPreRaid, "22750", LBIS.L["Legs"], "Alt") --Sentinel's Lizardhide Pants
    LBIS:AddItem(specPreRaid, "12756", LBIS.L["Legs"], "Alt") --Leggings of Arcana
    LBIS:AddItem(specPreRaid, "22741", LBIS.L["Legs"], "Alt") --Outrider's Lizardhide Pants
    LBIS:AddItem(specPreRaid, "226974", LBIS.L["Feet"], "BIS") --Soulforge Warboots
    LBIS:AddItem(specPreRaid, "18102", LBIS.L["Feet"], "Alt") --Dragonrider Boots
    LBIS:AddItem(specPreRaid, "11822", LBIS.L["Feet"], "Alt") --Omnicast Boots
    LBIS:AddItem(specPreRaid, "18322", LBIS.L["Feet"], "Alt") --Waterspout Boots
    LBIS:AddItem(specPreRaid, "18692", LBIS.L["Feet"], "Alt") --Death Knight Sabatons
    LBIS:AddItem(specPreRaid, "252471", LBIS.L["Feet"], "Alt") --Skycaller's Leather Boots
    LBIS:AddItem(specPreRaid, "22403", LBIS.L["Neck"], "BIS") --Nacreous Shell Necklace
    LBIS:AddItem(specPreRaid, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(specPreRaid, "1443", LBIS.L["Neck"], "Alt") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(specPreRaid, "20037", LBIS.L["Neck"], "Alt") --Arcane Crystal Pendant
    LBIS:AddItem(specPreRaid, "281636", LBIS.L["Neck"], "Alt") --Museum Keeper's Chain
    LBIS:AddItem(specPreRaid, "18317", LBIS.L["Neck"], "Alt") --Tempest Talisman
    LBIS:AddItem(specPreRaid, "22433", LBIS.L["Ring"], "BIS") --Don Mauricio's Band of Domination
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "BIS") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "22326", LBIS.L["Ring"], "Alt") --Amalgam's Band
    LBIS:AddItem(specPreRaid, "17045", LBIS.L["Ring"], "Alt") --Blood of the Martyr
    LBIS:AddItem(specPreRaid, "6440", LBIS.L["Ring"], "Alt") --Brainlash
    LBIS:AddItem(specPreRaid, "275685", LBIS.L["Ring"], "Alt") --Stormwind Intelligence Seal
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "13345", LBIS.L["Ring"], "Alt") --Seal of Rivendare
    LBIS:AddItem(specPreRaid, "20512", LBIS.L["Trinket"], "BIS") --Sanctified Orb
    LBIS:AddItem(specPreRaid, "11815", LBIS.L["Trinket"], "BIS") --Hand of Justice
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "18371", LBIS.L["Trinket"], "Alt") --Mindtap Talisman
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "Alt") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "2801", LBIS.L["Main Hand"], "BIS") --Blade of Hanna
    LBIS:AddItem(specPreRaid, "13393", LBIS.L["Main Hand"], "Alt") --Malown's Slam
    LBIS:AddItem(specPreRaid, "9418", LBIS.L["Main Hand"], "Alt") --Stoneslayer
    LBIS:AddItem(specPreRaid, "18420", LBIS.L["Main Hand"], "Alt") --Bonecrusher
    LBIS:AddItem(specPreRaid, "13983", LBIS.L["Main Hand"], "Alt") --Gravestone War Axe
    LBIS:AddItem(specPreRaid, "271924", LBIS.L["Main Hand"], "Alt") --Rebels' Rugged Reaper
    LBIS:AddItem(specPreRaid, "272079", LBIS.L["Main Hand"], "Alt") --Darkspear Raider's Reaper
    LBIS:AddItem(specPreRaid, "272435", LBIS.L["Ranged"], "BIS") --Libram of Law
    LBIS:AddItem(specPreRaid, "249442", LBIS.L["Ranged"], "Alt") --Libram of Invocation
    LBIS:AddItem(specPreRaid, "22400", LBIS.L["Ranged"], "Alt") --Libram of Truth
    LBIS:AddItem(specPreRaid, "22401", LBIS.L["Ranged"], "Alt") --Libram of Hope
    LBIS:AddItem(specPreRaid, "23201", LBIS.L["Ranged"], "Alt") --Libram of Divinity
    LBIS:AddItem(specPreRaid, "249397", LBIS.L["Ranged"], "Alt") --Tenets of the Silver Hand
end
