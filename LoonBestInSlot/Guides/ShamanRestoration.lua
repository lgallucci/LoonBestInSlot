function LBIS:LoadShamanRestoration()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Shaman"], LBIS.L["Restoration"], "PreRaid", "https://www.wowhead.com/forever/guide/classes/shaman/restoration/bis-gear")

    LBIS:AddEnchant(specPreRaid, "1248636", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Mighty Healing Power
    LBIS:AddEnchant(specPreRaid, "1248757", LBIS.L["Main Hand"]) --Enchant Weapon - Insight
    LBIS:AddEnchant(specPreRaid, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom
    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(specPreRaid, "20014", LBIS.L["Back"]) --Enchant Cloak - Greater Resistance
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "23802", LBIS.L["Wrist"]) --Enchant Bracer - Healing Power
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed

    LBIS:AddItem(specPreRaid, "252561", LBIS.L["Head"], "BIS") --Living Crown
    LBIS:AddItem(specPreRaid, "227013", LBIS.L["Head"], "Alt") --Crown of The Five Thunders
    LBIS:AddItem(specPreRaid, "14140", LBIS.L["Head"], "Alt") --Mooncloth Circlet
    LBIS:AddItem(specPreRaid, "260212", LBIS.L["Head"], "Alt") --Bad Hat
    LBIS:AddItem(specPreRaid, "274222", LBIS.L["Shoulder"], "BIS") --Premier Linkmail Pauldrons
    LBIS:AddItem(specPreRaid, "227011", LBIS.L["Shoulder"], "Alt") --Mantle of The Five Thunders
    LBIS:AddItem(specPreRaid, "15061", LBIS.L["Shoulder"], "Alt") --Living Shoulders
    LBIS:AddItem(specPreRaid, "22405", LBIS.L["Shoulder"], "Alt") --Mantle of the Scarlet Crusade
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "BIS") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "272413", LBIS.L["Back"], "Alt") --Drape of Recovery
    LBIS:AddItem(specPreRaid, "18389", LBIS.L["Back"], "Alt") --Cloak of the Cosmos
    LBIS:AddItem(specPreRaid, "13386", LBIS.L["Back"], "Alt") --Archivist Cape
    LBIS:AddItem(specPreRaid, "13346", LBIS.L["Chest"], "BIS") --Robes of the Exalted
    LBIS:AddItem(specPreRaid, "15047", LBIS.L["Chest"], "BIS") --Red Dragonscale Breastplate
    LBIS:AddItem(specPreRaid, "227016", LBIS.L["Chest"], "Alt") --Tunic of The Five Thunders
    LBIS:AddItem(specPreRaid, "12462", LBIS.L["Chest"], "Alt") --Embrace of the Wind Serpent
    LBIS:AddItem(specPreRaid, "13969", LBIS.L["Wrist"], "BIS") --Loomguard Armbraces
    LBIS:AddItem(specPreRaid, "227009", LBIS.L["Wrist"], "Alt") --Bracers of The Five Thunders
    LBIS:AddItem(specPreRaid, "13208", LBIS.L["Wrist"], "Alt") --Bleak Howler Armguards
    LBIS:AddItem(specPreRaid, "18525", LBIS.L["Wrist"], "Alt") --Bracers of Prosperity
    LBIS:AddItem(specPreRaid, "12554", LBIS.L["Hands"], "BIS") --Hands of the Exalted Herald
    LBIS:AddItem(specPreRaid, "227014", LBIS.L["Hands"], "Alt") --Grasp of The Five Thunders
    LBIS:AddItem(specPreRaid, "252587", LBIS.L["Hands"], "Alt") --Mender's Mail Gauntlets
    LBIS:AddItem(specPreRaid, "20133", LBIS.L["Hands"], "Alt") --Skyfury Gauntlets
    LBIS:AddItem(specPreRaid, "14553", LBIS.L["Waist"], "BIS") --Sash of Mercy
    LBIS:AddItem(specPreRaid, "19047", LBIS.L["Waist"], "Alt") --Wisdom of the Timbermaw
    LBIS:AddItem(specPreRaid, "18391", LBIS.L["Waist"], "Alt") --Eyestalk Cord
    LBIS:AddItem(specPreRaid, "227010", LBIS.L["Waist"], "Alt") --Sash of The Five Thunders
    LBIS:AddItem(specPreRaid, "18386", LBIS.L["Legs"], "BIS") --Padre's Trousers
    LBIS:AddItem(specPreRaid, "227012", LBIS.L["Legs"], "Alt") --Leggings of The Five Thunders
    LBIS:AddItem(specPreRaid, "18390", LBIS.L["Legs"], "Alt") --Tanglemoss Leggings
    LBIS:AddItem(specPreRaid, "16694", LBIS.L["Legs"], "Alt") --Devout Skirt
    LBIS:AddItem(specPreRaid, "274217", LBIS.L["Feet"], "BIS") --Premier Linkmail Walkers
    LBIS:AddItem(specPreRaid, "227015", LBIS.L["Feet"], "Alt") --Greaves of The Five Thunders
    LBIS:AddItem(specPreRaid, "13282", LBIS.L["Feet"], "Alt") --Ogreseer Tower Boots
    LBIS:AddItem(specPreRaid, "18507", LBIS.L["Feet"], "Alt") --Boots of the Full Moon
    LBIS:AddItem(specPreRaid, "18723", LBIS.L["Neck"], "BIS") --Animated Chain Necklace
    LBIS:AddItem(specPreRaid, "13960", LBIS.L["Neck"], "Alt") --Heart of the Fiend
    LBIS:AddItem(specPreRaid, "13141", LBIS.L["Neck"], "Alt") --Tooth of Gnarr
    LBIS:AddItem(specPreRaid, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(specPreRaid, "10829", LBIS.L["Neck"], "Alt") --Dragon's Eye
    LBIS:AddItem(specPreRaid, "16058", LBIS.L["Ring"], "BIS") --Fordring's Seal
    LBIS:AddItem(specPreRaid, "22334", LBIS.L["Ring"], "Alt") --Band of Mending
    LBIS:AddItem(specPreRaid, "272407", LBIS.L["Ring"], "Alt") --Blessed Band of Light
    LBIS:AddItem(specPreRaid, "275740", LBIS.L["Ring"], "Alt") --Ring of Nature's Cycles
    LBIS:AddItem(specPreRaid, "18395", LBIS.L["Ring"], "Alt") --Emerald Flame Ring
    LBIS:AddItem(specPreRaid, "284079", LBIS.L["Ring"], "Alt") --High Clerist's Seal
    LBIS:AddItem(specPreRaid, "13178", LBIS.L["Ring"], "Alt") --Rosewine Circle
    LBIS:AddItem(specPreRaid, "272439", LBIS.L["Trinket"], "BIS") --Serenity Field
    LBIS:AddItem(specPreRaid, "11819", LBIS.L["Trinket"], "Alt") --Second Wind
    LBIS:AddItem(specPreRaid, "11832", LBIS.L["Trinket"], "Alt") --Burst of Knowledge
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "249473", LBIS.L["Trinket"], "Alt") --Dormant Heart of the Mountain
    LBIS:AddItem(specPreRaid, "13360", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "BIS") --Gift of the Elven Magi
    LBIS:AddItem(specPreRaid, "18491", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Lorespinner
    LBIS:AddItem(specPreRaid, "276404", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Masterwork Crimson Hammer
    LBIS:AddItem(specPreRaid, "17710", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Charstone Dirk
    LBIS:AddItem(specPreRaid, "812", LBIS.L["Two Hand"], "BIS") --Glowing Brightwood Staff
    LBIS:AddItem(specPreRaid, "18717", LBIS.L["Two Hand"], "Alt") --Hammer of the Grand Crusader
    LBIS:AddItem(specPreRaid, "22394", LBIS.L["Two Hand"], "Alt") --Staff of Metanoia
    LBIS:AddItem(specPreRaid, "22406", LBIS.L["Two Hand"], "Alt") --Redemption
    LBIS:AddItem(specPreRaid, "19312", LBIS.L["Off Hand"], "BIS") --Lei of the Lifegiver
    LBIS:AddItem(specPreRaid, "15805", LBIS.L["Off Hand"], "Alt") --Penelope's Rose
    LBIS:AddItem(specPreRaid, "11928", LBIS.L["Off Hand"], "Alt") --Thaurissan's Royal Scepter
end
