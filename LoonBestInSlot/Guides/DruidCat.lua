function LBIS:LoadDruidCat()
    local spec0 = LBIS:RegisterSpec(LBIS.L["Druid"], LBIS.L["Cat"], "0", "https://www.wowhead.com/forever/guide/classes/druid/feral/bis-gear-dps")

    LBIS:AddEnchant(spec0, "20030", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Superior Impact
    LBIS:AddEnchant(spec0, "15402", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(spec0, "22840", LBIS.L["Head"]) --Arcanum of Rapidity
    LBIS:AddEnchant(spec0, "15400", LBIS.L["Head"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(spec0, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(spec0, "1249019", LBIS.L["Neck"]) --Enchant Necklace - Strength
    LBIS:AddEnchant(spec0, "22599", LBIS.L["Shoulder"]) --Chromatic Mantle of the Dawn
    LBIS:AddEnchant(spec0, "22597", LBIS.L["Shoulder"]) --Nature Mantle of the Dawn
    LBIS:AddEnchant(spec0, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(spec0, "13882", LBIS.L["Back"]) --Enchant Cloak - Lesser Agility
    LBIS:AddEnchant(spec0, "20015", LBIS.L["Back"]) --Enchant Cloak - Superior Defense
    LBIS:AddEnchant(spec0, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(spec0, "13941", LBIS.L["Chest"]) --Enchant Chest - Stats
    LBIS:AddEnchant(spec0, "19057", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"]) --Rugged Armor Kit
    LBIS:AddEnchant(spec0, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(spec0, "1248500", LBIS.L["Wrist"]) --Enchant Bracer - Greater Agility
    LBIS:AddEnchant(spec0, "20011", LBIS.L["Wrist"]) --Enchant Bracer - Superior Stamina
    LBIS:AddEnchant(spec0, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(spec0, "13815", LBIS.L["Hands"]) --Enchant Gloves - Agility
    LBIS:AddEnchant(spec0, "1254772", LBIS.L["Legs"]) --Forceful Rugged Armor Kit
    LBIS:AddEnchant(spec0, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility
    LBIS:AddEnchant(spec0, "13935", LBIS.L["Feet"]) --Enchant Boots - Agility
    LBIS:AddEnchant(spec0, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed

    LBIS:AddItem(spec0, "226792", LBIS.L["Head"], "BIS") --Feralheart Cap
    LBIS:AddItem(spec0, "279253", LBIS.L["Head"], "Alt") --Outlaw's Collar
    LBIS:AddItem(spec0, "12587", LBIS.L["Head"], "Alt") --Eye of Rend
    LBIS:AddItem(spec0, "15439", LBIS.L["Head"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(spec0, "11925", LBIS.L["Head"], "Alt") --Ghostshroud
    LBIS:AddItem(spec0, "11735", LBIS.L["Head"], "Alt") --Ragefury Eyepatch
    LBIS:AddItem(spec0, "13404", LBIS.L["Head"], "Alt") --Mask of the Unforgiven
    LBIS:AddItem(spec0, "271955", LBIS.L["Shoulder"], "BIS") --Theramore Pauldrons
    LBIS:AddItem(spec0, "20059", LBIS.L["Shoulder"], "Alt") --Highlander's Leather Shoulders
    LBIS:AddItem(spec0, "22241", LBIS.L["Shoulder"], "Alt") --Dark Warder's Pauldrons
    LBIS:AddItem(spec0, "10263", LBIS.L["Shoulder"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(spec0, "14503", LBIS.L["Shoulder"], "Alt") --Death's Clutch
    LBIS:AddItem(spec0, "226790", LBIS.L["Shoulder"], "Alt") --Feralheart Epaulets
    LBIS:AddItem(spec0, "19058", LBIS.L["Shoulder"], "Alt") --Golden Mantle of the Dawn
    LBIS:AddItem(spec0, "11874", LBIS.L["Shoulder"], "Alt") --Clouddrift Mantle
    LBIS:AddItem(spec0, "13340", LBIS.L["Back"], "BIS") --Cape of the Black Baron
    LBIS:AddItem(spec0, "11626", LBIS.L["Back"], "Alt") --Blackveil Cape
    LBIS:AddItem(spec0, "272414", LBIS.L["Back"], "Alt") --Howler's Furs
    LBIS:AddItem(spec0, "20073", LBIS.L["Back"], "Alt") --Cloak of the Honor Guard
    LBIS:AddItem(spec0, "10267", LBIS.L["Back"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(spec0, "22269", LBIS.L["Back"], "Alt") --Shadow Prowler's Cloak
    LBIS:AddItem(spec0, "22337", LBIS.L["Back"], "Alt") --Shroud of Domination
    LBIS:AddItem(spec0, "252484", LBIS.L["Chest"], "BIS") --Timbermaw Tunic
    LBIS:AddItem(spec0, "252483", LBIS.L["Chest"], "Alt") --Dawn Armor
    LBIS:AddItem(spec0, "226795", LBIS.L["Chest"], "Alt") --Feralheart Tunic
    LBIS:AddItem(spec0, "10264", LBIS.L["Chest"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(spec0, "287020", LBIS.L["Chest"], "Alt") --Defias Enforcer's Chest
    LBIS:AddItem(spec0, "13944", LBIS.L["Chest"], "Alt") --Tombstone Breastplate
    LBIS:AddItem(spec0, "22274", LBIS.L["Chest"], "Alt") --Grizzled Pelt
    LBIS:AddItem(spec0, "19587", LBIS.L["Wrist"], "BIS") --Forest Stalker's Bracers
    LBIS:AddItem(spec0, "270124", LBIS.L["Wrist"], "Alt") --Warpwood Bracers
    LBIS:AddItem(spec0, "10256", LBIS.L["Wrist"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(spec0, "18375", LBIS.L["Wrist"], "Alt") --Bracers of the Eclipse
    LBIS:AddItem(spec0, "13120", LBIS.L["Wrist"], "Alt") --Deepfury Bracers
    LBIS:AddItem(spec0, "22204", LBIS.L["Wrist"], "Alt") --Wristguards of Renown
    LBIS:AddItem(spec0, "226788", LBIS.L["Wrist"], "Alt") --Feralheart Bands
    LBIS:AddItem(spec0, "271948", LBIS.L["Hands"], "BIS") --Theramore Gloves
    LBIS:AddItem(spec0, "19049", LBIS.L["Hands"], "Alt") --Timbermaw Brawlers
    LBIS:AddItem(spec0, "10260", LBIS.L["Hands"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(spec0, "260211", LBIS.L["Hands"], "Alt") --Panic Hands
    LBIS:AddItem(spec0, "272396", LBIS.L["Waist"], "BIS") --Shifter's Belt
    LBIS:AddItem(spec0, "19044", LBIS.L["Waist"], "Alt") --Might of the Timbermaw
    LBIS:AddItem(spec0, "13252", LBIS.L["Waist"], "Alt") --Cloudrunner Girdle
    LBIS:AddItem(spec0, "252474", LBIS.L["Waist"], "Alt") --Skulker's Leather Waistguard
    LBIS:AddItem(spec0, "10259", LBIS.L["Waist"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(spec0, "15065", LBIS.L["Legs"], "BIS") --Warbear Woolies
    LBIS:AddItem(spec0, "22740", LBIS.L["Legs"], "Alt") --Outrider's Leather Pants
    LBIS:AddItem(spec0, "18736", LBIS.L["Legs"], "Alt") --Plaguehound Leggings
    LBIS:AddItem(spec0, "10152", LBIS.L["Legs"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(spec0, "12553", LBIS.L["Feet"], "BIS") --Swiftwalker Boots
    LBIS:AddItem(spec0, "15435", LBIS.L["Feet"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(spec0, "18506", LBIS.L["Feet"], "Alt") --Mongoose Boots
    LBIS:AddItem(spec0, "12470", LBIS.L["Feet"], "Alt") --Sandstalker Ankleguards
    LBIS:AddItem(spec0, "19491", LBIS.L["Neck"], "BIS") --Amulet of the Darkmoon
    LBIS:AddItem(spec0, "15411", LBIS.L["Neck"], "Alt") --Mark of Fordring
    LBIS:AddItem(spec0, "12048", LBIS.L["Neck"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(spec0, "22340", LBIS.L["Neck"], "Alt") --Pendant of Celerity
    LBIS:AddItem(spec0, "13089", LBIS.L["Neck"], "Alt") --Skibi's Pendant
    LBIS:AddItem(spec0, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(spec0, "272408", LBIS.L["Ring"], "BIS") --Cutthroat's Signet
    LBIS:AddItem(spec0, "19514", LBIS.L["Ring"], "Alt") --Protector's Band
    LBIS:AddItem(spec0, "19510", LBIS.L["Ring"], "Alt") --Legionnaire's Band
    LBIS:AddItem(spec0, "12017", LBIS.L["Ring"], "Alt") --"of the Tiger" Greens
    LBIS:AddItem(spec0, "22255", LBIS.L["Ring"], "Alt") --Magma Forged Band
    LBIS:AddItem(spec0, "2246", LBIS.L["Ring"], "Alt") --Myrmidon's Signet
    LBIS:AddItem(spec0, "13965", LBIS.L["Trinket"], "BIS") --Blackhand's Breadth
    LBIS:AddItem(spec0, "280065", LBIS.L["Trinket"], "BIS") --Behemoth Bones
    LBIS:AddItem(spec0, "280071", LBIS.L["Trinket"], "Alt") --Flamebreak Talisman
    LBIS:AddItem(spec0, "22321", LBIS.L["Trinket"], "Alt") --Heart of Wyrmthalak
    LBIS:AddItem(spec0, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(spec0, "270275", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Medallion
    LBIS:AddItem(spec0, "19120", LBIS.L["Trinket"], "Alt") --Rune of the Guard Captain
    LBIS:AddItem(spec0, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(spec0, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(spec0, "280032", LBIS.L["Trinket"], "Alt") --Bolt's Charged Eyeball
    LBIS:AddItem(spec0, "260205", LBIS.L["Trinket"], "Alt") --Highborne Research Tablet
    LBIS:AddItem(spec0, "249470", LBIS.L["Trinket"], "Alt") --Molten Heart of the Mountain
    LBIS:AddItem(spec0, "19323", LBIS.L["Two Hand"], "BIS") --The Unstoppable Force
    LBIS:AddItem(spec0, "250619", LBIS.L["Two Hand"], "Alt") --Legionite Glaive
    LBIS:AddItem(spec0, "19106", LBIS.L["Two Hand"], "Alt") --Ice Barbed Spear
    LBIS:AddItem(spec0, "18420", LBIS.L["Two Hand"], "Alt") --Bonecrusher
    LBIS:AddItem(spec0, "279910", LBIS.L["Two Hand"], "Alt") --Beastslayer's Trident
    LBIS:AddItem(spec0, "220606", LBIS.L["Ranged"], "BIS") --Idol of the Dream
    LBIS:AddItem(spec0, "22397", LBIS.L["Ranged"], "Alt") --Idol of Ferocity
    LBIS:AddItem(spec0, "272427", LBIS.L["Ranged"], "Alt") --Howling Idol
end
