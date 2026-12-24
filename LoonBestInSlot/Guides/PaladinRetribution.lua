function LBIS:LoadPaladinRetribution()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Paladin"], LBIS.L["Retribution"], LBIS.L["PreRaid"])
    local specRaid = LBIS:RegisterSpec(LBIS.L["Paladin"], LBIS.L["Retribution"], LBIS.L["Raid"])

    LBIS:AddEnchant(specPreRaid, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specPreRaid, "1213622", LBIS.L["Hands"]) --Enchant Gloves - Holy Power
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specPreRaid, "1219580", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Spellblasting
    LBIS:AddEnchant(specRaid, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specRaid, "1213622", LBIS.L["Hands"]) --Enchant Gloves - Holy Power
    LBIS:AddEnchant(specRaid, "1254770", LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specRaid, "1219580", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Spellblasting

    LBIS:AddItem(specPreRaid, "250599", LBIS.L["Head"], "BIS") --Stalwart Helm
    LBIS:AddItem(specPreRaid, "252605", LBIS.L["Head"], "Alt") --Black Dragonscale Helm
    LBIS:AddItem(specPreRaid, "226976", LBIS.L["Head"], "Alt") --Soulforge Greathelm
    LBIS:AddItem(specPreRaid, "12587", LBIS.L["Head"], "Alt") --Eye of Rend
    LBIS:AddItem(specPreRaid, "18421", LBIS.L["Head"], "Alt") --Backwood Helm
    LBIS:AddItem(specPreRaid, "226981", LBIS.L["Head"], "Alt") --Soulforge Crown
    LBIS:AddItem(specPreRaid, "20134", LBIS.L["Head"], "Alt") --Skyfury Helm
    LBIS:AddItem(specPreRaid, "226969", LBIS.L["Shoulder"], "BIS") --Soulforge Spaulders
    LBIS:AddItem(specPreRaid, "19050", LBIS.L["Shoulder"], "Alt") --Mantle of the Timbermaw
    LBIS:AddItem(specPreRaid, "20058", LBIS.L["Shoulder"], "Alt") --Highlander's Lamellar Spaulders
    LBIS:AddItem(specPreRaid, "271955", LBIS.L["Shoulder"], "Alt") --Theramore Pauldrons
    LBIS:AddItem(specPreRaid, "18720", LBIS.L["Shoulder"], "Alt") --Shroud of the Nathrezim
    LBIS:AddItem(specPreRaid, "13955", LBIS.L["Shoulder"], "Alt") --Stoneform Shoulders
    LBIS:AddItem(specPreRaid, "272105", LBIS.L["Shoulder"], "Alt") --Darkspear Pauldrons
    LBIS:AddItem(specPreRaid, "20203", LBIS.L["Shoulder"], "Alt") --Defiler's Mail Pauldrons
    LBIS:AddItem(specPreRaid, "12109", LBIS.L["Shoulder"], "Alt") --Azure Moon Amice
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "18496", LBIS.L["Back"], "Alt") --Heliotrope Cloak
    LBIS:AddItem(specPreRaid, "272698", LBIS.L["Back"], "Alt") --Premier Sergeant's Cloak
    LBIS:AddItem(specPreRaid, "13340", LBIS.L["Back"], "Alt") --Cape of the Black Baron
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(specPreRaid, "272578", LBIS.L["Back"], "Alt") --Premier Sergeant's Cloak
    LBIS:AddItem(specPreRaid, "226973", LBIS.L["Chest"], "BIS") --Soulforge Breastplate
    LBIS:AddItem(specPreRaid, "226992", LBIS.L["Chest"], "Alt") --Soulforge Chestguards
    LBIS:AddItem(specPreRaid, "252484", LBIS.L["Chest"], "Alt") --Timbermaw Tunic
    LBIS:AddItem(specPreRaid, "15141", LBIS.L["Chest"], "Alt") --Onyxia Scale Breastplate
    LBIS:AddItem(specPreRaid, "11726", LBIS.L["Chest"], "Alt") --Savage Gladiator Chain
    LBIS:AddItem(specPreRaid, "252483", LBIS.L["Chest"], "Alt") --Dawn Armor
    LBIS:AddItem(specPreRaid, "226970", LBIS.L["Wrist"], "BIS") --Soulforge Bracers
    LBIS:AddItem(specPreRaid, "19587", LBIS.L["Wrist"], "Alt") --Forest Stalker's Bracers
    LBIS:AddItem(specPreRaid, "13400", LBIS.L["Wrist"], "Alt") --Vambraces of the Sadist
    LBIS:AddItem(specPreRaid, "16714", LBIS.L["Wrist"], "Alt") --Wildheart Bracers
    LBIS:AddItem(specPreRaid, "252572", LBIS.L["Wrist"], "Alt") --Skirmisher's Mail Bracers
    LBIS:AddItem(specPreRaid, "287030", LBIS.L["Wrist"], "Alt") --Blackmaw Bindings
    LBIS:AddItem(specPreRaid, "226975", LBIS.L["Hands"], "BIS") --Soulforge Gauntlets
    LBIS:AddItem(specPreRaid, "14615", LBIS.L["Hands"], "Alt") --Bloodmail Gauntlets
    LBIS:AddItem(specPreRaid, "18367", LBIS.L["Hands"], "Alt") --Gordok's Gauntlets
    LBIS:AddItem(specPreRaid, "271940", LBIS.L["Hands"], "Alt") --Theramore Gauntlets
    LBIS:AddItem(specPreRaid, "18368", LBIS.L["Hands"], "Alt") --Gordok's Gloves
    LBIS:AddItem(specPreRaid, "17007", LBIS.L["Hands"], "Alt") --Stonerender Gauntlets
    LBIS:AddItem(specPreRaid, "272095", LBIS.L["Hands"], "Alt") --Raider Gauntlets
    LBIS:AddItem(specPreRaid, "226971", LBIS.L["Waist"], "BIS") --Soulforge Belt
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "Alt") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "20042", LBIS.L["Waist"], "Alt") --Highlander's Lamellar Girdle
    LBIS:AddItem(specPreRaid, "272404", LBIS.L["Waist"], "Alt") --Vindicator's Belt
    LBIS:AddItem(specPreRaid, "18393", LBIS.L["Waist"], "Alt") --Warpwood Binding
    LBIS:AddItem(specPreRaid, "14614", LBIS.L["Waist"], "Alt") --Bloodmail Belt
    LBIS:AddItem(specPreRaid, "20163", LBIS.L["Waist"], "Alt") --Defiler's Cloth Girdle
    LBIS:AddItem(specPreRaid, "252486", LBIS.L["Legs"], "BIS") --Ironfeather Leggings
    LBIS:AddItem(specPreRaid, "250598", LBIS.L["Legs"], "Alt") --Champion's Legplates
    LBIS:AddItem(specPreRaid, "252606", LBIS.L["Legs"], "Alt") --Pristine Scorpid Leggings
    LBIS:AddItem(specPreRaid, "22753", LBIS.L["Legs"], "Alt") --Sentinel's Lamellar Legguards
    LBIS:AddItem(specPreRaid, "13498", LBIS.L["Legs"], "Alt") --Handcrafted Mastersmith Leggings
    LBIS:AddItem(specPreRaid, "252603", LBIS.L["Legs"], "Alt") --Red Dragonscale Leggings
    LBIS:AddItem(specPreRaid, "22741", LBIS.L["Legs"], "Alt") --Outrider's Lizardhide Pants
    LBIS:AddItem(specPreRaid, "226974", LBIS.L["Feet"], "BIS") --Soulforge Warboots
    LBIS:AddItem(specPreRaid, "287033", LBIS.L["Feet"], "Alt") --Furbolg Berserker's Boots
    LBIS:AddItem(specPreRaid, "20049", LBIS.L["Feet"], "Alt") --Highlander's Lamellar Greaves
    LBIS:AddItem(specPreRaid, "18102", LBIS.L["Feet"], "Alt") --Dragonrider Boots
    LBIS:AddItem(specPreRaid, "18692", LBIS.L["Feet"], "Alt") --Death Knight Sabatons
    LBIS:AddItem(specPreRaid, "11822", LBIS.L["Feet"], "Alt") --Omnicast Boots
    LBIS:AddItem(specPreRaid, "22270", LBIS.L["Feet"], "Alt") --Entrenching Boots
    LBIS:AddItem(specPreRaid, "22403", LBIS.L["Neck"], "BIS") --Nacreous Shell Necklace
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "Alt") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "Alt") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "14558", LBIS.L["Neck"], "Alt") --Lady Maye's Pendant
    LBIS:AddItem(specPreRaid, "18317", LBIS.L["Neck"], "Alt") --Tempest Talisman
    LBIS:AddItem(specPreRaid, "12929", LBIS.L["Neck"], "Alt") --Emberfury Talisman
    LBIS:AddItem(specPreRaid, "22433", LBIS.L["Ring"], "BIS") --Don Mauricio's Band of Domination
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "BIS") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "Alt") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "12548", LBIS.L["Ring"], "Alt") --Magni's Will
    LBIS:AddItem(specPreRaid, "22326", LBIS.L["Ring"], "Alt") --Amalgam's Band
    LBIS:AddItem(specPreRaid, "272406", LBIS.L["Ring"], "Alt") --Channeler's Ring
    LBIS:AddItem(specPreRaid, "13098", LBIS.L["Ring"], "Alt") --Painweaver Band
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "13345", LBIS.L["Ring"], "Alt") --Seal of Rivendare
    LBIS:AddItem(specPreRaid, "19510", LBIS.L["Ring"], "Alt") --Legionnaire's Band
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "19289", LBIS.L["Trinket"], "BIS") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specPreRaid, "20512", LBIS.L["Trinket"], "Alt") --Sanctified Orb
    LBIS:AddItem(specPreRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specPreRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specPreRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specPreRaid, "647", LBIS.L["Main Hand"], "BIS") --Destiny
    LBIS:AddItem(specPreRaid, "13285", LBIS.L["Main Hand"], "Alt") --The Blackrock Slicer
    LBIS:AddItem(specPreRaid, "12790", LBIS.L["Main Hand"], "Alt") --Arcanite Champion
    LBIS:AddItem(specPreRaid, "19323", LBIS.L["Main Hand"], "Alt") --The Unstoppable Force
    LBIS:AddItem(specPreRaid, "12583", LBIS.L["Main Hand"], "Alt") --Blackhand Doomsaw
    LBIS:AddItem(specPreRaid, "2915", LBIS.L["Main Hand"], "Alt") --Taran Icebreaker
    LBIS:AddItem(specPreRaid, "272435", LBIS.L["Ranged"], "BIS") --Libram of Law
    LBIS:AddItem(specPreRaid, "249442", LBIS.L["Ranged"], "Alt") --Libram of Invocation
    LBIS:AddItem(specPreRaid, "22400", LBIS.L["Ranged"], "Alt") --Libram of Truth
    LBIS:AddItem(specPreRaid, "22401", LBIS.L["Ranged"], "Alt") --Libram of Hope
    LBIS:AddItem(specPreRaid, "23201", LBIS.L["Ranged"], "Alt") --Libram of Divinity
    LBIS:AddItem(specPreRaid, "249397", LBIS.L["Ranged"], "Alt") --Tenets of the Silver Hand

    LBIS:AddItem(specRaid, "278488", LBIS.L["Head"], "BIS") --Thaloruun, Crown of the Wild King
    LBIS:AddItem(specRaid, "278432", LBIS.L["Head"], "Alt") --Helm of the Empty Vessel
    LBIS:AddItem(specRaid, "252605", LBIS.L["Head"], "Alt") --Black Dragonscale Helm
    LBIS:AddItem(specRaid, "278280", LBIS.L["Head"], "Alt") --Tempestwing Circlet
    LBIS:AddItem(specRaid, "226976", LBIS.L["Head"], "Alt") --Soulforge Greathelm
    LBIS:AddItem(specRaid, "278247", LBIS.L["Head"], "Alt") --Hood of Twisted Renewal
    LBIS:AddItem(specRaid, "280929", LBIS.L["Shoulder"], "BIS") --Justice Spaulders
    LBIS:AddItem(specRaid, "278968", LBIS.L["Shoulder"], "Alt") --Mantle of Desire
    LBIS:AddItem(specRaid, "278431", LBIS.L["Shoulder"], "Alt") --Pauldrons of the Hollow God
    LBIS:AddItem(specRaid, "278441", LBIS.L["Shoulder"], "Alt") --Dreamless Sky Epaulets
    LBIS:AddItem(specRaid, "278946", LBIS.L["Shoulder"], "Alt") --Deepburn Mantle
    LBIS:AddItem(specRaid, "278607", LBIS.L["Shoulder"], "Alt") --Auroral Epaulets
    LBIS:AddItem(specRaid, "278539", LBIS.L["Back"], "BIS") --Astral Veil
    LBIS:AddItem(specRaid, "278962", LBIS.L["Back"], "Alt") --Omenfur Pelt
    LBIS:AddItem(specRaid, "18204", LBIS.L["Back"], "Alt") --Eskhandar's Pelt
    LBIS:AddItem(specRaid, "278412", LBIS.L["Back"], "Alt") --Cloak of the Unerring
    LBIS:AddItem(specRaid, "272411", LBIS.L["Back"], "Alt") --Arcanoweave Cloak
    LBIS:AddItem(specRaid, "278270", LBIS.L["Back"], "Alt") --Decayer's Drape
    LBIS:AddItem(specRaid, "280928", LBIS.L["Chest"], "BIS") --Justice Breastplate
    LBIS:AddItem(specRaid, "278500", LBIS.L["Chest"], "Alt") --Convergence Plate
    LBIS:AddItem(specRaid, "278314", LBIS.L["Chest"], "Alt") --Chain of the Dark Elder
    LBIS:AddItem(specRaid, "278931", LBIS.L["Chest"], "Alt") --Breastplate of the Drowned Moon
    LBIS:AddItem(specRaid, "278307", LBIS.L["Chest"], "Alt") --Starshaper Vestments
    LBIS:AddItem(specRaid, "278509", LBIS.L["Chest"], "Alt") --Vest of the Lightless Sky
    LBIS:AddItem(specRaid, "280211", LBIS.L["Wrist"], "BIS") --Bracers of Borrowed Power
    LBIS:AddItem(specRaid, "279494", LBIS.L["Wrist"], "Alt") --Vambraces of Echoing Stone
    LBIS:AddItem(specRaid, "278685", LBIS.L["Wrist"], "Alt") --Armplates of Dominion
    LBIS:AddItem(specRaid, "278978", LBIS.L["Wrist"], "Alt") --Bracers of Unending Watch
    LBIS:AddItem(specRaid, "278458", LBIS.L["Wrist"], "Alt") --Bracers of Natural Order
    LBIS:AddItem(specRaid, "278499", LBIS.L["Wrist"], "Alt") --Kindred Bands
    LBIS:AddItem(specRaid, "278277", LBIS.L["Hands"], "BIS") --Huntmaster's Gauntlets
    LBIS:AddItem(specRaid, "279503", LBIS.L["Hands"], "Alt") --Talons of the Iron Raven
    LBIS:AddItem(specRaid, "278971", LBIS.L["Hands"], "Alt") --Gloves of Distant Self
    LBIS:AddItem(specRaid, "278923", LBIS.L["Hands"], "Alt") --Grips of Tortured Worlds
    LBIS:AddItem(specRaid, "278496", LBIS.L["Hands"], "Alt") --Starbreaker Gauntlets
    LBIS:AddItem(specRaid, "278205", LBIS.L["Hands"], "Alt") --Longwatch Handguards
    LBIS:AddItem(specRaid, "278308", LBIS.L["Waist"], "BIS") --Moonsplitter Cord
    LBIS:AddItem(specRaid, "278424", LBIS.L["Waist"], "Alt") --Girdle of the Drowned
    LBIS:AddItem(specRaid, "279497", LBIS.L["Waist"], "Alt") --Warbelt of the Wildlord
    LBIS:AddItem(specRaid, "278965", LBIS.L["Waist"], "Alt") --Lover's Guile
    LBIS:AddItem(specRaid, "278204", LBIS.L["Waist"], "Alt") --Wildkeeper's Cord
    LBIS:AddItem(specRaid, "278616", LBIS.L["Waist"], "Alt") --Winterhide Cinch
    LBIS:AddItem(specRaid, "278932", LBIS.L["Legs"], "BIS") --Undertow Legplates
    LBIS:AddItem(specRaid, "278414", LBIS.L["Legs"], "Alt") --Miststalker Leggings
    LBIS:AddItem(specRaid, "278486", LBIS.L["Legs"], "Alt") --Mortal King Legguards
    LBIS:AddItem(specRaid, "280927", LBIS.L["Legs"], "Alt") --Justice Leggings
    LBIS:AddItem(specRaid, "252486", LBIS.L["Legs"], "Alt") --Ironfeather Leggings
    LBIS:AddItem(specRaid, "250598", LBIS.L["Legs"], "Alt") --Champion's Legplates
    LBIS:AddItem(specRaid, "278459", LBIS.L["Feet"], "BIS") --Direclaw Greaves
    LBIS:AddItem(specRaid, "280926", LBIS.L["Feet"], "Alt") --Justice Greaves
    LBIS:AddItem(specRaid, "278444", LBIS.L["Feet"], "Alt") --Boots of Emerald Lightning
    LBIS:AddItem(specRaid, "280932", LBIS.L["Feet"], "Alt") --Justice Treads
    LBIS:AddItem(specRaid, "278966", LBIS.L["Feet"], "Alt") --Footpads of Secret Trysts
    LBIS:AddItem(specRaid, "280939", LBIS.L["Feet"], "Alt") --Justice Sabatons
    LBIS:AddItem(specRaid, "279498", LBIS.L["Neck"], "BIS") --Locket of Forbidden Love
    LBIS:AddItem(specRaid, "278475", LBIS.L["Neck"], "Alt") --Gorget of Remorse
    LBIS:AddItem(specRaid, "278271", LBIS.L["Neck"], "Alt") --Seed of Unreason
    LBIS:AddItem(specRaid, "278495", LBIS.L["Neck"], "Alt") --King's Covenant
    LBIS:AddItem(specRaid, "278933", LBIS.L["Neck"], "Alt") --Riptide Pendant
    LBIS:AddItem(specRaid, "278323", LBIS.L["Neck"], "Alt") --Great Bear's Mark
    LBIS:AddItem(specRaid, "280212", LBIS.L["Ring"], "BIS") --Band of Fallen Ambition
    LBIS:AddItem(specRaid, "278921", LBIS.L["Ring"], "BIS") --Ring of Violet Diamonds
    LBIS:AddItem(specRaid, "278981", LBIS.L["Ring"], "Alt") --Signet of Darkhallow
    LBIS:AddItem(specRaid, "278426", LBIS.L["Ring"], "Alt") --Gloomrunner's Ring
    LBIS:AddItem(specRaid, "278311", LBIS.L["Ring"], "Alt") --Ring of Last Light
    LBIS:AddItem(specRaid, "19325", LBIS.L["Ring"], "Alt") --Don Julio's Band
    LBIS:AddItem(specRaid, "278395", LBIS.L["Ring"], "Alt") --Band of the Bound Wyrm
    LBIS:AddItem(specRaid, "278433", LBIS.L["Ring"], "Alt") --Loop of Lingering Echoes
    LBIS:AddItem(specRaid, "278547", LBIS.L["Ring"], "Alt") --Nighthunt Signet
    LBIS:AddItem(specRaid, "279512", LBIS.L["Ring"], "Alt") --Ring of Feral Hunger
    LBIS:AddItem(specRaid, "278945", LBIS.L["Ring"], "Alt") --The Uncertain Circle
    LBIS:AddItem(specRaid, "19289", LBIS.L["Trinket"], "BIS") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specRaid, "20512", LBIS.L["Trinket"], "Alt") --Sanctified Orb
    LBIS:AddItem(specRaid, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(specRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specRaid, "278217", LBIS.L["Main Hand"], "BIS") --Wyr'raendor, the Rotcleaver
    LBIS:AddItem(specRaid, "278678", LBIS.L["Main Hand"], "Alt") --Drazhuul, Harvester of Empires
    LBIS:AddItem(specRaid, "278427", LBIS.L["Main Hand"], "Alt") --Worldspine Maul
    LBIS:AddItem(specRaid, "278614", LBIS.L["Main Hand"], "Alt") --Strataspike
    LBIS:AddItem(specRaid, "278661", LBIS.L["Main Hand"], "Alt") --Hexcalibur
    LBIS:AddItem(specRaid, "278478", LBIS.L["Main Hand"], "Alt") --Temerabor, Greatsword of Reckoning
    LBIS:AddItem(specRaid, "272435", LBIS.L["Ranged"], "BIS") --Libram of Law
    LBIS:AddItem(specRaid, "249442", LBIS.L["Ranged"], "Alt") --Libram of Invocation
    LBIS:AddItem(specRaid, "22400", LBIS.L["Ranged"], "Alt") --Libram of Truth
    LBIS:AddItem(specRaid, "22401", LBIS.L["Ranged"], "Alt") --Libram of Hope
    LBIS:AddItem(specRaid, "23201", LBIS.L["Ranged"], "Alt") --Libram of Divinity
    LBIS:AddItem(specRaid, "278278", LBIS.L["Ranged"], "Alt") --Libram of the Wild Sky
end
