function LBIS:LoadDruidBalance()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Druid"], LBIS.L["Balance"], LBIS.L["PreRaid"])
    local specRaid = LBIS:RegisterSpec(LBIS.L["Druid"], LBIS.L["Balance"], LBIS.L["Raid"])

    LBIS:AddEnchant(specPreRaid, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specPreRaid, "1213626", LBIS.L["Hands"]) --Enchant Gloves - Arcane Power
    LBIS:AddEnchant(specPreRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specPreRaid, "1219580", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Spellblasting
    LBIS:AddEnchant(specRaid, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specRaid, "1213626", LBIS.L["Hands"]) --Enchant Gloves - Arcane Power
    LBIS:AddEnchant(specRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specRaid, "1219580", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Spellblasting

    LBIS:AddItem(specPreRaid, "22267", LBIS.L["Head"], "BIS") --Spellweaver's Turban
    LBIS:AddItem(specPreRaid, "226773", LBIS.L["Head"], "Alt") --Feralheart Cowl
    LBIS:AddItem(specPreRaid, "18727", LBIS.L["Head"], "Alt") --Crimson Felt Hat
    LBIS:AddItem(specPreRaid, "252561", LBIS.L["Head"], "Alt") --Living Crown
    LBIS:AddItem(specPreRaid, "17740", LBIS.L["Head"], "Alt") --Soothsayer's Headdress
    LBIS:AddItem(specPreRaid, "22407", LBIS.L["Head"], "Alt") --Helm of the New Moon
    LBIS:AddItem(specPreRaid, "19050", LBIS.L["Shoulder"], "BIS") --Mantle of the Timbermaw
    LBIS:AddItem(specPreRaid, "18681", LBIS.L["Shoulder"], "Alt") --Burial Shawl
    LBIS:AddItem(specPreRaid, "15067", LBIS.L["Shoulder"], "Alt") --Ironfeather Shoulders
    LBIS:AddItem(specPreRaid, "13961", LBIS.L["Shoulder"], "Alt") --Halycon's Muzzle
    LBIS:AddItem(specPreRaid, "22412", LBIS.L["Shoulder"], "Alt") --Thuzadin Mantle
    LBIS:AddItem(specPreRaid, "271953", LBIS.L["Shoulder"], "Alt") --Theramore Shoulderpads
    LBIS:AddItem(specPreRaid, "272103", LBIS.L["Shoulder"], "Alt") --Darkspear Shoulderpads
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "11623", LBIS.L["Back"], "Alt") --Spritecaster Cape
    LBIS:AddItem(specPreRaid, "18350", LBIS.L["Back"], "Alt") --Amplifying Cloak
    LBIS:AddItem(specPreRaid, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(specPreRaid, "19121", LBIS.L["Back"], "Alt") --Deep Woodlands Cloak
    LBIS:AddItem(specPreRaid, "13314", LBIS.L["Chest"], "BIS") --Alanna's Embrace
    LBIS:AddItem(specPreRaid, "18385", LBIS.L["Chest"], "Alt") --Robe of Everlasting Night
    LBIS:AddItem(specPreRaid, "18373", LBIS.L["Chest"], "Alt") --Chestplate of Tranquility
    LBIS:AddItem(specPreRaid, "15786", LBIS.L["Chest"], "Alt") --Fernpulse Jerkin
    LBIS:AddItem(specPreRaid, "15066", LBIS.L["Chest"], "Alt") --Ironfeather Breastplate
    LBIS:AddItem(specPreRaid, "1716", LBIS.L["Chest"], "Alt") --Robe of the Magi
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "BIS") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "18497", LBIS.L["Wrist"], "Alt") --Sublime Wristguards
    LBIS:AddItem(specPreRaid, "254123", LBIS.L["Wrist"], "Alt") --Runecloth Cuffs
    LBIS:AddItem(specPreRaid, "15092", LBIS.L["Wrist"], "Alt") --Runic Leather Bracers
    LBIS:AddItem(specPreRaid, "252542", LBIS.L["Wrist"], "Alt") --Skycaller's Leather Bracers
    LBIS:AddItem(specPreRaid, "226775", LBIS.L["Wrist"], "Alt") --Feralheart Wraps
    LBIS:AddItem(specPreRaid, "13253", LBIS.L["Hands"], "BIS") --Hands of Power
    LBIS:AddItem(specPreRaid, "226777", LBIS.L["Hands"], "Alt") --Feralheart Hands
    LBIS:AddItem(specPreRaid, "21318", LBIS.L["Hands"], "Alt") --Earth Warder's Gloves
    LBIS:AddItem(specPreRaid, "22256", LBIS.L["Hands"], "Alt") --Mana Shaping Handwraps
    LBIS:AddItem(specPreRaid, "10019", LBIS.L["Hands"], "Alt") --Dreamweave Gloves
    LBIS:AddItem(specPreRaid, "280064", LBIS.L["Hands"], "Alt") --Withering Grips
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "BIS") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "20047", LBIS.L["Waist"], "Alt") --Highlander's Cloth Girdle
    LBIS:AddItem(specPreRaid, "272401", LBIS.L["Waist"], "Alt") --Elunite Cord
    LBIS:AddItem(specPreRaid, "19094", LBIS.L["Waist"], "Alt") --Stormpike Cloth Girdle
    LBIS:AddItem(specPreRaid, "14553", LBIS.L["Waist"], "Alt") --Sash of Mercy
    LBIS:AddItem(specPreRaid, "252476", LBIS.L["Waist"], "Alt") --Skycaller's Leather Waistguard
    LBIS:AddItem(specPreRaid, "20163", LBIS.L["Waist"], "Alt") --Defiler's Cloth Girdle
    LBIS:AddItem(specPreRaid, "19090", LBIS.L["Waist"], "Alt") --Frostwolf Cloth Belt
    LBIS:AddItem(specPreRaid, "252486", LBIS.L["Legs"], "BIS") --Ironfeather Leggings
    LBIS:AddItem(specPreRaid, "22752", LBIS.L["Legs"], "Alt") --Sentinel's Silk Leggings
    LBIS:AddItem(specPreRaid, "12756", LBIS.L["Legs"], "Alt") --Leggings of Arcana
    LBIS:AddItem(specPreRaid, "13170", LBIS.L["Legs"], "Alt") --Skyshroud Leggings
    LBIS:AddItem(specPreRaid, "226779", LBIS.L["Legs"], "Alt") --Feralheart Kilt
    LBIS:AddItem(specPreRaid, "11823", LBIS.L["Legs"], "Alt") --Luminary Kilt
    LBIS:AddItem(specPreRaid, "22747", LBIS.L["Legs"], "Alt") --Outrider's Silk Leggings
    LBIS:AddItem(specPreRaid, "18322", LBIS.L["Feet"], "BIS") --Waterspout Boots
    LBIS:AddItem(specPreRaid, "11822", LBIS.L["Feet"], "Alt") --Omnicast Boots
    LBIS:AddItem(specPreRaid, "275606", LBIS.L["Feet"], "Alt") --Venomspew Footpads
    LBIS:AddItem(specPreRaid, "275612", LBIS.L["Feet"], "Alt") --Bileblister Boots
    LBIS:AddItem(specPreRaid, "18102", LBIS.L["Feet"], "Alt") --Dragonrider Boots
    LBIS:AddItem(specPreRaid, "252471", LBIS.L["Feet"], "Alt") --Skycaller's Leather Boots
    LBIS:AddItem(specPreRaid, "22403", LBIS.L["Neck"], "BIS") --Nacreous Shell Necklace
    LBIS:AddItem(specPreRaid, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(specPreRaid, "20037", LBIS.L["Neck"], "Alt") --Arcane Crystal Pendant
    LBIS:AddItem(specPreRaid, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(specPreRaid, "14558", LBIS.L["Neck"], "Alt") --Lady Maye's Pendant
    LBIS:AddItem(specPreRaid, "274384", LBIS.L["Neck"], "Alt") --Illegible Dogtags
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "BIS") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "22339", LBIS.L["Ring"], "BIS") --Rune Band of Wizardry
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "272406", LBIS.L["Ring"], "Alt") --Channeler's Ring
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "13392", LBIS.L["Ring"], "Alt") --The Postmaster's Seal
    LBIS:AddItem(specPreRaid, "17045", LBIS.L["Ring"], "Alt") --Blood of the Martyr
    LBIS:AddItem(specPreRaid, "19522", LBIS.L["Ring"], "Alt") --Lorekeeper's Ring
    LBIS:AddItem(specPreRaid, "19518", LBIS.L["Ring"], "Alt") --Advisor's Ring
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "BIS") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "22268", LBIS.L["Trinket"], "BIS") --Draconic Infused Emblem
    LBIS:AddItem(specPreRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specPreRaid, "13213", LBIS.L["Trinket"], "Alt") --Smolderweb's Eye
    LBIS:AddItem(specPreRaid, "219345", LBIS.L["Trinket"], "Alt") --Infernal Lasso
    LBIS:AddItem(specPreRaid, "276744", LBIS.L["Trinket"], "Alt") --Zarla's Snack Pouch
    LBIS:AddItem(specPreRaid, "249469", LBIS.L["Trinket"], "Alt") --Frozen Heart of the Mountain
    LBIS:AddItem(specPreRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specPreRaid, "13382", LBIS.L["Trinket"], "Alt") --Cannonball Runner
    LBIS:AddItem(specPreRaid, "20069", LBIS.L["Main Hand"], "BIS") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "20220", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "13937", LBIS.L["Main Hand"], "Alt") --Headmaster's Charge
    LBIS:AddItem(specPreRaid, "280023", LBIS.L["Main Hand"], "Alt") --Nanaya's Control Spire
    LBIS:AddItem(specPreRaid, "22335", LBIS.L["Main Hand"], "Alt") --Lord Valthalak's Staff of Command
    LBIS:AddItem(specPreRaid, "18534", LBIS.L["Main Hand"], "Alt") --Rod of the Ogre Magi
    LBIS:AddItem(specPreRaid, "280082", LBIS.L["Main Hand"], "Alt") --Staff of Sorrow
    LBIS:AddItem(specPreRaid, "272430", LBIS.L["Ranged"], "BIS") --Swarming Idol
    LBIS:AddItem(specPreRaid, "249396", LBIS.L["Ranged"], "Alt") --Mystic Mushroom
    LBIS:AddItem(specPreRaid, "22397", LBIS.L["Ranged"], "Alt") --Idol of Ferocity
    LBIS:AddItem(specPreRaid, "22398", LBIS.L["Ranged"], "Alt") --Idol of Rejuvenation
    LBIS:AddItem(specPreRaid, "23198", LBIS.L["Ranged"], "Alt") --Idol of Brutality
    LBIS:AddItem(specPreRaid, "220606", LBIS.L["Ranged"], "Alt") --Idol of the Dream

    LBIS:AddItem(specRaid, "278457", LBIS.L["Head"], "BIS") --Starsong Circlet
    LBIS:AddItem(specRaid, "278615", LBIS.L["Head"], "Alt") --Crown of the Hollow Queen
    LBIS:AddItem(specRaid, "22267", LBIS.L["Head"], "Alt") --Spellweaver's Turban
    LBIS:AddItem(specRaid, "278280", LBIS.L["Head"], "Alt") --Tempestwing Circlet
    LBIS:AddItem(specRaid, "226773", LBIS.L["Head"], "Alt") --Feralheart Cowl
    LBIS:AddItem(specRaid, "278247", LBIS.L["Head"], "Alt") --Hood of Twisted Renewal
    LBIS:AddItem(specRaid, "278946", LBIS.L["Shoulder"], "BIS") --Deepburn Mantle
    LBIS:AddItem(specRaid, "278607", LBIS.L["Shoulder"], "Alt") --Auroral Epaulets
    LBIS:AddItem(specRaid, "278441", LBIS.L["Shoulder"], "Alt") --Dreamless Sky Epaulets
    LBIS:AddItem(specRaid, "279482", LBIS.L["Shoulder"], "Alt") --Mantle of Malignant Ascension
    LBIS:AddItem(specRaid, "19050", LBIS.L["Shoulder"], "Alt") --Mantle of the Timbermaw
    LBIS:AddItem(specRaid, "280999", LBIS.L["Shoulder"], "Alt") --Grovekeeper Shoulderpads
    LBIS:AddItem(specRaid, "278270", LBIS.L["Back"], "BIS") --Decayer's Drape
    LBIS:AddItem(specRaid, "278539", LBIS.L["Back"], "Alt") --Astral Veil
    LBIS:AddItem(specRaid, "272411", LBIS.L["Back"], "Alt") --Arcanoweave Cloak
    LBIS:AddItem(specRaid, "17078", LBIS.L["Back"], "Alt") --Sapphiron Drape
    LBIS:AddItem(specRaid, "278917", LBIS.L["Back"], "Alt") --Drape of the Black March
    LBIS:AddItem(specRaid, "280205", LBIS.L["Back"], "Alt") --Cloak of Wild Majesty
    LBIS:AddItem(specRaid, "278307", LBIS.L["Chest"], "BIS") --Starshaper Vestments
    LBIS:AddItem(specRaid, "278236", LBIS.L["Chest"], "Alt") --Robe of Withered Boughs
    LBIS:AddItem(specRaid, "278541", LBIS.L["Chest"], "Alt") --Vest of Unshackled Beasts
    LBIS:AddItem(specRaid, "278964", LBIS.L["Chest"], "Alt") --Darlissa's Embrace
    LBIS:AddItem(specRaid, "281000", LBIS.L["Chest"], "Alt") --Grovekeeper Vest
    LBIS:AddItem(specRaid, "13314", LBIS.L["Chest"], "Alt") --Alanna's Embrace
    LBIS:AddItem(specRaid, "280208", LBIS.L["Wrist"], "BIS") --Bracers of the Unmade King
    LBIS:AddItem(specRaid, "278210", LBIS.L["Wrist"], "Alt") --Moonwake Bands
    LBIS:AddItem(specRaid, "278542", LBIS.L["Wrist"], "Alt") --Dreamsap Wristguards
    LBIS:AddItem(specRaid, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(specRaid, "278948", LBIS.L["Wrist"], "Alt") --Destructive Bindings
    LBIS:AddItem(specRaid, "18497", LBIS.L["Wrist"], "Alt") --Sublime Wristguards
    LBIS:AddItem(specRaid, "278941", LBIS.L["Hands"], "BIS") --Songwood Grasps
    LBIS:AddItem(specRaid, "278971", LBIS.L["Hands"], "Alt") --Gloves of Distant Self
    LBIS:AddItem(specRaid, "278552", LBIS.L["Hands"], "Alt") --Grips of Influence
    LBIS:AddItem(specRaid, "279485", LBIS.L["Hands"], "Alt") --Gloves of Unbound Thought
    LBIS:AddItem(specRaid, "278923", LBIS.L["Hands"], "Alt") --Grips of Tortured Worlds
    LBIS:AddItem(specRaid, "281003", LBIS.L["Hands"], "Alt") --Grovekeeper Grips
    LBIS:AddItem(specRaid, "18405", LBIS.L["Waist"], "BIS") --Belt of the Archmage
    LBIS:AddItem(specRaid, "278204", LBIS.L["Waist"], "Alt") --Wildkeeper's Cord
    LBIS:AddItem(specRaid, "278428", LBIS.L["Waist"], "Alt") --Cincture of Possession
    LBIS:AddItem(specRaid, "278659", LBIS.L["Waist"], "Alt") --Webwoven Sash
    LBIS:AddItem(specRaid, "278986", LBIS.L["Waist"], "Alt") --Defiance Waistcord
    LBIS:AddItem(specRaid, "278272", LBIS.L["Waist"], "Alt") --Belt of Restorative Gales
    LBIS:AddItem(specRaid, "278414", LBIS.L["Legs"], "BIS") --Miststalker Leggings
    LBIS:AddItem(specRaid, "252486", LBIS.L["Legs"], "Alt") --Ironfeather Leggings
    LBIS:AddItem(specRaid, "278934", LBIS.L["Legs"], "Alt") --Dreadspun Legwraps
    LBIS:AddItem(specRaid, "278389", LBIS.L["Legs"], "Alt") --Wildweave Pants
    LBIS:AddItem(specRaid, "278520", LBIS.L["Legs"], "Alt") --Moonscribe Trousers
    LBIS:AddItem(specRaid, "278970", LBIS.L["Legs"], "Alt") --Legwraps of Gathering Flame
    LBIS:AddItem(specRaid, "278274", LBIS.L["Feet"], "BIS") --Summitrider Footpads
    LBIS:AddItem(specRaid, "278966", LBIS.L["Feet"], "Alt") --Footpads of Secret Trysts
    LBIS:AddItem(specRaid, "281002", LBIS.L["Feet"], "Alt") --Grovekeeper Stompers
    LBIS:AddItem(specRaid, "278976", LBIS.L["Feet"], "Alt") --Footpads of Final Judgment
    LBIS:AddItem(specRaid, "278455", LBIS.L["Feet"], "Alt") --Footwraps of Serenity
    LBIS:AddItem(specRaid, "18322", LBIS.L["Feet"], "Alt") --Waterspout Boots
    LBIS:AddItem(specRaid, "278495", LBIS.L["Neck"], "BIS") --King's Covenant
    LBIS:AddItem(specRaid, "278546", LBIS.L["Neck"], "Alt") --Shockseed Amulet
    LBIS:AddItem(specRaid, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(specRaid, "22403", LBIS.L["Neck"], "Alt") --Nacreous Shell Necklace
    LBIS:AddItem(specRaid, "18404", LBIS.L["Neck"], "Alt") --Onyxia Tooth Pendant
    LBIS:AddItem(specRaid, "20037", LBIS.L["Neck"], "Alt") --Arcane Crystal Pendant
    LBIS:AddItem(specRaid, "278395", LBIS.L["Ring"], "BIS") --Band of the Bound Wyrm
    LBIS:AddItem(specRaid, "278981", LBIS.L["Ring"], "BIS") --Signet of Darkhallow
    LBIS:AddItem(specRaid, "272406", LBIS.L["Ring"], "Alt") --Channeler's Ring
    LBIS:AddItem(specRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specRaid, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(specRaid, "279499", LBIS.L["Ring"], "Alt") --Paradox Band
    LBIS:AddItem(specRaid, "278921", LBIS.L["Ring"], "Alt") --Ring of Violet Diamonds
    LBIS:AddItem(specRaid, "22339", LBIS.L["Ring"], "Alt") --Rune Band of Wizardry
    LBIS:AddItem(specRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specRaid, "12930", LBIS.L["Trinket"], "BIS") --Briarwood Reed
    LBIS:AddItem(specRaid, "278304", LBIS.L["Trinket"], "BIS") --Prism of Duality
    LBIS:AddItem(specRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specRaid, "22268", LBIS.L["Trinket"], "Alt") --Draconic Infused Emblem
    LBIS:AddItem(specRaid, "276744", LBIS.L["Trinket"], "Alt") --Zarla's Snack Pouch
    LBIS:AddItem(specRaid, "219345", LBIS.L["Trinket"], "Alt") --Infernal Lasso
    LBIS:AddItem(specRaid, "13213", LBIS.L["Trinket"], "Alt") --Smolderweb's Eye
    LBIS:AddItem(specRaid, "278229", LBIS.L["Main Hand"], "BIS") --Soulrip Staff
    LBIS:AddItem(specRaid, "228166", LBIS.L["Main Hand"], "Alt") --Key to the Kingdom
    LBIS:AddItem(specRaid, "278671", LBIS.L["Main Hand"], "Alt") --Parallax
    LBIS:AddItem(specRaid, "20069", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specRaid, "13937", LBIS.L["Main Hand"], "Alt") --Headmaster's Charge
    LBIS:AddItem(specRaid, "280023", LBIS.L["Main Hand"], "Alt") --Nanaya's Control Spire
    LBIS:AddItem(specRaid, "272430", LBIS.L["Ranged"], "BIS") --Swarming Idol
    LBIS:AddItem(specRaid, "249396", LBIS.L["Ranged"], "Alt") --Mystic Mushroom
    LBIS:AddItem(specRaid, "22397", LBIS.L["Ranged"], "Alt") --Idol of Ferocity
    LBIS:AddItem(specRaid, "22398", LBIS.L["Ranged"], "Alt") --Idol of Rejuvenation
    LBIS:AddItem(specRaid, "23198", LBIS.L["Ranged"], "Alt") --Idol of Brutality
    LBIS:AddItem(specRaid, "278460", LBIS.L["Ranged"], "Alt") --Idol of the Wild Court
end
