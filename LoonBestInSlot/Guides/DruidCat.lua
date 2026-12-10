function LBIS:LoadDruidCat()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Druid"], LBIS.L["Cat"], "PreRaid", "https://www.wowhead.com/forever/guide/classes/druid/feral/bis-gear-dps")

    LBIS:AddEnchant(specPreRaid, "20030", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Superior Impact
    LBIS:AddEnchant(specPreRaid, "15402", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(specPreRaid, "22840", LBIS.L["Head"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specPreRaid, "15400", LBIS.L["Head"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(specPreRaid, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(specPreRaid, "1249019", LBIS.L["Neck"]) --Enchant Necklace - Strength
    LBIS:AddEnchant(specPreRaid, "22599", LBIS.L["Shoulder"]) --Chromatic Mantle of the Dawn
    LBIS:AddEnchant(specPreRaid, "22597", LBIS.L["Shoulder"]) --Nature Mantle of the Dawn
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "13882", LBIS.L["Back"]) --Enchant Cloak - Lesser Agility
    LBIS:AddEnchant(specPreRaid, "20015", LBIS.L["Back"]) --Enchant Cloak - Superior Defense
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "13941", LBIS.L["Chest"]) --Enchant Chest - Stats
    LBIS:AddEnchant(specPreRaid, "19057", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"]) --Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(specPreRaid, "1248500", LBIS.L["Wrist"]) --Enchant Bracer - Greater Agility
    LBIS:AddEnchant(specPreRaid, "20011", LBIS.L["Wrist"]) --Enchant Bracer - Superior Stamina
    LBIS:AddEnchant(specPreRaid, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(specPreRaid, "13815", LBIS.L["Hands"]) --Enchant Gloves - Agility
    LBIS:AddEnchant(specPreRaid, "1254772", LBIS.L["Legs"]) --Forceful Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility
    LBIS:AddEnchant(specPreRaid, "13935", LBIS.L["Feet"]) --Enchant Boots - Agility
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed

    LBIS:AddItem(specPreRaid, "226792", LBIS.L["Head"], "BIS") --Feralheart Cap
    LBIS:AddItem(specPreRaid, "279253", LBIS.L["Head"], "Alt") --Outlaw's Collar
    LBIS:AddItem(specPreRaid, "12587", LBIS.L["Head"], "Alt") --Eye of Rend
    LBIS:AddItem(specPreRaid, "15439", LBIS.L["Head"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(specPreRaid, "11925", LBIS.L["Head"], "Alt") --Ghostshroud
    LBIS:AddItem(specPreRaid, "11735", LBIS.L["Head"], "Alt") --Ragefury Eyepatch
    LBIS:AddItem(specPreRaid, "13404", LBIS.L["Head"], "Alt") --Mask of the Unforgiven
    LBIS:AddItem(specPreRaid, "271955", LBIS.L["Shoulder"], "BIS") --Theramore Pauldrons
    LBIS:AddItem(specPreRaid, "20059", LBIS.L["Shoulder"], "Alt") --Highlander's Leather Shoulders
    LBIS:AddItem(specPreRaid, "22241", LBIS.L["Shoulder"], "Alt") --Dark Warder's Pauldrons
    LBIS:AddItem(specPreRaid, "10263", LBIS.L["Shoulder"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(specPreRaid, "14503", LBIS.L["Shoulder"], "Alt") --Death's Clutch
    LBIS:AddItem(specPreRaid, "226790", LBIS.L["Shoulder"], "Alt") --Feralheart Epaulets
    LBIS:AddItem(specPreRaid, "19058", LBIS.L["Shoulder"], "Alt") --Golden Mantle of the Dawn
    LBIS:AddItem(specPreRaid, "11874", LBIS.L["Shoulder"], "Alt") --Clouddrift Mantle
    LBIS:AddItem(specPreRaid, "13340", LBIS.L["Back"], "BIS") --Cape of the Black Baron
    LBIS:AddItem(specPreRaid, "11626", LBIS.L["Back"], "Alt") --Blackveil Cape
    LBIS:AddItem(specPreRaid, "272414", LBIS.L["Back"], "Alt") --Howler's Furs
    LBIS:AddItem(specPreRaid, "20073", LBIS.L["Back"], "Alt") --Cloak of the Honor Guard
    LBIS:AddItem(specPreRaid, "10267", LBIS.L["Back"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(specPreRaid, "22269", LBIS.L["Back"], "Alt") --Shadow Prowler's Cloak
    LBIS:AddItem(specPreRaid, "22337", LBIS.L["Back"], "Alt") --Shroud of Domination
    LBIS:AddItem(specPreRaid, "252484", LBIS.L["Chest"], "BIS") --Timbermaw Tunic
    LBIS:AddItem(specPreRaid, "252483", LBIS.L["Chest"], "Alt") --Dawn Armor
    LBIS:AddItem(specPreRaid, "226795", LBIS.L["Chest"], "Alt") --Feralheart Tunic
    LBIS:AddItem(specPreRaid, "10264", LBIS.L["Chest"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(specPreRaid, "287020", LBIS.L["Chest"], "Alt") --Defias Enforcer's Chest
    LBIS:AddItem(specPreRaid, "13944", LBIS.L["Chest"], "Alt") --Tombstone Breastplate
    LBIS:AddItem(specPreRaid, "22274", LBIS.L["Chest"], "Alt") --Grizzled Pelt
    LBIS:AddItem(specPreRaid, "19587", LBIS.L["Wrist"], "BIS") --Forest Stalker's Bracers
    LBIS:AddItem(specPreRaid, "270124", LBIS.L["Wrist"], "Alt") --Warpwood Bracers
    LBIS:AddItem(specPreRaid, "10256", LBIS.L["Wrist"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(specPreRaid, "18375", LBIS.L["Wrist"], "Alt") --Bracers of the Eclipse
    LBIS:AddItem(specPreRaid, "13120", LBIS.L["Wrist"], "Alt") --Deepfury Bracers
    LBIS:AddItem(specPreRaid, "22204", LBIS.L["Wrist"], "Alt") --Wristguards of Renown
    LBIS:AddItem(specPreRaid, "226788", LBIS.L["Wrist"], "Alt") --Feralheart Bands
    LBIS:AddItem(specPreRaid, "271948", LBIS.L["Hands"], "BIS") --Theramore Gloves
    LBIS:AddItem(specPreRaid, "19049", LBIS.L["Hands"], "Alt") --Timbermaw Brawlers
    LBIS:AddItem(specPreRaid, "10260", LBIS.L["Hands"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(specPreRaid, "260211", LBIS.L["Hands"], "Alt") --Panic Hands
    LBIS:AddItem(specPreRaid, "272396", LBIS.L["Waist"], "BIS") --Shifter's Belt
    LBIS:AddItem(specPreRaid, "19044", LBIS.L["Waist"], "Alt") --Might of the Timbermaw
    LBIS:AddItem(specPreRaid, "13252", LBIS.L["Waist"], "Alt") --Cloudrunner Girdle
    LBIS:AddItem(specPreRaid, "252474", LBIS.L["Waist"], "Alt") --Skulker's Leather Waistguard
    LBIS:AddItem(specPreRaid, "10259", LBIS.L["Waist"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(specPreRaid, "15065", LBIS.L["Legs"], "BIS") --Warbear Woolies
    LBIS:AddItem(specPreRaid, "22740", LBIS.L["Legs"], "Alt") --Outrider's Leather Pants
    LBIS:AddItem(specPreRaid, "18736", LBIS.L["Legs"], "Alt") --Plaguehound Leggings
    LBIS:AddItem(specPreRaid, "10152", LBIS.L["Legs"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(specPreRaid, "12553", LBIS.L["Feet"], "BIS") --Swiftwalker Boots
    LBIS:AddItem(specPreRaid, "15435", LBIS.L["Feet"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(specPreRaid, "18506", LBIS.L["Feet"], "Alt") --Mongoose Boots
    LBIS:AddItem(specPreRaid, "12470", LBIS.L["Feet"], "Alt") --Sandstalker Ankleguards
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "BIS") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "Alt") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "12048", LBIS.L["Neck"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(specPreRaid, "22340", LBIS.L["Neck"], "Alt") --Pendant of Celerity
    LBIS:AddItem(specPreRaid, "13089", LBIS.L["Neck"], "Alt") --Skibi's Pendant
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "BIS") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "19514", LBIS.L["Ring"], "Alt") --Protector's Band
    LBIS:AddItem(specPreRaid, "19510", LBIS.L["Ring"], "Alt") --Legionnaire's Band
    LBIS:AddItem(specPreRaid, "12017", LBIS.L["Ring"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(specPreRaid, "22255", LBIS.L["Ring"], "Alt") --Magma Forged Band
    LBIS:AddItem(specPreRaid, "2246", LBIS.L["Ring"], "Alt") --Myrmidon's Signet
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "BIS") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "280065", LBIS.L["Trinket"], "BIS") --Behemoth Bones
    LBIS:AddItem(specPreRaid, "280071", LBIS.L["Trinket"], "Alt") --Flamebreak Talisman
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "Alt") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specPreRaid, "270275", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Medallion
    LBIS:AddItem(specPreRaid, "19120", LBIS.L["Trinket"], "Alt") --Rune of the Guard Captain
    LBIS:AddItem(specPreRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "280032", LBIS.L["Trinket"], "Alt") --Bolt's Charged Eyeball
    LBIS:AddItem(specPreRaid, "260205", LBIS.L["Trinket"], "Alt") --Highborne Research Tablet
    LBIS:AddItem(specPreRaid, "249470", LBIS.L["Trinket"], "Alt") --Molten Heart of the Mountain
    LBIS:AddItem(specPreRaid, "19323", LBIS.L["Two Hand"], "BIS") --The Unstoppable Force
    LBIS:AddItem(specPreRaid, "250619", LBIS.L["Two Hand"], "Alt") --Legionite Glaive
    LBIS:AddItem(specPreRaid, "19106", LBIS.L["Two Hand"], "Alt") --Ice Barbed Spear
    LBIS:AddItem(specPreRaid, "18420", LBIS.L["Two Hand"], "Alt") --Bonecrusher
    LBIS:AddItem(specPreRaid, "279910", LBIS.L["Two Hand"], "Alt") --Beastslayer's Trident
    LBIS:AddItem(specPreRaid, "220606", LBIS.L["Ranged"], "BIS") --Idol of the Dream
    LBIS:AddItem(specPreRaid, "22397", LBIS.L["Ranged"], "Alt") --Idol of Ferocity
    LBIS:AddItem(specPreRaid, "272427", LBIS.L["Ranged"], "Alt") --Howling Idol
end
