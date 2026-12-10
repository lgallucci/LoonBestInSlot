function LBIS:LoadDruidBear()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Druid"], LBIS.L["Bear"], "PreRaid", "https://www.wowhead.com/forever/guide/classes/druid/feral/bis-gear-tank")

    LBIS:AddEnchant(specPreRaid, "15400", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (Stamina)
    LBIS:AddEnchant(specPreRaid, "15397", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (Strength)
    LBIS:AddEnchant(specPreRaid, "22599", LBIS.L["Shoulder"]) --Chromatic Mantle of the Dawn
    LBIS:AddEnchant(specPreRaid, "1249060", LBIS.L["Neck"]) --Enchant Necklace - Deflection
    LBIS:AddEnchant(specPreRaid, "1249019", LBIS.L["Neck"]) --Enchant Necklace - Strength
    LBIS:AddEnchant(specPreRaid, "20015", LBIS.L["Back"]) --Enchant Cloak - Superior Defense
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "19057", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "20026", LBIS.L["Chest"]) --Enchant Chest - Major Stamina
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "1254772", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Forceful Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1248665", LBIS.L["Wrist"]) --Enchant Bracer - Superior Deflection
    LBIS:AddEnchant(specPreRaid, "20011", LBIS.L["Wrist"]) --Enchant Bracer - Superior Stamina
    LBIS:AddEnchant(specPreRaid, "20010", LBIS.L["Wrist"]) --Enchant Bracer - Superior Strength
    LBIS:AddEnchant(specPreRaid, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(specPreRaid, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed
    LBIS:AddEnchant(specPreRaid, "1248760", LBIS.L["Two Hand"]) --Enchant Weapon - Recovery
    LBIS:AddEnchant(specPreRaid, "27837", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Agility
    LBIS:AddEnchant(specPreRaid, "20034", LBIS.L["Two Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(specPreRaid, "20030", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Superior Impact
    LBIS:AddEnchant(specPreRaid, "7218", LBIS.L["Two Hand"]) --Iron Counterweight
    LBIS:AddEnchant(specPreRaid, "6296", LBIS.L["Two Hand"]) --Fiery Blaze Enchantment

    LBIS:AddItem(specPreRaid, "226801", LBIS.L["Head"], "BIS") --Feralheart Faceguard
    LBIS:AddItem(specPreRaid, "252485", LBIS.L["Head"], "Alt") --Warbear Helm
    LBIS:AddItem(specPreRaid, "13404", LBIS.L["Head"], "Alt") --Mask of the Unforgiven
    LBIS:AddItem(specPreRaid, "226798", LBIS.L["Shoulder"], "BIS") --Feralheart Pauldrons
    LBIS:AddItem(specPreRaid, "10783", LBIS.L["Shoulder"], "Alt") --Atal'ai Spaulders
    LBIS:AddItem(specPreRaid, "12927", LBIS.L["Shoulder"], "Alt") --Truestrike Shoulders
    LBIS:AddItem(specPreRaid, "272415", LBIS.L["Back"], "BIS") --Stalwart Cloak
    LBIS:AddItem(specPreRaid, "272414", LBIS.L["Back"], "BIS") --Howler's Furs
    LBIS:AddItem(specPreRaid, "18413", LBIS.L["Back"], "Alt") --Cloak of Warding
    LBIS:AddItem(specPreRaid, "226804", LBIS.L["Chest"], "BIS") --Feralheart Armor
    LBIS:AddItem(specPreRaid, "252484", LBIS.L["Chest"], "BIS") --Timbermaw Tunic
    LBIS:AddItem(specPreRaid, "13378", LBIS.L["Chest"], "Alt") --Songbird Blouse
    LBIS:AddItem(specPreRaid, "226796", LBIS.L["Wrist"], "BIS") --Feralheart Wristguards
    LBIS:AddItem(specPreRaid, "12966", LBIS.L["Wrist"], "Alt") --Blackmist Armguards
    LBIS:AddItem(specPreRaid, "13258", LBIS.L["Hands"], "BIS") --Slaghide Gauntlets
    LBIS:AddItem(specPreRaid, "252549", LBIS.L["Hands"], "Alt") --Warden's Leather Gauntlets
    LBIS:AddItem(specPreRaid, "226802", LBIS.L["Hands"], "Alt") --Feralheart Grips
    LBIS:AddItem(specPreRaid, "287040", LBIS.L["Waist"], "BIS") --Dinosaur Hide Belt
    LBIS:AddItem(specPreRaid, "252475", LBIS.L["Waist"], "Alt") --Warden's Leather Waistguard
    LBIS:AddItem(specPreRaid, "13252", LBIS.L["Waist"], "Alt") --Cloudrunner Girdle
    LBIS:AddItem(specPreRaid, "226797", LBIS.L["Waist"], "Alt") --Feralheart Waistguard
    LBIS:AddItem(specPreRaid, "226789", LBIS.L["Waist"], "Alt") --Feralheart Girdle
    LBIS:AddItem(specPreRaid, "226799", LBIS.L["Legs"], "BIS") --Feralheart Legguards
    LBIS:AddItem(specPreRaid, "22741", LBIS.L["Legs"], "Alt") --Outrider's Lizardhide Pants
    LBIS:AddItem(specPreRaid, "22750", LBIS.L["Legs"], "Alt") --Sentinel's Lizardhide Pants
    LBIS:AddItem(specPreRaid, "15065", LBIS.L["Legs"], "Alt") --Warbear Woolies
    LBIS:AddItem(specPreRaid, "226803", LBIS.L["Feet"], "BIS") --Feralheart Treads
    LBIS:AddItem(specPreRaid, "252470", LBIS.L["Feet"], "Alt") --Warden's Leather Boots
    LBIS:AddItem(specPreRaid, "22472", LBIS.L["Feet"], "Alt") --Boots of Ferocity
    LBIS:AddItem(specPreRaid, "275736", LBIS.L["Neck"], "BIS") --Horn of Ve'han
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "BIS") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "22150", LBIS.L["Neck"], "Alt") --Beads of Ogre Might
    LBIS:AddItem(specPreRaid, "15855", LBIS.L["Ring"], "BIS") --Ring of Protection
    LBIS:AddItem(specPreRaid, "260216", LBIS.L["Ring"], "BIS") --Ouroboros Ring
    LBIS:AddItem(specPreRaid, "12544", LBIS.L["Ring"], "BIS") --Thrall's Resolve
    LBIS:AddItem(specPreRaid, "13373", LBIS.L["Ring"], "Alt") --Band of Flesh
    LBIS:AddItem(specPreRaid, "11669", LBIS.L["Ring"], "Alt") --Naglering
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "Alt") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "Alt") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "BIS") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "20072", LBIS.L["Trinket"], "Alt") --Defiler's Talisman
    LBIS:AddItem(specPreRaid, "20071", LBIS.L["Trinket"], "Alt") --Talisman of Arathor
    LBIS:AddItem(specPreRaid, "10418", LBIS.L["Trinket"], "Alt") --Glimmering Mithril Insignia
    LBIS:AddItem(specPreRaid, "13966", LBIS.L["Trinket"], "Alt") --Mark of Tyranny
    LBIS:AddItem(specPreRaid, "18370", LBIS.L["Trinket"], "Alt") --Vigilance Charm
    LBIS:AddItem(specPreRaid, "14557", LBIS.L["Trinket"], "Alt") --The Lion Horn of Stormwind
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "Alt") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "270275", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Medallion
    LBIS:AddItem(specPreRaid, "19120", LBIS.L["Trinket"], "Alt") --Rune of the Guard Captain
    LBIS:AddItem(specPreRaid, "9449", LBIS.L["Two Hand"], "BIS") --Manual Crowd Pummeler
    LBIS:AddItem(specPreRaid, "18531", LBIS.L["Two Hand"], "BIS") --Unyielding Maul
    LBIS:AddItem(specPreRaid, "280059", LBIS.L["Two Hand"], "BIS") --Tuskblade Halberd
    LBIS:AddItem(specPreRaid, "11809", LBIS.L["Two Hand"], "BIS") --Flame Wrath
    LBIS:AddItem(specPreRaid, "19323", LBIS.L["Two Hand"], "Alt") --The Unstoppable Force
    LBIS:AddItem(specPreRaid, "23198", LBIS.L["Ranged"], "BIS") --Idol of Brutality
    LBIS:AddItem(specPreRaid, "272428", LBIS.L["Ranged"], "BIS") --Enraged Idol
end
