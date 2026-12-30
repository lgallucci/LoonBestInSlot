function LBIS:LoadMageArcane()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Mage"], LBIS.L["Arcane"], LBIS.L["PreRaid"])
    local specRaid = LBIS:RegisterSpec(LBIS.L["Mage"], LBIS.L["Arcane"], LBIS.L["Raid"])

    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "20028", LBIS.L["Chest"]) --Enchant Chest - Major Intellect
    LBIS:AddEnchant(specPreRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specPreRaid, "1213626", LBIS.L["Hands"]) --Enchant Gloves - Arcane Power
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specPreRaid, "1219580", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Spellblasting
    LBIS:AddEnchant(specRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specRaid, "20028", LBIS.L["Chest"]) --Enchant Chest - Major Intellect
    LBIS:AddEnchant(specRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specRaid, "1213626", LBIS.L["Hands"]) --Enchant Gloves - Arcane Power
    LBIS:AddEnchant(specRaid, "1254770", LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specRaid, "1219580", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Spellblasting
    LBIS:AddEnchant(specRaid, "1248805", LBIS.L["Main Hand"]) --Enchant Weapon - Revelation
    LBIS:AddEnchant(specRaid, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom

    LBIS:AddItem(specPreRaid, "22267", LBIS.L["Head"], "BIS") --Spellweaver's Turban
    LBIS:AddItem(specPreRaid, "18727", LBIS.L["Head"], "Alt") --Crimson Felt Hat
    LBIS:AddItem(specPreRaid, "13390", LBIS.L["Head"], "Alt") --The Postmaster's Band
    LBIS:AddItem(specPreRaid, "16698", LBIS.L["Head"], "Alt") --Dreadmist Mask
    LBIS:AddItem(specPreRaid, "16693", LBIS.L["Head"], "Alt") --Devout Crown
    LBIS:AddItem(specPreRaid, "10041", LBIS.L["Head"], "Alt") --Dreamweave Circlet
    LBIS:AddItem(specPreRaid, "19050", LBIS.L["Shoulder"], "BIS") --Mantle of the Timbermaw
    LBIS:AddItem(specPreRaid, "13185", LBIS.L["Shoulder"], "Alt") --Sunderseer Mantle
    LBIS:AddItem(specPreRaid, "271953", LBIS.L["Shoulder"], "Alt") --Theramore Shoulderpads
    LBIS:AddItem(specPreRaid, "18681", LBIS.L["Shoulder"], "Alt") --Burial Shawl
    LBIS:AddItem(specPreRaid, "22412", LBIS.L["Shoulder"], "Alt") --Thuzadin Mantle
    LBIS:AddItem(specPreRaid, "11624", LBIS.L["Shoulder"], "Alt") --Kentic Amice
    LBIS:AddItem(specPreRaid, "272103", LBIS.L["Shoulder"], "Alt") --Darkspear Shoulderpads
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(specPreRaid, "11623", LBIS.L["Back"], "Alt") --Spritecaster Cape
    LBIS:AddItem(specPreRaid, "18350", LBIS.L["Back"], "Alt") --Amplifying Cloak
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "19121", LBIS.L["Back"], "Alt") --Deep Woodlands Cloak
    LBIS:AddItem(specPreRaid, "14152", LBIS.L["Chest"], "BIS") --Robe of the Archmage
    LBIS:AddItem(specPreRaid, "226932", LBIS.L["Chest"], "Alt") --Sorcerer's Robes
    LBIS:AddItem(specPreRaid, "13314", LBIS.L["Chest"], "Alt") --Alanna's Embrace
    LBIS:AddItem(specPreRaid, "13388", LBIS.L["Chest"], "Alt") --The Postmaster's Tunic
    LBIS:AddItem(specPreRaid, "18385", LBIS.L["Chest"], "Alt") --Robe of Everlasting Night
    LBIS:AddItem(specPreRaid, "16688", LBIS.L["Chest"], "Alt") --Magister's Robes
    LBIS:AddItem(specPreRaid, "226929", LBIS.L["Wrist"], "BIS") --Sorcerer's Bindings
    LBIS:AddItem(specPreRaid, "18497", LBIS.L["Wrist"], "Alt") --Sublime Wristguards
    LBIS:AddItem(specPreRaid, "16683", LBIS.L["Wrist"], "Alt") --Magister's Bindings
    LBIS:AddItem(specPreRaid, "11962", LBIS.L["Wrist"], "Alt") --Manacle Cuffs
    LBIS:AddItem(specPreRaid, "14629", LBIS.L["Wrist"], "Alt") --Necropile Cuffs
    LBIS:AddItem(specPreRaid, "254123", LBIS.L["Wrist"], "Alt") --Runecloth Cuffs
    LBIS:AddItem(specPreRaid, "226930", LBIS.L["Hands"], "BIS") --Sorcerer's Gauntlets
    LBIS:AddItem(specPreRaid, "13253", LBIS.L["Hands"], "Alt") --Hands of Power
    LBIS:AddItem(specPreRaid, "271945", LBIS.L["Hands"], "Alt") --Theramore Handwraps
    LBIS:AddItem(specPreRaid, "16684", LBIS.L["Hands"], "Alt") --Magister's Gloves
    LBIS:AddItem(specPreRaid, "12554", LBIS.L["Hands"], "Alt") --Hands of the Exalted Herald
    LBIS:AddItem(specPreRaid, "22256", LBIS.L["Hands"], "Alt") --Mana Shaping Handwraps
    LBIS:AddItem(specPreRaid, "272097", LBIS.L["Hands"], "Alt") --Raider Handwraps
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "BIS") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "226934", LBIS.L["Waist"], "Alt") --Sorcerer's Belt
    LBIS:AddItem(specPreRaid, "272393", LBIS.L["Waist"], "Alt") --Magician's Cord
    LBIS:AddItem(specPreRaid, "12589", LBIS.L["Waist"], "Alt") --Dustfeather Sash
    LBIS:AddItem(specPreRaid, "20047", LBIS.L["Waist"], "Alt") --Highlander's Cloth Girdle
    LBIS:AddItem(specPreRaid, "16702", LBIS.L["Waist"], "Alt") --Dreadmist Belt
    LBIS:AddItem(specPreRaid, "20163", LBIS.L["Waist"], "Alt") --Defiler's Cloth Girdle
    LBIS:AddItem(specPreRaid, "226933", LBIS.L["Legs"], "BIS") --Sorcerer's Leggings
    LBIS:AddItem(specPreRaid, "16687", LBIS.L["Legs"], "Alt") --Magister's Leggings
    LBIS:AddItem(specPreRaid, "22752", LBIS.L["Legs"], "Alt") --Sentinel's Silk Leggings
    LBIS:AddItem(specPreRaid, "12965", LBIS.L["Legs"], "Alt") --Spiritshroud Leggings
    LBIS:AddItem(specPreRaid, "13389", LBIS.L["Legs"], "Alt") --The Postmaster's Trousers
    LBIS:AddItem(specPreRaid, "16699", LBIS.L["Legs"], "Alt") --Dreadmist Leggings
    LBIS:AddItem(specPreRaid, "22747", LBIS.L["Legs"], "Alt") --Outrider's Silk Leggings
    LBIS:AddItem(specPreRaid, "22231", LBIS.L["Feet"], "BIS") --Kayser's Boots of Precision
    LBIS:AddItem(specPreRaid, "18102", LBIS.L["Feet"], "Alt") --Dragonrider Boots
    LBIS:AddItem(specPreRaid, "11822", LBIS.L["Feet"], "Alt") --Omnicast Boots
    LBIS:AddItem(specPreRaid, "13101", LBIS.L["Feet"], "Alt") --Wolfrunner Shoes
    LBIS:AddItem(specPreRaid, "16682", LBIS.L["Feet"], "Alt") --Magister's Boots
    LBIS:AddItem(specPreRaid, "13282", LBIS.L["Feet"], "Alt") --Ogreseer Tower Boots
    LBIS:AddItem(specPreRaid, "12103", LBIS.L["Neck"], "BIS") --Star of Mystaria
    LBIS:AddItem(specPreRaid, "1443", LBIS.L["Neck"], "Alt") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(specPreRaid, "14558", LBIS.L["Neck"], "Alt") --Lady Maye's Pendant
    LBIS:AddItem(specPreRaid, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(specPreRaid, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(specPreRaid, "18397", LBIS.L["Neck"], "Alt") --Elder Magus Pendant
    LBIS:AddItem(specPreRaid, "272406", LBIS.L["Ring"], "BIS") --Channeler's Ring
    LBIS:AddItem(specPreRaid, "22339", LBIS.L["Ring"], "BIS") --Rune Band of Wizardry
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "13345", LBIS.L["Ring"], "Alt") --Seal of Rivendare
    LBIS:AddItem(specPreRaid, "13392", LBIS.L["Ring"], "Alt") --The Postmaster's Seal
    LBIS:AddItem(specPreRaid, "6440", LBIS.L["Ring"], "Alt") --Brainlash
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "11832", LBIS.L["Trinket"], "BIS") --Burst of Knowledge
    LBIS:AddItem(specPreRaid, "19288", LBIS.L["Trinket"], "BIS") --Darkmoon Card: Blue Dragon
    LBIS:AddItem(specPreRaid, "13213", LBIS.L["Trinket"], "Alt") --Smolderweb's Eye
    LBIS:AddItem(specPreRaid, "249469", LBIS.L["Trinket"], "Alt") --Frozen Heart of the Mountain
    LBIS:AddItem(specPreRaid, "11819", LBIS.L["Trinket"], "Alt") --Second Wind
    LBIS:AddItem(specPreRaid, "18468", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "13382", LBIS.L["Trinket"], "Alt") --Cannonball Runner
    LBIS:AddItem(specPreRaid, "20069", LBIS.L["Main Hand"], "BIS") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "20220", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "280082", LBIS.L["Main Hand"], "Alt") --Staff of Sorrow
    LBIS:AddItem(specPreRaid, "13937", LBIS.L["Main Hand"], "Alt") --Headmaster's Charge
    LBIS:AddItem(specPreRaid, "873", LBIS.L["Main Hand"], "Alt") --Staff of Jordan
    LBIS:AddItem(specPreRaid, "22335", LBIS.L["Main Hand"], "Alt") --Lord Valthalak's Staff of Command
    LBIS:AddItem(specPreRaid, "280023", LBIS.L["Main Hand"], "Alt") --Nanaya's Control Spire
    LBIS:AddItem(specPreRaid, "18338", LBIS.L["Ranged"], "BIS") --Wand of Arcane Potency
    LBIS:AddItem(specPreRaid, "22408", LBIS.L["Ranged"], "Alt") --Ritssyn's Wand of Bad Mojo
    LBIS:AddItem(specPreRaid, "275837", LBIS.L["Ranged"], "Alt") --Felflick's Fire Flicker
    LBIS:AddItem(specPreRaid, "18301", LBIS.L["Ranged"], "Alt") --Lethtendris's Wand
    LBIS:AddItem(specPreRaid, "22254", LBIS.L["Ranged"], "Alt") --Wand of Eternal Light
    LBIS:AddItem(specPreRaid, "249237", LBIS.L["Ranged"], "Alt") --Greater Eternal Wand

    LBIS:AddItem(specRaid, "278280", LBIS.L["Head"], "BIS") --Tempestwing Circlet
    LBIS:AddItem(specRaid, "278247", LBIS.L["Head"], "Alt") --Hood of Twisted Renewal
    LBIS:AddItem(specRaid, "280455", LBIS.L["Head"], "Alt") --Manaflare Crown
    LBIS:AddItem(specRaid, "278615", LBIS.L["Head"], "Alt") --Crown of the Hollow Queen
    LBIS:AddItem(specRaid, "278940", LBIS.L["Head"], "Alt") --Circlet of Preserved Moments
    LBIS:AddItem(specRaid, "278318", LBIS.L["Head"], "Alt") --Headdress of Enduring Faith
    LBIS:AddItem(specRaid, "278946", LBIS.L["Shoulder"], "BIS") --Deepburn Mantle
    LBIS:AddItem(specRaid, "278441", LBIS.L["Shoulder"], "Alt") --Dreamless Sky Epaulets
    LBIS:AddItem(specRaid, "280454", LBIS.L["Shoulder"], "Alt") --Manaflare Mantle
    LBIS:AddItem(specRaid, "278263", LBIS.L["Shoulder"], "Alt") --Spritewing Mantle
    LBIS:AddItem(specRaid, "19050", LBIS.L["Shoulder"], "Alt") --Mantle of the Timbermaw
    LBIS:AddItem(specRaid, "13185", LBIS.L["Shoulder"], "Alt") --Sunderseer Mantle
    LBIS:AddItem(specRaid, "278539", LBIS.L["Back"], "BIS") --Astral Veil
    LBIS:AddItem(specRaid, "278270", LBIS.L["Back"], "Alt") --Decayer's Drape
    LBIS:AddItem(specRaid, "272411", LBIS.L["Back"], "Alt") --Arcanoweave Cloak
    LBIS:AddItem(specRaid, "17078", LBIS.L["Back"], "Alt") --Sapphiron Drape
    LBIS:AddItem(specRaid, "278917", LBIS.L["Back"], "Alt") --Drape of the Black March
    LBIS:AddItem(specRaid, "280205", LBIS.L["Back"], "Alt") --Cloak of Wild Majesty
    LBIS:AddItem(specRaid, "278236", LBIS.L["Chest"], "BIS") --Robe of Withered Boughs
    LBIS:AddItem(specRaid, "280450", LBIS.L["Chest"], "Alt") --Manaflare Robes
    LBIS:AddItem(specRaid, "14152", LBIS.L["Chest"], "Alt") --Robe of the Archmage
    LBIS:AddItem(specRaid, "278541", LBIS.L["Chest"], "Alt") --Vest of Unshackled Beasts
    LBIS:AddItem(specRaid, "226932", LBIS.L["Chest"], "Alt") --Sorcerer's Robes
    LBIS:AddItem(specRaid, "13314", LBIS.L["Chest"], "Alt") --Alanna's Embrace
    LBIS:AddItem(specRaid, "278210", LBIS.L["Wrist"], "BIS") --Moonwake Bands
    LBIS:AddItem(specRaid, "280208", LBIS.L["Wrist"], "Alt") --Bracers of the Unmade King
    LBIS:AddItem(specRaid, "279047", LBIS.L["Wrist"], "Alt") --Black Court Bindings
    LBIS:AddItem(specRaid, "18497", LBIS.L["Wrist"], "Alt") --Sublime Wristguards
    LBIS:AddItem(specRaid, "226929", LBIS.L["Wrist"], "Alt") --Sorcerer's Bindings
    LBIS:AddItem(specRaid, "278505", LBIS.L["Wrist"], "Alt") --Shackles of Lost Sisters
    LBIS:AddItem(specRaid, "280451", LBIS.L["Hands"], "BIS") --Manaflare Gloves
    LBIS:AddItem(specRaid, "278971", LBIS.L["Hands"], "Alt") --Gloves of Distant Self
    LBIS:AddItem(specRaid, "226930", LBIS.L["Hands"], "Alt") --Sorcerer's Gauntlets
    LBIS:AddItem(specRaid, "278413", LBIS.L["Hands"], "Alt") --Mirewoven Mitts
    LBIS:AddItem(specRaid, "278508", LBIS.L["Hands"], "Alt") --Last Seer's Handwraps
    LBIS:AddItem(specRaid, "13253", LBIS.L["Hands"], "Alt") --Hands of Power
    LBIS:AddItem(specRaid, "278986", LBIS.L["Waist"], "BIS") --Defiance Waistcord
    LBIS:AddItem(specRaid, "278272", LBIS.L["Waist"], "Alt") --Belt of Restorative Gales
    LBIS:AddItem(specRaid, "18405", LBIS.L["Waist"], "Alt") --Belt of the Archmage
    LBIS:AddItem(specRaid, "278428", LBIS.L["Waist"], "Alt") --Cincture of Possession
    LBIS:AddItem(specRaid, "272393", LBIS.L["Waist"], "Alt") --Magician's Cord
    LBIS:AddItem(specRaid, "279491", LBIS.L["Waist"], "Alt") --Stagspeaker Sash
    LBIS:AddItem(specRaid, "280453", LBIS.L["Legs"], "BIS") --Manaflare Pants
    LBIS:AddItem(specRaid, "278520", LBIS.L["Legs"], "Alt") --Moonscribe Trousers
    LBIS:AddItem(specRaid, "278389", LBIS.L["Legs"], "Alt") --Wildweave Pants
    LBIS:AddItem(specRaid, "226933", LBIS.L["Legs"], "Alt") --Sorcerer's Leggings
    LBIS:AddItem(specRaid, "278934", LBIS.L["Legs"], "Alt") --Dreadspun Legwraps
    LBIS:AddItem(specRaid, "278970", LBIS.L["Legs"], "Alt") --Legwraps of Gathering Flame
    LBIS:AddItem(specRaid, "278501", LBIS.L["Feet"], "BIS") --Blackthorne Boots
    LBIS:AddItem(specRaid, "278455", LBIS.L["Feet"], "Alt") --Footwraps of Serenity
    LBIS:AddItem(specRaid, "278556", LBIS.L["Feet"], "Alt") --Sayaadstep Sandals
    LBIS:AddItem(specRaid, "278254", LBIS.L["Feet"], "Alt") --Footwraps of the Fallen Watch
    LBIS:AddItem(specRaid, "280452", LBIS.L["Feet"], "Alt") --Manaflare Boots
    LBIS:AddItem(specRaid, "278976", LBIS.L["Feet"], "Alt") --Footpads of Final Judgment
    LBIS:AddItem(specRaid, "278495", LBIS.L["Neck"], "BIS") --King's Covenant
    LBIS:AddItem(specRaid, "278546", LBIS.L["Neck"], "Alt") --Shockseed Amulet
    LBIS:AddItem(specRaid, "12103", LBIS.L["Neck"], "Alt") --Star of Mystaria
    LBIS:AddItem(specRaid, "18404", LBIS.L["Neck"], "Alt") --Onyxia Tooth Pendant
    LBIS:AddItem(specRaid, "278913", LBIS.L["Neck"], "Alt") --Umbrinoth's Heart
    LBIS:AddItem(specRaid, "14558", LBIS.L["Neck"], "Alt") --Lady Maye's Pendant
    LBIS:AddItem(specRaid, "272406", LBIS.L["Ring"], "BIS") --Channeler's Ring
    LBIS:AddItem(specRaid, "278981", LBIS.L["Ring"], "BIS") --Signet of Darkhallow
    LBIS:AddItem(specRaid, "278395", LBIS.L["Ring"], "Alt") --Band of the Bound Wyrm
    LBIS:AddItem(specRaid, "278498", LBIS.L["Ring"], "Alt") --Astraea's Promise
    LBIS:AddItem(specRaid, "18403", LBIS.L["Ring"], "Alt") --Dragonslayer's Signet
    LBIS:AddItem(specRaid, "278519", LBIS.L["Ring"], "Alt") --Votive Ring
    LBIS:AddItem(specRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specRaid, "22339", LBIS.L["Ring"], "Alt") --Rune Band of Wizardry
    LBIS:AddItem(specRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specRaid, "11832", LBIS.L["Trinket"], "BIS") --Burst of Knowledge
    LBIS:AddItem(specRaid, "18468", LBIS.L["Trinket"], "BIS") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specRaid, "19288", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Blue Dragon
    LBIS:AddItem(specRaid, "18371", LBIS.L["Trinket"], "Alt") --Mindtap Talisman
    LBIS:AddItem(specRaid, "11819", LBIS.L["Trinket"], "Alt") --Second Wind
    LBIS:AddItem(specRaid, "278304", LBIS.L["Trinket"], "Alt") --Prism of Duality
    LBIS:AddItem(specRaid, "280060", LBIS.L["Trinket"], "Alt") --Lucky Shovelnose Tuft
    LBIS:AddItem(specRaid, "13382", LBIS.L["Trinket"], "Alt") --Cannonball Runner
    LBIS:AddItem(specRaid, "228166", LBIS.L["Main Hand"], "BIS") --Key to the Kingdom
    LBIS:AddItem(specRaid, "278229", LBIS.L["Main Hand"], "Alt") --Soulrip Staff
    LBIS:AddItem(specRaid, "278671", LBIS.L["Main Hand"], "Alt") --Parallax
    LBIS:AddItem(specRaid, "20069", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specRaid, "13937", LBIS.L["Main Hand"], "Alt") --Headmaster's Charge
    LBIS:AddItem(specRaid, "278664", LBIS.L["Main Hand"], "Alt") --Gallowsbough
    LBIS:AddItem(specRaid, "278226", LBIS.L["Ranged"], "BIS") --Wand of Forgotten Wails
    LBIS:AddItem(specRaid, "278667", LBIS.L["Ranged"], "Alt") --Sorrow's Reflection
    LBIS:AddItem(specRaid, "22408", LBIS.L["Ranged"], "Alt") --Ritssyn's Wand of Bad Mojo
    LBIS:AddItem(specRaid, "22254", LBIS.L["Ranged"], "Alt") --Wand of Eternal Light
    LBIS:AddItem(specRaid, "275837", LBIS.L["Ranged"], "Alt") --Felflick's Fire Flicker
    LBIS:AddItem(specRaid, "18338", LBIS.L["Ranged"], "Alt") --Wand of Arcane Potency
end
