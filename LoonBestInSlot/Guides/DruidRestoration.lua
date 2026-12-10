function LBIS:LoadDruidRestoration()
    local spec0 = LBIS:RegisterSpec(LBIS.L["Druid"], LBIS.L["Restoration"], "0", "https://www.wowhead.com/forever/guide/classes/druid/restoration/bis-gear")

    LBIS:AddEnchant(spec0, "1248757", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Insight
    LBIS:AddEnchant(spec0, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom
    LBIS:AddEnchant(spec0, "15406", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcane Amalgamation
    LBIS:AddEnchant(spec0, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(spec0, "20014", LBIS.L["Back"]) --Enchant Cloak - Greater Resistance
    LBIS:AddEnchant(spec0, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(spec0, "23802", LBIS.L["Wrist"]) --Enchant Bracer - Healing Power
    LBIS:AddEnchant(spec0, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed

    LBIS:AddItem(spec0, "252561", LBIS.L["Head"], "BIS") --Living Crown
    LBIS:AddItem(spec0, "226786", LBIS.L["Head"], "Alt") --Feralheart Headdress
    LBIS:AddItem(spec0, "260212", LBIS.L["Head"], "Alt") --Bad Hat
    LBIS:AddItem(spec0, "14140", LBIS.L["Head"], "Alt") --Mooncloth Circlet
    LBIS:AddItem(spec0, "254137", LBIS.L["Head"], "Alt") --Earthenweave Crown
    LBIS:AddItem(spec0, "226785", LBIS.L["Shoulder"], "BIS") --Feralheart Mantle
    LBIS:AddItem(spec0, "14139", LBIS.L["Shoulder"], "Alt") --Mooncloth Shoulders
    LBIS:AddItem(spec0, "15061", LBIS.L["Shoulder"], "Alt") --Living Shoulders
    LBIS:AddItem(spec0, "22405", LBIS.L["Shoulder"], "Alt") --Mantle of the Scarlet Crusade
    LBIS:AddItem(spec0, "16718", LBIS.L["Shoulder"], "Alt") --Wildheart Spaulders
    LBIS:AddItem(spec0, "18510", LBIS.L["Back"], "BIS") --Hide of the Wild
    LBIS:AddItem(spec0, "13386", LBIS.L["Back"], "Alt") --Archivist Cape
    LBIS:AddItem(spec0, "276072", LBIS.L["Back"], "Alt") --Soulwoven Drape
    LBIS:AddItem(spec0, "18350", LBIS.L["Back"], "Alt") --Amplifying Cloak
    LBIS:AddItem(spec0, "272413", LBIS.L["Back"], "Alt") --Drape of Recovery
    LBIS:AddItem(spec0, "19530", LBIS.L["Back"], "Alt") --Caretaker's Cape
    LBIS:AddItem(spec0, "19526", LBIS.L["Back"], "Alt") --Battle Healer's Cloak
    LBIS:AddItem(spec0, "12462", LBIS.L["Chest"], "BIS") --Embrace of the Wind Serpent
    LBIS:AddItem(spec0, "13346", LBIS.L["Chest"], "Alt") --Robes of the Exalted
    LBIS:AddItem(spec0, "22272", LBIS.L["Chest"], "Alt") --Forest's Embrace
    LBIS:AddItem(spec0, "14138", LBIS.L["Chest"], "Alt") --Mooncloth Vest
    LBIS:AddItem(spec0, "226783", LBIS.L["Chest"], "Alt") --Feralheart Embrace
    LBIS:AddItem(spec0, "226782", LBIS.L["Wrist"], "BIS") --Feralheart Bindings
    LBIS:AddItem(spec0, "13208", LBIS.L["Wrist"], "Alt") --Bleak Howler Armguards
    LBIS:AddItem(spec0, "13958", LBIS.L["Wrist"], "Alt") --Wyrmthalak's Shackles
    LBIS:AddItem(spec0, "276884", LBIS.L["Wrist"], "Alt") --Verek's Loyal Wraps
    LBIS:AddItem(spec0, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(spec0, "18525", LBIS.L["Wrist"], "Alt") --Bracers of Prosperity
    LBIS:AddItem(spec0, "226784", LBIS.L["Hands"], "BIS") --Feralheart Gauntlets
    LBIS:AddItem(spec0, "12554", LBIS.L["Hands"], "Alt") --Hands of the Exalted Herald
    LBIS:AddItem(spec0, "16717", LBIS.L["Hands"], "Alt") --Wildheart Gloves
    LBIS:AddItem(spec0, "252551", LBIS.L["Hands"], "Alt") --Mender's Leather Gauntlets
    LBIS:AddItem(spec0, "16692", LBIS.L["Hands"], "Alt") --Devout Gloves
    LBIS:AddItem(spec0, "254095", LBIS.L["Hands"], "Alt") --Gilded Gloves
    LBIS:AddItem(spec0, "18309", LBIS.L["Hands"], "Alt") --Gloves of Restoration
    LBIS:AddItem(spec0, "14553", LBIS.L["Waist"], "BIS") --Sash of Mercy
    LBIS:AddItem(spec0, "272398", LBIS.L["Waist"], "Alt") --Caretaker's Cord
    LBIS:AddItem(spec0, "19047", LBIS.L["Waist"], "Alt") --Wisdom of the Timbermaw
    LBIS:AddItem(spec0, "226780", LBIS.L["Waist"], "Alt") --Feralheart Cord
    LBIS:AddItem(spec0, "18327", LBIS.L["Waist"], "Alt") --Whipvine Cord
    LBIS:AddItem(spec0, "18391", LBIS.L["Waist"], "Alt") --Eyestalk Cord
    LBIS:AddItem(spec0, "16694", LBIS.L["Legs"], "BIS") --Devout Skirt
    LBIS:AddItem(spec0, "226787", LBIS.L["Legs"], "Alt") --Feralheart Pants
    LBIS:AddItem(spec0, "18386", LBIS.L["Legs"], "Alt") --Padre's Trousers
    LBIS:AddItem(spec0, "11841", LBIS.L["Legs"], "Alt") --Senior Designer's Pantaloons
    LBIS:AddItem(spec0, "18390", LBIS.L["Legs"], "Alt") --Tanglemoss Leggings
    LBIS:AddItem(spec0, "226781", LBIS.L["Feet"], "BIS") --Feralheart Sandals
    LBIS:AddItem(spec0, "13282", LBIS.L["Feet"], "Alt") --Ogreseer Tower Boots
    LBIS:AddItem(spec0, "15802", LBIS.L["Feet"], "Alt") --Mooncloth Boots
    LBIS:AddItem(spec0, "18507", LBIS.L["Feet"], "Alt") --Boots of the Full Moon
    LBIS:AddItem(spec0, "22247", LBIS.L["Feet"], "Alt") --Faith Healer's Boots
    LBIS:AddItem(spec0, "22245", LBIS.L["Feet"], "Alt") --Soot Encrusted Footwear
    LBIS:AddItem(spec0, "13954", LBIS.L["Feet"], "Alt") --Verdant Footpads
    LBIS:AddItem(spec0, "18723", LBIS.L["Neck"], "BIS") --Animated Chain Necklace
    LBIS:AddItem(spec0, "13960", LBIS.L["Neck"], "Alt") --Heart of the Fiend
    LBIS:AddItem(spec0, "1443", LBIS.L["Neck"], "Alt") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(spec0, "10829", LBIS.L["Neck"], "Alt") --Dragon's Eye
    LBIS:AddItem(spec0, "22334", LBIS.L["Ring"], "BIS") --Band of Mending
    LBIS:AddItem(spec0, "272407", LBIS.L["Ring"], "BIS") --Blessed Band of Light
    LBIS:AddItem(spec0, "275740", LBIS.L["Ring"], "Alt") --Ring of Nature's Cycles
    LBIS:AddItem(spec0, "16058", LBIS.L["Ring"], "Alt") --Fordring's Seal
    LBIS:AddItem(spec0, "13178", LBIS.L["Ring"], "Alt") --Rosewine Circle
    LBIS:AddItem(spec0, "284079", LBIS.L["Ring"], "Alt") --High Clerist's Seal
    LBIS:AddItem(spec0, "18395", LBIS.L["Ring"], "Alt") --Emerald Flame Ring
    LBIS:AddItem(spec0, "272439", LBIS.L["Trinket"], "BIS") --Serenity Field
    LBIS:AddItem(spec0, "19288", LBIS.L["Trinket"], "BIS") --Darkmoon Card: Blue Dragon
    LBIS:AddItem(spec0, "11832", LBIS.L["Trinket"], "BIS") --Burst of Knowledge
    LBIS:AddItem(spec0, "18470", LBIS.L["Trinket"], "BIS") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(spec0, "18371", LBIS.L["Trinket"], "Alt") --Mindtap Talisman
    LBIS:AddItem(spec0, "249473", LBIS.L["Trinket"], "Alt") --Dormant Heart of the Mountain
    LBIS:AddItem(spec0, "272438", LBIS.L["Trinket"], "Alt") --Weakness Analyzer
    LBIS:AddItem(spec0, "11302", LBIS.L["Trinket"], "Alt") --Uther's Strength
    LBIS:AddItem(spec0, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(spec0, "11819", LBIS.L["Trinket"], "Alt") --Second Wind
    LBIS:AddItem(spec0, "1713", LBIS.L["Trinket"], "Alt") --Ankh of Life
    LBIS:AddItem(spec0, "18637", LBIS.L["Trinket"], "Alt") --Major Recombobulator
    LBIS:AddItem(spec0, "20525", LBIS.L["Trinket"], "Alt") --Earthen Sigil
    LBIS:AddItem(spec0, "19312", LBIS.L["Off Hand"], "BIS") --Lei of the Lifegiver
    LBIS:AddItem(spec0, "15805", LBIS.L["Off Hand"], "Alt") --Penelope's Rose
    LBIS:AddItem(spec0, "11928", LBIS.L["Off Hand"], "Alt") --Thaurissan's Royal Scepter
    LBIS:AddItem(spec0, "812", LBIS.L["Two Hand"], "BIS") --Glowing Brightwood Staff
    LBIS:AddItem(spec0, "18717", LBIS.L["Two Hand"], "Alt") --Hammer of the Grand Crusader
    LBIS:AddItem(spec0, "22394", LBIS.L["Two Hand"], "Alt") --Staff of Metanoia
    LBIS:AddItem(spec0, "22406", LBIS.L["Two Hand"], "Alt") --Redemption
    LBIS:AddItem(spec0, "272429", LBIS.L["Ranged"], "BIS") --Idol of Synthesis
    LBIS:AddItem(spec0, "249396", LBIS.L["Ranged"], "Alt") --Mystic Mushroom
    LBIS:AddItem(spec0, "22398", LBIS.L["Ranged"], "Alt") --Idol of Rejuvenation
    LBIS:AddItem(spec0, "249441", LBIS.L["Ranged"], "Alt") --Talons of Wrath
end
