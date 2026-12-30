function LBIS:LoadPaladinProtection()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Paladin"], LBIS.L["Protection"], LBIS.L["PreRaid"])
    local specRaid = LBIS:RegisterSpec(LBIS.L["Paladin"], LBIS.L["Protection"], LBIS.L["Raid"])

    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specPreRaid, "1213622", LBIS.L["Hands"]) --Enchant Gloves - Holy Power
    LBIS:AddEnchant(specPreRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specPreRaid, "1248805", LBIS.L["Main Hand"]) --Enchant Weapon - Revelation
    LBIS:AddEnchant(specPreRaid, "1220623", LBIS.L["Off Hand"]) --Enchant Shield - Critical Strike
    LBIS:AddEnchant(specRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specRaid, "1213622", LBIS.L["Hands"]) --Enchant Gloves - Holy Power
    LBIS:AddEnchant(specRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specRaid, "1248805", LBIS.L["Main Hand"]) --Enchant Weapon - Revelation
    LBIS:AddEnchant(specRaid, "20017", LBIS.L["Off Hand"]) --Enchant Shield - Greater Stamina
    LBIS:AddEnchant(specRaid, "1220623", LBIS.L["Off Hand"]) --Enchant Shield - Critical Strike

    LBIS:AddItem(specPreRaid, "250599", LBIS.L["Head"], "BIS") --Stalwart Helm
    LBIS:AddItem(specPreRaid, "12640", LBIS.L["Head"], "Alt") --Lionheart Helm
    LBIS:AddItem(specPreRaid, "20521", LBIS.L["Head"], "Alt") --Fury Visor
    LBIS:AddItem(specPreRaid, "226976", LBIS.L["Head"], "Alt") --Soulforge Greathelm
    LBIS:AddItem(specPreRaid, "250593", LBIS.L["Head"], "Alt") --Blessed Plate Helm
    LBIS:AddItem(specPreRaid, "250543", LBIS.L["Head"], "Alt") --Shining Mithril Helm
    LBIS:AddItem(specPreRaid, "226969", LBIS.L["Shoulder"], "BIS") --Soulforge Spaulders
    LBIS:AddItem(specPreRaid, "271957", LBIS.L["Shoulder"], "Alt") --Theramore Mantle
    LBIS:AddItem(specPreRaid, "272107", LBIS.L["Shoulder"], "Alt") --Darkspear Mantle
    LBIS:AddItem(specPreRaid, "250580", LBIS.L["Shoulder"], "Alt") --Justicar's Pauldrons
    LBIS:AddItem(specPreRaid, "20058", LBIS.L["Shoulder"], "Alt") --Highlander's Lamellar Spaulders
    LBIS:AddItem(specPreRaid, "11632", LBIS.L["Shoulder"], "Alt") --Earthslag Shoulders
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "280045", LBIS.L["Back"], "Alt") --Regal Direhorn Drape
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "18350", LBIS.L["Back"], "Alt") --Amplifying Cloak
    LBIS:AddItem(specPreRaid, "11623", LBIS.L["Back"], "Alt") --Spritecaster Cape
    LBIS:AddItem(specPreRaid, "19085", LBIS.L["Back"], "Alt") --Frostwolf Advisor's Cloak
    LBIS:AddItem(specPreRaid, "226973", LBIS.L["Chest"], "BIS") --Soulforge Breastplate
    LBIS:AddItem(specPreRaid, "13168", LBIS.L["Chest"], "Alt") --Plate of the Shaman King
    LBIS:AddItem(specPreRaid, "18312", LBIS.L["Chest"], "Alt") --Energized Chestplate
    LBIS:AddItem(specPreRaid, "250594", LBIS.L["Chest"], "Alt") --Blessed Plate Chest
    LBIS:AddItem(specPreRaid, "11633", LBIS.L["Chest"], "Alt") --Spiderfang Carapace
    LBIS:AddItem(specPreRaid, "280027", LBIS.L["Chest"], "Alt") --Crownroar Chestplate
    LBIS:AddItem(specPreRaid, "226970", LBIS.L["Wrist"], "BIS") --Soulforge Bracers
    LBIS:AddItem(specPreRaid, "250585", LBIS.L["Wrist"], "Alt") --Justicar's Wristguards
    LBIS:AddItem(specPreRaid, "12936", LBIS.L["Wrist"], "Alt") --Battleborn Armbraces
    LBIS:AddItem(specPreRaid, "19578", LBIS.L["Wrist"], "Alt") --Berserker Bracers
    LBIS:AddItem(specPreRaid, "13400", LBIS.L["Wrist"], "Alt") --Vambraces of the Sadist
    LBIS:AddItem(specPreRaid, "250590", LBIS.L["Wrist"], "Alt") --Blessed Plate Bracers
    LBIS:AddItem(specPreRaid, "226975", LBIS.L["Hands"], "BIS") --Soulforge Gauntlets
    LBIS:AddItem(specPreRaid, "226990", LBIS.L["Hands"], "Alt") --Soulforge Handguards
    LBIS:AddItem(specPreRaid, "250555", LBIS.L["Hands"], "Alt") --Justicar's Gloves
    LBIS:AddItem(specPreRaid, "271940", LBIS.L["Hands"], "Alt") --Theramore Gauntlets
    LBIS:AddItem(specPreRaid, "272095", LBIS.L["Hands"], "Alt") --Raider Gauntlets
    LBIS:AddItem(specPreRaid, "13162", LBIS.L["Hands"], "Alt") --Reiver Claws
    LBIS:AddItem(specPreRaid, "272404", LBIS.L["Waist"], "BIS") --Vindicator's Belt
    LBIS:AddItem(specPreRaid, "250575", LBIS.L["Waist"], "Alt") --Justicar's Waistguard
    LBIS:AddItem(specPreRaid, "13384", LBIS.L["Waist"], "Alt") --Rainbow Girdle
    LBIS:AddItem(specPreRaid, "226971", LBIS.L["Waist"], "Alt") --Soulforge Belt
    LBIS:AddItem(specPreRaid, "20041", LBIS.L["Waist"], "Alt") --Highlander's Plate Girdle
    LBIS:AddItem(specPreRaid, "20204", LBIS.L["Waist"], "Alt") --Defiler's Plate Girdle
    LBIS:AddItem(specPreRaid, "250598", LBIS.L["Legs"], "BIS") --Champion's Legplates
    LBIS:AddItem(specPreRaid, "22753", LBIS.L["Legs"], "Alt") --Sentinel's Lamellar Legguards
    LBIS:AddItem(specPreRaid, "13498", LBIS.L["Legs"], "Alt") --Handcrafted Mastersmith Leggings
    LBIS:AddItem(specPreRaid, "22651", LBIS.L["Legs"], "Alt") --Outrider's Plate Legguards
    LBIS:AddItem(specPreRaid, "250600", LBIS.L["Legs"], "Alt") --Martyr's Legplates
    LBIS:AddItem(specPreRaid, "14554", LBIS.L["Legs"], "Alt") --Cloudkeeper Legplates
    LBIS:AddItem(specPreRaid, "250565", LBIS.L["Feet"], "BIS") --Justicar's Sabatons
    LBIS:AddItem(specPreRaid, "226974", LBIS.L["Feet"], "Alt") --Soulforge Warboots
    LBIS:AddItem(specPreRaid, "250550", LBIS.L["Feet"], "Alt") --Justicar's Boots
    LBIS:AddItem(specPreRaid, "18692", LBIS.L["Feet"], "Alt") --Death Knight Sabatons
    LBIS:AddItem(specPreRaid, "250542", LBIS.L["Feet"], "Alt") --Shining Mithril Boots
    LBIS:AddItem(specPreRaid, "275438", LBIS.L["Feet"], "Alt") --Greaves of Mourning
    LBIS:AddItem(specPreRaid, "19426", LBIS.L["Neck"], "BIS") --Orb of the Darkmoon
    LBIS:AddItem(specPreRaid, "12929", LBIS.L["Neck"], "Alt") --Emberfury Talisman
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "Alt") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "20037", LBIS.L["Neck"], "Alt") --Arcane Crystal Pendant
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "Alt") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "22433", LBIS.L["Ring"], "BIS") --Don Mauricio's Band of Domination
    LBIS:AddItem(specPreRaid, "22339", LBIS.L["Ring"], "Alt") --Rune Band of Wizardry
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "19518", LBIS.L["Ring"], "Alt") --Advisor's Ring
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "BIS") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "20512", LBIS.L["Trinket"], "Alt") --Sanctified Orb
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "19289", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specPreRaid, "219345", LBIS.L["Trinket"], "Alt") --Infernal Lasso
    LBIS:AddItem(specPreRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specPreRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specPreRaid, "22383", LBIS.L["Main Hand"], "BIS") --Sageblade
    LBIS:AddItem(specPreRaid, "22332", LBIS.L["Main Hand"], "Alt") --Blade of Necromancy
    LBIS:AddItem(specPreRaid, "2243", LBIS.L["Main Hand"], "Alt") --Hand of Edward the Odd
    LBIS:AddItem(specPreRaid, "871", LBIS.L["Main Hand"], "Alt") --Flurry Axe
    LBIS:AddItem(specPreRaid, "8190", LBIS.L["Main Hand"], "Alt") --Hanzo Sword
    LBIS:AddItem(specPreRaid, "22322", LBIS.L["Main Hand"], "Alt") --The Jaw Breaker
    LBIS:AddItem(specPreRaid, "22336", LBIS.L["Off Hand"], "BIS") --Draconian Aegis of the Legion
    LBIS:AddItem(specPreRaid, "13205", LBIS.L["Off Hand"], "Alt") --Rhombeard Protector
    LBIS:AddItem(specPreRaid, "13375", LBIS.L["Off Hand"], "Alt") --Crest of Retribution
    LBIS:AddItem(specPreRaid, "9643", LBIS.L["Off Hand"], "Alt") --Optomatic Deflector
    LBIS:AddItem(specPreRaid, "1168", LBIS.L["Off Hand"], "Alt") --Skullflame Shield
    LBIS:AddItem(specPreRaid, "7747", LBIS.L["Off Hand"], "Alt") --Vile Protector
    LBIS:AddItem(specPreRaid, "272434", LBIS.L["Ranged"], "BIS") --Sentinel's Libram
    LBIS:AddItem(specPreRaid, "22400", LBIS.L["Ranged"], "Alt") --Libram of Truth
    LBIS:AddItem(specPreRaid, "23201", LBIS.L["Ranged"], "Alt") --Libram of Divinity
    LBIS:AddItem(specPreRaid, "249397", LBIS.L["Ranged"], "Alt") --Tenets of the Silver Hand
    LBIS:AddItem(specPreRaid, "272436", LBIS.L["Ranged"], "Alt") --Libram of Economy
    LBIS:AddItem(specPreRaid, "249442", LBIS.L["Ranged"], "Alt") --Libram of Invocation

    LBIS:AddItem(specRaid, "250599", LBIS.L["Head"], "BIS") --Stalwart Helm
    LBIS:AddItem(specRaid, "12640", LBIS.L["Head"], "Alt") --Lionheart Helm
    LBIS:AddItem(specRaid, "278258", LBIS.L["Head"], "Alt") --Greathelm of the Colossus
    LBIS:AddItem(specRaid, "20521", LBIS.L["Head"], "Alt") --Fury Visor
    LBIS:AddItem(specRaid, "278432", LBIS.L["Head"], "Alt") --Helm of the Empty Vessel
    LBIS:AddItem(specRaid, "226976", LBIS.L["Head"], "Alt") --Soulforge Greathelm
    LBIS:AddItem(specRaid, "278526", LBIS.L["Shoulder"], "BIS") --Pauldrons of Zin-Azshari
    LBIS:AddItem(specRaid, "278297", LBIS.L["Shoulder"], "Alt") --Thundercrest Pauldrons
    LBIS:AddItem(specRaid, "278613", LBIS.L["Shoulder"], "Alt") --Pit Lord Pauldrons
    LBIS:AddItem(specRaid, "278968", LBIS.L["Shoulder"], "Alt") --Mantle of Desire
    LBIS:AddItem(specRaid, "226969", LBIS.L["Shoulder"], "Alt") --Soulforge Spaulders
    LBIS:AddItem(specRaid, "278915", LBIS.L["Shoulder"], "Alt") --Pauldrons of Shattered Summits
    LBIS:AddItem(specRaid, "278539", LBIS.L["Back"], "BIS") --Astral Veil
    LBIS:AddItem(specRaid, "278270", LBIS.L["Back"], "Alt") --Decayer's Drape
    LBIS:AddItem(specRaid, "272411", LBIS.L["Back"], "Alt") --Arcanoweave Cloak
    LBIS:AddItem(specRaid, "18204", LBIS.L["Back"], "Alt") --Eskhandar's Pelt
    LBIS:AddItem(specRaid, "278917", LBIS.L["Back"], "Alt") --Drape of the Black March
    LBIS:AddItem(specRaid, "278412", LBIS.L["Back"], "Alt") --Cloak of the Unerring
    LBIS:AddItem(specRaid, "278500", LBIS.L["Chest"], "BIS") --Convergence Plate
    LBIS:AddItem(specRaid, "280928", LBIS.L["Chest"], "Alt") --Justice Breastplate
    LBIS:AddItem(specRaid, "226973", LBIS.L["Chest"], "Alt") --Soulforge Breastplate
    LBIS:AddItem(specRaid, "279486", LBIS.L["Chest"], "Alt") --Dynastic Breastplate
    LBIS:AddItem(specRaid, "278956", LBIS.L["Chest"], "Alt") --Doomseer Breastplate
    LBIS:AddItem(specRaid, "280941", LBIS.L["Chest"], "Alt") --Justice Chestguard
    LBIS:AddItem(specRaid, "278685", LBIS.L["Wrist"], "BIS") --Armplates of Dominion
    LBIS:AddItem(specRaid, "280211", LBIS.L["Wrist"], "Alt") --Bracers of Borrowed Power
    LBIS:AddItem(specRaid, "278507", LBIS.L["Wrist"], "Alt") --Dream Prison Shackles
    LBIS:AddItem(specRaid, "278322", LBIS.L["Wrist"], "Alt") --Bearclaw Bracers
    LBIS:AddItem(specRaid, "19578", LBIS.L["Wrist"], "Alt") --Berserker Bracers
    LBIS:AddItem(specRaid, "278549", LBIS.L["Wrist"], "Alt") --Bracers of Royal Authority
    LBIS:AddItem(specRaid, "278277", LBIS.L["Hands"], "BIS") --Huntmaster's Gauntlets
    LBIS:AddItem(specRaid, "279493", LBIS.L["Hands"], "Alt") --Chillhowl's Dominion
    LBIS:AddItem(specRaid, "278537", LBIS.L["Hands"], "Alt") --Great-Horn Gauntlets
    LBIS:AddItem(specRaid, "280925", LBIS.L["Hands"], "Alt") --Justice Gauntlets
    LBIS:AddItem(specRaid, "278239", LBIS.L["Hands"], "Alt") --Grips of Fading Life
    LBIS:AddItem(specRaid, "226975", LBIS.L["Hands"], "Alt") --Soulforge Gauntlets
    LBIS:AddItem(specRaid, "278393", LBIS.L["Waist"], "BIS") --Primeval Beast Girdle
    LBIS:AddItem(specRaid, "278989", LBIS.L["Waist"], "Alt") --Worldbreaker Belt
    LBIS:AddItem(specRaid, "272404", LBIS.L["Waist"], "Alt") --Vindicator's Belt
    LBIS:AddItem(specRaid, "278916", LBIS.L["Waist"], "Alt") --Waistguard of Hidden Splendor
    LBIS:AddItem(specRaid, "278424", LBIS.L["Waist"], "Alt") --Girdle of the Drowned
    LBIS:AddItem(specRaid, "278240", LBIS.L["Waist"], "Alt") --Rootbound Girdle
    LBIS:AddItem(specRaid, "250598", LBIS.L["Legs"], "BIS") --Champion's Legplates
    LBIS:AddItem(specRaid, "278932", LBIS.L["Legs"], "Alt") --Undertow Legplates
    LBIS:AddItem(specRaid, "22753", LBIS.L["Legs"], "Alt") --Sentinel's Lamellar Legguards
    LBIS:AddItem(specRaid, "278486", LBIS.L["Legs"], "Alt") --Mortal King Legguards
    LBIS:AddItem(specRaid, "278411", LBIS.L["Legs"], "Alt") --Legplates of Predatory Instinct
    LBIS:AddItem(specRaid, "280927", LBIS.L["Legs"], "Alt") --Justice Leggings
    LBIS:AddItem(specRaid, "278459", LBIS.L["Feet"], "BIS") --Direclaw Greaves
    LBIS:AddItem(specRaid, "280926", LBIS.L["Feet"], "Alt") --Justice Greaves
    LBIS:AddItem(specRaid, "278974", LBIS.L["Feet"], "Alt") --Dreadbound Sabatons
    LBIS:AddItem(specRaid, "278961", LBIS.L["Feet"], "Alt") --Earthshaker Sabatons
    LBIS:AddItem(specRaid, "280939", LBIS.L["Feet"], "Alt") --Justice Sabatons
    LBIS:AddItem(specRaid, "279496", LBIS.L["Feet"], "Alt") --Broodweaver's Sabatons
    LBIS:AddItem(specRaid, "279498", LBIS.L["Neck"], "BIS") --Locket of Forbidden Love
    LBIS:AddItem(specRaid, "278475", LBIS.L["Neck"], "Alt") --Gorget of Remorse
    LBIS:AddItem(specRaid, "278495", LBIS.L["Neck"], "Alt") --King's Covenant
    LBIS:AddItem(specRaid, "278323", LBIS.L["Neck"], "Alt") --Great Bear's Mark
    LBIS:AddItem(specRaid, "278546", LBIS.L["Neck"], "Alt") --Shockseed Amulet
    LBIS:AddItem(specRaid, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(specRaid, "280212", LBIS.L["Ring"], "BIS") --Band of Fallen Ambition
    LBIS:AddItem(specRaid, "278921", LBIS.L["Ring"], "BIS") --Ring of Violet Diamonds
    LBIS:AddItem(specRaid, "278395", LBIS.L["Ring"], "Alt") --Band of the Bound Wyrm
    LBIS:AddItem(specRaid, "278981", LBIS.L["Ring"], "Alt") --Signet of Darkhallow
    LBIS:AddItem(specRaid, "278311", LBIS.L["Ring"], "Alt") --Ring of Last Light
    LBIS:AddItem(specRaid, "19325", LBIS.L["Ring"], "Alt") --Don Julio's Band
    LBIS:AddItem(specRaid, "22339", LBIS.L["Ring"], "Alt") --Rune Band of Wizardry
    LBIS:AddItem(specRaid, "278506", LBIS.L["Ring"], "Alt") --Ring of Root and Star
    LBIS:AddItem(specRaid, "278945", LBIS.L["Ring"], "Alt") --The Uncertain Circle
    LBIS:AddItem(specRaid, "278547", LBIS.L["Ring"], "Alt") --Nighthunt Signet
    LBIS:AddItem(specRaid, "278927", LBIS.L["Ring"], "Alt") --Purified Loop
    LBIS:AddItem(specRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specRaid, "13965", LBIS.L["Trinket"], "BIS") --Blackhand's Breadth
    LBIS:AddItem(specRaid, "19289", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specRaid, "20512", LBIS.L["Trinket"], "Alt") --Sanctified Orb
    LBIS:AddItem(specRaid, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(specRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specRaid, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(specRaid, "219345", LBIS.L["Trinket"], "Alt") --Infernal Lasso
    LBIS:AddItem(specRaid, "280207", LBIS.L["Main Hand"], "BIS") --Amalgamation Splitter
    LBIS:AddItem(specRaid, "22383", LBIS.L["Main Hand"], "Alt") --Sageblade
    LBIS:AddItem(specRaid, "278221", LBIS.L["Main Hand"], "Alt") --Eventide Blade
    LBIS:AddItem(specRaid, "17068", LBIS.L["Main Hand"], "Alt") --Deathbringer
    LBIS:AddItem(specRaid, "278222", LBIS.L["Main Hand"], "Alt") --Beastbreaker
    LBIS:AddItem(specRaid, "278224", LBIS.L["Main Hand"], "Alt") --Yjn'raathma, Sword of the Still Wind
    LBIS:AddItem(specRaid, "278658", LBIS.L["Off Hand"], "BIS") --Crystalline Rampart
    LBIS:AddItem(specRaid, "22336", LBIS.L["Off Hand"], "Alt") --Draconian Aegis of the Legion
    LBIS:AddItem(specRaid, "13375", LBIS.L["Off Hand"], "Alt") --Crest of Retribution
    LBIS:AddItem(specRaid, "18168", LBIS.L["Off Hand"], "Alt") --Force Reactive Disk
    LBIS:AddItem(specRaid, "9643", LBIS.L["Off Hand"], "Alt") --Optomatic Deflector
    LBIS:AddItem(specRaid, "13205", LBIS.L["Off Hand"], "Alt") --Rhombeard Protector
    LBIS:AddItem(specRaid, "272434", LBIS.L["Ranged"], "BIS") --Sentinel's Libram
    LBIS:AddItem(specRaid, "22400", LBIS.L["Ranged"], "Alt") --Libram of Truth
    LBIS:AddItem(specRaid, "23201", LBIS.L["Ranged"], "Alt") --Libram of Divinity
    LBIS:AddItem(specRaid, "249397", LBIS.L["Ranged"], "Alt") --Tenets of the Silver Hand
    LBIS:AddItem(specRaid, "272436", LBIS.L["Ranged"], "Alt") --Libram of Economy
    LBIS:AddItem(specRaid, "278278", LBIS.L["Ranged"], "Alt") --Libram of the Wild Sky
end
