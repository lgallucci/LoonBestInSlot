function LBIS:LoadPriestHoly()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Priest"], LBIS.L["Holy"], LBIS.L["PreRaid"])

    LBIS:AddEnchant(specPreRaid, "15404", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Intellect)
    LBIS:AddEnchant(specPreRaid, "20028", LBIS.L["Chest"]) --Enchant Chest - Major Intellect
    LBIS:AddEnchant(specPreRaid, "23802", LBIS.L["Wrist"]) --Enchant Bracer - Healing Power
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Hands"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(specPreRaid, "1248636", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Mighty Healing Power

    LBIS:AddItem(specPreRaid, "16693", LBIS.L["Head"], "BIS") --Devout Crown
    LBIS:AddItem(specPreRaid, "13390", LBIS.L["Head"], "Alt") --The Postmaster's Band
    LBIS:AddItem(specPreRaid, "16698", LBIS.L["Head"], "Alt") --Dreadmist Mask
    LBIS:AddItem(specPreRaid, "13986", LBIS.L["Head"], "Alt") --Crown of Caer Darrow
    LBIS:AddItem(specPreRaid, "10751", LBIS.L["Head"], "Alt") --Gemburst Circlet
    LBIS:AddItem(specPreRaid, "14140", LBIS.L["Head"], "Alt") --Mooncloth Circlet
    LBIS:AddItem(specPreRaid, "16695", LBIS.L["Shoulder"], "BIS") --Devout Mantle
    LBIS:AddItem(specPreRaid, "22405", LBIS.L["Shoulder"], "Alt") --Mantle of the Scarlet Crusade
    LBIS:AddItem(specPreRaid, "22234", LBIS.L["Shoulder"], "Alt") --Mantle of Lost Hope
    LBIS:AddItem(specPreRaid, "271953", LBIS.L["Shoulder"], "Alt") --Theramore Shoulderpads
    LBIS:AddItem(specPreRaid, "13185", LBIS.L["Shoulder"], "Alt") --Sunderseer Mantle
    LBIS:AddItem(specPreRaid, "20061", LBIS.L["Shoulder"], "Alt") --Highlander's Epaulets
    LBIS:AddItem(specPreRaid, "272103", LBIS.L["Shoulder"], "Alt") --Darkspear Shoulderpads
    LBIS:AddItem(specPreRaid, "20176", LBIS.L["Shoulder"], "Alt") --Defiler's Epaulets
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "BIS") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "18389", LBIS.L["Back"], "Alt") --Cloak of the Cosmos
    LBIS:AddItem(specPreRaid, "19530", LBIS.L["Back"], "Alt") --Caretaker's Cape
    LBIS:AddItem(specPreRaid, "11623", LBIS.L["Back"], "Alt") --Spritecaster Cape
    LBIS:AddItem(specPreRaid, "272413", LBIS.L["Back"], "Alt") --Drape of Recovery
    LBIS:AddItem(specPreRaid, "274613", LBIS.L["Back"], "Alt") --Priestess Cloak
    LBIS:AddItem(specPreRaid, "19526", LBIS.L["Back"], "Alt") --Battle Healer's Cloak
    LBIS:AddItem(specPreRaid, "12110", LBIS.L["Back"], "Alt") --Raincaster Drape
    LBIS:AddItem(specPreRaid, "16690", LBIS.L["Chest"], "BIS") --Devout Robe
    LBIS:AddItem(specPreRaid, "14138", LBIS.L["Chest"], "Alt") --Mooncloth Vest
    LBIS:AddItem(specPreRaid, "12462", LBIS.L["Chest"], "Alt") --Embrace of the Wind Serpent
    LBIS:AddItem(specPreRaid, "13346", LBIS.L["Chest"], "Alt") --Robes of the Exalted
    LBIS:AddItem(specPreRaid, "14154", LBIS.L["Chest"], "Alt") --Truefaith Vestments
    LBIS:AddItem(specPreRaid, "13388", LBIS.L["Chest"], "Alt") --The Postmaster's Tunic
    LBIS:AddItem(specPreRaid, "226949", LBIS.L["Wrist"], "BIS") --Virtuous Bracers
    LBIS:AddItem(specPreRaid, "226953", LBIS.L["Wrist"], "Alt") --Virtuous Wraps
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "254061", LBIS.L["Wrist"], "Alt") --Nethergeld Cuffs
    LBIS:AddItem(specPreRaid, "16697", LBIS.L["Wrist"], "Alt") --Devout Bracers
    LBIS:AddItem(specPreRaid, "12626", LBIS.L["Wrist"], "Alt") --Funeral Cuffs
    LBIS:AddItem(specPreRaid, "271945", LBIS.L["Hands"], "BIS") --Theramore Handwraps
    LBIS:AddItem(specPreRaid, "272097", LBIS.L["Hands"], "Alt") --Raider Handwraps
    LBIS:AddItem(specPreRaid, "12554", LBIS.L["Hands"], "Alt") --Hands of the Exalted Herald
    LBIS:AddItem(specPreRaid, "254095", LBIS.L["Hands"], "Alt") --Gilded Gloves
    LBIS:AddItem(specPreRaid, "16692", LBIS.L["Hands"], "Alt") --Devout Gloves
    LBIS:AddItem(specPreRaid, "13253", LBIS.L["Hands"], "Alt") --Hands of Power
    LBIS:AddItem(specPreRaid, "16684", LBIS.L["Hands"], "Alt") --Magister's Gloves
    LBIS:AddItem(specPreRaid, "226948", LBIS.L["Waist"], "BIS") --Virtuous Belt
    LBIS:AddItem(specPreRaid, "226954", LBIS.L["Waist"], "Alt") --Virtuous Cord
    LBIS:AddItem(specPreRaid, "18327", LBIS.L["Waist"], "Alt") --Whipvine Cord
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "Alt") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "13403", LBIS.L["Waist"], "Alt") --Grimgore Noose
    LBIS:AddItem(specPreRaid, "16696", LBIS.L["Waist"], "Alt") --Devout Belt
    LBIS:AddItem(specPreRaid, "18386", LBIS.L["Legs"], "BIS") --Padre's Trousers
    LBIS:AddItem(specPreRaid, "16694", LBIS.L["Legs"], "Alt") --Devout Skirt
    LBIS:AddItem(specPreRaid, "22752", LBIS.L["Legs"], "Alt") --Sentinel's Silk Leggings
    LBIS:AddItem(specPreRaid, "11841", LBIS.L["Legs"], "Alt") --Senior Designer's Pantaloons
    LBIS:AddItem(specPreRaid, "13389", LBIS.L["Legs"], "Alt") --The Postmaster's Trousers
    LBIS:AddItem(specPreRaid, "12965", LBIS.L["Legs"], "Alt") --Spiritshroud Leggings
    LBIS:AddItem(specPreRaid, "22747", LBIS.L["Legs"], "Alt") --Outrider's Silk Leggings
    LBIS:AddItem(specPreRaid, "226952", LBIS.L["Feet"], "BIS") --Virtuous Sandals
    LBIS:AddItem(specPreRaid, "226959", LBIS.L["Feet"], "Alt") --Virtuous Slippers
    LBIS:AddItem(specPreRaid, "13282", LBIS.L["Feet"], "Alt") --Ogreseer Tower Boots
    LBIS:AddItem(specPreRaid, "15802", LBIS.L["Feet"], "Alt") --Mooncloth Boots
    LBIS:AddItem(specPreRaid, "18507", LBIS.L["Feet"], "Alt") --Boots of the Full Moon
    LBIS:AddItem(specPreRaid, "22247", LBIS.L["Feet"], "Alt") --Faith Healer's Boots
    LBIS:AddItem(specPreRaid, "18723", LBIS.L["Neck"], "BIS") --Animated Chain Necklace
    LBIS:AddItem(specPreRaid, "13960", LBIS.L["Neck"], "Alt") --Heart of the Fiend
    LBIS:AddItem(specPreRaid, "10829", LBIS.L["Neck"], "Alt") --Dragon's Eye
    LBIS:AddItem(specPreRaid, "13085", LBIS.L["Neck"], "Alt") --Horizon Choker
    LBIS:AddItem(specPreRaid, "13141", LBIS.L["Neck"], "Alt") --Tooth of Gnarr
    LBIS:AddItem(specPreRaid, "10769", LBIS.L["Neck"], "Alt") --Glowing Eye of Mordresh
    LBIS:AddItem(specPreRaid, "18395", LBIS.L["Ring"], "BIS") --Emerald Flame Ring
    LBIS:AddItem(specPreRaid, "16058", LBIS.L["Ring"], "BIS") --Fordring's Seal
    LBIS:AddItem(specPreRaid, "272407", LBIS.L["Ring"], "Alt") --Blessed Band of Light
    LBIS:AddItem(specPreRaid, "22257", LBIS.L["Ring"], "Alt") --Bloodclot Band
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "272406", LBIS.L["Ring"], "Alt") --Channeler's Ring
    LBIS:AddItem(specPreRaid, "18022", LBIS.L["Ring"], "Alt") --Royal Seal of Alexis
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "13392", LBIS.L["Ring"], "Alt") --The Postmaster's Seal
    LBIS:AddItem(specPreRaid, "19522", LBIS.L["Ring"], "Alt") --Lorekeeper's Ring
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "18371", LBIS.L["Trinket"], "BIS") --Mindtap Talisman
    LBIS:AddItem(specPreRaid, "11819", LBIS.L["Trinket"], "BIS") --Second Wind
    LBIS:AddItem(specPreRaid, "19288", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Blue Dragon
    LBIS:AddItem(specPreRaid, "19990", LBIS.L["Trinket"], "Alt") --Blessed Prayer Beads
    LBIS:AddItem(specPreRaid, "272439", LBIS.L["Trinket"], "Alt") --Serenity Field
    LBIS:AddItem(specPreRaid, "18469", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specPreRaid, "11302", LBIS.L["Trinket"], "Alt") --Uther's Strength
    LBIS:AddItem(specPreRaid, "812", LBIS.L["Main Hand"], "BIS") --Glowing Brightwood Staff
    LBIS:AddItem(specPreRaid, "13249", LBIS.L["Main Hand"], "Alt") --Argent Crusader
    LBIS:AddItem(specPreRaid, "22394", LBIS.L["Main Hand"], "Alt") --Staff of Metanoia
    LBIS:AddItem(specPreRaid, "18311", LBIS.L["Main Hand"], "Alt") --Quel'dorai Channeling Rod
    LBIS:AddItem(specPreRaid, "22406", LBIS.L["Main Hand"], "Alt") --Redemption
    LBIS:AddItem(specPreRaid, "20069", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "20220", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "22254", LBIS.L["Ranged"], "BIS") --Wand of Eternal Light
    LBIS:AddItem(specPreRaid, "18761", LBIS.L["Ranged"], "Alt") --Oblivion's Touch
    LBIS:AddItem(specPreRaid, "249385", LBIS.L["Ranged"], "Alt") --Brilliant Wand
    LBIS:AddItem(specPreRaid, "13938", LBIS.L["Ranged"], "Alt") --Bonecreeper Stylus
    LBIS:AddItem(specPreRaid, "9654", LBIS.L["Ranged"], "Alt") --Cairnstone Sliver
    LBIS:AddItem(specPreRaid, "13064", LBIS.L["Ranged"], "Alt") --Jaina's Firestarter
end
