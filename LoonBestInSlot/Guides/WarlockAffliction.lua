function LBIS:LoadWarlockAffliction()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Warlock"], LBIS.L["Affliction"], LBIS.L["PreRaid"], "https://mythicsim.com/wow-forever/bis/affliction-warlock")

    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "20014", LBIS.L["Back"]) --Enchant Cloak - Greater Resistance
    LBIS:AddEnchant(specPreRaid, "13746", LBIS.L["Back"]) --Enchant Cloak - Greater Defense
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "20028", LBIS.L["Chest"]) --Enchant Chest - Major Intellect
    LBIS:AddEnchant(specPreRaid, "1248498", LBIS.L["Wrist"]) --Enchant Bracer - Lesser Healing Power
    LBIS:AddEnchant(specPreRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed
    LBIS:AddEnchant(specPreRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specPreRaid, "1248805", LBIS.L["Main Hand"]) --Enchant Weapon - Revelation
    LBIS:AddEnchant(specPreRaid, "1219577", LBIS.L["Off Hand"]) --Enchant Off-Hand - Superior Intellect
    LBIS:AddEnchant(specPreRaid, "1248607", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Mighty Spell Power
    LBIS:AddEnchant(specPreRaid, "1219580", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Spellblasting

    LBIS:AddItem(specPreRaid, "22267", LBIS.L["Head"], "BIS") --Spellweaver's Turban
    LBIS:AddItem(specPreRaid, "18727", LBIS.L["Head"], "Alt") --Crimson Felt Hat
    LBIS:AddItem(specPreRaid, "14111", LBIS.L["Head"], "Alt") --Felcloth Hood
    LBIS:AddItem(specPreRaid, "226909", LBIS.L["Head"], "Alt") --Deathmist Mask
    LBIS:AddItem(specPreRaid, "15999", LBIS.L["Head"], "Alt") --Spellpower Goggles Xtreme Plus
    LBIS:AddItem(specPreRaid, "10025", LBIS.L["Head"], "Alt") --Shadoweave Mask
    LBIS:AddItem(specPreRaid, "19050", LBIS.L["Shoulder"], "BIS") --Mantle of the Timbermaw
    LBIS:AddItem(specPreRaid, "14112", LBIS.L["Shoulder"], "Alt") --Felcloth Shoulders
    LBIS:AddItem(specPreRaid, "18681", LBIS.L["Shoulder"], "Alt") --Burial Shawl
    LBIS:AddItem(specPreRaid, "14538", LBIS.L["Shoulder"], "Alt") --Deadwalker Mantle
    LBIS:AddItem(specPreRaid, "272103", LBIS.L["Shoulder"], "Alt") --Darkspear Shoulderpads
    LBIS:AddItem(specPreRaid, "22412", LBIS.L["Shoulder"], "Alt") --Thuzadin Mantle
    LBIS:AddItem(specPreRaid, "271953", LBIS.L["Shoulder"], "Alt") --Theramore Shoulderpads
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "11623", LBIS.L["Back"], "Alt") --Spritecaster Cape
    LBIS:AddItem(specPreRaid, "18350", LBIS.L["Back"], "Alt") --Amplifying Cloak
    LBIS:AddItem(specPreRaid, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(specPreRaid, "19121", LBIS.L["Back"], "Alt") --Deep Woodlands Cloak
    LBIS:AddItem(specPreRaid, "14153", LBIS.L["Chest"], "BIS") --Robe of the Void
    LBIS:AddItem(specPreRaid, "14136", LBIS.L["Chest"], "Alt") --Robe of Winter Night
    LBIS:AddItem(specPreRaid, "14106", LBIS.L["Chest"], "Alt") --Felcloth Robe
    LBIS:AddItem(specPreRaid, "280057", LBIS.L["Chest"], "Alt") --Robes of Dark Summons
    LBIS:AddItem(specPreRaid, "18385", LBIS.L["Chest"], "Alt") --Robe of Everlasting Night
    LBIS:AddItem(specPreRaid, "13314", LBIS.L["Chest"], "Alt") --Alanna's Embrace
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "BIS") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "254067", LBIS.L["Wrist"], "Alt") --Netherpearl Cuffs
    LBIS:AddItem(specPreRaid, "18497", LBIS.L["Wrist"], "Alt") --Sublime Wristguards
    LBIS:AddItem(specPreRaid, "254123", LBIS.L["Wrist"], "Alt") --Runecloth Cuffs
    LBIS:AddItem(specPreRaid, "275390", LBIS.L["Wrist"], "Alt") --Shallow Bindings
    LBIS:AddItem(specPreRaid, "226907", LBIS.L["Wrist"], "Alt") --Deathmist Bracers
    LBIS:AddItem(specPreRaid, "18407", LBIS.L["Hands"], "BIS") --Felcloth Gloves
    LBIS:AddItem(specPreRaid, "13253", LBIS.L["Hands"], "Alt") --Hands of Power
    LBIS:AddItem(specPreRaid, "226911", LBIS.L["Hands"], "Alt") --Deathmist Wraps
    LBIS:AddItem(specPreRaid, "254101", LBIS.L["Hands"], "Alt") --Black Gloves
    LBIS:AddItem(specPreRaid, "21318", LBIS.L["Hands"], "Alt") --Earth Warder's Gloves
    LBIS:AddItem(specPreRaid, "18306", LBIS.L["Hands"], "Alt") --Gloves of Shadowy Mist
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "BIS") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "272393", LBIS.L["Waist"], "Alt") --Magician's Cord
    LBIS:AddItem(specPreRaid, "20163", LBIS.L["Waist"], "Alt") --Defiler's Cloth Girdle
    LBIS:AddItem(specPreRaid, "254087", LBIS.L["Waist"], "Alt") --Black Waistcord
    LBIS:AddItem(specPreRaid, "19090", LBIS.L["Waist"], "Alt") --Frostwolf Cloth Belt
    LBIS:AddItem(specPreRaid, "12083", LBIS.L["Waist"], "Alt") --Valconian Sash
    LBIS:AddItem(specPreRaid, "20047", LBIS.L["Waist"], "Alt") --Highlander's Cloth Girdle
    LBIS:AddItem(specPreRaid, "19094", LBIS.L["Waist"], "Alt") --Stormpike Cloth Girdle
    LBIS:AddItem(specPreRaid, "22342", LBIS.L["Legs"], "BIS") --Leggings of Torment
    LBIS:AddItem(specPreRaid, "22747", LBIS.L["Legs"], "Alt") --Outrider's Silk Leggings
    LBIS:AddItem(specPreRaid, "13170", LBIS.L["Legs"], "Alt") --Skyshroud Leggings
    LBIS:AddItem(specPreRaid, "14107", LBIS.L["Legs"], "Alt") --Felcloth Pants
    LBIS:AddItem(specPreRaid, "14144", LBIS.L["Legs"], "Alt") --Ghostweave Pants
    LBIS:AddItem(specPreRaid, "9484", LBIS.L["Legs"], "Alt") --Spellshock Leggings
    LBIS:AddItem(specPreRaid, "22752", LBIS.L["Legs"], "Alt") --Sentinel's Silk Leggings
    LBIS:AddItem(specPreRaid, "18735", LBIS.L["Feet"], "BIS") --Maleki's Footwraps
    LBIS:AddItem(specPreRaid, "254129", LBIS.L["Feet"], "Alt") --Ghostweave Boots
    LBIS:AddItem(specPreRaid, "14631", LBIS.L["Feet"], "Alt") --Necropile Boots
    LBIS:AddItem(specPreRaid, "13101", LBIS.L["Feet"], "Alt") --Wolfrunner Shoes
    LBIS:AddItem(specPreRaid, "226908", LBIS.L["Feet"], "Alt") --Deathmist Sandals
    LBIS:AddItem(specPreRaid, "254007", LBIS.L["Feet"], "Alt") --Black Slippers
    LBIS:AddItem(specPreRaid, "18691", LBIS.L["Neck"], "BIS") --Dark Advisor's Pendant
    LBIS:AddItem(specPreRaid, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(specPreRaid, "22403", LBIS.L["Neck"], "Alt") --Nacreous Shell Necklace
    LBIS:AddItem(specPreRaid, "20037", LBIS.L["Neck"], "Alt") --Arcane Crystal Pendant
    LBIS:AddItem(specPreRaid, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(specPreRaid, "274384", LBIS.L["Neck"], "Alt") --Illegible Dogtags
    LBIS:AddItem(specPreRaid, "22433", LBIS.L["Ring"], "BIS") --Don Mauricio's Band of Domination
    LBIS:AddItem(specPreRaid, "21563", LBIS.L["Ring"], "BIS") --Don Rodrigo's Band
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "1980", LBIS.L["Ring"], "Alt") --Underworld Band
    LBIS:AddItem(specPreRaid, "19518", LBIS.L["Ring"], "Alt") --Advisor's Ring
    LBIS:AddItem(specPreRaid, "17045", LBIS.L["Ring"], "Alt") --Blood of the Martyr
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "19522", LBIS.L["Ring"], "Alt") --Lorekeeper's Ring
    LBIS:AddItem(specPreRaid, "18022", LBIS.L["Ring"], "Alt") --Royal Seal of Alexis
    LBIS:AddItem(specPreRaid, "272068", LBIS.L["Ring"], "Alt") --Darkspear Signet
    LBIS:AddItem(specPreRaid, "1447", LBIS.L["Ring"], "Alt") --Ring of Saviors
    LBIS:AddItem(specPreRaid, "942", LBIS.L["Ring"], "Alt") --Freezing Band
    LBIS:AddItem(specPreRaid, "13143", LBIS.L["Ring"], "Alt") --Mark of the Dragon Lord
    LBIS:AddItem(specPreRaid, "12548", LBIS.L["Ring"], "Alt") --Magni's Will
    LBIS:AddItem(specPreRaid, "271913", LBIS.L["Ring"], "Alt") --Militant's Band
    LBIS:AddItem(specPreRaid, "18467", LBIS.L["Trinket"], "BIS") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "BIS") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specPreRaid, "20534", LBIS.L["Trinket"], "Alt") --Abyss Shard
    LBIS:AddItem(specPreRaid, "276744", LBIS.L["Trinket"], "Alt") --Zarla's Snack Pouch
    LBIS:AddItem(specPreRaid, "219345", LBIS.L["Trinket"], "Alt") --Infernal Lasso
    LBIS:AddItem(specPreRaid, "13968", LBIS.L["Trinket"], "Alt") --Eye of the Beast
    LBIS:AddItem(specPreRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specPreRaid, "20220", LBIS.L["Main Hand"], "BIS") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "20069", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "13937", LBIS.L["Main Hand"], "Alt") --Headmaster's Charge
    LBIS:AddItem(specPreRaid, "18534", LBIS.L["Main Hand"], "Alt") --Rod of the Ogre Magi
    LBIS:AddItem(specPreRaid, "18353", LBIS.L["Main Hand"], "Alt") --Stoneflower Staff
    LBIS:AddItem(specPreRaid, "22335", LBIS.L["Main Hand"], "Alt") --Lord Valthalak's Staff of Command
    LBIS:AddItem(specPreRaid, "20536", LBIS.L["Main Hand"], "Alt") --Soul Harvester
    LBIS:AddItem(specPreRaid, "13396", LBIS.L["Ranged"], "BIS") --Skul's Ghastly Touch
    LBIS:AddItem(specPreRaid, "13938", LBIS.L["Ranged"], "Alt") --Bonecreeper Stylus
    LBIS:AddItem(specPreRaid, "22408", LBIS.L["Ranged"], "Alt") --Ritssyn's Wand of Bad Mojo
    LBIS:AddItem(specPreRaid, "20082", LBIS.L["Ranged"], "Alt") --Woestave
    LBIS:AddItem(specPreRaid, "18761", LBIS.L["Ranged"], "Alt") --Oblivion's Touch
    LBIS:AddItem(specPreRaid, "249385", LBIS.L["Ranged"], "Alt") --Brilliant Wand
end
