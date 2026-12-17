function LBIS:LoadMageArcane()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Mage"], LBIS.L["Arcane"], "0", "https://mythicsim.com/wow-forever/bis/arcane-mage")

    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "20028", LBIS.L["Chest"]) --Enchant Chest - Major Intellect
    LBIS:AddEnchant(specPreRaid, "1248661", LBIS.L["Wrist"]) --Enchant Bracer - Superior Intellect
    LBIS:AddEnchant(specPreRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specPreRaid, "1213626", LBIS.L["Hands"]) --Enchant Gloves - Arcane Power
    LBIS:AddEnchant(specPreRaid, "13948", LBIS.L["Hands"]) --Enchant Gloves - Minor Haste
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed
    LBIS:AddEnchant(specPreRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specPreRaid, "1248805", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Revelation
    LBIS:AddEnchant(specPreRaid, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom
    LBIS:AddEnchant(specPreRaid, "1219580", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Spellblasting

    LBIS:AddItem(specPreRaid, "22267", LBIS.L["Head"], "BIS") --Spellweaver's Turban
    LBIS:AddItem(specPreRaid, "16698", LBIS.L["Head"], "Alt") --Dreadmist Mask
    LBIS:AddItem(specPreRaid, "13390", LBIS.L["Head"], "Alt") --The Postmaster's Band
    LBIS:AddItem(specPreRaid, "16693", LBIS.L["Head"], "Alt") --Devout Crown
    LBIS:AddItem(specPreRaid, "18727", LBIS.L["Head"], "Alt") --Crimson Felt Hat
    LBIS:AddItem(specPreRaid, "13986", LBIS.L["Head"], "Alt") --Crown of Caer Darrow
    LBIS:AddItem(specPreRaid, "19050", LBIS.L["Shoulder"], "BIS") --Mantle of the Timbermaw
    LBIS:AddItem(specPreRaid, "16695", LBIS.L["Shoulder"], "Alt") --Devout Mantle
    LBIS:AddItem(specPreRaid, "271953", LBIS.L["Shoulder"], "Alt") --Theramore Shoulderpads
    LBIS:AddItem(specPreRaid, "22405", LBIS.L["Shoulder"], "Alt") --Mantle of the Scarlet Crusade
    LBIS:AddItem(specPreRaid, "18681", LBIS.L["Shoulder"], "Alt") --Burial Shawl
    LBIS:AddItem(specPreRaid, "11624", LBIS.L["Shoulder"], "Alt") --Kentic Amice
    LBIS:AddItem(specPreRaid, "272103", LBIS.L["Shoulder"], "Alt") --Darkspear Shoulderpads
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "18350", LBIS.L["Back"], "Alt") --Amplifying Cloak
    LBIS:AddItem(specPreRaid, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(specPreRaid, "11623", LBIS.L["Back"], "Alt") --Spritecaster Cape
    LBIS:AddItem(specPreRaid, "10843", LBIS.L["Back"], "Alt") --Featherskin Cape
    LBIS:AddItem(specPreRaid, "12608", LBIS.L["Back"], "Alt") --Butcher's Apron
    LBIS:AddItem(specPreRaid, "14152", LBIS.L["Chest"], "BIS") --Robe of the Archmage
    LBIS:AddItem(specPreRaid, "12462", LBIS.L["Chest"], "Alt") --Embrace of the Wind Serpent
    LBIS:AddItem(specPreRaid, "13346", LBIS.L["Chest"], "Alt") --Robes of the Exalted
    LBIS:AddItem(specPreRaid, "14138", LBIS.L["Chest"], "Alt") --Mooncloth Vest
    LBIS:AddItem(specPreRaid, "287037", LBIS.L["Chest"], "Alt") --Shaper's Robe
    LBIS:AddItem(specPreRaid, "16690", LBIS.L["Chest"], "Alt") --Devout Robe
    LBIS:AddItem(specPreRaid, "226929", LBIS.L["Wrist"], "BIS") --Sorcerer's Bindings
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "18497", LBIS.L["Wrist"], "Alt") --Sublime Wristguards
    LBIS:AddItem(specPreRaid, "13958", LBIS.L["Wrist"], "Alt") --Wyrmthalak's Shackles
    LBIS:AddItem(specPreRaid, "16683", LBIS.L["Wrist"], "Alt") --Magister's Bindings
    LBIS:AddItem(specPreRaid, "16697", LBIS.L["Wrist"], "Alt") --Devout Bracers
    LBIS:AddItem(specPreRaid, "226930", LBIS.L["Hands"], "BIS") --Sorcerer's Gauntlets
    LBIS:AddItem(specPreRaid, "16684", LBIS.L["Hands"], "Alt") --Magister's Gloves
    LBIS:AddItem(specPreRaid, "16692", LBIS.L["Hands"], "Alt") --Devout Gloves
    LBIS:AddItem(specPreRaid, "13253", LBIS.L["Hands"], "Alt") --Hands of Power
    LBIS:AddItem(specPreRaid, "12554", LBIS.L["Hands"], "Alt") --Hands of the Exalted Herald
    LBIS:AddItem(specPreRaid, "275607", LBIS.L["Hands"], "Alt") --Swarmtender's Gloves
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "BIS") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "280011", LBIS.L["Waist"], "Alt") --Deeproar Cord
    LBIS:AddItem(specPreRaid, "272393", LBIS.L["Waist"], "Alt") --Magician's Cord
    LBIS:AddItem(specPreRaid, "18740", LBIS.L["Waist"], "Alt") --Thuzadin Sash
    LBIS:AddItem(specPreRaid, "16702", LBIS.L["Waist"], "Alt") --Dreadmist Belt
    LBIS:AddItem(specPreRaid, "16696", LBIS.L["Waist"], "Alt") --Devout Belt
    LBIS:AddItem(specPreRaid, "226933", LBIS.L["Legs"], "BIS") --Sorcerer's Leggings
    LBIS:AddItem(specPreRaid, "16687", LBIS.L["Legs"], "Alt") --Magister's Leggings
    LBIS:AddItem(specPreRaid, "22752", LBIS.L["Legs"], "Alt") --Sentinel's Silk Leggings
    LBIS:AddItem(specPreRaid, "12965", LBIS.L["Legs"], "Alt") --Spiritshroud Leggings
    LBIS:AddItem(specPreRaid, "16694", LBIS.L["Legs"], "Alt") --Devout Skirt
    LBIS:AddItem(specPreRaid, "16699", LBIS.L["Legs"], "Alt") --Dreadmist Leggings
    LBIS:AddItem(specPreRaid, "22747", LBIS.L["Legs"], "Alt") --Outrider's Silk Leggings
    LBIS:AddItem(specPreRaid, "22231", LBIS.L["Feet"], "BIS") --Kayser's Boots of Precision
    LBIS:AddItem(specPreRaid, "16682", LBIS.L["Feet"], "Alt") --Magister's Boots
    LBIS:AddItem(specPreRaid, "15802", LBIS.L["Feet"], "Alt") --Mooncloth Boots
    LBIS:AddItem(specPreRaid, "13282", LBIS.L["Feet"], "Alt") --Ogreseer Tower Boots
    LBIS:AddItem(specPreRaid, "13101", LBIS.L["Feet"], "Alt") --Wolfrunner Shoes
    LBIS:AddItem(specPreRaid, "16691", LBIS.L["Feet"], "Alt") --Devout Sandals
    LBIS:AddItem(specPreRaid, "12103", LBIS.L["Neck"], "BIS") --Star of Mystaria
    LBIS:AddItem(specPreRaid, "1443", LBIS.L["Neck"], "Alt") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(specPreRaid, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(specPreRaid, "18397", LBIS.L["Neck"], "Alt") --Elder Magus Pendant
    LBIS:AddItem(specPreRaid, "10829", LBIS.L["Neck"], "Alt") --Dragon's Eye
    LBIS:AddItem(specPreRaid, "282019", LBIS.L["Neck"], "Alt") --Braided Seer Stones
    LBIS:AddItem(specPreRaid, "272406", LBIS.L["Ring"], "BIS") --Channeler's Ring
    LBIS:AddItem(specPreRaid, "22339", LBIS.L["Ring"], "BIS") --Rune Band of Wizardry
    LBIS:AddItem(specPreRaid, "13392", LBIS.L["Ring"], "Alt") --The Postmaster's Seal
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "18395", LBIS.L["Ring"], "Alt") --Emerald Flame Ring
    LBIS:AddItem(specPreRaid, "6440", LBIS.L["Ring"], "Alt") --Brainlash
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "19288", LBIS.L["Trinket"], "BIS") --Darkmoon Card: Blue Dragon
    LBIS:AddItem(specPreRaid, "11832", LBIS.L["Trinket"], "BIS") --Burst of Knowledge
    LBIS:AddItem(specPreRaid, "18371", LBIS.L["Trinket"], "Alt") --Mindtap Talisman
    LBIS:AddItem(specPreRaid, "13213", LBIS.L["Trinket"], "Alt") --Smolderweb's Eye
    LBIS:AddItem(specPreRaid, "249469", LBIS.L["Trinket"], "Alt") --Frozen Heart of the Mountain
    LBIS:AddItem(specPreRaid, "18468", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specPreRaid, "280060", LBIS.L["Trinket"], "Alt") --Lucky Shovelnose Tuft
    LBIS:AddItem(specPreRaid, "20069", LBIS.L["Main Hand"], "BIS") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "20220", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "873", LBIS.L["Main Hand"], "Alt") --Staff of Jordan
    LBIS:AddItem(specPreRaid, "15854", LBIS.L["Main Hand"], "Alt") --Dancing Sliver
    LBIS:AddItem(specPreRaid, "18534", LBIS.L["Main Hand"], "Alt") --Rod of the Ogre Magi
    LBIS:AddItem(specPreRaid, "280023", LBIS.L["Main Hand"], "Alt") --Nanaya's Control Spire
    LBIS:AddItem(specPreRaid, "22335", LBIS.L["Main Hand"], "Alt") --Lord Valthalak's Staff of Command
    LBIS:AddItem(specPreRaid, "18338", LBIS.L["Ranged"], "BIS") --Wand of Arcane Potency
    LBIS:AddItem(specPreRaid, "22408", LBIS.L["Ranged"], "Alt") --Ritssyn's Wand of Bad Mojo
    LBIS:AddItem(specPreRaid, "13064", LBIS.L["Ranged"], "Alt") --Jaina's Firestarter
    LBIS:AddItem(specPreRaid, "275837", LBIS.L["Ranged"], "Alt") --Felflick's Fire Flicker
    LBIS:AddItem(specPreRaid, "11748", LBIS.L["Ranged"], "Alt") --Pyric Caduceus
    LBIS:AddItem(specPreRaid, "11860", LBIS.L["Ranged"], "Alt") --Charged Lightning Rod
end
