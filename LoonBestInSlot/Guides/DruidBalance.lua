function LBIS:LoadDruidBalance()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Druid"], LBIS.L["Balance"], LBIS.L["PreRaid"])

    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specPreRaid, "1248645", LBIS.L["Hands"]) --Enchant Gloves - Natural Power
    LBIS:AddEnchant(specPreRaid, "1213626", LBIS.L["Hands"]) --Enchant Gloves - Arcane Power
    LBIS:AddEnchant(specPreRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specPreRaid, "1248805", LBIS.L["Main Hand"]) --Enchant Weapon - Revelation
    LBIS:AddEnchant(specPreRaid, "1248607", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Mighty Spell Power
    LBIS:AddEnchant(specPreRaid, "1219580", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Spellblasting

    LBIS:AddItem(specPreRaid, "22267", LBIS.L["Head"], "BIS") --Spellweaver's Turban
    LBIS:AddItem(specPreRaid, "226773", LBIS.L["Head"], "Alt") --Feralheart Cowl
    LBIS:AddItem(specPreRaid, "18727", LBIS.L["Head"], "Alt") --Crimson Felt Hat
    LBIS:AddItem(specPreRaid, "252561", LBIS.L["Head"], "Alt") --Living Crown
    LBIS:AddItem(specPreRaid, "22407", LBIS.L["Head"], "Alt") --Helm of the New Moon
    LBIS:AddItem(specPreRaid, "17740", LBIS.L["Head"], "Alt") --Soothsayer's Headdress
    LBIS:AddItem(specPreRaid, "19050", LBIS.L["Shoulder"], "BIS") --Mantle of the Timbermaw
    LBIS:AddItem(specPreRaid, "18681", LBIS.L["Shoulder"], "Alt") --Burial Shawl
    LBIS:AddItem(specPreRaid, "15067", LBIS.L["Shoulder"], "Alt") --Ironfeather Shoulders
    LBIS:AddItem(specPreRaid, "13961", LBIS.L["Shoulder"], "Alt") --Halycon's Muzzle
    LBIS:AddItem(specPreRaid, "22412", LBIS.L["Shoulder"], "Alt") --Thuzadin Mantle
    LBIS:AddItem(specPreRaid, "271953", LBIS.L["Shoulder"], "Alt") --Theramore Shoulderpads
    LBIS:AddItem(specPreRaid, "272103", LBIS.L["Shoulder"], "Alt") --Darkspear Shoulderpads
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "18350", LBIS.L["Back"], "Alt") --Amplifying Cloak
    LBIS:AddItem(specPreRaid, "11623", LBIS.L["Back"], "Alt") --Spritecaster Cape
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(specPreRaid, "19121", LBIS.L["Back"], "Alt") --Deep Woodlands Cloak
    LBIS:AddItem(specPreRaid, "13314", LBIS.L["Chest"], "BIS") --Alanna's Embrace
    LBIS:AddItem(specPreRaid, "18385", LBIS.L["Chest"], "Alt") --Robe of Everlasting Night
    LBIS:AddItem(specPreRaid, "18373", LBIS.L["Chest"], "Alt") --Chestplate of Tranquility
    LBIS:AddItem(specPreRaid, "15066", LBIS.L["Chest"], "Alt") --Ironfeather Breastplate
    LBIS:AddItem(specPreRaid, "15786", LBIS.L["Chest"], "Alt") --Fernpulse Jerkin
    LBIS:AddItem(specPreRaid, "8349", LBIS.L["Chest"], "Alt") --Feathered Breastplate
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "BIS") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "18497", LBIS.L["Wrist"], "Alt") --Sublime Wristguards
    LBIS:AddItem(specPreRaid, "254123", LBIS.L["Wrist"], "Alt") --Runecloth Cuffs
    LBIS:AddItem(specPreRaid, "15092", LBIS.L["Wrist"], "Alt") --Runic Leather Bracers
    LBIS:AddItem(specPreRaid, "226775", LBIS.L["Wrist"], "Alt") --Feralheart Wraps
    LBIS:AddItem(specPreRaid, "252542", LBIS.L["Wrist"], "Alt") --Skycaller's Leather Bracers
    LBIS:AddItem(specPreRaid, "13253", LBIS.L["Hands"], "BIS") --Hands of Power
    LBIS:AddItem(specPreRaid, "226777", LBIS.L["Hands"], "Alt") --Feralheart Hands
    LBIS:AddItem(specPreRaid, "21318", LBIS.L["Hands"], "Alt") --Earth Warder's Gloves
    LBIS:AddItem(specPreRaid, "22256", LBIS.L["Hands"], "Alt") --Mana Shaping Handwraps
    LBIS:AddItem(specPreRaid, "10019", LBIS.L["Hands"], "Alt") --Dreamweave Gloves
    LBIS:AddItem(specPreRaid, "280064", LBIS.L["Hands"], "Alt") --Withering Grips
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "BIS") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "20047", LBIS.L["Waist"], "Alt") --Highlander's Cloth Girdle
    LBIS:AddItem(specPreRaid, "272401", LBIS.L["Waist"], "Alt") --Elunite Cord
    LBIS:AddItem(specPreRaid, "19094", LBIS.L["Waist"], "Alt") --Stormpike Cloth Girdle
    LBIS:AddItem(specPreRaid, "14553", LBIS.L["Waist"], "Alt") --Sash of Mercy
    LBIS:AddItem(specPreRaid, "12606", LBIS.L["Waist"], "Alt") --Crystallized Girdle
    LBIS:AddItem(specPreRaid, "20163", LBIS.L["Waist"], "Alt") --Defiler's Cloth Girdle
    LBIS:AddItem(specPreRaid, "19090", LBIS.L["Waist"], "Alt") --Frostwolf Cloth Belt
    LBIS:AddItem(specPreRaid, "252486", LBIS.L["Legs"], "BIS") --Ironfeather Leggings
    LBIS:AddItem(specPreRaid, "12756", LBIS.L["Legs"], "Alt") --Leggings of Arcana
    LBIS:AddItem(specPreRaid, "22752", LBIS.L["Legs"], "Alt") --Sentinel's Silk Leggings
    LBIS:AddItem(specPreRaid, "13170", LBIS.L["Legs"], "Alt") --Skyshroud Leggings
    LBIS:AddItem(specPreRaid, "226779", LBIS.L["Legs"], "Alt") --Feralheart Kilt
    LBIS:AddItem(specPreRaid, "14144", LBIS.L["Legs"], "Alt") --Ghostweave Pants
    LBIS:AddItem(specPreRaid, "22747", LBIS.L["Legs"], "Alt") --Outrider's Silk Leggings
    LBIS:AddItem(specPreRaid, "18322", LBIS.L["Feet"], "BIS") --Waterspout Boots
    LBIS:AddItem(specPreRaid, "11822", LBIS.L["Feet"], "Alt") --Omnicast Boots
    LBIS:AddItem(specPreRaid, "18102", LBIS.L["Feet"], "Alt") --Dragonrider Boots
    LBIS:AddItem(specPreRaid, "275606", LBIS.L["Feet"], "Alt") --Venomspew Footpads
    LBIS:AddItem(specPreRaid, "275612", LBIS.L["Feet"], "Alt") --Bileblister Boots
    LBIS:AddItem(specPreRaid, "13101", LBIS.L["Feet"], "Alt") --Wolfrunner Shoes
    LBIS:AddItem(specPreRaid, "22403", LBIS.L["Neck"], "BIS") --Nacreous Shell Necklace
    LBIS:AddItem(specPreRaid, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(specPreRaid, "20037", LBIS.L["Neck"], "Alt") --Arcane Crystal Pendant
    LBIS:AddItem(specPreRaid, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(specPreRaid, "281636", LBIS.L["Neck"], "Alt") --Museum Keeper's Chain
    LBIS:AddItem(specPreRaid, "274384", LBIS.L["Neck"], "Alt") --Illegible Dogtags
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "BIS") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "22339", LBIS.L["Ring"], "BIS") --Rune Band of Wizardry
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "272406", LBIS.L["Ring"], "Alt") --Channeler's Ring
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "13392", LBIS.L["Ring"], "Alt") --The Postmaster's Seal
    LBIS:AddItem(specPreRaid, "19522", LBIS.L["Ring"], "Alt") --Lorekeeper's Ring
    LBIS:AddItem(specPreRaid, "17045", LBIS.L["Ring"], "Alt") --Blood of the Martyr
    LBIS:AddItem(specPreRaid, "19518", LBIS.L["Ring"], "Alt") --Advisor's Ring
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "BIS") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "22268", LBIS.L["Trinket"], "BIS") --Draconic Infused Emblem
    LBIS:AddItem(specPreRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specPreRaid, "13213", LBIS.L["Trinket"], "Alt") --Smolderweb's Eye
    LBIS:AddItem(specPreRaid, "219345", LBIS.L["Trinket"], "Alt") --Infernal Lasso
    LBIS:AddItem(specPreRaid, "276744", LBIS.L["Trinket"], "Alt") --Zarla's Snack Pouch
    LBIS:AddItem(specPreRaid, "249469", LBIS.L["Trinket"], "Alt") --Frozen Heart of the Mountain
    LBIS:AddItem(specPreRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specPreRaid, "20069", LBIS.L["Main Hand"], "BIS") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "20220", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "13937", LBIS.L["Main Hand"], "Alt") --Headmaster's Charge
    LBIS:AddItem(specPreRaid, "280082", LBIS.L["Main Hand"], "Alt") --Staff of Sorrow
    LBIS:AddItem(specPreRaid, "280023", LBIS.L["Main Hand"], "Alt") --Nanaya's Control Spire
    LBIS:AddItem(specPreRaid, "22335", LBIS.L["Main Hand"], "Alt") --Lord Valthalak's Staff of Command
    LBIS:AddItem(specPreRaid, "18534", LBIS.L["Main Hand"], "Alt") --Rod of the Ogre Magi
    LBIS:AddItem(specPreRaid, "272430", LBIS.L["Ranged"], "BIS") --Swarming Idol
    LBIS:AddItem(specPreRaid, "22397", LBIS.L["Ranged"], "Alt") --Idol of Ferocity
    LBIS:AddItem(specPreRaid, "22398", LBIS.L["Ranged"], "Alt") --Idol of Rejuvenation
    LBIS:AddItem(specPreRaid, "23198", LBIS.L["Ranged"], "Alt") --Idol of Brutality
    LBIS:AddItem(specPreRaid, "220606", LBIS.L["Ranged"], "Alt") --Idol of the Dream
    LBIS:AddItem(specPreRaid, "249441", LBIS.L["Ranged"], "Alt") --Talons of Wrath
end
