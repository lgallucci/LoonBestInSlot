function LBIS:LoadPriestHoly()
    local spec0 = LBIS:RegisterSpec(LBIS.L["Priest"], LBIS.L["Holy"], "0", "https://www.wowhead.com/forever/guide/classes/priest/holy/bis-gear")

    LBIS:AddEnchant(spec0, "1248757", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Insight
    LBIS:AddEnchant(spec0, "1248636", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Mighty Healing Power
    LBIS:AddEnchant(spec0, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom
    LBIS:AddEnchant(spec0, "15406", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(spec0, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(spec0, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(spec0, "20014", LBIS.L["Back"]) --Enchant Cloak - Greater Resistance
    LBIS:AddEnchant(spec0, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(spec0, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(spec0, "23802", LBIS.L["Wrist"]) --Enchant Bracer - Healing Power
    LBIS:AddEnchant(spec0, "1248498", LBIS.L["Wrist"]) --Enchant Bracer - Lesser Healing Power
    LBIS:AddEnchant(spec0, "13948", LBIS.L["Hands"]) --Enchant Gloves - Minor Haste
    LBIS:AddEnchant(spec0, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed

    LBIS:AddItem(spec0, "226947", LBIS.L["Head"], "BIS") --Virtuous Crown
    LBIS:AddItem(spec0, "260212", LBIS.L["Head"], "Alt") --Bad Hat
    LBIS:AddItem(spec0, "14140", LBIS.L["Head"], "Alt") --Mooncloth Circlet
    LBIS:AddItem(spec0, "16693", LBIS.L["Head"], "Alt") --Devout Crown
    LBIS:AddItem(spec0, "226951", LBIS.L["Shoulder"], "BIS") --Virtuous Mantle
    LBIS:AddItem(spec0, "14139", LBIS.L["Shoulder"], "Alt") --Mooncloth Shoulders
    LBIS:AddItem(spec0, "22405", LBIS.L["Shoulder"], "Alt") --Mantle of the Scarlet Crusade
    LBIS:AddItem(spec0, "22234", LBIS.L["Shoulder"], "Alt") --Mantle of Lost Hope
    LBIS:AddItem(spec0, "18510", LBIS.L["Back"], "BIS") --Hide of the Wild
    LBIS:AddItem(spec0, "272413", LBIS.L["Back"], "Alt") --Drape of Recovery
    LBIS:AddItem(spec0, "276072", LBIS.L["Back"], "Alt") --Soulwoven Drape
    LBIS:AddItem(spec0, "18389", LBIS.L["Back"], "Alt") --Cloak of the Cosmos
    LBIS:AddItem(spec0, "14154", LBIS.L["Chest"], "BIS") --Truefaith Vestments
    LBIS:AddItem(spec0, "13346", LBIS.L["Chest"], "Alt") --Robes of the Exalted
    LBIS:AddItem(spec0, "226945", LBIS.L["Chest"], "Alt") --Virtuous Robe
    LBIS:AddItem(spec0, "12462", LBIS.L["Chest"], "Alt") --Embrace of the Wind Serpent
    LBIS:AddItem(spec0, "226949", LBIS.L["Wrist"], "BIS") --Virtuous Bracers
    LBIS:AddItem(spec0, "13958", LBIS.L["Wrist"], "Alt") --Wyrmthalak's Shackles
    LBIS:AddItem(spec0, "16697", LBIS.L["Wrist"], "Alt") --Devout Bracers
    LBIS:AddItem(spec0, "254061", LBIS.L["Wrist"], "Alt") --Nethergeld Cuffs
    LBIS:AddItem(spec0, "226950", LBIS.L["Hands"], "BIS") --Virtuous Mitts
    LBIS:AddItem(spec0, "12554", LBIS.L["Hands"], "Alt") --Hands of the Exalted Herald
    LBIS:AddItem(spec0, "18409", LBIS.L["Hands"], "Alt") --Mooncloth Gloves
    LBIS:AddItem(spec0, "14146", LBIS.L["Hands"], "Alt") --Gloves of Spell Mastery
    LBIS:AddItem(spec0, "272394", LBIS.L["Waist"], "BIS") --Penitent's Cinch
    LBIS:AddItem(spec0, "19047", LBIS.L["Waist"], "Alt") --Wisdom of the Timbermaw
    LBIS:AddItem(spec0, "18327", LBIS.L["Waist"], "Alt") --Whipvine Cord
    LBIS:AddItem(spec0, "226948", LBIS.L["Waist"], "Alt") --Virtuous Belt
    LBIS:AddItem(spec0, "226946", LBIS.L["Legs"], "BIS") --Virtuous Skirt
    LBIS:AddItem(spec0, "18386", LBIS.L["Legs"], "Alt") --Padre's Trousers
    LBIS:AddItem(spec0, "14137", LBIS.L["Legs"], "Alt") --Mooncloth Leggings
    LBIS:AddItem(spec0, "11841", LBIS.L["Legs"], "Alt") --Senior Designer's Pantaloons
    LBIS:AddItem(spec0, "226952", LBIS.L["Feet"], "BIS") --Virtuous Sandals
    LBIS:AddItem(spec0, "13282", LBIS.L["Feet"], "Alt") --Ogreseer Tower Boots
    LBIS:AddItem(spec0, "275609", LBIS.L["Feet"], "Alt") --Swarmtender's Footpads
    LBIS:AddItem(spec0, "18507", LBIS.L["Feet"], "Alt") --Boots of the Full Moon
    LBIS:AddItem(spec0, "1443", LBIS.L["Neck"], "BIS") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(spec0, "18723", LBIS.L["Neck"], "Alt") --Animated Chain Necklace
    LBIS:AddItem(spec0, "13960", LBIS.L["Neck"], "Alt") --Heart of the Fiend
    LBIS:AddItem(spec0, "13141", LBIS.L["Neck"], "Alt") --Tooth of Gnarr
    LBIS:AddItem(spec0, "272407", LBIS.L["Ring"], "BIS") --Blessed Band of Light
    LBIS:AddItem(spec0, "16058", LBIS.L["Ring"], "BIS") --Fordring's Seal
    LBIS:AddItem(spec0, "22334", LBIS.L["Ring"], "Alt") --Band of Mending
    LBIS:AddItem(spec0, "13178", LBIS.L["Ring"], "Alt") --Rosewine Circle
    LBIS:AddItem(spec0, "275740", LBIS.L["Ring"], "Alt") --Ring of Nature's Cycles
    LBIS:AddItem(spec0, "18469", LBIS.L["Trinket"], "BIS") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(spec0, "272439", LBIS.L["Trinket"], "BIS") --Serenity Field
    LBIS:AddItem(spec0, "11819", LBIS.L["Trinket"], "Alt") --Second Wind
    LBIS:AddItem(spec0, "11832", LBIS.L["Trinket"], "Alt") --Burst of Knowledge
    LBIS:AddItem(spec0, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(spec0, "13360", LBIS.L["Main Hand"], "BIS") --Gift of the Elven Magi
    LBIS:AddItem(spec0, "22315", LBIS.L["Main Hand"], "Alt") --Hammer of Revitalization
    LBIS:AddItem(spec0, "276404", LBIS.L["Main Hand"], "Alt") --Masterwork Crimson Hammer
    LBIS:AddItem(spec0, "18491", LBIS.L["Main Hand"], "Alt") --Lorespinner
    LBIS:AddItem(spec0, "812", LBIS.L["Two Hand"], "BIS") --Glowing Brightwood Staff
    LBIS:AddItem(spec0, "22394", LBIS.L["Two Hand"], "Alt") --Staff of Metanoia
    LBIS:AddItem(spec0, "22406", LBIS.L["Two Hand"], "Alt") --Redemption
    LBIS:AddItem(spec0, "11932", LBIS.L["Two Hand"], "Alt") --Guiding Stave of Wisdom
    LBIS:AddItem(spec0, "15805", LBIS.L["Off Hand"], "BIS") --Penelope's Rose
    LBIS:AddItem(spec0, "19312", LBIS.L["Off Hand"], "Alt") --Lei of the Lifegiver
    LBIS:AddItem(spec0, "11928", LBIS.L["Off Hand"], "Alt") --Thaurissan's Royal Scepter
    LBIS:AddItem(spec0, "22254", LBIS.L["Ranged"], "BIS") --Wand of Eternal Light
    LBIS:AddItem(spec0, "13938", LBIS.L["Ranged"], "Alt") --Bonecreeper Stylus
    LBIS:AddItem(spec0, "18761", LBIS.L["Ranged"], "Alt") --Oblivion's Touch
    LBIS:AddItem(spec0, "249385", LBIS.L["Ranged"], "Alt") --Brilliant Wand
end
