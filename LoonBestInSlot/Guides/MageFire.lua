function LBIS:LoadMageFire()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Mage"], LBIS.L["Fire"], "PreRaid", "https://www.wowhead.com/forever/guide/classes/mage/fire/bis-gear")

    LBIS:AddEnchant(specPreRaid, "1219580", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Spellblasting
    LBIS:AddEnchant(specPreRaid, "1248805", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Revelation
    LBIS:AddEnchant(specPreRaid, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom
    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specPreRaid, "13948", LBIS.L["Hands"]) --Enchant Gloves - Minor Haste
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed

    LBIS:AddItem(specPreRaid, "226935", LBIS.L["Head"], "BIS") --Sorcerer's Crown
    LBIS:AddItem(specPreRaid, "22267", LBIS.L["Head"], "BIS") --Spellweaver's Turban
    LBIS:AddItem(specPreRaid, "3075", LBIS.L["Head"], "Alt") --Eye of Flame
    LBIS:AddItem(specPreRaid, "18727", LBIS.L["Head"], "Alt") --Crimson Felt Hat
    LBIS:AddItem(specPreRaid, "280072", LBIS.L["Head"], "Alt") --Cowl of Dark Ambition
    LBIS:AddItem(specPreRaid, "16686", LBIS.L["Head"], "Alt") --Magister's Crown
    LBIS:AddItem(specPreRaid, "10033", LBIS.L["Head"], "Alt") --Red Mageweave Headband
    LBIS:AddItem(specPreRaid, "270099", LBIS.L["Head"], "Alt") --Magister Cowl
    LBIS:AddItem(specPreRaid, "226936", LBIS.L["Shoulder"], "BIS") --Sorcerer's Mantle
    LBIS:AddItem(specPreRaid, "19050", LBIS.L["Shoulder"], "BIS") --Mantle of the Timbermaw
    LBIS:AddItem(specPreRaid, "18720", LBIS.L["Shoulder"], "Alt") --Shroud of the Nathrezim
    LBIS:AddItem(specPreRaid, "19059", LBIS.L["Shoulder"], "Alt") --Argent Shoulders
    LBIS:AddItem(specPreRaid, "18681", LBIS.L["Shoulder"], "Alt") --Burial Shawl
    LBIS:AddItem(specPreRaid, "13374", LBIS.L["Shoulder"], "Alt") --Soulstealer Mantle
    LBIS:AddItem(specPreRaid, "22412", LBIS.L["Shoulder"], "Alt") --Thuzadin Mantle
    LBIS:AddItem(specPreRaid, "17732", LBIS.L["Shoulder"], "Alt") --Rotgrip Mantle
    LBIS:AddItem(specPreRaid, "13185", LBIS.L["Shoulder"], "Alt") --Sunderseer Mantle
    LBIS:AddItem(specPreRaid, "13867", LBIS.L["Shoulder"], "Alt") --Runecloth Shoulders
    LBIS:AddItem(specPreRaid, "16689", LBIS.L["Shoulder"], "Alt") --Magister's Mantle
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "11623", LBIS.L["Back"], "Alt") --Spritecaster Cape
    LBIS:AddItem(specPreRaid, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(specPreRaid, "14152", LBIS.L["Chest"], "BIS") --Robe of the Archmage
    LBIS:AddItem(specPreRaid, "280057", LBIS.L["Chest"], "Alt") --Robes of Dark Summons
    LBIS:AddItem(specPreRaid, "13314", LBIS.L["Chest"], "Alt") --Alanna's Embrace
    LBIS:AddItem(specPreRaid, "22069", LBIS.L["Chest"], "Alt") --Sorcerer's Robes
    LBIS:AddItem(specPreRaid, "18385", LBIS.L["Chest"], "Alt") --Robe of Everlasting Night
    LBIS:AddItem(specPreRaid, "16688", LBIS.L["Chest"], "Alt") --Magister's Robes
    LBIS:AddItem(specPreRaid, "11924", LBIS.L["Chest"], "Alt") --Robes of the Royal Crown
    LBIS:AddItem(specPreRaid, "226929", LBIS.L["Wrist"], "BIS") --Sorcerer's Bindings
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "10248", LBIS.L["Wrist"], "Alt") --Master's Bracers
    LBIS:AddItem(specPreRaid, "18497", LBIS.L["Wrist"], "Alt") --Sublime Wristguards
    LBIS:AddItem(specPreRaid, "254123", LBIS.L["Wrist"], "Alt") --Runecloth Cuffs
    LBIS:AddItem(specPreRaid, "11962", LBIS.L["Wrist"], "Alt") --Manacle Cuffs
    LBIS:AddItem(specPreRaid, "226930", LBIS.L["Hands"], "BIS") --Sorcerer's Gauntlets
    LBIS:AddItem(specPreRaid, "14146", LBIS.L["Hands"], "Alt") --Gloves of Spell Mastery
    LBIS:AddItem(specPreRaid, "18408", LBIS.L["Hands"], "Alt") --Inferno Gloves
    LBIS:AddItem(specPreRaid, "13253", LBIS.L["Hands"], "Alt") --Hands of Power
    LBIS:AddItem(specPreRaid, "287018", LBIS.L["Hands"], "Alt") --Compound Gloves
    LBIS:AddItem(specPreRaid, "13863", LBIS.L["Hands"], "Alt") --Runecloth Gloves
    LBIS:AddItem(specPreRaid, "16684", LBIS.L["Hands"], "Alt") --Magister's Gloves
    LBIS:AddItem(specPreRaid, "11662", LBIS.L["Waist"], "BIS") --Ban'thok Sash
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "Alt") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "272393", LBIS.L["Waist"], "Alt") --Magician's Cord
    LBIS:AddItem(specPreRaid, "19094", LBIS.L["Waist"], "Alt") --Stormpike Cloth Girdle
    LBIS:AddItem(specPreRaid, "226934", LBIS.L["Waist"], "Alt") --Sorcerer's Belt
    LBIS:AddItem(specPreRaid, "16685", LBIS.L["Waist"], "Alt") --Magister's Belt
    LBIS:AddItem(specPreRaid, "226933", LBIS.L["Legs"], "BIS") --Sorcerer's Leggings
    LBIS:AddItem(specPreRaid, "22752", LBIS.L["Legs"], "Alt") --Sentinel's Silk Leggings
    LBIS:AddItem(specPreRaid, "22747", LBIS.L["Legs"], "Alt") --Outrider's Silk Leggings
    LBIS:AddItem(specPreRaid, "13170", LBIS.L["Legs"], "Alt") --Skyshroud Leggings
    LBIS:AddItem(specPreRaid, "16687", LBIS.L["Legs"], "Alt") --Magister's Leggings
    LBIS:AddItem(specPreRaid, "280025", LBIS.L["Legs"], "Alt") --Leggings of Curation
    LBIS:AddItem(specPreRaid, "270127", LBIS.L["Legs"], "Alt") --Incanter's Pantaloons
    LBIS:AddItem(specPreRaid, "10009", LBIS.L["Legs"], "Alt") --Red Mageweave Pants
    LBIS:AddItem(specPreRaid, "13865", LBIS.L["Legs"], "Alt") --Runecloth Pants
    LBIS:AddItem(specPreRaid, "226931", LBIS.L["Feet"], "BIS") --Sorcerer's Sandals
    LBIS:AddItem(specPreRaid, "22231", LBIS.L["Feet"], "Alt") --Kayser's Boots of Precision
    LBIS:AddItem(specPreRaid, "11822", LBIS.L["Feet"], "Alt") --Omnicast Boots
    LBIS:AddItem(specPreRaid, "18102", LBIS.L["Feet"], "Alt") --Dragonrider Boots
    LBIS:AddItem(specPreRaid, "22311", LBIS.L["Feet"], "Alt") --Ironweave Boots
    LBIS:AddItem(specPreRaid, "254129", LBIS.L["Feet"], "Alt") --Ghostweave Boots
    LBIS:AddItem(specPreRaid, "16682", LBIS.L["Feet"], "Alt") --Magister's Boots
    LBIS:AddItem(specPreRaid, "22403", LBIS.L["Neck"], "BIS") --Nacreous Shell Necklace
    LBIS:AddItem(specPreRaid, "12103", LBIS.L["Neck"], "Alt") --Star of Mystaria
    LBIS:AddItem(specPreRaid, "279833", LBIS.L["Neck"], "Alt") --Courier's Clasp
    LBIS:AddItem(specPreRaid, "12929", LBIS.L["Neck"], "Alt") --Emberfury Talisman
    LBIS:AddItem(specPreRaid, "20037", LBIS.L["Neck"], "Alt") --Arcane Crystal Pendant
    LBIS:AddItem(specPreRaid, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(specPreRaid, "272406", LBIS.L["Ring"], "BIS") --Channeler's Ring
    LBIS:AddItem(specPreRaid, "22339", LBIS.L["Ring"], "BIS") --Rune Band of Wizardry
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "22433", LBIS.L["Ring"], "Alt") --Don Mauricio's Band of Domination
    LBIS:AddItem(specPreRaid, "12926", LBIS.L["Ring"], "Alt") --Flaming Band
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "275738", LBIS.L["Ring"], "Alt") --Jereman's Bauble
    LBIS:AddItem(specPreRaid, "13345", LBIS.L["Ring"], "Alt") --Seal of Rivendare
    LBIS:AddItem(specPreRaid, "13968", LBIS.L["Trinket"], "BIS") --Eye of the Beast
    LBIS:AddItem(specPreRaid, "272438", LBIS.L["Trinket"], "BIS") --Weakness Analyzer
    LBIS:AddItem(specPreRaid, "13213", LBIS.L["Trinket"], "Alt") --Smolderweb's Eye
    LBIS:AddItem(specPreRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specPreRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specPreRaid, "22268", LBIS.L["Trinket"], "Alt") --Draconic Infused Emblem
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "20036", LBIS.L["Trinket"], "Alt") --Fire Ruby
    LBIS:AddItem(specPreRaid, "260205", LBIS.L["Trinket"], "Alt") --Highborne Research Tablet
    LBIS:AddItem(specPreRaid, "219345", LBIS.L["Trinket"], "Alt") --Infernal Lasso
    LBIS:AddItem(specPreRaid, "274615", LBIS.L["Trinket"], "Alt") --Heart of the Primeval
    LBIS:AddItem(specPreRaid, "19812", LBIS.L["Trinket"], "BIS") --Rune of the Dawn
    LBIS:AddItem(specPreRaid, "269741", LBIS.L["Trinket"], "BIS") --Scented Runewood Brooch
    LBIS:AddItem(specPreRaid, "944", LBIS.L["Two Hand"], "BIS") --Elemental Mage Staff
    LBIS:AddItem(specPreRaid, "20220", LBIS.L["Two Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "20069", LBIS.L["Two Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "22383", LBIS.L["Main Hand"], "Alt") --Sageblade
    LBIS:AddItem(specPreRaid, "20070", LBIS.L["Main Hand"], "Alt") --Sageclaw
    LBIS:AddItem(specPreRaid, "20214", LBIS.L["Main Hand"], "Alt") --Mindfang
    LBIS:AddItem(specPreRaid, "13937", LBIS.L["Two Hand"], "Alt") --Headmaster's Charge
    LBIS:AddItem(specPreRaid, "22335", LBIS.L["Two Hand"], "Alt") --Lord Valthalak's Staff of Command
    LBIS:AddItem(specPreRaid, "280082", LBIS.L["Two Hand"], "Alt") --Staff of Sorrow
    LBIS:AddItem(specPreRaid, "280023", LBIS.L["Two Hand"], "Alt") --Nanaya's Control Spire
    LBIS:AddItem(specPreRaid, "18534", LBIS.L["Two Hand"], "Alt") --Rod of the Ogre Magi
    LBIS:AddItem(specPreRaid, "18353", LBIS.L["Two Hand"], "Alt") --Stoneflower Staff
    LBIS:AddItem(specPreRaid, "276632", LBIS.L["Main Hand"], "Alt") --Wit's Edge
    LBIS:AddItem(specPreRaid, "13964", LBIS.L["Main Hand"], "Alt") --Witchblade
    LBIS:AddItem(specPreRaid, "19101", LBIS.L["Two Hand"], "Alt") --Whiteout Staff
    LBIS:AddItem(specPreRaid, "19102", LBIS.L["Two Hand"], "Alt") --Crackling Staff
    LBIS:AddItem(specPreRaid, "287034", LBIS.L["Main Hand"], "Alt") --Grove Subjugator's Blade
    LBIS:AddItem(specPreRaid, "271928", LBIS.L["Main Hand"], "Alt") --Clever Expeditionary's Spellblade
    LBIS:AddItem(specPreRaid, "272083", LBIS.L["Main Hand"], "Alt") --Darkspear Insurgent's Spellblade
    LBIS:AddItem(specPreRaid, "19311", LBIS.L["Off Hand"], "BIS") --Tome of Fiery Arcana
    LBIS:AddItem(specPreRaid, "18316", LBIS.L["Off Hand"], "Alt") --Obsidian Bauble
    LBIS:AddItem(specPreRaid, "11904", LBIS.L["Off Hand"], "Alt") --Spirit of Aquementas
    LBIS:AddItem(specPreRaid, "22329", LBIS.L["Off Hand"], "Alt") --Scepter of Interminable Focus
    LBIS:AddItem(specPreRaid, "22253", LBIS.L["Off Hand"], "Alt") --Tome of the Lost
    LBIS:AddItem(specPreRaid, "221344", LBIS.L["Off Hand"], "Alt") --Personal Spellbook
    LBIS:AddItem(specPreRaid, "13938", LBIS.L["Ranged"], "BIS") --Bonecreeper Stylus
    LBIS:AddItem(specPreRaid, "18761", LBIS.L["Ranged"], "Alt") --Oblivion's Touch
    LBIS:AddItem(specPreRaid, "22408", LBIS.L["Ranged"], "Alt") --Ritssyn's Wand of Bad Mojo
    LBIS:AddItem(specPreRaid, "275837", LBIS.L["Ranged"], "Alt") --Felflick's Fire Flicker
    LBIS:AddItem(specPreRaid, "11748", LBIS.L["Ranged"], "Alt") --Pyric Caduceus
    LBIS:AddItem(specPreRaid, "249385", LBIS.L["Ranged"], "Alt") --Brilliant Wand
    LBIS:AddItem(specPreRaid, "287036", LBIS.L["Ranged"], "Alt") --Satyr's Touch
end
