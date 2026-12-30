function LBIS:LoadMageFrost()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Mage"], LBIS.L["Frost"], LBIS.L["PreRaid"])
    local specRaid = LBIS:RegisterSpec(LBIS.L["Mage"], LBIS.L["Frost"], LBIS.L["Raid"])

    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specPreRaid, "13948", LBIS.L["Hands"]) --Enchant Gloves - Minor Haste
    LBIS:AddEnchant(specPreRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specPreRaid, "1219580", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Spellblasting
    LBIS:AddEnchant(specRaid, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specRaid, "13948", LBIS.L["Hands"]) --Enchant Gloves - Minor Haste
    LBIS:AddEnchant(specRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specRaid, "1219580", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Spellblasting

    LBIS:AddItem(specPreRaid, "22267", LBIS.L["Head"], "BIS") --Spellweaver's Turban
    LBIS:AddItem(specPreRaid, "226935", LBIS.L["Head"], "Alt") --Sorcerer's Crown
    LBIS:AddItem(specPreRaid, "18727", LBIS.L["Head"], "Alt") --Crimson Felt Hat
    LBIS:AddItem(specPreRaid, "10033", LBIS.L["Head"], "Alt") --Red Mageweave Headband
    LBIS:AddItem(specPreRaid, "280072", LBIS.L["Head"], "Alt") --Cowl of Dark Ambition
    LBIS:AddItem(specPreRaid, "13390", LBIS.L["Head"], "Alt") --The Postmaster's Band
    LBIS:AddItem(specPreRaid, "19050", LBIS.L["Shoulder"], "BIS") --Mantle of the Timbermaw
    LBIS:AddItem(specPreRaid, "18681", LBIS.L["Shoulder"], "Alt") --Burial Shawl
    LBIS:AddItem(specPreRaid, "11782", LBIS.L["Shoulder"], "Alt") --Boreal Mantle
    LBIS:AddItem(specPreRaid, "13185", LBIS.L["Shoulder"], "Alt") --Sunderseer Mantle
    LBIS:AddItem(specPreRaid, "271953", LBIS.L["Shoulder"], "Alt") --Theramore Shoulderpads
    LBIS:AddItem(specPreRaid, "272103", LBIS.L["Shoulder"], "Alt") --Darkspear Shoulderpads
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "11623", LBIS.L["Back"], "Alt") --Spritecaster Cape
    LBIS:AddItem(specPreRaid, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(specPreRaid, "18350", LBIS.L["Back"], "Alt") --Amplifying Cloak
    LBIS:AddItem(specPreRaid, "12968", LBIS.L["Back"], "Alt") --Frostweaver Cape
    LBIS:AddItem(specPreRaid, "14152", LBIS.L["Chest"], "BIS") --Robe of the Archmage
    LBIS:AddItem(specPreRaid, "226932", LBIS.L["Chest"], "Alt") --Sorcerer's Robes
    LBIS:AddItem(specPreRaid, "13314", LBIS.L["Chest"], "Alt") --Alanna's Embrace
    LBIS:AddItem(specPreRaid, "14136", LBIS.L["Chest"], "Alt") --Robe of Winter Night
    LBIS:AddItem(specPreRaid, "18385", LBIS.L["Chest"], "Alt") --Robe of Everlasting Night
    LBIS:AddItem(specPreRaid, "11924", LBIS.L["Chest"], "Alt") --Robes of the Royal Crown
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "BIS") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "226929", LBIS.L["Wrist"], "Alt") --Sorcerer's Bindings
    LBIS:AddItem(specPreRaid, "18497", LBIS.L["Wrist"], "Alt") --Sublime Wristguards
    LBIS:AddItem(specPreRaid, "254123", LBIS.L["Wrist"], "Alt") --Runecloth Cuffs
    LBIS:AddItem(specPreRaid, "254063", LBIS.L["Wrist"], "Alt") --Netherfroth Cuffs
    LBIS:AddItem(specPreRaid, "11962", LBIS.L["Wrist"], "Alt") --Manacle Cuffs
    LBIS:AddItem(specPreRaid, "226930", LBIS.L["Hands"], "BIS") --Sorcerer's Gauntlets
    LBIS:AddItem(specPreRaid, "13253", LBIS.L["Hands"], "Alt") --Hands of Power
    LBIS:AddItem(specPreRaid, "22256", LBIS.L["Hands"], "Alt") --Mana Shaping Handwraps
    LBIS:AddItem(specPreRaid, "21318", LBIS.L["Hands"], "Alt") --Earth Warder's Gloves
    LBIS:AddItem(specPreRaid, "254097", LBIS.L["Hands"], "Alt") --Frothing Gloves
    LBIS:AddItem(specPreRaid, "10019", LBIS.L["Hands"], "Alt") --Dreamweave Gloves
    LBIS:AddItem(specPreRaid, "11662", LBIS.L["Waist"], "BIS") --Ban'thok Sash
    LBIS:AddItem(specPreRaid, "272393", LBIS.L["Waist"], "Alt") --Magician's Cord
    LBIS:AddItem(specPreRaid, "226934", LBIS.L["Waist"], "Alt") --Sorcerer's Belt
    LBIS:AddItem(specPreRaid, "20047", LBIS.L["Waist"], "Alt") --Highlander's Cloth Girdle
    LBIS:AddItem(specPreRaid, "20163", LBIS.L["Waist"], "Alt") --Defiler's Cloth Girdle
    LBIS:AddItem(specPreRaid, "12589", LBIS.L["Waist"], "Alt") --Dustfeather Sash
    LBIS:AddItem(specPreRaid, "226933", LBIS.L["Legs"], "BIS") --Sorcerer's Leggings
    LBIS:AddItem(specPreRaid, "22747", LBIS.L["Legs"], "Alt") --Outrider's Silk Leggings
    LBIS:AddItem(specPreRaid, "22752", LBIS.L["Legs"], "Alt") --Sentinel's Silk Leggings
    LBIS:AddItem(specPreRaid, "13170", LBIS.L["Legs"], "Alt") --Skyshroud Leggings
    LBIS:AddItem(specPreRaid, "14144", LBIS.L["Legs"], "Alt") --Ghostweave Pants
    LBIS:AddItem(specPreRaid, "12965", LBIS.L["Legs"], "Alt") --Spiritshroud Leggings
    LBIS:AddItem(specPreRaid, "22231", LBIS.L["Feet"], "BIS") --Kayser's Boots of Precision
    LBIS:AddItem(specPreRaid, "11822", LBIS.L["Feet"], "Alt") --Omnicast Boots
    LBIS:AddItem(specPreRaid, "18102", LBIS.L["Feet"], "Alt") --Dragonrider Boots
    LBIS:AddItem(specPreRaid, "18307", LBIS.L["Feet"], "Alt") --Riptide Shoes
    LBIS:AddItem(specPreRaid, "275606", LBIS.L["Feet"], "Alt") --Venomspew Footpads
    LBIS:AddItem(specPreRaid, "254109", LBIS.L["Feet"], "Alt") --Frothing Sandals
    LBIS:AddItem(specPreRaid, "22403", LBIS.L["Neck"], "BIS") --Nacreous Shell Necklace
    LBIS:AddItem(specPreRaid, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(specPreRaid, "14558", LBIS.L["Neck"], "Alt") --Lady Maye's Pendant
    LBIS:AddItem(specPreRaid, "20037", LBIS.L["Neck"], "Alt") --Arcane Crystal Pendant
    LBIS:AddItem(specPreRaid, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(specPreRaid, "281636", LBIS.L["Neck"], "Alt") --Museum Keeper's Chain
    LBIS:AddItem(specPreRaid, "272406", LBIS.L["Ring"], "BIS") --Channeler's Ring
    LBIS:AddItem(specPreRaid, "22339", LBIS.L["Ring"], "BIS") --Rune Band of Wizardry
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "13392", LBIS.L["Ring"], "Alt") --The Postmaster's Seal
    LBIS:AddItem(specPreRaid, "17045", LBIS.L["Ring"], "Alt") --Blood of the Martyr
    LBIS:AddItem(specPreRaid, "18679", LBIS.L["Ring"], "Alt") --Frigid Ring
    LBIS:AddItem(specPreRaid, "13213", LBIS.L["Trinket"], "BIS") --Smolderweb's Eye
    LBIS:AddItem(specPreRaid, "249469", LBIS.L["Trinket"], "BIS") --Frozen Heart of the Mountain
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "13382", LBIS.L["Trinket"], "Alt") --Cannonball Runner
    LBIS:AddItem(specPreRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specPreRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specPreRaid, "22268", LBIS.L["Trinket"], "Alt") --Draconic Infused Emblem
    LBIS:AddItem(specPreRaid, "944", LBIS.L["Main Hand"], "BIS") --Elemental Mage Staff
    LBIS:AddItem(specPreRaid, "20069", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "13937", LBIS.L["Main Hand"], "Alt") --Headmaster's Charge
    LBIS:AddItem(specPreRaid, "280023", LBIS.L["Main Hand"], "Alt") --Nanaya's Control Spire
    LBIS:AddItem(specPreRaid, "18534", LBIS.L["Main Hand"], "Alt") --Rod of the Ogre Magi
    LBIS:AddItem(specPreRaid, "18353", LBIS.L["Main Hand"], "Alt") --Stoneflower Staff
    LBIS:AddItem(specPreRaid, "13938", LBIS.L["Ranged"], "BIS") --Bonecreeper Stylus
    LBIS:AddItem(specPreRaid, "18761", LBIS.L["Ranged"], "Alt") --Oblivion's Touch
    LBIS:AddItem(specPreRaid, "249385", LBIS.L["Ranged"], "Alt") --Brilliant Wand
    LBIS:AddItem(specPreRaid, "22408", LBIS.L["Ranged"], "Alt") --Ritssyn's Wand of Bad Mojo
    LBIS:AddItem(specPreRaid, "275837", LBIS.L["Ranged"], "Alt") --Felflick's Fire Flicker
    LBIS:AddItem(specPreRaid, "7514", LBIS.L["Ranged"], "Alt") --Icefury Wand

    LBIS:AddItem(specRaid, "280455", LBIS.L["Head"], "BIS") --Manaflare Crown
    LBIS:AddItem(specRaid, "278615", LBIS.L["Head"], "Alt") --Crown of the Hollow Queen
    LBIS:AddItem(specRaid, "22267", LBIS.L["Head"], "Alt") --Spellweaver's Turban
    LBIS:AddItem(specRaid, "278280", LBIS.L["Head"], "Alt") --Tempestwing Circlet
    LBIS:AddItem(specRaid, "226935", LBIS.L["Head"], "Alt") --Sorcerer's Crown
    LBIS:AddItem(specRaid, "278247", LBIS.L["Head"], "Alt") --Hood of Twisted Renewal
    LBIS:AddItem(specRaid, "280454", LBIS.L["Shoulder"], "BIS") --Manaflare Mantle
    LBIS:AddItem(specRaid, "278946", LBIS.L["Shoulder"], "Alt") --Deepburn Mantle
    LBIS:AddItem(specRaid, "278441", LBIS.L["Shoulder"], "Alt") --Dreamless Sky Epaulets
    LBIS:AddItem(specRaid, "278312", LBIS.L["Shoulder"], "Alt") --Frozen Shoulderpads
    LBIS:AddItem(specRaid, "19050", LBIS.L["Shoulder"], "Alt") --Mantle of the Timbermaw
    LBIS:AddItem(specRaid, "278263", LBIS.L["Shoulder"], "Alt") --Spritewing Mantle
    LBIS:AddItem(specRaid, "278270", LBIS.L["Back"], "BIS") --Decayer's Drape
    LBIS:AddItem(specRaid, "278539", LBIS.L["Back"], "Alt") --Astral Veil
    LBIS:AddItem(specRaid, "272411", LBIS.L["Back"], "Alt") --Arcanoweave Cloak
    LBIS:AddItem(specRaid, "18204", LBIS.L["Back"], "Alt") --Eskhandar's Pelt
    LBIS:AddItem(specRaid, "17078", LBIS.L["Back"], "Alt") --Sapphiron Drape
    LBIS:AddItem(specRaid, "278917", LBIS.L["Back"], "Alt") --Drape of the Black March
    LBIS:AddItem(specRaid, "280450", LBIS.L["Chest"], "BIS") --Manaflare Robes
    LBIS:AddItem(specRaid, "278236", LBIS.L["Chest"], "Alt") --Robe of Withered Boughs
    LBIS:AddItem(specRaid, "14152", LBIS.L["Chest"], "Alt") --Robe of the Archmage
    LBIS:AddItem(specRaid, "278541", LBIS.L["Chest"], "Alt") --Vest of Unshackled Beasts
    LBIS:AddItem(specRaid, "278964", LBIS.L["Chest"], "Alt") --Darlissa's Embrace
    LBIS:AddItem(specRaid, "13314", LBIS.L["Chest"], "Alt") --Alanna's Embrace
    LBIS:AddItem(specRaid, "280208", LBIS.L["Wrist"], "BIS") --Bracers of the Unmade King
    LBIS:AddItem(specRaid, "278210", LBIS.L["Wrist"], "Alt") --Moonwake Bands
    LBIS:AddItem(specRaid, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(specRaid, "278928", LBIS.L["Wrist"], "Alt") --Manaflow Bracers
    LBIS:AddItem(specRaid, "226929", LBIS.L["Wrist"], "Alt") --Sorcerer's Bindings
    LBIS:AddItem(specRaid, "18497", LBIS.L["Wrist"], "Alt") --Sublime Wristguards
    LBIS:AddItem(specRaid, "280451", LBIS.L["Hands"], "BIS") --Manaflare Gloves
    LBIS:AddItem(specRaid, "278971", LBIS.L["Hands"], "Alt") --Gloves of Distant Self
    LBIS:AddItem(specRaid, "226930", LBIS.L["Hands"], "Alt") --Sorcerer's Gauntlets
    LBIS:AddItem(specRaid, "278923", LBIS.L["Hands"], "Alt") --Grips of Tortured Worlds
    LBIS:AddItem(specRaid, "278413", LBIS.L["Hands"], "Alt") --Mirewoven Mitts
    LBIS:AddItem(specRaid, "13253", LBIS.L["Hands"], "Alt") --Hands of Power
    LBIS:AddItem(specRaid, "278428", LBIS.L["Waist"], "BIS") --Cincture of Possession
    LBIS:AddItem(specRaid, "278659", LBIS.L["Waist"], "Alt") --Webwoven Sash
    LBIS:AddItem(specRaid, "11662", LBIS.L["Waist"], "Alt") --Ban'thok Sash
    LBIS:AddItem(specRaid, "272393", LBIS.L["Waist"], "Alt") --Magician's Cord
    LBIS:AddItem(specRaid, "278986", LBIS.L["Waist"], "Alt") --Defiance Waistcord
    LBIS:AddItem(specRaid, "278272", LBIS.L["Waist"], "Alt") --Belt of Restorative Gales
    LBIS:AddItem(specRaid, "278389", LBIS.L["Legs"], "BIS") --Wildweave Pants
    LBIS:AddItem(specRaid, "278934", LBIS.L["Legs"], "Alt") --Dreadspun Legwraps
    LBIS:AddItem(specRaid, "278520", LBIS.L["Legs"], "Alt") --Moonscribe Trousers
    LBIS:AddItem(specRaid, "278970", LBIS.L["Legs"], "Alt") --Legwraps of Gathering Flame
    LBIS:AddItem(specRaid, "226933", LBIS.L["Legs"], "Alt") --Sorcerer's Leggings
    LBIS:AddItem(specRaid, "280453", LBIS.L["Legs"], "Alt") --Manaflare Pants
    LBIS:AddItem(specRaid, "280452", LBIS.L["Feet"], "BIS") --Manaflare Boots
    LBIS:AddItem(specRaid, "278501", LBIS.L["Feet"], "Alt") --Blackthorne Boots
    LBIS:AddItem(specRaid, "278976", LBIS.L["Feet"], "Alt") --Footpads of Final Judgment
    LBIS:AddItem(specRaid, "278254", LBIS.L["Feet"], "Alt") --Footwraps of the Fallen Watch
    LBIS:AddItem(specRaid, "278455", LBIS.L["Feet"], "Alt") --Footwraps of Serenity
    LBIS:AddItem(specRaid, "18102", LBIS.L["Feet"], "Alt") --Dragonrider Boots
    LBIS:AddItem(specRaid, "278495", LBIS.L["Neck"], "BIS") --King's Covenant
    LBIS:AddItem(specRaid, "278546", LBIS.L["Neck"], "Alt") --Shockseed Amulet
    LBIS:AddItem(specRaid, "22403", LBIS.L["Neck"], "Alt") --Nacreous Shell Necklace
    LBIS:AddItem(specRaid, "278980", LBIS.L["Neck"], "Alt") --Hunter's Trophy
    LBIS:AddItem(specRaid, "18404", LBIS.L["Neck"], "Alt") --Onyxia Tooth Pendant
    LBIS:AddItem(specRaid, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(specRaid, "272406", LBIS.L["Ring"], "BIS") --Channeler's Ring
    LBIS:AddItem(specRaid, "278981", LBIS.L["Ring"], "BIS") --Signet of Darkhallow
    LBIS:AddItem(specRaid, "280212", LBIS.L["Ring"], "Alt") --Band of Fallen Ambition
    LBIS:AddItem(specRaid, "278426", LBIS.L["Ring"], "Alt") --Gloomrunner's Ring
    LBIS:AddItem(specRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specRaid, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(specRaid, "278311", LBIS.L["Ring"], "Alt") --Ring of Last Light
    LBIS:AddItem(specRaid, "278395", LBIS.L["Ring"], "Alt") --Band of the Bound Wyrm
    LBIS:AddItem(specRaid, "22339", LBIS.L["Ring"], "Alt") --Rune Band of Wizardry
    LBIS:AddItem(specRaid, "12930", LBIS.L["Trinket"], "BIS") --Briarwood Reed
    LBIS:AddItem(specRaid, "278304", LBIS.L["Trinket"], "BIS") --Prism of Duality
    LBIS:AddItem(specRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specRaid, "276744", LBIS.L["Trinket"], "Alt") --Zarla's Snack Pouch
    LBIS:AddItem(specRaid, "22268", LBIS.L["Trinket"], "Alt") --Draconic Infused Emblem
    LBIS:AddItem(specRaid, "219345", LBIS.L["Trinket"], "Alt") --Infernal Lasso
    LBIS:AddItem(specRaid, "249469", LBIS.L["Trinket"], "Alt") --Frozen Heart of the Mountain
    LBIS:AddItem(specRaid, "13213", LBIS.L["Trinket"], "Alt") --Smolderweb's Eye
    LBIS:AddItem(specRaid, "13382", LBIS.L["Trinket"], "Alt") --Cannonball Runner
    LBIS:AddItem(specRaid, "228166", LBIS.L["Main Hand"], "BIS") --Key to the Kingdom
    LBIS:AddItem(specRaid, "278229", LBIS.L["Main Hand"], "Alt") --Soulrip Staff
    LBIS:AddItem(specRaid, "278671", LBIS.L["Main Hand"], "Alt") --Parallax
    LBIS:AddItem(specRaid, "944", LBIS.L["Main Hand"], "Alt") --Elemental Mage Staff
    LBIS:AddItem(specRaid, "20069", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specRaid, "13937", LBIS.L["Main Hand"], "Alt") --Headmaster's Charge
    LBIS:AddItem(specRaid, "278226", LBIS.L["Ranged"], "BIS") --Wand of Forgotten Wails
    LBIS:AddItem(specRaid, "13938", LBIS.L["Ranged"], "Alt") --Bonecreeper Stylus
    LBIS:AddItem(specRaid, "278667", LBIS.L["Ranged"], "Alt") --Sorrow's Reflection
    LBIS:AddItem(specRaid, "18761", LBIS.L["Ranged"], "Alt") --Oblivion's Touch
    LBIS:AddItem(specRaid, "249385", LBIS.L["Ranged"], "Alt") --Brilliant Wand
    LBIS:AddItem(specRaid, "22408", LBIS.L["Ranged"], "Alt") --Ritssyn's Wand of Bad Mojo
end
