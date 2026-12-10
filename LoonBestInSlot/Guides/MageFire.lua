function LBIS:LoadMageFire()
    local spec0 = LBIS:RegisterSpec(LBIS.L["Mage"], LBIS.L["Fire"], "0", "https://www.wowhead.com/forever/guide/classes/mage/fire/bis-gear")

    LBIS:AddEnchant(spec0, "1219580", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Spellblasting
    LBIS:AddEnchant(spec0, "1248805", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Revelation
    LBIS:AddEnchant(spec0, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom
    LBIS:AddEnchant(spec0, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(spec0, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(spec0, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(spec0, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(spec0, "13948", LBIS.L["Hands"]) --Enchant Gloves - Minor Haste
    LBIS:AddEnchant(spec0, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed

    LBIS:AddItem(spec0, "226935", LBIS.L["Head"], "BIS") --Sorcerer's Crown
    LBIS:AddItem(spec0, "22267", LBIS.L["Head"], "BIS") --Spellweaver's Turban
    LBIS:AddItem(spec0, "3075", LBIS.L["Head"], "Alt") --Eye of Flame
    LBIS:AddItem(spec0, "18727", LBIS.L["Head"], "Alt") --Crimson Felt Hat
    LBIS:AddItem(spec0, "280072", LBIS.L["Head"], "Alt") --Cowl of Dark Ambition
    LBIS:AddItem(spec0, "16686", LBIS.L["Head"], "Alt") --Magister's Crown
    LBIS:AddItem(spec0, "10033", LBIS.L["Head"], "Alt") --Red Mageweave Headband
    LBIS:AddItem(spec0, "270099", LBIS.L["Head"], "Alt") --Magister Cowl
    LBIS:AddItem(spec0, "226936", LBIS.L["Shoulder"], "BIS") --Sorcerer's Mantle
    LBIS:AddItem(spec0, "19050", LBIS.L["Shoulder"], "BIS") --Mantle of the Timbermaw
    LBIS:AddItem(spec0, "18720", LBIS.L["Shoulder"], "Alt") --Shroud of the Nathrezim
    LBIS:AddItem(spec0, "19059", LBIS.L["Shoulder"], "Alt") --Argent Shoulders
    LBIS:AddItem(spec0, "18681", LBIS.L["Shoulder"], "Alt") --Burial Shawl
    LBIS:AddItem(spec0, "13374", LBIS.L["Shoulder"], "Alt") --Soulstealer Mantle
    LBIS:AddItem(spec0, "22412", LBIS.L["Shoulder"], "Alt") --Thuzadin Mantle
    LBIS:AddItem(spec0, "17732", LBIS.L["Shoulder"], "Alt") --Rotgrip Mantle
    LBIS:AddItem(spec0, "13185", LBIS.L["Shoulder"], "Alt") --Sunderseer Mantle
    LBIS:AddItem(spec0, "13867", LBIS.L["Shoulder"], "Alt") --Runecloth Shoulders
    LBIS:AddItem(spec0, "16689", LBIS.L["Shoulder"], "Alt") --Magister's Mantle
    LBIS:AddItem(spec0, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(spec0, "11623", LBIS.L["Back"], "Alt") --Spritecaster Cape
    LBIS:AddItem(spec0, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(spec0, "14152", LBIS.L["Chest"], "BIS") --Robe of the Archmage
    LBIS:AddItem(spec0, "280057", LBIS.L["Chest"], "Alt") --Robes of Dark Summons
    LBIS:AddItem(spec0, "13314", LBIS.L["Chest"], "Alt") --Alanna's Embrace
    LBIS:AddItem(spec0, "22069", LBIS.L["Chest"], "Alt") --Sorcerer's Robes
    LBIS:AddItem(spec0, "18385", LBIS.L["Chest"], "Alt") --Robe of Everlasting Night
    LBIS:AddItem(spec0, "16688", LBIS.L["Chest"], "Alt") --Magister's Robes
    LBIS:AddItem(spec0, "11924", LBIS.L["Chest"], "Alt") --Robes of the Royal Crown
    LBIS:AddItem(spec0, "226929", LBIS.L["Wrist"], "BIS") --Sorcerer's Bindings
    LBIS:AddItem(spec0, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(spec0, "10248", LBIS.L["Wrist"], "Alt") --Master's Bracers
    LBIS:AddItem(spec0, "18497", LBIS.L["Wrist"], "Alt") --Sublime Wristguards
    LBIS:AddItem(spec0, "254123", LBIS.L["Wrist"], "Alt") --Runecloth Cuffs
    LBIS:AddItem(spec0, "11962", LBIS.L["Wrist"], "Alt") --Manacle Cuffs
    LBIS:AddItem(spec0, "226930", LBIS.L["Hands"], "BIS") --Sorcerer's Gauntlets
    LBIS:AddItem(spec0, "14146", LBIS.L["Hands"], "Alt") --Gloves of Spell Mastery
    LBIS:AddItem(spec0, "18408", LBIS.L["Hands"], "Alt") --Inferno Gloves
    LBIS:AddItem(spec0, "13253", LBIS.L["Hands"], "Alt") --Hands of Power
    LBIS:AddItem(spec0, "287018", LBIS.L["Hands"], "Alt") --Compound Gloves
    LBIS:AddItem(spec0, "13863", LBIS.L["Hands"], "Alt") --Runecloth Gloves
    LBIS:AddItem(spec0, "16684", LBIS.L["Hands"], "Alt") --Magister's Gloves
    LBIS:AddItem(spec0, "11662", LBIS.L["Waist"], "BIS") --Ban'thok Sash
    LBIS:AddItem(spec0, "18405", LBIS.L["Waist"], "Alt") --Belt of the Archmage
    LBIS:AddItem(spec0, "272393", LBIS.L["Waist"], "Alt") --Magician's Cord
    LBIS:AddItem(spec0, "19094", LBIS.L["Waist"], "Alt") --Stormpike Cloth Girdle
    LBIS:AddItem(spec0, "226934", LBIS.L["Waist"], "Alt") --Sorcerer's Belt
    LBIS:AddItem(spec0, "16685", LBIS.L["Waist"], "Alt") --Magister's Belt
    LBIS:AddItem(spec0, "226933", LBIS.L["Legs"], "BIS") --Sorcerer's Leggings
    LBIS:AddItem(spec0, "22752", LBIS.L["Legs"], "Alt") --Sentinel's Silk Leggings
    LBIS:AddItem(spec0, "22747", LBIS.L["Legs"], "Alt") --Outrider's Silk Leggings
    LBIS:AddItem(spec0, "13170", LBIS.L["Legs"], "Alt") --Skyshroud Leggings
    LBIS:AddItem(spec0, "16687", LBIS.L["Legs"], "Alt") --Magister's Leggings
    LBIS:AddItem(spec0, "280025", LBIS.L["Legs"], "Alt") --Leggings of Curation
    LBIS:AddItem(spec0, "270127", LBIS.L["Legs"], "Alt") --Incanter's Pantaloons
    LBIS:AddItem(spec0, "10009", LBIS.L["Legs"], "Alt") --Red Mageweave Pants
    LBIS:AddItem(spec0, "13865", LBIS.L["Legs"], "Alt") --Runecloth Pants
    LBIS:AddItem(spec0, "226931", LBIS.L["Feet"], "BIS") --Sorcerer's Sandals
    LBIS:AddItem(spec0, "22231", LBIS.L["Feet"], "Alt") --Kayser's Boots of Precision
    LBIS:AddItem(spec0, "11822", LBIS.L["Feet"], "Alt") --Omnicast Boots
    LBIS:AddItem(spec0, "18102", LBIS.L["Feet"], "Alt") --Dragonrider Boots
    LBIS:AddItem(spec0, "22311", LBIS.L["Feet"], "Alt") --Ironweave Boots
    LBIS:AddItem(spec0, "254129", LBIS.L["Feet"], "Alt") --Ghostweave Boots
    LBIS:AddItem(spec0, "16682", LBIS.L["Feet"], "Alt") --Magister's Boots
    LBIS:AddItem(spec0, "22403", LBIS.L["Neck"], "BIS") --Nacreous Shell Necklace
    LBIS:AddItem(spec0, "12103", LBIS.L["Neck"], "Alt") --Star of Mystaria
    LBIS:AddItem(spec0, "279833", LBIS.L["Neck"], "Alt") --Courier's Clasp
    LBIS:AddItem(spec0, "12929", LBIS.L["Neck"], "Alt") --Emberfury Talisman
    LBIS:AddItem(spec0, "20037", LBIS.L["Neck"], "Alt") --Arcane Crystal Pendant
    LBIS:AddItem(spec0, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(spec0, "272406", LBIS.L["Ring"], "BIS") --Channeler's Ring
    LBIS:AddItem(spec0, "22339", LBIS.L["Ring"], "BIS") --Rune Band of Wizardry
    LBIS:AddItem(spec0, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(spec0, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(spec0, "22433", LBIS.L["Ring"], "Alt") --Don Mauricio's Band of Domination
    LBIS:AddItem(spec0, "12926", LBIS.L["Ring"], "Alt") --Flaming Band
    LBIS:AddItem(spec0, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(spec0, "275738", LBIS.L["Ring"], "Alt") --Jereman's Bauble
    LBIS:AddItem(spec0, "13345", LBIS.L["Ring"], "Alt") --Seal of Rivendare
    LBIS:AddItem(spec0, "13968", LBIS.L["Trinket"], "BIS") --Eye of the Beast
    LBIS:AddItem(spec0, "272438", LBIS.L["Trinket"], "BIS") --Weakness Analyzer
    LBIS:AddItem(spec0, "13213", LBIS.L["Trinket"], "Alt") --Smolderweb's Eye
    LBIS:AddItem(spec0, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(spec0, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(spec0, "22268", LBIS.L["Trinket"], "Alt") --Draconic Infused Emblem
    LBIS:AddItem(spec0, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(spec0, "20036", LBIS.L["Trinket"], "Alt") --Fire Ruby
    LBIS:AddItem(spec0, "260205", LBIS.L["Trinket"], "Alt") --Highborne Research Tablet
    LBIS:AddItem(spec0, "219345", LBIS.L["Trinket"], "Alt") --Infernal Lasso
    LBIS:AddItem(spec0, "274615", LBIS.L["Trinket"], "Alt") --Heart of the Primeval
    LBIS:AddItem(spec0, "19812", LBIS.L["Trinket"], "BIS") --Rune of the Dawn
    LBIS:AddItem(spec0, "269741", LBIS.L["Trinket"], "BIS") --Scented Runewood Brooch
    LBIS:AddItem(spec0, "944", LBIS.L["Two Hand"], "BIS") --Elemental Mage Staff
    LBIS:AddItem(spec0, "20220", LBIS.L["Two Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(spec0, "20069", LBIS.L["Two Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(spec0, "22383", LBIS.L["Main Hand"], "Alt") --Sageblade
    LBIS:AddItem(spec0, "20070", LBIS.L["Main Hand"], "Alt") --Sageclaw
    LBIS:AddItem(spec0, "20214", LBIS.L["Main Hand"], "Alt") --Mindfang
    LBIS:AddItem(spec0, "13937", LBIS.L["Two Hand"], "Alt") --Headmaster's Charge
    LBIS:AddItem(spec0, "22335", LBIS.L["Two Hand"], "Alt") --Lord Valthalak's Staff of Command
    LBIS:AddItem(spec0, "280082", LBIS.L["Two Hand"], "Alt") --Staff of Sorrow
    LBIS:AddItem(spec0, "280023", LBIS.L["Two Hand"], "Alt") --Nanaya's Control Spire
    LBIS:AddItem(spec0, "18534", LBIS.L["Two Hand"], "Alt") --Rod of the Ogre Magi
    LBIS:AddItem(spec0, "18353", LBIS.L["Two Hand"], "Alt") --Stoneflower Staff
    LBIS:AddItem(spec0, "276632", LBIS.L["Main Hand"], "Alt") --Wit's Edge
    LBIS:AddItem(spec0, "13964", LBIS.L["Main Hand"], "Alt") --Witchblade
    LBIS:AddItem(spec0, "19101", LBIS.L["Two Hand"], "Alt") --Whiteout Staff
    LBIS:AddItem(spec0, "19102", LBIS.L["Two Hand"], "Alt") --Crackling Staff
    LBIS:AddItem(spec0, "287034", LBIS.L["Main Hand"], "Alt") --Grove Subjugator's Blade
    LBIS:AddItem(spec0, "271928", LBIS.L["Main Hand"], "Alt") --Clever Expeditionary's Spellblade
    LBIS:AddItem(spec0, "272083", LBIS.L["Main Hand"], "Alt") --Darkspear Insurgent's Spellblade
    LBIS:AddItem(spec0, "19311", LBIS.L["Off Hand"], "BIS") --Tome of Fiery Arcana
    LBIS:AddItem(spec0, "18316", LBIS.L["Off Hand"], "Alt") --Obsidian Bauble
    LBIS:AddItem(spec0, "11904", LBIS.L["Off Hand"], "Alt") --Spirit of Aquementas
    LBIS:AddItem(spec0, "22329", LBIS.L["Off Hand"], "Alt") --Scepter of Interminable Focus
    LBIS:AddItem(spec0, "22253", LBIS.L["Off Hand"], "Alt") --Tome of the Lost
    LBIS:AddItem(spec0, "221344", LBIS.L["Off Hand"], "Alt") --Personal Spellbook
    LBIS:AddItem(spec0, "13938", LBIS.L["Ranged"], "BIS") --Bonecreeper Stylus
    LBIS:AddItem(spec0, "18761", LBIS.L["Ranged"], "Alt") --Oblivion's Touch
    LBIS:AddItem(spec0, "22408", LBIS.L["Ranged"], "Alt") --Ritssyn's Wand of Bad Mojo
    LBIS:AddItem(spec0, "275837", LBIS.L["Ranged"], "Alt") --Felflick's Fire Flicker
    LBIS:AddItem(spec0, "11748", LBIS.L["Ranged"], "Alt") --Pyric Caduceus
    LBIS:AddItem(spec0, "249385", LBIS.L["Ranged"], "Alt") --Brilliant Wand
    LBIS:AddItem(spec0, "287036", LBIS.L["Ranged"], "Alt") --Satyr's Touch
end
