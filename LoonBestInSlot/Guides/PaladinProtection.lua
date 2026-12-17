function LBIS:LoadPaladinProtection()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Paladin"], LBIS.L["Protection"], "0", "https://mythicsim.com/wow-forever/bis/protection-paladin")

    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "15400", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(specPreRaid, "22599", LBIS.L["Shoulder"]) --Chromatic Mantle of the Dawn
    LBIS:AddEnchant(specPreRaid, "22597", LBIS.L["Shoulder"]) --Nature Mantle of the Dawn
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20015", LBIS.L["Back"]) --Enchant Cloak - Superior Defense
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "20026", LBIS.L["Chest"]) --Enchant Chest - Major Stamina
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "19057", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1248665", LBIS.L["Wrist"]) --Enchant Bracer - Superior Deflection
    LBIS:AddEnchant(specPreRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specPreRaid, "20011", LBIS.L["Wrist"]) --Enchant Bracer - Superior Stamina
    LBIS:AddEnchant(specPreRaid, "20010", LBIS.L["Wrist"]) --Enchant Bracer - Superior Strength
    LBIS:AddEnchant(specPreRaid, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(specPreRaid, "1213622", LBIS.L["Hands"]) --Enchant Gloves - Holy Power
    LBIS:AddEnchant(specPreRaid, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed
    LBIS:AddEnchant(specPreRaid, "20020", LBIS.L["Feet"]) --Enchant Boots - Greater Stamina
    LBIS:AddEnchant(specPreRaid, "1249060", LBIS.L["Neck"]) --Enchant Necklace - Deflection
    LBIS:AddEnchant(specPreRaid, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(specPreRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specPreRaid, "1248760", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Recovery
    LBIS:AddEnchant(specPreRaid, "23800", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Agility
    LBIS:AddEnchant(specPreRaid, "20034", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(specPreRaid, "20032", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Lifestealing
    LBIS:AddEnchant(specPreRaid, "13898", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Fiery Weapon
    LBIS:AddEnchant(specPreRaid, "6296", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Fiery Blaze Enchantment
    LBIS:AddEnchant(specPreRaid, "20017", LBIS.L["Off Hand"]) --Enchant Shield - Greater Stamina
    LBIS:AddEnchant(specPreRaid, "16623", LBIS.L["Off Hand"]) --Thorium Shield Spike
    LBIS:AddEnchant(specPreRaid, "13689", LBIS.L["Off Hand"]) --Enchant Shield - Lesser Block
    LBIS:AddEnchant(specPreRaid, "9781", LBIS.L["Off Hand"]) --Mithril Shield Spike

    LBIS:AddItem(specPreRaid, "250599", LBIS.L["Head"], "BIS") --Stalwart Helm
    LBIS:AddItem(specPreRaid, "12640", LBIS.L["Head"], "Alt") --Lionheart Helm
    LBIS:AddItem(specPreRaid, "20521", LBIS.L["Head"], "Alt") --Fury Visor
    LBIS:AddItem(specPreRaid, "226976", LBIS.L["Head"], "Alt") --Soulforge Greathelm
    LBIS:AddItem(specPreRaid, "250593", LBIS.L["Head"], "Alt") --Blessed Plate Helm
    LBIS:AddItem(specPreRaid, "250597", LBIS.L["Head"], "Alt") --Enriched Thorium Helm
    LBIS:AddItem(specPreRaid, "226969", LBIS.L["Shoulder"], "BIS") --Soulforge Spaulders
    LBIS:AddItem(specPreRaid, "226987", LBIS.L["Shoulder"], "Alt") --Soulforge Pauldrons
    LBIS:AddItem(specPreRaid, "271957", LBIS.L["Shoulder"], "Alt") --Theramore Mantle
    LBIS:AddItem(specPreRaid, "272107", LBIS.L["Shoulder"], "Alt") --Darkspear Mantle
    LBIS:AddItem(specPreRaid, "250580", LBIS.L["Shoulder"], "Alt") --Justicar's Pauldrons
    LBIS:AddItem(specPreRaid, "20058", LBIS.L["Shoulder"], "Alt") --Highlander's Lamellar Spaulders
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "11623", LBIS.L["Back"], "Alt") --Spritecaster Cape
    LBIS:AddItem(specPreRaid, "280045", LBIS.L["Back"], "Alt") --Regal Direhorn Drape
    LBIS:AddItem(specPreRaid, "19121", LBIS.L["Back"], "Alt") --Deep Woodlands Cloak
    LBIS:AddItem(specPreRaid, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(specPreRaid, "226973", LBIS.L["Chest"], "BIS") --Soulforge Breastplate
    LBIS:AddItem(specPreRaid, "13168", LBIS.L["Chest"], "Alt") --Plate of the Shaman King
    LBIS:AddItem(specPreRaid, "18312", LBIS.L["Chest"], "Alt") --Energized Chestplate
    LBIS:AddItem(specPreRaid, "11633", LBIS.L["Chest"], "Alt") --Spiderfang Carapace
    LBIS:AddItem(specPreRaid, "250594", LBIS.L["Chest"], "Alt") --Blessed Plate Chest
    LBIS:AddItem(specPreRaid, "280027", LBIS.L["Chest"], "Alt") --Crownroar Chestplate
    LBIS:AddItem(specPreRaid, "226970", LBIS.L["Wrist"], "BIS") --Soulforge Bracers
    LBIS:AddItem(specPreRaid, "226977", LBIS.L["Wrist"], "Alt") --Soulforge Bindings
    LBIS:AddItem(specPreRaid, "226985", LBIS.L["Wrist"], "Alt") --Soulforge Wristguards
    LBIS:AddItem(specPreRaid, "250585", LBIS.L["Wrist"], "Alt") --Justicar's Wristguards
    LBIS:AddItem(specPreRaid, "12936", LBIS.L["Wrist"], "Alt") --Battleborn Armbraces
    LBIS:AddItem(specPreRaid, "19578", LBIS.L["Wrist"], "Alt") --Berserker Bracers
    LBIS:AddItem(specPreRaid, "226975", LBIS.L["Hands"], "BIS") --Soulforge Gauntlets
    LBIS:AddItem(specPreRaid, "226990", LBIS.L["Hands"], "Alt") --Soulforge Handguards
    LBIS:AddItem(specPreRaid, "250555", LBIS.L["Hands"], "Alt") --Justicar's Gloves
    LBIS:AddItem(specPreRaid, "271940", LBIS.L["Hands"], "Alt") --Theramore Gauntlets
    LBIS:AddItem(specPreRaid, "272095", LBIS.L["Hands"], "Alt") --Raider Gauntlets
    LBIS:AddItem(specPreRaid, "250554", LBIS.L["Hands"], "Alt") --Prefect's Gloves
    LBIS:AddItem(specPreRaid, "272404", LBIS.L["Waist"], "BIS") --Vindicator's Belt
    LBIS:AddItem(specPreRaid, "250575", LBIS.L["Waist"], "Alt") --Justicar's Waistguard
    LBIS:AddItem(specPreRaid, "13384", LBIS.L["Waist"], "Alt") --Rainbow Girdle
    LBIS:AddItem(specPreRaid, "226971", LBIS.L["Waist"], "Alt") --Soulforge Belt
    LBIS:AddItem(specPreRaid, "272405", LBIS.L["Waist"], "Alt") --Redeemer's Waistcord
    LBIS:AddItem(specPreRaid, "20041", LBIS.L["Waist"], "Alt") --Highlander's Plate Girdle
    LBIS:AddItem(specPreRaid, "250598", LBIS.L["Legs"], "BIS") --Champion's Legplates
    LBIS:AddItem(specPreRaid, "22753", LBIS.L["Legs"], "Alt") --Sentinel's Lamellar Legguards
    LBIS:AddItem(specPreRaid, "13498", LBIS.L["Legs"], "Alt") --Handcrafted Mastersmith Leggings
    LBIS:AddItem(specPreRaid, "22651", LBIS.L["Legs"], "Alt") --Outrider's Plate Legguards
    LBIS:AddItem(specPreRaid, "250600", LBIS.L["Legs"], "Alt") --Martyr's Legplates
    LBIS:AddItem(specPreRaid, "250544", LBIS.L["Legs"], "Alt") --Shining Mithril Pants
    LBIS:AddItem(specPreRaid, "250565", LBIS.L["Feet"], "BIS") --Justicar's Sabatons
    LBIS:AddItem(specPreRaid, "250550", LBIS.L["Feet"], "Alt") --Justicar's Boots
    LBIS:AddItem(specPreRaid, "18692", LBIS.L["Feet"], "Alt") --Death Knight Sabatons
    LBIS:AddItem(specPreRaid, "250542", LBIS.L["Feet"], "Alt") --Shining Mithril Boots
    LBIS:AddItem(specPreRaid, "250563", LBIS.L["Feet"], "Alt") --Warder's Sabatons
    LBIS:AddItem(specPreRaid, "275438", LBIS.L["Feet"], "Alt") --Greaves of Mourning
    LBIS:AddItem(specPreRaid, "19426", LBIS.L["Neck"], "BIS") --Orb of the Darkmoon
    LBIS:AddItem(specPreRaid, "20037", LBIS.L["Neck"], "Alt") --Arcane Crystal Pendant
    LBIS:AddItem(specPreRaid, "12929", LBIS.L["Neck"], "Alt") --Emberfury Talisman
    LBIS:AddItem(specPreRaid, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "Alt") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "274384", LBIS.L["Neck"], "Alt") --Illegible Dogtags
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "22433", LBIS.L["Ring"], "BIS") --Don Mauricio's Band of Domination
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "19518", LBIS.L["Ring"], "Alt") --Advisor's Ring
    LBIS:AddItem(specPreRaid, "19522", LBIS.L["Ring"], "Alt") --Lorekeeper's Ring
    LBIS:AddItem(specPreRaid, "22339", LBIS.L["Ring"], "Alt") --Rune Band of Wizardry
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "BIS") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "20512", LBIS.L["Trinket"], "Alt") --Sanctified Orb
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specPreRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specPreRaid, "219345", LBIS.L["Trinket"], "Alt") --Infernal Lasso
    LBIS:AddItem(specPreRaid, "19289", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specPreRaid, "22383", LBIS.L["Main Hand"], "BIS") --Sageblade
    LBIS:AddItem(specPreRaid, "2243", LBIS.L["Main Hand"], "Alt") --Hand of Edward the Odd
    LBIS:AddItem(specPreRaid, "22332", LBIS.L["Main Hand"], "Alt") --Blade of Necromancy
    LBIS:AddItem(specPreRaid, "871", LBIS.L["Main Hand"], "Alt") --Flurry Axe
    LBIS:AddItem(specPreRaid, "8190", LBIS.L["Main Hand"], "Alt") --Hanzo Sword
    LBIS:AddItem(specPreRaid, "22322", LBIS.L["Main Hand"], "Alt") --The Jaw Breaker
    LBIS:AddItem(specPreRaid, "22336", LBIS.L["Off Hand"], "BIS") --Draconian Aegis of the Legion
    LBIS:AddItem(specPreRaid, "13205", LBIS.L["Off Hand"], "Alt") --Rhombeard Protector
    LBIS:AddItem(specPreRaid, "9643", LBIS.L["Off Hand"], "Alt") --Optomatic Deflector
    LBIS:AddItem(specPreRaid, "13375", LBIS.L["Off Hand"], "Alt") --Crest of Retribution
    LBIS:AddItem(specPreRaid, "1168", LBIS.L["Off Hand"], "Alt") --Skullflame Shield
    LBIS:AddItem(specPreRaid, "7747", LBIS.L["Off Hand"], "Alt") --Vile Protector
    LBIS:AddItem(specPreRaid, "272434", LBIS.L["Ranged"], "BIS") --Sentinel's Libram
    LBIS:AddItem(specPreRaid, "22401", LBIS.L["Ranged"], "Alt") --Libram of Hope
    LBIS:AddItem(specPreRaid, "249442", LBIS.L["Ranged"], "Alt") --Libram of Invocation
    LBIS:AddItem(specPreRaid, "22400", LBIS.L["Ranged"], "Alt") --Libram of Truth
    LBIS:AddItem(specPreRaid, "23201", LBIS.L["Ranged"], "Alt") --Libram of Divinity
    LBIS:AddItem(specPreRaid, "249397", LBIS.L["Ranged"], "Alt") --Tenets of the Silver Hand
end
