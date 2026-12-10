function LBIS:LoadDruidBear()
    local spec0 = LBIS:RegisterSpec(LBIS.L["Druid"], LBIS.L["Bear"], "0", "https://www.wowhead.com/forever/guide/classes/druid/feral/bis-gear-tank")

    LBIS:AddEnchant(spec0, "15400", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (Stamina)
    LBIS:AddEnchant(spec0, "15397", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (Strength)
    LBIS:AddEnchant(spec0, "22599", LBIS.L["Shoulder"]) --Chromatic Mantle of the Dawn
    LBIS:AddEnchant(spec0, "1249060", LBIS.L["Neck"]) --Enchant Necklace - Deflection
    LBIS:AddEnchant(spec0, "1249019", LBIS.L["Neck"]) --Enchant Necklace - Strength
    LBIS:AddEnchant(spec0, "20015", LBIS.L["Back"]) --Enchant Cloak - Superior Defense
    LBIS:AddEnchant(spec0, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(spec0, "19057", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Rugged Armor Kit
    LBIS:AddEnchant(spec0, "20026", LBIS.L["Chest"]) --Enchant Chest - Major Stamina
    LBIS:AddEnchant(spec0, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(spec0, "1254772", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Forceful Rugged Armor Kit
    LBIS:AddEnchant(spec0, "1248665", LBIS.L["Wrist"]) --Enchant Bracer - Superior Deflection
    LBIS:AddEnchant(spec0, "20011", LBIS.L["Wrist"]) --Enchant Bracer - Superior Stamina
    LBIS:AddEnchant(spec0, "20010", LBIS.L["Wrist"]) --Enchant Bracer - Superior Strength
    LBIS:AddEnchant(spec0, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(spec0, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(spec0, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed
    LBIS:AddEnchant(spec0, "1248760", LBIS.L["Two Hand"]) --Enchant Weapon - Recovery
    LBIS:AddEnchant(spec0, "27837", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Agility
    LBIS:AddEnchant(spec0, "20034", LBIS.L["Two Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(spec0, "20030", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Superior Impact
    LBIS:AddEnchant(spec0, "7218", LBIS.L["Two Hand"]) --Iron Counterweight
    LBIS:AddEnchant(spec0, "6296", LBIS.L["Two Hand"]) --Fiery Blaze Enchantment

    LBIS:AddItem(spec0, "226801", LBIS.L["Head"], "BIS") --Feralheart Faceguard
    LBIS:AddItem(spec0, "252485", LBIS.L["Head"], "Alt") --Warbear Helm
    LBIS:AddItem(spec0, "13404", LBIS.L["Head"], "Alt") --Mask of the Unforgiven
    LBIS:AddItem(spec0, "226798", LBIS.L["Shoulder"], "BIS") --Feralheart Pauldrons
    LBIS:AddItem(spec0, "10783", LBIS.L["Shoulder"], "Alt") --Atal'ai Spaulders
    LBIS:AddItem(spec0, "12927", LBIS.L["Shoulder"], "Alt") --Truestrike Shoulders
    LBIS:AddItem(spec0, "272415", LBIS.L["Back"], "BIS") --Stalwart Cloak
    LBIS:AddItem(spec0, "272414", LBIS.L["Back"], "BIS") --Howler's Furs
    LBIS:AddItem(spec0, "18413", LBIS.L["Back"], "Alt") --Cloak of Warding
    LBIS:AddItem(spec0, "226804", LBIS.L["Chest"], "BIS") --Feralheart Armor
    LBIS:AddItem(spec0, "252484", LBIS.L["Chest"], "BIS") --Timbermaw Tunic
    LBIS:AddItem(spec0, "13378", LBIS.L["Chest"], "Alt") --Songbird Blouse
    LBIS:AddItem(spec0, "226796", LBIS.L["Wrist"], "BIS") --Feralheart Wristguards
    LBIS:AddItem(spec0, "12966", LBIS.L["Wrist"], "Alt") --Blackmist Armguards
    LBIS:AddItem(spec0, "13258", LBIS.L["Hands"], "BIS") --Slaghide Gauntlets
    LBIS:AddItem(spec0, "252549", LBIS.L["Hands"], "Alt") --Warden's Leather Gauntlets
    LBIS:AddItem(spec0, "226802", LBIS.L["Hands"], "Alt") --Feralheart Grips
    LBIS:AddItem(spec0, "287040", LBIS.L["Waist"], "BIS") --Dinosaur Hide Belt
    LBIS:AddItem(spec0, "252475", LBIS.L["Waist"], "Alt") --Warden's Leather Waistguard
    LBIS:AddItem(spec0, "13252", LBIS.L["Waist"], "Alt") --Cloudrunner Girdle
    LBIS:AddItem(spec0, "226797", LBIS.L["Waist"], "Alt") --Feralheart Waistguard
    LBIS:AddItem(spec0, "226789", LBIS.L["Waist"], "Alt") --Feralheart Girdle
    LBIS:AddItem(spec0, "226799", LBIS.L["Legs"], "BIS") --Feralheart Legguards
    LBIS:AddItem(spec0, "22741", LBIS.L["Legs"], "Alt") --Outrider's Lizardhide Pants
    LBIS:AddItem(spec0, "22750", LBIS.L["Legs"], "Alt") --Sentinel's Lizardhide Pants
    LBIS:AddItem(spec0, "15065", LBIS.L["Legs"], "Alt") --Warbear Woolies
    LBIS:AddItem(spec0, "226803", LBIS.L["Feet"], "BIS") --Feralheart Treads
    LBIS:AddItem(spec0, "252470", LBIS.L["Feet"], "Alt") --Warden's Leather Boots
    LBIS:AddItem(spec0, "22472", LBIS.L["Feet"], "Alt") --Boots of Ferocity
    LBIS:AddItem(spec0, "275736", LBIS.L["Neck"], "BIS") --Horn of Ve'han
    LBIS:AddItem(spec0, "19491", LBIS.L["Neck"], "BIS") --Amulet of the Darkmoon
    LBIS:AddItem(spec0, "22150", LBIS.L["Neck"], "Alt") --Beads of Ogre Might
    LBIS:AddItem(spec0, "15855", LBIS.L["Ring"], "BIS") --Ring of Protection
    LBIS:AddItem(spec0, "260216", LBIS.L["Ring"], "BIS") --Ouroboros Ring
    LBIS:AddItem(spec0, "12544", LBIS.L["Ring"], "BIS") --Thrall's Resolve
    LBIS:AddItem(spec0, "13373", LBIS.L["Ring"], "Alt") --Band of Flesh
    LBIS:AddItem(spec0, "11669", LBIS.L["Ring"], "Alt") --Naglering
    LBIS:AddItem(spec0, "19325", LBIS.L["Ring"], "Alt") --Don Julio's Band
    LBIS:AddItem(spec0, "272408", LBIS.L["Ring"], "Alt") --Cutthroat's Signet
    LBIS:AddItem(spec0, "272437", LBIS.L["Trinket"], "BIS") --Adaptive Combat Assistant
    LBIS:AddItem(spec0, "20072", LBIS.L["Trinket"], "Alt") --Defiler's Talisman
    LBIS:AddItem(spec0, "20071", LBIS.L["Trinket"], "Alt") --Talisman of Arathor
    LBIS:AddItem(spec0, "10418", LBIS.L["Trinket"], "Alt") --Glimmering Mithril Insignia
    LBIS:AddItem(spec0, "13966", LBIS.L["Trinket"], "Alt") --Mark of Tyranny
    LBIS:AddItem(spec0, "18370", LBIS.L["Trinket"], "Alt") --Vigilance Charm
    LBIS:AddItem(spec0, "14557", LBIS.L["Trinket"], "Alt") --The Lion Horn of Stormwind
    LBIS:AddItem(spec0, "22321", LBIS.L["Trinket"], "Alt") --Heart of Wyrmthalak
    LBIS:AddItem(spec0, "270275", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Medallion
    LBIS:AddItem(spec0, "19120", LBIS.L["Trinket"], "Alt") --Rune of the Guard Captain
    LBIS:AddItem(spec0, "9449", LBIS.L["Two Hand"], "BIS") --Manual Crowd Pummeler
    LBIS:AddItem(spec0, "18531", LBIS.L["Two Hand"], "BIS") --Unyielding Maul
    LBIS:AddItem(spec0, "280059", LBIS.L["Two Hand"], "BIS") --Tuskblade Halberd
    LBIS:AddItem(spec0, "11809", LBIS.L["Two Hand"], "BIS") --Flame Wrath
    LBIS:AddItem(spec0, "19323", LBIS.L["Two Hand"], "Alt") --The Unstoppable Force
    LBIS:AddItem(spec0, "23198", LBIS.L["Ranged"], "BIS") --Idol of Brutality
    LBIS:AddItem(spec0, "272428", LBIS.L["Ranged"], "BIS") --Enraged Idol
end
