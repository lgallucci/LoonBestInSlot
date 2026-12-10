function LBIS:LoadPaladinHoly()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Paladin"], LBIS.L["Holy"], "PreRaid", "https://www.wowhead.com/forever/guide/classes/paladin/holy/bis-gear")

    LBIS:AddEnchant(specPreRaid, "1248636", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Mighty Healing Power
    LBIS:AddEnchant(specPreRaid, "1248805", LBIS.L["Main Hand"]) --Enchant Weapon - Revelation
    LBIS:AddEnchant(specPreRaid, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom
    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(specPreRaid, "20014", LBIS.L["Back"]) --Enchant Cloak - Greater Resistance
    LBIS:AddEnchant(specPreRaid, "20028", LBIS.L["Chest"]) --Enchant Chest - Major Intellect
    LBIS:AddEnchant(specPreRaid, "23802", LBIS.L["Wrist"]) --Enchant Bracer - Healing Power
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Hands"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit

    LBIS:AddItem(specPreRaid, "252561", LBIS.L["Head"], "BIS") --Living Crown
    LBIS:AddItem(specPreRaid, "226981", LBIS.L["Head"], "Alt") --Soulforge Crown
    LBIS:AddItem(specPreRaid, "260212", LBIS.L["Head"], "Alt") --Bad Hat
    LBIS:AddItem(specPreRaid, "12960", LBIS.L["Head"], "Alt") --Tribal War Feathers
    LBIS:AddItem(specPreRaid, "18490", LBIS.L["Head"], "Alt") --Insightful Hood
    LBIS:AddItem(specPreRaid, "276434", LBIS.L["Head"], "Alt") --Black Guard Skullcap
    LBIS:AddItem(specPreRaid, "272855", LBIS.L["Shoulder"], "BIS") --Premier Luminous Shoulders
    LBIS:AddItem(specPreRaid, "226979", LBIS.L["Shoulder"], "Alt") --Soulforge Epaulets
    LBIS:AddItem(specPreRaid, "272107", LBIS.L["Shoulder"], "Alt") --Darkspear Mantle
    LBIS:AddItem(specPreRaid, "271957", LBIS.L["Shoulder"], "Alt") --Theramore Mantle
    LBIS:AddItem(specPreRaid, "12625", LBIS.L["Shoulder"], "Alt") --Dawnbringer Shoulders
    LBIS:AddItem(specPreRaid, "15061", LBIS.L["Shoulder"], "Alt") --Living Shoulders
    LBIS:AddItem(specPreRaid, "16695", LBIS.L["Shoulder"], "Alt") --Devout Mantle
    LBIS:AddItem(specPreRaid, "14548", LBIS.L["Shoulder"], "Alt") --Royal Cap Spaulders
    LBIS:AddItem(specPreRaid, "22405", LBIS.L["Shoulder"], "Alt") --Mantle of the Scarlet Crusade
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "BIS") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "272413", LBIS.L["Back"], "Alt") --Drape of Recovery
    LBIS:AddItem(specPreRaid, "19526", LBIS.L["Back"], "Alt") --Battle Healer's Cloak
    LBIS:AddItem(specPreRaid, "19530", LBIS.L["Back"], "Alt") --Caretaker's Cape
    LBIS:AddItem(specPreRaid, "18389", LBIS.L["Back"], "Alt") --Cloak of the Cosmos
    LBIS:AddItem(specPreRaid, "276072", LBIS.L["Back"], "Alt") --Soulwoven Drape
    LBIS:AddItem(specPreRaid, "250601", LBIS.L["Chest"], "BIS") --Breastplate of Salvation
    LBIS:AddItem(specPreRaid, "280027", LBIS.L["Chest"], "Alt") --Crownroar Chestplate
    LBIS:AddItem(specPreRaid, "13346", LBIS.L["Chest"], "Alt") --Robes of the Exalted
    LBIS:AddItem(specPreRaid, "226984", LBIS.L["Chest"], "Alt") --Soulforge Embrace
    LBIS:AddItem(specPreRaid, "280013", LBIS.L["Chest"], "Alt") --Frostfang Mail Vest
    LBIS:AddItem(specPreRaid, "276399", LBIS.L["Chest"], "Alt") --Plate of the Scarlet Bastion
    LBIS:AddItem(specPreRaid, "13969", LBIS.L["Wrist"], "BIS") --Loomguard Armbraces
    LBIS:AddItem(specPreRaid, "226977", LBIS.L["Wrist"], "Alt") --Soulforge Bindings
    LBIS:AddItem(specPreRaid, "18525", LBIS.L["Wrist"], "Alt") --Bracers of Prosperity
    LBIS:AddItem(specPreRaid, "276884", LBIS.L["Wrist"], "Alt") --Verek's Loyal Wraps
    LBIS:AddItem(specPreRaid, "13958", LBIS.L["Wrist"], "Alt") --Wyrmthalak's Shackles
    LBIS:AddItem(specPreRaid, "273363", LBIS.L["Hands"], "BIS") --Premier Luminous Gauntlets
    LBIS:AddItem(specPreRaid, "18527", LBIS.L["Hands"], "Alt") --Harmonious Gauntlets
    LBIS:AddItem(specPreRaid, "226982", LBIS.L["Hands"], "Alt") --Soulforge Fists
    LBIS:AddItem(specPreRaid, "13244", LBIS.L["Hands"], "Alt") --Gilded Gauntlets
    LBIS:AddItem(specPreRaid, "13184", LBIS.L["Hands"], "Alt") --Fallbrush Handgrips
    LBIS:AddItem(specPreRaid, "14553", LBIS.L["Waist"], "BIS") --Sash of Mercy
    LBIS:AddItem(specPreRaid, "226978", LBIS.L["Waist"], "Alt") --Soulforge Cord
    LBIS:AddItem(specPreRaid, "272405", LBIS.L["Waist"], "Alt") --Redeemer's Waistcord
    LBIS:AddItem(specPreRaid, "18327", LBIS.L["Waist"], "Alt") --Whipvine Cord
    LBIS:AddItem(specPreRaid, "18391", LBIS.L["Waist"], "Alt") --Eyestalk Cord
    LBIS:AddItem(specPreRaid, "18702", LBIS.L["Waist"], "Alt") --Belt of the Ordained
    LBIS:AddItem(specPreRaid, "250600", LBIS.L["Legs"], "BIS") --Martyr's Legplates
    LBIS:AddItem(specPreRaid, "18386", LBIS.L["Legs"], "Alt") --Padre's Trousers
    LBIS:AddItem(specPreRaid, "18682", LBIS.L["Legs"], "Alt") --Ghoul Skin Leggings
    LBIS:AddItem(specPreRaid, "226980", LBIS.L["Legs"], "Alt") --Soulforge Leggings
    LBIS:AddItem(specPreRaid, "18390", LBIS.L["Legs"], "Alt") --Tanglemoss Leggings
    LBIS:AddItem(specPreRaid, "14522", LBIS.L["Legs"], "Alt") --Maelstrom Leggings
    LBIS:AddItem(specPreRaid, "13954", LBIS.L["Feet"], "BIS") --Verdant Footpads
    LBIS:AddItem(specPreRaid, "226983", LBIS.L["Feet"], "Alt") --Soulforge Treads
    LBIS:AddItem(specPreRaid, "18507", LBIS.L["Feet"], "Alt") --Boots of the Full Moon
    LBIS:AddItem(specPreRaid, "13282", LBIS.L["Feet"], "Alt") --Ogreseer Tower Boots
    LBIS:AddItem(specPreRaid, "22247", LBIS.L["Feet"], "Alt") --Faith Healer's Boots
    LBIS:AddItem(specPreRaid, "18723", LBIS.L["Neck"], "BIS") --Animated Chain Necklace
    LBIS:AddItem(specPreRaid, "1443", LBIS.L["Neck"], "Alt") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(specPreRaid, "13960", LBIS.L["Neck"], "Alt") --Heart of the Fiend
    LBIS:AddItem(specPreRaid, "13141", LBIS.L["Neck"], "Alt") --Tooth of Gnarr
    LBIS:AddItem(specPreRaid, "16058", LBIS.L["Ring"], "BIS") --Fordring's Seal
    LBIS:AddItem(specPreRaid, "22334", LBIS.L["Ring"], "BIS") --Band of Mending
    LBIS:AddItem(specPreRaid, "272407", LBIS.L["Ring"], "Alt") --Blessed Band of Light
    LBIS:AddItem(specPreRaid, "13178", LBIS.L["Ring"], "Alt") --Rosewine Circle
    LBIS:AddItem(specPreRaid, "275740", LBIS.L["Ring"], "Alt") --Ring of Nature's Cycles
    LBIS:AddItem(specPreRaid, "272439", LBIS.L["Trinket"], "BIS") --Serenity Field
    LBIS:AddItem(specPreRaid, "18472", LBIS.L["Trinket"], "BIS") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specPreRaid, "11819", LBIS.L["Trinket"], "Alt") --Second Wind
    LBIS:AddItem(specPreRaid, "11832", LBIS.L["Trinket"], "Alt") --Burst of Knowledge
    LBIS:AddItem(specPreRaid, "18717", LBIS.L["Two Hand"], "BIS") --Hammer of the Grand Crusader
    LBIS:AddItem(specPreRaid, "276404", LBIS.L["Main Hand"], "Alt") --Masterwork Crimson Hammer
    LBIS:AddItem(specPreRaid, "22333", LBIS.L["Two Hand"], "Alt") --Hammer of Divine Might
    LBIS:AddItem(specPreRaid, "276069", LBIS.L["Two Hand"], "Alt") --Gravetoll Gavel
    LBIS:AddItem(specPreRaid, "19312", LBIS.L["Off Hand"], "Alt") --Lei of the Lifegiver
    LBIS:AddItem(specPreRaid, "15805", LBIS.L["Off Hand"], "Alt") --Penelope's Rose
    LBIS:AddItem(specPreRaid, "11928", LBIS.L["Off Hand"], "Alt") --Thaurissan's Royal Scepter
    LBIS:AddItem(specPreRaid, "18523", LBIS.L["Off Hand"], "Alt") --Brightly Glowing Stone
    LBIS:AddItem(specPreRaid, "276879", LBIS.L["Off Hand"], "Alt") --Backroom Bulwark
    LBIS:AddItem(specPreRaid, "276754", LBIS.L["Off Hand"], "Alt") --Sunderbark Vigil
    LBIS:AddItem(specPreRaid, "14528", LBIS.L["Off Hand"], "Alt") --Rattlecage Buckler
    LBIS:AddItem(specPreRaid, "272436", LBIS.L["Ranged"], "BIS") --Libram of Economy
    LBIS:AddItem(specPreRaid, "228175", LBIS.L["Ranged"], "Alt") --Libram of Holy Alacrity
    LBIS:AddItem(specPreRaid, "23201", LBIS.L["Ranged"], "Alt") --Libram of Divinity
end
