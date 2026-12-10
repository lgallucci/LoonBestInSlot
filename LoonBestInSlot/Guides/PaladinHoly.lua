function LBIS:LoadPaladinHoly()
    local spec0 = LBIS:RegisterSpec(LBIS.L["Paladin"], LBIS.L["Holy"], "0", "https://www.wowhead.com/forever/guide/classes/paladin/holy/bis-gear")

    LBIS:AddEnchant(spec0, "1248636", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Mighty Healing Power
    LBIS:AddEnchant(spec0, "1248805", LBIS.L["Main Hand"]) --Enchant Weapon - Revelation
    LBIS:AddEnchant(spec0, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom
    LBIS:AddEnchant(spec0, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(spec0, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(spec0, "20014", LBIS.L["Back"]) --Enchant Cloak - Greater Resistance
    LBIS:AddEnchant(spec0, "20028", LBIS.L["Chest"]) --Enchant Chest - Major Intellect
    LBIS:AddEnchant(spec0, "23802", LBIS.L["Wrist"]) --Enchant Bracer - Healing Power
    LBIS:AddEnchant(spec0, "1254770", LBIS.L["Hands"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit

    LBIS:AddItem(spec0, "252561", LBIS.L["Head"], "BIS") --Living Crown
    LBIS:AddItem(spec0, "226981", LBIS.L["Head"], "Alt") --Soulforge Crown
    LBIS:AddItem(spec0, "260212", LBIS.L["Head"], "Alt") --Bad Hat
    LBIS:AddItem(spec0, "12960", LBIS.L["Head"], "Alt") --Tribal War Feathers
    LBIS:AddItem(spec0, "18490", LBIS.L["Head"], "Alt") --Insightful Hood
    LBIS:AddItem(spec0, "276434", LBIS.L["Head"], "Alt") --Black Guard Skullcap
    LBIS:AddItem(spec0, "272855", LBIS.L["Shoulder"], "BIS") --Premier Luminous Shoulders
    LBIS:AddItem(spec0, "226979", LBIS.L["Shoulder"], "Alt") --Soulforge Epaulets
    LBIS:AddItem(spec0, "272107", LBIS.L["Shoulder"], "Alt") --Darkspear Mantle
    LBIS:AddItem(spec0, "271957", LBIS.L["Shoulder"], "Alt") --Theramore Mantle
    LBIS:AddItem(spec0, "12625", LBIS.L["Shoulder"], "Alt") --Dawnbringer Shoulders
    LBIS:AddItem(spec0, "15061", LBIS.L["Shoulder"], "Alt") --Living Shoulders
    LBIS:AddItem(spec0, "16695", LBIS.L["Shoulder"], "Alt") --Devout Mantle
    LBIS:AddItem(spec0, "14548", LBIS.L["Shoulder"], "Alt") --Royal Cap Spaulders
    LBIS:AddItem(spec0, "22405", LBIS.L["Shoulder"], "Alt") --Mantle of the Scarlet Crusade
    LBIS:AddItem(spec0, "18510", LBIS.L["Back"], "BIS") --Hide of the Wild
    LBIS:AddItem(spec0, "272413", LBIS.L["Back"], "Alt") --Drape of Recovery
    LBIS:AddItem(spec0, "19526", LBIS.L["Back"], "Alt") --Battle Healer's Cloak
    LBIS:AddItem(spec0, "19530", LBIS.L["Back"], "Alt") --Caretaker's Cape
    LBIS:AddItem(spec0, "18389", LBIS.L["Back"], "Alt") --Cloak of the Cosmos
    LBIS:AddItem(spec0, "276072", LBIS.L["Back"], "Alt") --Soulwoven Drape
    LBIS:AddItem(spec0, "250601", LBIS.L["Chest"], "BIS") --Breastplate of Salvation
    LBIS:AddItem(spec0, "280027", LBIS.L["Chest"], "Alt") --Crownroar Chestplate
    LBIS:AddItem(spec0, "13346", LBIS.L["Chest"], "Alt") --Robes of the Exalted
    LBIS:AddItem(spec0, "226984", LBIS.L["Chest"], "Alt") --Soulforge Embrace
    LBIS:AddItem(spec0, "280013", LBIS.L["Chest"], "Alt") --Frostfang Mail Vest
    LBIS:AddItem(spec0, "276399", LBIS.L["Chest"], "Alt") --Plate of the Scarlet Bastion
    LBIS:AddItem(spec0, "13969", LBIS.L["Wrist"], "BIS") --Loomguard Armbraces
    LBIS:AddItem(spec0, "226977", LBIS.L["Wrist"], "Alt") --Soulforge Bindings
    LBIS:AddItem(spec0, "18525", LBIS.L["Wrist"], "Alt") --Bracers of Prosperity
    LBIS:AddItem(spec0, "276884", LBIS.L["Wrist"], "Alt") --Verek's Loyal Wraps
    LBIS:AddItem(spec0, "13958", LBIS.L["Wrist"], "Alt") --Wyrmthalak's Shackles
    LBIS:AddItem(spec0, "273363", LBIS.L["Hands"], "BIS") --Premier Luminous Gauntlets
    LBIS:AddItem(spec0, "18527", LBIS.L["Hands"], "Alt") --Harmonious Gauntlets
    LBIS:AddItem(spec0, "226982", LBIS.L["Hands"], "Alt") --Soulforge Fists
    LBIS:AddItem(spec0, "13244", LBIS.L["Hands"], "Alt") --Gilded Gauntlets
    LBIS:AddItem(spec0, "13184", LBIS.L["Hands"], "Alt") --Fallbrush Handgrips
    LBIS:AddItem(spec0, "14553", LBIS.L["Waist"], "BIS") --Sash of Mercy
    LBIS:AddItem(spec0, "226978", LBIS.L["Waist"], "Alt") --Soulforge Cord
    LBIS:AddItem(spec0, "272405", LBIS.L["Waist"], "Alt") --Redeemer's Waistcord
    LBIS:AddItem(spec0, "18327", LBIS.L["Waist"], "Alt") --Whipvine Cord
    LBIS:AddItem(spec0, "18391", LBIS.L["Waist"], "Alt") --Eyestalk Cord
    LBIS:AddItem(spec0, "18702", LBIS.L["Waist"], "Alt") --Belt of the Ordained
    LBIS:AddItem(spec0, "250600", LBIS.L["Legs"], "BIS") --Martyr's Legplates
    LBIS:AddItem(spec0, "18386", LBIS.L["Legs"], "Alt") --Padre's Trousers
    LBIS:AddItem(spec0, "18682", LBIS.L["Legs"], "Alt") --Ghoul Skin Leggings
    LBIS:AddItem(spec0, "226980", LBIS.L["Legs"], "Alt") --Soulforge Leggings
    LBIS:AddItem(spec0, "18390", LBIS.L["Legs"], "Alt") --Tanglemoss Leggings
    LBIS:AddItem(spec0, "14522", LBIS.L["Legs"], "Alt") --Maelstrom Leggings
    LBIS:AddItem(spec0, "13954", LBIS.L["Feet"], "BIS") --Verdant Footpads
    LBIS:AddItem(spec0, "226983", LBIS.L["Feet"], "Alt") --Soulforge Treads
    LBIS:AddItem(spec0, "18507", LBIS.L["Feet"], "Alt") --Boots of the Full Moon
    LBIS:AddItem(spec0, "13282", LBIS.L["Feet"], "Alt") --Ogreseer Tower Boots
    LBIS:AddItem(spec0, "22247", LBIS.L["Feet"], "Alt") --Faith Healer's Boots
    LBIS:AddItem(spec0, "18723", LBIS.L["Neck"], "BIS") --Animated Chain Necklace
    LBIS:AddItem(spec0, "1443", LBIS.L["Neck"], "Alt") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(spec0, "13960", LBIS.L["Neck"], "Alt") --Heart of the Fiend
    LBIS:AddItem(spec0, "13141", LBIS.L["Neck"], "Alt") --Tooth of Gnarr
    LBIS:AddItem(spec0, "16058", LBIS.L["Ring"], "BIS") --Fordring's Seal
    LBIS:AddItem(spec0, "22334", LBIS.L["Ring"], "BIS") --Band of Mending
    LBIS:AddItem(spec0, "272407", LBIS.L["Ring"], "Alt") --Blessed Band of Light
    LBIS:AddItem(spec0, "13178", LBIS.L["Ring"], "Alt") --Rosewine Circle
    LBIS:AddItem(spec0, "275740", LBIS.L["Ring"], "Alt") --Ring of Nature's Cycles
    LBIS:AddItem(spec0, "272439", LBIS.L["Trinket"], "BIS") --Serenity Field
    LBIS:AddItem(spec0, "18472", LBIS.L["Trinket"], "BIS") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(spec0, "11819", LBIS.L["Trinket"], "Alt") --Second Wind
    LBIS:AddItem(spec0, "11832", LBIS.L["Trinket"], "Alt") --Burst of Knowledge
    LBIS:AddItem(spec0, "18717", LBIS.L["Two Hand"], "BIS") --Hammer of the Grand Crusader
    LBIS:AddItem(spec0, "276404", LBIS.L["Main Hand"], "Alt") --Masterwork Crimson Hammer
    LBIS:AddItem(spec0, "22333", LBIS.L["Two Hand"], "Alt") --Hammer of Divine Might
    LBIS:AddItem(spec0, "276069", LBIS.L["Two Hand"], "Alt") --Gravetoll Gavel
    LBIS:AddItem(spec0, "19312", LBIS.L["Off Hand"], "Alt") --Lei of the Lifegiver
    LBIS:AddItem(spec0, "15805", LBIS.L["Off Hand"], "Alt") --Penelope's Rose
    LBIS:AddItem(spec0, "11928", LBIS.L["Off Hand"], "Alt") --Thaurissan's Royal Scepter
    LBIS:AddItem(spec0, "18523", LBIS.L["Off Hand"], "Alt") --Brightly Glowing Stone
    LBIS:AddItem(spec0, "276879", LBIS.L["Off Hand"], "Alt") --Backroom Bulwark
    LBIS:AddItem(spec0, "276754", LBIS.L["Off Hand"], "Alt") --Sunderbark Vigil
    LBIS:AddItem(spec0, "14528", LBIS.L["Off Hand"], "Alt") --Rattlecage Buckler
    LBIS:AddItem(spec0, "272436", LBIS.L["Ranged"], "BIS") --Libram of Economy
    LBIS:AddItem(spec0, "228175", LBIS.L["Ranged"], "Alt") --Libram of Holy Alacrity
    LBIS:AddItem(spec0, "23201", LBIS.L["Ranged"], "Alt") --Libram of Divinity
end
