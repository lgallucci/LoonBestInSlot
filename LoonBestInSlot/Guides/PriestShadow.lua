function LBIS:LoadPriestShadow()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Priest"], LBIS.L["Shadow"], "PreRaid", "https://www.wowhead.com/forever/guide/classes/priest/shadow/bis-gear")

    LBIS:AddEnchant(specPreRaid, "1219580", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Spellblasting
    LBIS:AddEnchant(specPreRaid, "1248757", LBIS.L["Main Hand"]) --Enchant Weapon - Insight
    LBIS:AddEnchant(specPreRaid, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom
    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specPreRaid, "22596", LBIS.L["Shoulder"]) --Shadow Mantle of the Dawn
    LBIS:AddEnchant(specPreRaid, "20014", LBIS.L["Back"]) --Enchant Cloak - Greater Resistance
    LBIS:AddEnchant(specPreRaid, "13522", LBIS.L["Back"]) --Enchant Cloak - Lesser Shadow Resistance
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed

    LBIS:AddItem(specPreRaid, "22267", LBIS.L["Head"], "BIS") --Spellweaver's Turban
    LBIS:AddItem(specPreRaid, "226957", LBIS.L["Head"], "BIS") --Virtuous Cowl
    LBIS:AddItem(specPreRaid, "10250", LBIS.L["Head"], "Alt") --Master's Hat
    LBIS:AddItem(specPreRaid, "10504", LBIS.L["Head"], "Alt") --Green Lens
    LBIS:AddItem(specPreRaid, "18727", LBIS.L["Head"], "Alt") --Crimson Felt Hat
    LBIS:AddItem(specPreRaid, "276877", LBIS.L["Head"], "Alt") --Brewmancer Nightcap
    LBIS:AddItem(specPreRaid, "226955", LBIS.L["Shoulder"], "BIS") --Virtuous Epaulets
    LBIS:AddItem(specPreRaid, "19050", LBIS.L["Shoulder"], "BIS") --Mantle of the Timbermaw
    LBIS:AddItem(specPreRaid, "10253", LBIS.L["Shoulder"], "Alt") --Master's Mantle
    LBIS:AddItem(specPreRaid, "14112", LBIS.L["Shoulder"], "Alt") --Felcloth Shoulders
    LBIS:AddItem(specPreRaid, "18720", LBIS.L["Shoulder"], "Alt") --Shroud of the Nathrezim
    LBIS:AddItem(specPreRaid, "18681", LBIS.L["Shoulder"], "Alt") --Burial Shawl
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "13386", LBIS.L["Back"], "Alt") --Archivist Cape
    LBIS:AddItem(specPreRaid, "10249", LBIS.L["Back"], "Alt") --Master's Cloak
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "18496", LBIS.L["Back"], "Alt") --Heliotrope Cloak
    LBIS:AddItem(specPreRaid, "11623", LBIS.L["Back"], "Alt") --Spritecaster Cape
    LBIS:AddItem(specPreRaid, "14136", LBIS.L["Chest"], "BIS") --Robe of Winter Night
    LBIS:AddItem(specPreRaid, "280057", LBIS.L["Chest"], "BIS") --Robes of Dark Summons
    LBIS:AddItem(specPreRaid, "13314", LBIS.L["Chest"], "BIS") --Alanna's Embrace
    LBIS:AddItem(specPreRaid, "10246", LBIS.L["Chest"], "Alt") --Master's Vest
    LBIS:AddItem(specPreRaid, "13409", LBIS.L["Wrist"], "BIS") --Tearfall Bracers
    LBIS:AddItem(specPreRaid, "19596", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "10248", LBIS.L["Wrist"], "Alt") --Master's Bracers
    LBIS:AddItem(specPreRaid, "254067", LBIS.L["Wrist"], "Alt") --Netherpearl Cuffs
    LBIS:AddItem(specPreRaid, "18497", LBIS.L["Wrist"], "Alt") --Sublime Wristguards
    LBIS:AddItem(specPreRaid, "14146", LBIS.L["Hands"], "BIS") --Gloves of Spell Mastery
    LBIS:AddItem(specPreRaid, "18407", LBIS.L["Hands"], "Alt") --Felcloth Gloves
    LBIS:AddItem(specPreRaid, "10251", LBIS.L["Hands"], "Alt") --Master's Gloves
    LBIS:AddItem(specPreRaid, "13253", LBIS.L["Hands"], "Alt") --Hands of Power
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "BIS") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "10255", LBIS.L["Waist"], "Alt") --Master's Belt
    LBIS:AddItem(specPreRaid, "20047", LBIS.L["Waist"], "Alt") --Highlander's Cloth Girdle
    LBIS:AddItem(specPreRaid, "20163", LBIS.L["Waist"], "Alt") --Defiler's Cloth Girdle
    LBIS:AddItem(specPreRaid, "11662", LBIS.L["Waist"], "Alt") --Ban'thok Sash
    LBIS:AddItem(specPreRaid, "272393", LBIS.L["Waist"], "Alt") --Magician's Cord
    LBIS:AddItem(specPreRaid, "254087", LBIS.L["Waist"], "Alt") --Black Waistcord
    LBIS:AddItem(specPreRaid, "10252", LBIS.L["Legs"], "BIS") --Master's Leggings
    LBIS:AddItem(specPreRaid, "22342", LBIS.L["Legs"], "Alt") --Leggings of Torment
    LBIS:AddItem(specPreRaid, "13170", LBIS.L["Legs"], "Alt") --Skyshroud Leggings
    LBIS:AddItem(specPreRaid, "226956", LBIS.L["Legs"], "Alt") --Virtuous Leggings
    LBIS:AddItem(specPreRaid, "10247", LBIS.L["Feet"], "BIS") --Master's Boots
    LBIS:AddItem(specPreRaid, "226959", LBIS.L["Feet"], "Alt") --Virtuous Slippers
    LBIS:AddItem(specPreRaid, "11822", LBIS.L["Feet"], "Alt") --Omnicast Boots
    LBIS:AddItem(specPreRaid, "275606", LBIS.L["Feet"], "Alt") --Venomspew Footpads
    LBIS:AddItem(specPreRaid, "254113", LBIS.L["Feet"], "Alt") --Black Sandals
    LBIS:AddItem(specPreRaid, "18102", LBIS.L["Feet"], "Alt") --Dragonrider Boots
    LBIS:AddItem(specPreRaid, "22403", LBIS.L["Neck"], "BIS") --Nacreous Shell Necklace
    LBIS:AddItem(specPreRaid, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(specPreRaid, "23125", LBIS.L["Neck"], "Alt") --Chains of the Lich
    LBIS:AddItem(specPreRaid, "18691", LBIS.L["Neck"], "Alt") --Dark Advisor's Pendant
    LBIS:AddItem(specPreRaid, "21563", LBIS.L["Ring"], "BIS") --Don Rodrigo's Band
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "BIS") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "BIS") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "22339", LBIS.L["Ring"], "BIS") --Rune Band of Wizardry
    LBIS:AddItem(specPreRaid, "22433", LBIS.L["Ring"], "Alt") --Don Mauricio's Band of Domination
    LBIS:AddItem(specPreRaid, "11934", LBIS.L["Ring"], "Alt") --Emperor's Seal
    LBIS:AddItem(specPreRaid, "272406", LBIS.L["Ring"], "Alt") --Channeler's Ring
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "272438", LBIS.L["Trinket"], "BIS") --Weakness Analyzer
    LBIS:AddItem(specPreRaid, "13968", LBIS.L["Trinket"], "BIS") --Eye of the Beast
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specPreRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specPreRaid, "249469", LBIS.L["Trinket"], "Alt") --Frozen Heart of the Mountain
    LBIS:AddItem(specPreRaid, "19812", LBIS.L["Trinket"], "Alt") --Rune of the Dawn
    LBIS:AddItem(specPreRaid, "20070", LBIS.L["Main Hand"], "BIS") --Sageclaw
    LBIS:AddItem(specPreRaid, "20214", LBIS.L["Main Hand"], "BIS") --Mindfang
    LBIS:AddItem(specPreRaid, "18372", LBIS.L["Main Hand"], "Alt") --Blade of the New Moon
    LBIS:AddItem(specPreRaid, "13349", LBIS.L["Main Hand"], "Alt") --Scepter of the Unholy
    LBIS:AddItem(specPreRaid, "13964", LBIS.L["Main Hand"], "Alt") --Witchblade
    LBIS:AddItem(specPreRaid, "18048", LBIS.L["Main Hand"], "Alt") --Mastersmith's Hammer
    LBIS:AddItem(specPreRaid, "20069", LBIS.L["Two Hand"], "BIS") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "13937", LBIS.L["Two Hand"], "Alt") --Headmaster's Charge
    LBIS:AddItem(specPreRaid, "280023", LBIS.L["Two Hand"], "Alt") --Nanaya's Control Spire
    LBIS:AddItem(specPreRaid, "18534", LBIS.L["Two Hand"], "Alt") --Rod of the Ogre Magi
    LBIS:AddItem(specPreRaid, "22335", LBIS.L["Two Hand"], "Alt") --Lord Valthalak's Staff of Command
    LBIS:AddItem(specPreRaid, "18353", LBIS.L["Two Hand"], "Alt") --Stoneflower Staff
    LBIS:AddItem(specPreRaid, "19102", LBIS.L["Two Hand"], "Alt") --Crackling Staff
    LBIS:AddItem(specPreRaid, "13353", LBIS.L["Off Hand"], "BIS") --Book of the Dead
    LBIS:AddItem(specPreRaid, "19309", LBIS.L["Off Hand"], "Alt") --Tome of Shadow Force
    LBIS:AddItem(specPreRaid, "18316", LBIS.L["Off Hand"], "Alt") --Obsidian Bauble
    LBIS:AddItem(specPreRaid, "15942", LBIS.L["Off Hand"], "Alt") --Master's Rod
    LBIS:AddItem(specPreRaid, "22253", LBIS.L["Off Hand"], "Alt") --Tome of the Lost
    LBIS:AddItem(specPreRaid, "13396", LBIS.L["Ranged"], "BIS") --Skul's Ghastly Touch
    LBIS:AddItem(specPreRaid, "15283", LBIS.L["Ranged"], "Alt") --Lunar Wand
    LBIS:AddItem(specPreRaid, "13938", LBIS.L["Ranged"], "Alt") --Bonecreeper Stylus
    LBIS:AddItem(specPreRaid, "275837", LBIS.L["Ranged"], "Alt") --Felflick's Fire Flicker
    LBIS:AddItem(specPreRaid, "20082", LBIS.L["Ranged"], "Alt") --Woestave
    LBIS:AddItem(specPreRaid, "22408", LBIS.L["Ranged"], "Alt") --Ritssyn's Wand of Bad Mojo
end
