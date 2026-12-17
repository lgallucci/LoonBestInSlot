function LBIS:LoadPriestSmite()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Priest"], LBIS.L["Smite"], "0", "https://mythicsim.com/wow-forever/bis/smite-priest")

    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "15406", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(specPreRaid, "20014", LBIS.L["Back"]) --Enchant Cloak - Greater Resistance
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "1248498", LBIS.L["Wrist"]) --Enchant Bracer - Lesser Healing Power
    LBIS:AddEnchant(specPreRaid, "23802", LBIS.L["Wrist"]) --Enchant Bracer - Healing Power
    LBIS:AddEnchant(specPreRaid, "13948", LBIS.L["Hands"]) --Enchant Gloves - Minor Haste
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed
    LBIS:AddEnchant(specPreRaid, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(specPreRaid, "1248757", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Insight
    LBIS:AddEnchant(specPreRaid, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom
    LBIS:AddEnchant(specPreRaid, "1248636", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Mighty Healing Power

    LBIS:AddItem(specPreRaid, "22267", LBIS.L["Head"], "BIS") --Spellweaver's Turban
    LBIS:AddItem(specPreRaid, "226957", LBIS.L["Head"], "Alt") --Virtuous Cowl
    LBIS:AddItem(specPreRaid, "18727", LBIS.L["Head"], "Alt") --Crimson Felt Hat
    LBIS:AddItem(specPreRaid, "15999", LBIS.L["Head"], "Alt") --Spellpower Goggles Xtreme Plus
    LBIS:AddItem(specPreRaid, "10041", LBIS.L["Head"], "Alt") --Dreamweave Circlet
    LBIS:AddItem(specPreRaid, "280072", LBIS.L["Head"], "Alt") --Cowl of Dark Ambition
    LBIS:AddItem(specPreRaid, "19050", LBIS.L["Shoulder"], "BIS") --Mantle of the Timbermaw
    LBIS:AddItem(specPreRaid, "226955", LBIS.L["Shoulder"], "Alt") --Virtuous Epaulets
    LBIS:AddItem(specPreRaid, "18681", LBIS.L["Shoulder"], "Alt") --Burial Shawl
    LBIS:AddItem(specPreRaid, "22412", LBIS.L["Shoulder"], "Alt") --Thuzadin Mantle
    LBIS:AddItem(specPreRaid, "272103", LBIS.L["Shoulder"], "Alt") --Darkspear Shoulderpads
    LBIS:AddItem(specPreRaid, "11624", LBIS.L["Shoulder"], "Alt") --Kentic Amice
    LBIS:AddItem(specPreRaid, "271953", LBIS.L["Shoulder"], "Alt") --Theramore Shoulderpads
    LBIS:AddItem(specPreRaid, "18350", LBIS.L["Back"], "BIS") --Amplifying Cloak
    LBIS:AddItem(specPreRaid, "11623", LBIS.L["Back"], "Alt") --Spritecaster Cape
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(specPreRaid, "19085", LBIS.L["Back"], "Alt") --Frostwolf Advisor's Cloak
    LBIS:AddItem(specPreRaid, "19121", LBIS.L["Back"], "Alt") --Deep Woodlands Cloak
    LBIS:AddItem(specPreRaid, "19086", LBIS.L["Back"], "Alt") --Stormpike Sage's Cloak
    LBIS:AddItem(specPreRaid, "13314", LBIS.L["Chest"], "BIS") --Alanna's Embrace
    LBIS:AddItem(specPreRaid, "14154", LBIS.L["Chest"], "Alt") --Truefaith Vestments
    LBIS:AddItem(specPreRaid, "17741", LBIS.L["Chest"], "Alt") --Nature's Embrace
    LBIS:AddItem(specPreRaid, "13388", LBIS.L["Chest"], "Alt") --The Postmaster's Tunic
    LBIS:AddItem(specPreRaid, "1716", LBIS.L["Chest"], "Alt") --Robe of the Magi
    LBIS:AddItem(specPreRaid, "287037", LBIS.L["Chest"], "Alt") --Shaper's Robe
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "BIS") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "18497", LBIS.L["Wrist"], "Alt") --Sublime Wristguards
    LBIS:AddItem(specPreRaid, "254071", LBIS.L["Wrist"], "Alt") --Netherlight Cuffs
    LBIS:AddItem(specPreRaid, "254123", LBIS.L["Wrist"], "Alt") --Runecloth Cuffs
    LBIS:AddItem(specPreRaid, "226953", LBIS.L["Wrist"], "Alt") --Virtuous Wraps
    LBIS:AddItem(specPreRaid, "275390", LBIS.L["Wrist"], "Alt") --Shallow Bindings
    LBIS:AddItem(specPreRaid, "13253", LBIS.L["Hands"], "BIS") --Hands of Power
    LBIS:AddItem(specPreRaid, "226958", LBIS.L["Hands"], "Alt") --Virtuous Hands
    LBIS:AddItem(specPreRaid, "21318", LBIS.L["Hands"], "Alt") --Earth Warder's Gloves
    LBIS:AddItem(specPreRaid, "10019", LBIS.L["Hands"], "Alt") --Dreamweave Gloves
    LBIS:AddItem(specPreRaid, "22256", LBIS.L["Hands"], "Alt") --Mana Shaping Handwraps
    LBIS:AddItem(specPreRaid, "254105", LBIS.L["Hands"], "Alt") --Radiant Gloves
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "BIS") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "272393", LBIS.L["Waist"], "Alt") --Magician's Cord
    LBIS:AddItem(specPreRaid, "20163", LBIS.L["Waist"], "Alt") --Defiler's Cloth Girdle
    LBIS:AddItem(specPreRaid, "19090", LBIS.L["Waist"], "Alt") --Frostwolf Cloth Belt
    LBIS:AddItem(specPreRaid, "254091", LBIS.L["Waist"], "Alt") --Radiant Waistcord
    LBIS:AddItem(specPreRaid, "12083", LBIS.L["Waist"], "Alt") --Valconian Sash
    LBIS:AddItem(specPreRaid, "20047", LBIS.L["Waist"], "Alt") --Highlander's Cloth Girdle
    LBIS:AddItem(specPreRaid, "19094", LBIS.L["Waist"], "Alt") --Stormpike Cloth Girdle
    LBIS:AddItem(specPreRaid, "22747", LBIS.L["Legs"], "BIS") --Outrider's Silk Leggings
    LBIS:AddItem(specPreRaid, "22752", LBIS.L["Legs"], "Alt") --Sentinel's Silk Leggings
    LBIS:AddItem(specPreRaid, "13170", LBIS.L["Legs"], "Alt") --Skyshroud Leggings
    LBIS:AddItem(specPreRaid, "226956", LBIS.L["Legs"], "Alt") --Virtuous Leggings
    LBIS:AddItem(specPreRaid, "14144", LBIS.L["Legs"], "Alt") --Ghostweave Pants
    LBIS:AddItem(specPreRaid, "12965", LBIS.L["Legs"], "Alt") --Spiritshroud Leggings
    LBIS:AddItem(specPreRaid, "9484", LBIS.L["Legs"], "Alt") --Spellshock Leggings
    LBIS:AddItem(specPreRaid, "11822", LBIS.L["Feet"], "BIS") --Omnicast Boots
    LBIS:AddItem(specPreRaid, "18102", LBIS.L["Feet"], "Alt") --Dragonrider Boots
    LBIS:AddItem(specPreRaid, "254117", LBIS.L["Feet"], "Alt") --Radiant Sandals
    LBIS:AddItem(specPreRaid, "254129", LBIS.L["Feet"], "Alt") --Ghostweave Boots
    LBIS:AddItem(specPreRaid, "13101", LBIS.L["Feet"], "Alt") --Wolfrunner Shoes
    LBIS:AddItem(specPreRaid, "14631", LBIS.L["Feet"], "Alt") --Necropile Boots
    LBIS:AddItem(specPreRaid, "19426", LBIS.L["Neck"], "BIS") --Orb of the Darkmoon
    LBIS:AddItem(specPreRaid, "20037", LBIS.L["Neck"], "Alt") --Arcane Crystal Pendant
    LBIS:AddItem(specPreRaid, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(specPreRaid, "274384", LBIS.L["Neck"], "Alt") --Illegible Dogtags
    LBIS:AddItem(specPreRaid, "281636", LBIS.L["Neck"], "Alt") --Museum Keeper's Chain
    LBIS:AddItem(specPreRaid, "7888", LBIS.L["Neck"], "Alt") --Jarkal's Enhancing Necklace
    LBIS:AddItem(specPreRaid, "7673", LBIS.L["Neck"], "Alt") --Talvash's Enhancing Necklace
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "BIS") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "BIS") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "20006", LBIS.L["Ring"], "Alt") --Circle of Hope
    LBIS:AddItem(specPreRaid, "13392", LBIS.L["Ring"], "Alt") --The Postmaster's Seal
    LBIS:AddItem(specPreRaid, "22339", LBIS.L["Ring"], "Alt") --Rune Band of Wizardry
    LBIS:AddItem(specPreRaid, "19518", LBIS.L["Ring"], "Alt") --Advisor's Ring
    LBIS:AddItem(specPreRaid, "17045", LBIS.L["Ring"], "Alt") --Blood of the Martyr
    LBIS:AddItem(specPreRaid, "19522", LBIS.L["Ring"], "Alt") --Lorekeeper's Ring
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "BIS") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "22268", LBIS.L["Trinket"], "BIS") --Draconic Infused Emblem
    LBIS:AddItem(specPreRaid, "219345", LBIS.L["Trinket"], "Alt") --Infernal Lasso
    LBIS:AddItem(specPreRaid, "276744", LBIS.L["Trinket"], "Alt") --Zarla's Snack Pouch
    LBIS:AddItem(specPreRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specPreRaid, "18469", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specPreRaid, "19288", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Blue Dragon
    LBIS:AddItem(specPreRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specPreRaid, "20220", LBIS.L["Main Hand"], "BIS") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "20069", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "13937", LBIS.L["Main Hand"], "Alt") --Headmaster's Charge
    LBIS:AddItem(specPreRaid, "18534", LBIS.L["Main Hand"], "Alt") --Rod of the Ogre Magi
    LBIS:AddItem(specPreRaid, "19101", LBIS.L["Main Hand"], "Alt") --Whiteout Staff
    LBIS:AddItem(specPreRaid, "18353", LBIS.L["Main Hand"], "Alt") --Stoneflower Staff
    LBIS:AddItem(specPreRaid, "22335", LBIS.L["Main Hand"], "Alt") --Lord Valthalak's Staff of Command
    LBIS:AddItem(specPreRaid, "19102", LBIS.L["Main Hand"], "Alt") --Crackling Staff
    LBIS:AddItem(specPreRaid, "13938", LBIS.L["Ranged"], "BIS") --Bonecreeper Stylus
    LBIS:AddItem(specPreRaid, "22408", LBIS.L["Ranged"], "Alt") --Ritssyn's Wand of Bad Mojo
    LBIS:AddItem(specPreRaid, "18761", LBIS.L["Ranged"], "Alt") --Oblivion's Touch
    LBIS:AddItem(specPreRaid, "249385", LBIS.L["Ranged"], "Alt") --Brilliant Wand
    LBIS:AddItem(specPreRaid, "18301", LBIS.L["Ranged"], "Alt") --Lethtendris's Wand
    LBIS:AddItem(specPreRaid, "249237", LBIS.L["Ranged"], "Alt") --Greater Eternal Wand
end
