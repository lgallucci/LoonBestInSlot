function LBIS:LoadPriestShadow()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Priest"], LBIS.L["Shadow"], LBIS.L["PreRaid"])
    local specRaid = LBIS:RegisterSpec(LBIS.L["Priest"], LBIS.L["Shadow"], LBIS.L["Raid"])

    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specPreRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specPreRaid, "1219580", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Spellblasting
    LBIS:AddEnchant(specRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specRaid, "13948", LBIS.L["Hands"]) --Enchant Gloves - Minor Haste
    LBIS:AddEnchant(specRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specRaid, "1219580", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Spellblasting

    LBIS:AddItem(specPreRaid, "22267", LBIS.L["Head"], "BIS") --Spellweaver's Turban
    LBIS:AddItem(specPreRaid, "226957", LBIS.L["Head"], "Alt") --Virtuous Cowl
    LBIS:AddItem(specPreRaid, "18727", LBIS.L["Head"], "Alt") --Crimson Felt Hat
    LBIS:AddItem(specPreRaid, "14111", LBIS.L["Head"], "Alt") --Felcloth Hood
    LBIS:AddItem(specPreRaid, "15999", LBIS.L["Head"], "Alt") --Spellpower Goggles Xtreme Plus
    LBIS:AddItem(specPreRaid, "10025", LBIS.L["Head"], "Alt") --Shadoweave Mask
    LBIS:AddItem(specPreRaid, "19050", LBIS.L["Shoulder"], "BIS") --Mantle of the Timbermaw
    LBIS:AddItem(specPreRaid, "226955", LBIS.L["Shoulder"], "Alt") --Virtuous Epaulets
    LBIS:AddItem(specPreRaid, "14112", LBIS.L["Shoulder"], "Alt") --Felcloth Shoulders
    LBIS:AddItem(specPreRaid, "18681", LBIS.L["Shoulder"], "Alt") --Burial Shawl
    LBIS:AddItem(specPreRaid, "14538", LBIS.L["Shoulder"], "Alt") --Deadwalker Mantle
    LBIS:AddItem(specPreRaid, "22412", LBIS.L["Shoulder"], "Alt") --Thuzadin Mantle
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "11623", LBIS.L["Back"], "Alt") --Spritecaster Cape
    LBIS:AddItem(specPreRaid, "18350", LBIS.L["Back"], "Alt") --Amplifying Cloak
    LBIS:AddItem(specPreRaid, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(specPreRaid, "19121", LBIS.L["Back"], "Alt") --Deep Woodlands Cloak
    LBIS:AddItem(specPreRaid, "14136", LBIS.L["Chest"], "BIS") --Robe of Winter Night
    LBIS:AddItem(specPreRaid, "13314", LBIS.L["Chest"], "Alt") --Alanna's Embrace
    LBIS:AddItem(specPreRaid, "14106", LBIS.L["Chest"], "Alt") --Felcloth Robe
    LBIS:AddItem(specPreRaid, "226960", LBIS.L["Chest"], "Alt") --Virtuous Gown
    LBIS:AddItem(specPreRaid, "18385", LBIS.L["Chest"], "Alt") --Robe of Everlasting Night
    LBIS:AddItem(specPreRaid, "11924", LBIS.L["Chest"], "Alt") --Robes of the Royal Crown
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "BIS") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "254067", LBIS.L["Wrist"], "Alt") --Netherpearl Cuffs
    LBIS:AddItem(specPreRaid, "18497", LBIS.L["Wrist"], "Alt") --Sublime Wristguards
    LBIS:AddItem(specPreRaid, "254123", LBIS.L["Wrist"], "Alt") --Runecloth Cuffs
    LBIS:AddItem(specPreRaid, "275390", LBIS.L["Wrist"], "Alt") --Shallow Bindings
    LBIS:AddItem(specPreRaid, "226953", LBIS.L["Wrist"], "Alt") --Virtuous Wraps
    LBIS:AddItem(specPreRaid, "14146", LBIS.L["Hands"], "BIS") --Gloves of Spell Mastery
    LBIS:AddItem(specPreRaid, "18407", LBIS.L["Hands"], "Alt") --Felcloth Gloves
    LBIS:AddItem(specPreRaid, "13253", LBIS.L["Hands"], "Alt") --Hands of Power
    LBIS:AddItem(specPreRaid, "226958", LBIS.L["Hands"], "Alt") --Virtuous Hands
    LBIS:AddItem(specPreRaid, "254101", LBIS.L["Hands"], "Alt") --Black Gloves
    LBIS:AddItem(specPreRaid, "21318", LBIS.L["Hands"], "Alt") --Earth Warder's Gloves
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "BIS") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "20163", LBIS.L["Waist"], "Alt") --Defiler's Cloth Girdle
    LBIS:AddItem(specPreRaid, "272393", LBIS.L["Waist"], "Alt") --Magician's Cord
    LBIS:AddItem(specPreRaid, "254087", LBIS.L["Waist"], "Alt") --Black Waistcord
    LBIS:AddItem(specPreRaid, "19090", LBIS.L["Waist"], "Alt") --Frostwolf Cloth Belt
    LBIS:AddItem(specPreRaid, "12083", LBIS.L["Waist"], "Alt") --Valconian Sash
    LBIS:AddItem(specPreRaid, "20047", LBIS.L["Waist"], "Alt") --Highlander's Cloth Girdle
    LBIS:AddItem(specPreRaid, "19094", LBIS.L["Waist"], "Alt") --Stormpike Cloth Girdle
    LBIS:AddItem(specPreRaid, "22342", LBIS.L["Legs"], "BIS") --Leggings of Torment
    LBIS:AddItem(specPreRaid, "22747", LBIS.L["Legs"], "Alt") --Outrider's Silk Leggings
    LBIS:AddItem(specPreRaid, "13170", LBIS.L["Legs"], "Alt") --Skyshroud Leggings
    LBIS:AddItem(specPreRaid, "226956", LBIS.L["Legs"], "Alt") --Virtuous Leggings
    LBIS:AddItem(specPreRaid, "14107", LBIS.L["Legs"], "Alt") --Felcloth Pants
    LBIS:AddItem(specPreRaid, "9484", LBIS.L["Legs"], "Alt") --Spellshock Leggings
    LBIS:AddItem(specPreRaid, "22752", LBIS.L["Legs"], "Alt") --Sentinel's Silk Leggings
    LBIS:AddItem(specPreRaid, "18735", LBIS.L["Feet"], "BIS") --Maleki's Footwraps
    LBIS:AddItem(specPreRaid, "275606", LBIS.L["Feet"], "Alt") --Venomspew Footpads
    LBIS:AddItem(specPreRaid, "13101", LBIS.L["Feet"], "Alt") --Wolfrunner Shoes
    LBIS:AddItem(specPreRaid, "14631", LBIS.L["Feet"], "Alt") --Necropile Boots
    LBIS:AddItem(specPreRaid, "254129", LBIS.L["Feet"], "Alt") --Ghostweave Boots
    LBIS:AddItem(specPreRaid, "254007", LBIS.L["Feet"], "Alt") --Black Slippers
    LBIS:AddItem(specPreRaid, "22403", LBIS.L["Neck"], "BIS") --Nacreous Shell Necklace
    LBIS:AddItem(specPreRaid, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(specPreRaid, "18691", LBIS.L["Neck"], "Alt") --Dark Advisor's Pendant
    LBIS:AddItem(specPreRaid, "20037", LBIS.L["Neck"], "Alt") --Arcane Crystal Pendant
    LBIS:AddItem(specPreRaid, "14558", LBIS.L["Neck"], "Alt") --Lady Maye's Pendant
    LBIS:AddItem(specPreRaid, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "BIS") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "21563", LBIS.L["Ring"], "BIS") --Don Rodrigo's Band
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "1980", LBIS.L["Ring"], "Alt") --Underworld Band
    LBIS:AddItem(specPreRaid, "17045", LBIS.L["Ring"], "Alt") --Blood of the Martyr
    LBIS:AddItem(specPreRaid, "19518", LBIS.L["Ring"], "Alt") --Advisor's Ring
    LBIS:AddItem(specPreRaid, "13392", LBIS.L["Ring"], "Alt") --The Postmaster's Seal
    LBIS:AddItem(specPreRaid, "19522", LBIS.L["Ring"], "Alt") --Lorekeeper's Ring
    LBIS:AddItem(specPreRaid, "22339", LBIS.L["Ring"], "Alt") --Rune Band of Wizardry
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "BIS") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "270276", LBIS.L["Trinket"], "BIS") --Cleansed Vilebranch Icon
    LBIS:AddItem(specPreRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specPreRaid, "13968", LBIS.L["Trinket"], "Alt") --Eye of the Beast
    LBIS:AddItem(specPreRaid, "22268", LBIS.L["Trinket"], "Alt") --Draconic Infused Emblem
    LBIS:AddItem(specPreRaid, "249469", LBIS.L["Trinket"], "Alt") --Frozen Heart of the Mountain
    LBIS:AddItem(specPreRaid, "13213", LBIS.L["Trinket"], "Alt") --Smolderweb's Eye
    LBIS:AddItem(specPreRaid, "13382", LBIS.L["Trinket"], "Alt") --Cannonball Runner
    LBIS:AddItem(specPreRaid, "20220", LBIS.L["Main Hand"], "BIS") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "20069", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "13937", LBIS.L["Main Hand"], "Alt") --Headmaster's Charge
    LBIS:AddItem(specPreRaid, "280023", LBIS.L["Main Hand"], "Alt") --Nanaya's Control Spire
    LBIS:AddItem(specPreRaid, "18534", LBIS.L["Main Hand"], "Alt") --Rod of the Ogre Magi
    LBIS:AddItem(specPreRaid, "22335", LBIS.L["Main Hand"], "Alt") --Lord Valthalak's Staff of Command
    LBIS:AddItem(specPreRaid, "20536", LBIS.L["Main Hand"], "Alt") --Soul Harvester
    LBIS:AddItem(specPreRaid, "13396", LBIS.L["Ranged"], "BIS") --Skul's Ghastly Touch
    LBIS:AddItem(specPreRaid, "13938", LBIS.L["Ranged"], "Alt") --Bonecreeper Stylus
    LBIS:AddItem(specPreRaid, "20082", LBIS.L["Ranged"], "Alt") --Woestave
    LBIS:AddItem(specPreRaid, "22408", LBIS.L["Ranged"], "Alt") --Ritssyn's Wand of Bad Mojo
    LBIS:AddItem(specPreRaid, "18761", LBIS.L["Ranged"], "Alt") --Oblivion's Touch
    LBIS:AddItem(specPreRaid, "249385", LBIS.L["Ranged"], "Alt") --Brilliant Wand

    LBIS:AddItem(specRaid, "278615", LBIS.L["Head"], "BIS") --Crown of the Hollow Queen
    LBIS:AddItem(specRaid, "278280", LBIS.L["Head"], "Alt") --Tempestwing Circlet
    LBIS:AddItem(specRaid, "279484", LBIS.L["Head"], "Alt") --Shawl of the Seventh Vision
    LBIS:AddItem(specRaid, "280924", LBIS.L["Head"], "Alt") --Crown of Conviction
    LBIS:AddItem(specRaid, "226957", LBIS.L["Head"], "Alt") --Virtuous Cowl
    LBIS:AddItem(specRaid, "22267", LBIS.L["Head"], "Alt") --Spellweaver's Turban
    LBIS:AddItem(specRaid, "278946", LBIS.L["Shoulder"], "BIS") --Deepburn Mantle
    LBIS:AddItem(specRaid, "278441", LBIS.L["Shoulder"], "Alt") --Dreamless Sky Epaulets
    LBIS:AddItem(specRaid, "226955", LBIS.L["Shoulder"], "Alt") --Virtuous Epaulets
    LBIS:AddItem(specRaid, "19050", LBIS.L["Shoulder"], "Alt") --Mantle of the Timbermaw
    LBIS:AddItem(specRaid, "280923", LBIS.L["Shoulder"], "Alt") --Mantle of Conviction
    LBIS:AddItem(specRaid, "278263", LBIS.L["Shoulder"], "Alt") --Spritewing Mantle
    LBIS:AddItem(specRaid, "278270", LBIS.L["Back"], "BIS") --Decayer's Drape
    LBIS:AddItem(specRaid, "278539", LBIS.L["Back"], "Alt") --Astral Veil
    LBIS:AddItem(specRaid, "278917", LBIS.L["Back"], "Alt") --Drape of the Black March
    LBIS:AddItem(specRaid, "272411", LBIS.L["Back"], "Alt") --Arcanoweave Cloak
    LBIS:AddItem(specRaid, "17078", LBIS.L["Back"], "Alt") --Sapphiron Drape
    LBIS:AddItem(specRaid, "18204", LBIS.L["Back"], "Alt") --Eskhandar's Pelt
    LBIS:AddItem(specRaid, "278236", LBIS.L["Chest"], "BIS") --Robe of Withered Boughs
    LBIS:AddItem(specRaid, "280919", LBIS.L["Chest"], "Alt") --Garb of Conviction
    LBIS:AddItem(specRaid, "278541", LBIS.L["Chest"], "Alt") --Vest of Unshackled Beasts
    LBIS:AddItem(specRaid, "278964", LBIS.L["Chest"], "Alt") --Darlissa's Embrace
    LBIS:AddItem(specRaid, "14136", LBIS.L["Chest"], "Alt") --Robe of Winter Night
    LBIS:AddItem(specRaid, "13314", LBIS.L["Chest"], "Alt") --Alanna's Embrace
    LBIS:AddItem(specRaid, "280208", LBIS.L["Wrist"], "BIS") --Bracers of the Unmade King
    LBIS:AddItem(specRaid, "278210", LBIS.L["Wrist"], "Alt") --Moonwake Bands
    LBIS:AddItem(specRaid, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(specRaid, "18497", LBIS.L["Wrist"], "Alt") --Sublime Wristguards
    LBIS:AddItem(specRaid, "254067", LBIS.L["Wrist"], "Alt") --Netherpearl Cuffs
    LBIS:AddItem(specRaid, "278505", LBIS.L["Wrist"], "Alt") --Shackles of Lost Sisters
    LBIS:AddItem(specRaid, "278971", LBIS.L["Hands"], "BIS") --Gloves of Distant Self
    LBIS:AddItem(specRaid, "278413", LBIS.L["Hands"], "Alt") --Mirewoven Mitts
    LBIS:AddItem(specRaid, "14146", LBIS.L["Hands"], "Alt") --Gloves of Spell Mastery
    LBIS:AddItem(specRaid, "278923", LBIS.L["Hands"], "Alt") --Grips of Tortured Worlds
    LBIS:AddItem(specRaid, "280920", LBIS.L["Hands"], "Alt") --Gloves of Conviction
    LBIS:AddItem(specRaid, "18407", LBIS.L["Hands"], "Alt") --Felcloth Gloves
    LBIS:AddItem(specRaid, "18405", LBIS.L["Waist"], "BIS") --Belt of the Archmage
    LBIS:AddItem(specRaid, "278428", LBIS.L["Waist"], "Alt") --Cincture of Possession
    LBIS:AddItem(specRaid, "20047", LBIS.L["Waist"], "Alt") --Highlander's Cloth Girdle
    LBIS:AddItem(specRaid, "20163", LBIS.L["Waist"], "Alt") --Defiler's Cloth Girdle
    LBIS:AddItem(specRaid, "278659", LBIS.L["Waist"], "Alt") --Webwoven Sash
    LBIS:AddItem(specRaid, "278986", LBIS.L["Waist"], "Alt") --Defiance Waistcord
    LBIS:AddItem(specRaid, "279495", LBIS.L["Legs"], "BIS") --Leggings of Overwhelming Power
    LBIS:AddItem(specRaid, "278934", LBIS.L["Legs"], "Alt") --Dreadspun Legwraps
    LBIS:AddItem(specRaid, "278389", LBIS.L["Legs"], "Alt") --Wildweave Pants
    LBIS:AddItem(specRaid, "278970", LBIS.L["Legs"], "Alt") --Legwraps of Gathering Flame
    LBIS:AddItem(specRaid, "278520", LBIS.L["Legs"], "Alt") --Moonscribe Trousers
    LBIS:AddItem(specRaid, "280922", LBIS.L["Legs"], "Alt") --Pants of Conviction
    LBIS:AddItem(specRaid, "278463", LBIS.L["Feet"], "BIS") --Shriekstep Slippers
    LBIS:AddItem(specRaid, "278501", LBIS.L["Feet"], "Alt") --Blackthorne Boots
    LBIS:AddItem(specRaid, "280921", LBIS.L["Feet"], "Alt") --Treads of Conviction
    LBIS:AddItem(specRaid, "278455", LBIS.L["Feet"], "Alt") --Footwraps of Serenity
    LBIS:AddItem(specRaid, "278976", LBIS.L["Feet"], "Alt") --Footpads of Final Judgment
    LBIS:AddItem(specRaid, "278254", LBIS.L["Feet"], "Alt") --Footwraps of the Fallen Watch
    LBIS:AddItem(specRaid, "278495", LBIS.L["Neck"], "BIS") --King's Covenant
    LBIS:AddItem(specRaid, "278546", LBIS.L["Neck"], "Alt") --Shockseed Amulet
    LBIS:AddItem(specRaid, "18404", LBIS.L["Neck"], "Alt") --Onyxia Tooth Pendant
    LBIS:AddItem(specRaid, "18691", LBIS.L["Neck"], "Alt") --Dark Advisor's Pendant
    LBIS:AddItem(specRaid, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(specRaid, "22403", LBIS.L["Neck"], "Alt") --Nacreous Shell Necklace
    LBIS:AddItem(specRaid, "278981", LBIS.L["Ring"], "BIS") --Signet of Darkhallow
    LBIS:AddItem(specRaid, "21563", LBIS.L["Ring"], "BIS") --Don Rodrigo's Band
    LBIS:AddItem(specRaid, "278395", LBIS.L["Ring"], "Alt") --Band of the Bound Wyrm
    LBIS:AddItem(specRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specRaid, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(specRaid, "18403", LBIS.L["Ring"], "Alt") --Dragonslayer's Signet
    LBIS:AddItem(specRaid, "278311", LBIS.L["Ring"], "Alt") --Ring of Last Light
    LBIS:AddItem(specRaid, "22339", LBIS.L["Ring"], "Alt") --Rune Band of Wizardry
    LBIS:AddItem(specRaid, "278921", LBIS.L["Ring"], "Alt") --Ring of Violet Diamonds
    LBIS:AddItem(specRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specRaid, "278304", LBIS.L["Trinket"], "BIS") --Prism of Duality
    LBIS:AddItem(specRaid, "270276", LBIS.L["Trinket"], "BIS") --Cleansed Vilebranch Icon
    LBIS:AddItem(specRaid, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(specRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specRaid, "13968", LBIS.L["Trinket"], "Alt") --Eye of the Beast
    LBIS:AddItem(specRaid, "22268", LBIS.L["Trinket"], "Alt") --Draconic Infused Emblem
    LBIS:AddItem(specRaid, "219345", LBIS.L["Trinket"], "Alt") --Infernal Lasso
    LBIS:AddItem(specRaid, "278229", LBIS.L["Main Hand"], "BIS") --Soulrip Staff
    LBIS:AddItem(specRaid, "228166", LBIS.L["Main Hand"], "Alt") --Key to the Kingdom
    LBIS:AddItem(specRaid, "20220", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specRaid, "278671", LBIS.L["Main Hand"], "Alt") --Parallax
    LBIS:AddItem(specRaid, "13937", LBIS.L["Main Hand"], "Alt") --Headmaster's Charge
    LBIS:AddItem(specRaid, "18534", LBIS.L["Main Hand"], "Alt") --Rod of the Ogre Magi
    LBIS:AddItem(specRaid, "278226", LBIS.L["Ranged"], "BIS") --Wand of Forgotten Wails
    LBIS:AddItem(specRaid, "278667", LBIS.L["Ranged"], "Alt") --Sorrow's Reflection
    LBIS:AddItem(specRaid, "13396", LBIS.L["Ranged"], "Alt") --Skul's Ghastly Touch
    LBIS:AddItem(specRaid, "13938", LBIS.L["Ranged"], "Alt") --Bonecreeper Stylus
    LBIS:AddItem(specRaid, "20082", LBIS.L["Ranged"], "Alt") --Woestave
    LBIS:AddItem(specRaid, "22408", LBIS.L["Ranged"], "Alt") --Ritssyn's Wand of Bad Mojo
end
