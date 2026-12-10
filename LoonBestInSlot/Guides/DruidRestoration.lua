function LBIS:LoadDruidRestoration()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Druid"], LBIS.L["Restoration"], "PreRaid", "https://www.wowhead.com/forever/guide/classes/druid/restoration/bis-gear")

    LBIS:AddEnchant(specPreRaid, "1248757", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Insight
    LBIS:AddEnchant(specPreRaid, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom
    LBIS:AddEnchant(specPreRaid, "15406", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcane Amalgamation
    LBIS:AddEnchant(specPreRaid, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(specPreRaid, "20014", LBIS.L["Back"]) --Enchant Cloak - Greater Resistance
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "23802", LBIS.L["Wrist"]) --Enchant Bracer - Healing Power
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed

    LBIS:AddItem(specPreRaid, "252561", LBIS.L["Head"], "BIS") --Living Crown
    LBIS:AddItem(specPreRaid, "226786", LBIS.L["Head"], "Alt") --Feralheart Headdress
    LBIS:AddItem(specPreRaid, "260212", LBIS.L["Head"], "Alt") --Bad Hat
    LBIS:AddItem(specPreRaid, "14140", LBIS.L["Head"], "Alt") --Mooncloth Circlet
    LBIS:AddItem(specPreRaid, "254137", LBIS.L["Head"], "Alt") --Earthenweave Crown
    LBIS:AddItem(specPreRaid, "226785", LBIS.L["Shoulder"], "BIS") --Feralheart Mantle
    LBIS:AddItem(specPreRaid, "14139", LBIS.L["Shoulder"], "Alt") --Mooncloth Shoulders
    LBIS:AddItem(specPreRaid, "15061", LBIS.L["Shoulder"], "Alt") --Living Shoulders
    LBIS:AddItem(specPreRaid, "22405", LBIS.L["Shoulder"], "Alt") --Mantle of the Scarlet Crusade
    LBIS:AddItem(specPreRaid, "16718", LBIS.L["Shoulder"], "Alt") --Wildheart Spaulders
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "BIS") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "13386", LBIS.L["Back"], "Alt") --Archivist Cape
    LBIS:AddItem(specPreRaid, "276072", LBIS.L["Back"], "Alt") --Soulwoven Drape
    LBIS:AddItem(specPreRaid, "18350", LBIS.L["Back"], "Alt") --Amplifying Cloak
    LBIS:AddItem(specPreRaid, "272413", LBIS.L["Back"], "Alt") --Drape of Recovery
    LBIS:AddItem(specPreRaid, "19530", LBIS.L["Back"], "Alt") --Caretaker's Cape
    LBIS:AddItem(specPreRaid, "19526", LBIS.L["Back"], "Alt") --Battle Healer's Cloak
    LBIS:AddItem(specPreRaid, "12462", LBIS.L["Chest"], "BIS") --Embrace of the Wind Serpent
    LBIS:AddItem(specPreRaid, "13346", LBIS.L["Chest"], "Alt") --Robes of the Exalted
    LBIS:AddItem(specPreRaid, "22272", LBIS.L["Chest"], "Alt") --Forest's Embrace
    LBIS:AddItem(specPreRaid, "14138", LBIS.L["Chest"], "Alt") --Mooncloth Vest
    LBIS:AddItem(specPreRaid, "226783", LBIS.L["Chest"], "Alt") --Feralheart Embrace
    LBIS:AddItem(specPreRaid, "226782", LBIS.L["Wrist"], "BIS") --Feralheart Bindings
    LBIS:AddItem(specPreRaid, "13208", LBIS.L["Wrist"], "Alt") --Bleak Howler Armguards
    LBIS:AddItem(specPreRaid, "13958", LBIS.L["Wrist"], "Alt") --Wyrmthalak's Shackles
    LBIS:AddItem(specPreRaid, "276884", LBIS.L["Wrist"], "Alt") --Verek's Loyal Wraps
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "18525", LBIS.L["Wrist"], "Alt") --Bracers of Prosperity
    LBIS:AddItem(specPreRaid, "226784", LBIS.L["Hands"], "BIS") --Feralheart Gauntlets
    LBIS:AddItem(specPreRaid, "12554", LBIS.L["Hands"], "Alt") --Hands of the Exalted Herald
    LBIS:AddItem(specPreRaid, "16717", LBIS.L["Hands"], "Alt") --Wildheart Gloves
    LBIS:AddItem(specPreRaid, "252551", LBIS.L["Hands"], "Alt") --Mender's Leather Gauntlets
    LBIS:AddItem(specPreRaid, "16692", LBIS.L["Hands"], "Alt") --Devout Gloves
    LBIS:AddItem(specPreRaid, "254095", LBIS.L["Hands"], "Alt") --Gilded Gloves
    LBIS:AddItem(specPreRaid, "18309", LBIS.L["Hands"], "Alt") --Gloves of Restoration
    LBIS:AddItem(specPreRaid, "14553", LBIS.L["Waist"], "BIS") --Sash of Mercy
    LBIS:AddItem(specPreRaid, "272398", LBIS.L["Waist"], "Alt") --Caretaker's Cord
    LBIS:AddItem(specPreRaid, "19047", LBIS.L["Waist"], "Alt") --Wisdom of the Timbermaw
    LBIS:AddItem(specPreRaid, "226780", LBIS.L["Waist"], "Alt") --Feralheart Cord
    LBIS:AddItem(specPreRaid, "18327", LBIS.L["Waist"], "Alt") --Whipvine Cord
    LBIS:AddItem(specPreRaid, "18391", LBIS.L["Waist"], "Alt") --Eyestalk Cord
    LBIS:AddItem(specPreRaid, "16694", LBIS.L["Legs"], "BIS") --Devout Skirt
    LBIS:AddItem(specPreRaid, "226787", LBIS.L["Legs"], "Alt") --Feralheart Pants
    LBIS:AddItem(specPreRaid, "18386", LBIS.L["Legs"], "Alt") --Padre's Trousers
    LBIS:AddItem(specPreRaid, "11841", LBIS.L["Legs"], "Alt") --Senior Designer's Pantaloons
    LBIS:AddItem(specPreRaid, "18390", LBIS.L["Legs"], "Alt") --Tanglemoss Leggings
    LBIS:AddItem(specPreRaid, "226781", LBIS.L["Feet"], "BIS") --Feralheart Sandals
    LBIS:AddItem(specPreRaid, "13282", LBIS.L["Feet"], "Alt") --Ogreseer Tower Boots
    LBIS:AddItem(specPreRaid, "15802", LBIS.L["Feet"], "Alt") --Mooncloth Boots
    LBIS:AddItem(specPreRaid, "18507", LBIS.L["Feet"], "Alt") --Boots of the Full Moon
    LBIS:AddItem(specPreRaid, "22247", LBIS.L["Feet"], "Alt") --Faith Healer's Boots
    LBIS:AddItem(specPreRaid, "22245", LBIS.L["Feet"], "Alt") --Soot Encrusted Footwear
    LBIS:AddItem(specPreRaid, "13954", LBIS.L["Feet"], "Alt") --Verdant Footpads
    LBIS:AddItem(specPreRaid, "18723", LBIS.L["Neck"], "BIS") --Animated Chain Necklace
    LBIS:AddItem(specPreRaid, "13960", LBIS.L["Neck"], "Alt") --Heart of the Fiend
    LBIS:AddItem(specPreRaid, "1443", LBIS.L["Neck"], "Alt") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(specPreRaid, "10829", LBIS.L["Neck"], "Alt") --Dragon's Eye
    LBIS:AddItem(specPreRaid, "22334", LBIS.L["Ring"], "BIS") --Band of Mending
    LBIS:AddItem(specPreRaid, "272407", LBIS.L["Ring"], "BIS") --Blessed Band of Light
    LBIS:AddItem(specPreRaid, "275740", LBIS.L["Ring"], "Alt") --Ring of Nature's Cycles
    LBIS:AddItem(specPreRaid, "16058", LBIS.L["Ring"], "Alt") --Fordring's Seal
    LBIS:AddItem(specPreRaid, "13178", LBIS.L["Ring"], "Alt") --Rosewine Circle
    LBIS:AddItem(specPreRaid, "284079", LBIS.L["Ring"], "Alt") --High Clerist's Seal
    LBIS:AddItem(specPreRaid, "18395", LBIS.L["Ring"], "Alt") --Emerald Flame Ring
    LBIS:AddItem(specPreRaid, "272439", LBIS.L["Trinket"], "BIS") --Serenity Field
    LBIS:AddItem(specPreRaid, "19288", LBIS.L["Trinket"], "BIS") --Darkmoon Card: Blue Dragon
    LBIS:AddItem(specPreRaid, "11832", LBIS.L["Trinket"], "BIS") --Burst of Knowledge
    LBIS:AddItem(specPreRaid, "18470", LBIS.L["Trinket"], "BIS") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specPreRaid, "18371", LBIS.L["Trinket"], "Alt") --Mindtap Talisman
    LBIS:AddItem(specPreRaid, "249473", LBIS.L["Trinket"], "Alt") --Dormant Heart of the Mountain
    LBIS:AddItem(specPreRaid, "272438", LBIS.L["Trinket"], "Alt") --Weakness Analyzer
    LBIS:AddItem(specPreRaid, "11302", LBIS.L["Trinket"], "Alt") --Uther's Strength
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "11819", LBIS.L["Trinket"], "Alt") --Second Wind
    LBIS:AddItem(specPreRaid, "1713", LBIS.L["Trinket"], "Alt") --Ankh of Life
    LBIS:AddItem(specPreRaid, "18637", LBIS.L["Trinket"], "Alt") --Major Recombobulator
    LBIS:AddItem(specPreRaid, "20525", LBIS.L["Trinket"], "Alt") --Earthen Sigil
    LBIS:AddItem(specPreRaid, "19312", LBIS.L["Off Hand"], "BIS") --Lei of the Lifegiver
    LBIS:AddItem(specPreRaid, "15805", LBIS.L["Off Hand"], "Alt") --Penelope's Rose
    LBIS:AddItem(specPreRaid, "11928", LBIS.L["Off Hand"], "Alt") --Thaurissan's Royal Scepter
    LBIS:AddItem(specPreRaid, "812", LBIS.L["Two Hand"], "BIS") --Glowing Brightwood Staff
    LBIS:AddItem(specPreRaid, "18717", LBIS.L["Two Hand"], "Alt") --Hammer of the Grand Crusader
    LBIS:AddItem(specPreRaid, "22394", LBIS.L["Two Hand"], "Alt") --Staff of Metanoia
    LBIS:AddItem(specPreRaid, "22406", LBIS.L["Two Hand"], "Alt") --Redemption
    LBIS:AddItem(specPreRaid, "272429", LBIS.L["Ranged"], "BIS") --Idol of Synthesis
    LBIS:AddItem(specPreRaid, "249396", LBIS.L["Ranged"], "Alt") --Mystic Mushroom
    LBIS:AddItem(specPreRaid, "22398", LBIS.L["Ranged"], "Alt") --Idol of Rejuvenation
    LBIS:AddItem(specPreRaid, "249441", LBIS.L["Ranged"], "Alt") --Talons of Wrath
end
