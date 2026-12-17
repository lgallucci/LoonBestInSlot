function LBIS:LoadDruidRestoration()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Druid"], LBIS.L["Restoration"], "0", "https://mythicsim.com/wow-forever/bis/restoration-druid")

    LBIS:AddEnchant(specPreRaid, "15406", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcane Amalgamation
    LBIS:AddEnchant(specPreRaid, "20014", LBIS.L["Back"]) --Enchant Cloak - Greater Resistance
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "23802", LBIS.L["Wrist"]) --Enchant Bracer - Healing Power
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed
    LBIS:AddEnchant(specPreRaid, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(specPreRaid, "1248757", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Insight
    LBIS:AddEnchant(specPreRaid, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom

    LBIS:AddItem(specPreRaid, "16720", LBIS.L["Head"], "BIS") --Wildheart Cowl
    LBIS:AddItem(specPreRaid, "226786", LBIS.L["Head"], "Alt") --Feralheart Headdress
    LBIS:AddItem(specPreRaid, "14140", LBIS.L["Head"], "Alt") --Mooncloth Circlet
    LBIS:AddItem(specPreRaid, "16693", LBIS.L["Head"], "Alt") --Devout Crown
    LBIS:AddItem(specPreRaid, "226773", LBIS.L["Head"], "Alt") --Feralheart Cowl
    LBIS:AddItem(specPreRaid, "13986", LBIS.L["Head"], "Alt") --Crown of Caer Darrow
    LBIS:AddItem(specPreRaid, "16718", LBIS.L["Shoulder"], "BIS") --Wildheart Spaulders
    LBIS:AddItem(specPreRaid, "226785", LBIS.L["Shoulder"], "Alt") --Feralheart Mantle
    LBIS:AddItem(specPreRaid, "22405", LBIS.L["Shoulder"], "Alt") --Mantle of the Scarlet Crusade
    LBIS:AddItem(specPreRaid, "15067", LBIS.L["Shoulder"], "Alt") --Ironfeather Shoulders
    LBIS:AddItem(specPreRaid, "16695", LBIS.L["Shoulder"], "Alt") --Devout Mantle
    LBIS:AddItem(specPreRaid, "14139", LBIS.L["Shoulder"], "Alt") --Mooncloth Shoulders
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "BIS") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "18350", LBIS.L["Back"], "Alt") --Amplifying Cloak
    LBIS:AddItem(specPreRaid, "19526", LBIS.L["Back"], "Alt") --Battle Healer's Cloak
    LBIS:AddItem(specPreRaid, "19530", LBIS.L["Back"], "Alt") --Caretaker's Cape
    LBIS:AddItem(specPreRaid, "10843", LBIS.L["Back"], "Alt") --Featherskin Cape
    LBIS:AddItem(specPreRaid, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(specPreRaid, "13346", LBIS.L["Chest"], "BIS") --Robes of the Exalted
    LBIS:AddItem(specPreRaid, "15066", LBIS.L["Chest"], "Alt") --Ironfeather Breastplate
    LBIS:AddItem(specPreRaid, "14138", LBIS.L["Chest"], "Alt") --Mooncloth Vest
    LBIS:AddItem(specPreRaid, "226783", LBIS.L["Chest"], "Alt") --Feralheart Embrace
    LBIS:AddItem(specPreRaid, "8349", LBIS.L["Chest"], "Alt") --Feathered Breastplate
    LBIS:AddItem(specPreRaid, "22272", LBIS.L["Chest"], "Alt") --Forest's Embrace
    LBIS:AddItem(specPreRaid, "13208", LBIS.L["Wrist"], "BIS") --Bleak Howler Armguards
    LBIS:AddItem(specPreRaid, "226782", LBIS.L["Wrist"], "Alt") --Feralheart Bindings
    LBIS:AddItem(specPreRaid, "13958", LBIS.L["Wrist"], "Alt") --Wyrmthalak's Shackles
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "16697", LBIS.L["Wrist"], "Alt") --Devout Bracers
    LBIS:AddItem(specPreRaid, "226775", LBIS.L["Wrist"], "Alt") --Feralheart Wraps
    LBIS:AddItem(specPreRaid, "12554", LBIS.L["Hands"], "BIS") --Hands of the Exalted Herald
    LBIS:AddItem(specPreRaid, "226784", LBIS.L["Hands"], "Alt") --Feralheart Gauntlets
    LBIS:AddItem(specPreRaid, "16717", LBIS.L["Hands"], "Alt") --Wildheart Gloves
    LBIS:AddItem(specPreRaid, "16692", LBIS.L["Hands"], "Alt") --Devout Gloves
    LBIS:AddItem(specPreRaid, "226777", LBIS.L["Hands"], "Alt") --Feralheart Hands
    LBIS:AddItem(specPreRaid, "252551", LBIS.L["Hands"], "Alt") --Mender's Leather Gauntlets
    LBIS:AddItem(specPreRaid, "272398", LBIS.L["Waist"], "BIS") --Caretaker's Cord
    LBIS:AddItem(specPreRaid, "14553", LBIS.L["Waist"], "Alt") --Sash of Mercy
    LBIS:AddItem(specPreRaid, "226780", LBIS.L["Waist"], "Alt") --Feralheart Cord
    LBIS:AddItem(specPreRaid, "18327", LBIS.L["Waist"], "Alt") --Whipvine Cord
    LBIS:AddItem(specPreRaid, "16716", LBIS.L["Waist"], "Alt") --Wildheart Belt
    LBIS:AddItem(specPreRaid, "13403", LBIS.L["Waist"], "Alt") --Grimgore Noose
    LBIS:AddItem(specPreRaid, "12756", LBIS.L["Legs"], "BIS") --Leggings of Arcana
    LBIS:AddItem(specPreRaid, "16694", LBIS.L["Legs"], "Alt") --Devout Skirt
    LBIS:AddItem(specPreRaid, "226787", LBIS.L["Legs"], "Alt") --Feralheart Pants
    LBIS:AddItem(specPreRaid, "11841", LBIS.L["Legs"], "Alt") --Senior Designer's Pantaloons
    LBIS:AddItem(specPreRaid, "9474", LBIS.L["Legs"], "Alt") --Jinxed Hoodoo Kilt
    LBIS:AddItem(specPreRaid, "18386", LBIS.L["Legs"], "Alt") --Padre's Trousers
    LBIS:AddItem(specPreRaid, "16715", LBIS.L["Feet"], "BIS") --Wildheart Boots
    LBIS:AddItem(specPreRaid, "13282", LBIS.L["Feet"], "Alt") --Ogreseer Tower Boots
    LBIS:AddItem(specPreRaid, "15802", LBIS.L["Feet"], "Alt") --Mooncloth Boots
    LBIS:AddItem(specPreRaid, "22247", LBIS.L["Feet"], "Alt") --Faith Healer's Boots
    LBIS:AddItem(specPreRaid, "18507", LBIS.L["Feet"], "Alt") --Boots of the Full Moon
    LBIS:AddItem(specPreRaid, "22245", LBIS.L["Feet"], "Alt") --Soot Encrusted Footwear
    LBIS:AddItem(specPreRaid, "18723", LBIS.L["Neck"], "BIS") --Animated Chain Necklace
    LBIS:AddItem(specPreRaid, "13960", LBIS.L["Neck"], "Alt") --Heart of the Fiend
    LBIS:AddItem(specPreRaid, "10829", LBIS.L["Neck"], "Alt") --Dragon's Eye
    LBIS:AddItem(specPreRaid, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(specPreRaid, "13141", LBIS.L["Neck"], "Alt") --Tooth of Gnarr
    LBIS:AddItem(specPreRaid, "1315", LBIS.L["Neck"], "Alt") --Lei of Lilies
    LBIS:AddItem(specPreRaid, "18395", LBIS.L["Ring"], "BIS") --Emerald Flame Ring
    LBIS:AddItem(specPreRaid, "16058", LBIS.L["Ring"], "BIS") --Fordring's Seal
    LBIS:AddItem(specPreRaid, "272407", LBIS.L["Ring"], "Alt") --Blessed Band of Light
    LBIS:AddItem(specPreRaid, "13392", LBIS.L["Ring"], "Alt") --The Postmaster's Seal
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "13096", LBIS.L["Ring"], "Alt") --Band of the Hierophant
    LBIS:AddItem(specPreRaid, "18022", LBIS.L["Ring"], "Alt") --Royal Seal of Alexis
    LBIS:AddItem(specPreRaid, "18371", LBIS.L["Trinket"], "BIS") --Mindtap Talisman
    LBIS:AddItem(specPreRaid, "19288", LBIS.L["Trinket"], "BIS") --Darkmoon Card: Blue Dragon
    LBIS:AddItem(specPreRaid, "11819", LBIS.L["Trinket"], "Alt") --Second Wind
    LBIS:AddItem(specPreRaid, "272439", LBIS.L["Trinket"], "Alt") --Serenity Field
    LBIS:AddItem(specPreRaid, "1713", LBIS.L["Trinket"], "Alt") --Ankh of Life
    LBIS:AddItem(specPreRaid, "18470", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specPreRaid, "280060", LBIS.L["Trinket"], "Alt") --Lucky Shovelnose Tuft
    LBIS:AddItem(specPreRaid, "812", LBIS.L["Main Hand"], "BIS") --Glowing Brightwood Staff
    LBIS:AddItem(specPreRaid, "18717", LBIS.L["Main Hand"], "Alt") --Hammer of the Grand Crusader
    LBIS:AddItem(specPreRaid, "22394", LBIS.L["Main Hand"], "Alt") --Staff of Metanoia
    LBIS:AddItem(specPreRaid, "13249", LBIS.L["Main Hand"], "Alt") --Argent Crusader
    LBIS:AddItem(specPreRaid, "18311", LBIS.L["Main Hand"], "Alt") --Quel'dorai Channeling Rod
    LBIS:AddItem(specPreRaid, "22406", LBIS.L["Main Hand"], "Alt") --Redemption
    LBIS:AddItem(specPreRaid, "22398", LBIS.L["Ranged"], "BIS") --Idol of Rejuvenation
    LBIS:AddItem(specPreRaid, "22397", LBIS.L["Ranged"], "Alt") --Idol of Ferocity
    LBIS:AddItem(specPreRaid, "23198", LBIS.L["Ranged"], "Alt") --Idol of Brutality
    LBIS:AddItem(specPreRaid, "220606", LBIS.L["Ranged"], "Alt") --Idol of the Dream
    LBIS:AddItem(specPreRaid, "249441", LBIS.L["Ranged"], "Alt") --Talons of Wrath
    LBIS:AddItem(specPreRaid, "272427", LBIS.L["Ranged"], "Alt") --Howling Idol
end
