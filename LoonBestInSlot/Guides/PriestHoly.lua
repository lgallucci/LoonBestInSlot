function LBIS:LoadPriestHoly()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Priest"], LBIS.L["Holy"], "PreRaid", "https://www.wowhead.com/forever/guide/classes/priest/holy/bis-gear")

    LBIS:AddEnchant(specPreRaid, "1248757", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Insight
    LBIS:AddEnchant(specPreRaid, "1248636", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Mighty Healing Power
    LBIS:AddEnchant(specPreRaid, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom
    LBIS:AddEnchant(specPreRaid, "15406", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(specPreRaid, "20014", LBIS.L["Back"]) --Enchant Cloak - Greater Resistance
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "23802", LBIS.L["Wrist"]) --Enchant Bracer - Healing Power
    LBIS:AddEnchant(specPreRaid, "1248498", LBIS.L["Wrist"]) --Enchant Bracer - Lesser Healing Power
    LBIS:AddEnchant(specPreRaid, "13948", LBIS.L["Hands"]) --Enchant Gloves - Minor Haste
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed

    LBIS:AddItem(specPreRaid, "226947", LBIS.L["Head"], "BIS") --Virtuous Crown
    LBIS:AddItem(specPreRaid, "260212", LBIS.L["Head"], "Alt") --Bad Hat
    LBIS:AddItem(specPreRaid, "14140", LBIS.L["Head"], "Alt") --Mooncloth Circlet
    LBIS:AddItem(specPreRaid, "16693", LBIS.L["Head"], "Alt") --Devout Crown
    LBIS:AddItem(specPreRaid, "226951", LBIS.L["Shoulder"], "BIS") --Virtuous Mantle
    LBIS:AddItem(specPreRaid, "14139", LBIS.L["Shoulder"], "Alt") --Mooncloth Shoulders
    LBIS:AddItem(specPreRaid, "22405", LBIS.L["Shoulder"], "Alt") --Mantle of the Scarlet Crusade
    LBIS:AddItem(specPreRaid, "22234", LBIS.L["Shoulder"], "Alt") --Mantle of Lost Hope
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "BIS") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "272413", LBIS.L["Back"], "Alt") --Drape of Recovery
    LBIS:AddItem(specPreRaid, "276072", LBIS.L["Back"], "Alt") --Soulwoven Drape
    LBIS:AddItem(specPreRaid, "18389", LBIS.L["Back"], "Alt") --Cloak of the Cosmos
    LBIS:AddItem(specPreRaid, "14154", LBIS.L["Chest"], "BIS") --Truefaith Vestments
    LBIS:AddItem(specPreRaid, "13346", LBIS.L["Chest"], "Alt") --Robes of the Exalted
    LBIS:AddItem(specPreRaid, "226945", LBIS.L["Chest"], "Alt") --Virtuous Robe
    LBIS:AddItem(specPreRaid, "12462", LBIS.L["Chest"], "Alt") --Embrace of the Wind Serpent
    LBIS:AddItem(specPreRaid, "226949", LBIS.L["Wrist"], "BIS") --Virtuous Bracers
    LBIS:AddItem(specPreRaid, "13958", LBIS.L["Wrist"], "Alt") --Wyrmthalak's Shackles
    LBIS:AddItem(specPreRaid, "16697", LBIS.L["Wrist"], "Alt") --Devout Bracers
    LBIS:AddItem(specPreRaid, "254061", LBIS.L["Wrist"], "Alt") --Nethergeld Cuffs
    LBIS:AddItem(specPreRaid, "226950", LBIS.L["Hands"], "BIS") --Virtuous Mitts
    LBIS:AddItem(specPreRaid, "12554", LBIS.L["Hands"], "Alt") --Hands of the Exalted Herald
    LBIS:AddItem(specPreRaid, "18409", LBIS.L["Hands"], "Alt") --Mooncloth Gloves
    LBIS:AddItem(specPreRaid, "14146", LBIS.L["Hands"], "Alt") --Gloves of Spell Mastery
    LBIS:AddItem(specPreRaid, "272394", LBIS.L["Waist"], "BIS") --Penitent's Cinch
    LBIS:AddItem(specPreRaid, "19047", LBIS.L["Waist"], "Alt") --Wisdom of the Timbermaw
    LBIS:AddItem(specPreRaid, "18327", LBIS.L["Waist"], "Alt") --Whipvine Cord
    LBIS:AddItem(specPreRaid, "226948", LBIS.L["Waist"], "Alt") --Virtuous Belt
    LBIS:AddItem(specPreRaid, "226946", LBIS.L["Legs"], "BIS") --Virtuous Skirt
    LBIS:AddItem(specPreRaid, "18386", LBIS.L["Legs"], "Alt") --Padre's Trousers
    LBIS:AddItem(specPreRaid, "14137", LBIS.L["Legs"], "Alt") --Mooncloth Leggings
    LBIS:AddItem(specPreRaid, "11841", LBIS.L["Legs"], "Alt") --Senior Designer's Pantaloons
    LBIS:AddItem(specPreRaid, "226952", LBIS.L["Feet"], "BIS") --Virtuous Sandals
    LBIS:AddItem(specPreRaid, "13282", LBIS.L["Feet"], "Alt") --Ogreseer Tower Boots
    LBIS:AddItem(specPreRaid, "275609", LBIS.L["Feet"], "Alt") --Swarmtender's Footpads
    LBIS:AddItem(specPreRaid, "18507", LBIS.L["Feet"], "Alt") --Boots of the Full Moon
    LBIS:AddItem(specPreRaid, "1443", LBIS.L["Neck"], "BIS") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(specPreRaid, "18723", LBIS.L["Neck"], "Alt") --Animated Chain Necklace
    LBIS:AddItem(specPreRaid, "13960", LBIS.L["Neck"], "Alt") --Heart of the Fiend
    LBIS:AddItem(specPreRaid, "13141", LBIS.L["Neck"], "Alt") --Tooth of Gnarr
    LBIS:AddItem(specPreRaid, "272407", LBIS.L["Ring"], "BIS") --Blessed Band of Light
    LBIS:AddItem(specPreRaid, "16058", LBIS.L["Ring"], "BIS") --Fordring's Seal
    LBIS:AddItem(specPreRaid, "22334", LBIS.L["Ring"], "Alt") --Band of Mending
    LBIS:AddItem(specPreRaid, "13178", LBIS.L["Ring"], "Alt") --Rosewine Circle
    LBIS:AddItem(specPreRaid, "275740", LBIS.L["Ring"], "Alt") --Ring of Nature's Cycles
    LBIS:AddItem(specPreRaid, "18469", LBIS.L["Trinket"], "BIS") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specPreRaid, "272439", LBIS.L["Trinket"], "BIS") --Serenity Field
    LBIS:AddItem(specPreRaid, "11819", LBIS.L["Trinket"], "Alt") --Second Wind
    LBIS:AddItem(specPreRaid, "11832", LBIS.L["Trinket"], "Alt") --Burst of Knowledge
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "13360", LBIS.L["Main Hand"], "BIS") --Gift of the Elven Magi
    LBIS:AddItem(specPreRaid, "22315", LBIS.L["Main Hand"], "Alt") --Hammer of Revitalization
    LBIS:AddItem(specPreRaid, "276404", LBIS.L["Main Hand"], "Alt") --Masterwork Crimson Hammer
    LBIS:AddItem(specPreRaid, "18491", LBIS.L["Main Hand"], "Alt") --Lorespinner
    LBIS:AddItem(specPreRaid, "812", LBIS.L["Two Hand"], "BIS") --Glowing Brightwood Staff
    LBIS:AddItem(specPreRaid, "22394", LBIS.L["Two Hand"], "Alt") --Staff of Metanoia
    LBIS:AddItem(specPreRaid, "22406", LBIS.L["Two Hand"], "Alt") --Redemption
    LBIS:AddItem(specPreRaid, "11932", LBIS.L["Two Hand"], "Alt") --Guiding Stave of Wisdom
    LBIS:AddItem(specPreRaid, "15805", LBIS.L["Off Hand"], "BIS") --Penelope's Rose
    LBIS:AddItem(specPreRaid, "19312", LBIS.L["Off Hand"], "Alt") --Lei of the Lifegiver
    LBIS:AddItem(specPreRaid, "11928", LBIS.L["Off Hand"], "Alt") --Thaurissan's Royal Scepter
    LBIS:AddItem(specPreRaid, "22254", LBIS.L["Ranged"], "BIS") --Wand of Eternal Light
    LBIS:AddItem(specPreRaid, "13938", LBIS.L["Ranged"], "Alt") --Bonecreeper Stylus
    LBIS:AddItem(specPreRaid, "18761", LBIS.L["Ranged"], "Alt") --Oblivion's Touch
    LBIS:AddItem(specPreRaid, "249385", LBIS.L["Ranged"], "Alt") --Brilliant Wand
end
