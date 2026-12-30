function LBIS:LoadWarriorProtection()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Warrior"], LBIS.L["Protection"], LBIS.L["PreRaid"])
    local specRaid = LBIS:RegisterSpec(LBIS.L["Warrior"], LBIS.L["Protection"], LBIS.L["Raid"])

    LBIS:AddEnchant(specPreRaid, "15397", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Strength)
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "20010", LBIS.L["Wrist"]) --Enchant Bracer - Superior Strength
    LBIS:AddEnchant(specPreRaid, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(specPreRaid, "1254772", LBIS.L["Feet"]) --Forceful Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1249019", LBIS.L["Neck"]) --Enchant Necklace - Strength
    LBIS:AddEnchant(specPreRaid, "20034", LBIS.L["Main Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(specPreRaid, "1220623", LBIS.L["Off Hand"]) --Enchant Shield - Critical Strike
    LBIS:AddEnchant(specRaid, "15397", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Strength)
    LBIS:AddEnchant(specRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specRaid, "20010", LBIS.L["Wrist"]) --Enchant Bracer - Superior Strength
    LBIS:AddEnchant(specRaid, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(specRaid, "1254772", LBIS.L["Feet"]) --Forceful Rugged Armor Kit
    LBIS:AddEnchant(specRaid, "1249019", LBIS.L["Neck"]) --Enchant Necklace - Strength
    LBIS:AddEnchant(specRaid, "20034", LBIS.L["Main Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(specRaid, "16623", LBIS.L["Off Hand"]) --Thorium Shield Spike
    LBIS:AddEnchant(specRaid, "1220623", LBIS.L["Off Hand"]) --Enchant Shield - Critical Strike

    LBIS:AddItem(specPreRaid, "12640", LBIS.L["Head"], "BIS") --Lionheart Helm
    LBIS:AddItem(specPreRaid, "20521", LBIS.L["Head"], "Alt") --Fury Visor
    LBIS:AddItem(specPreRaid, "226860", LBIS.L["Head"], "Alt") --Crown of Heroism
    LBIS:AddItem(specPreRaid, "7937", LBIS.L["Head"], "Alt") --Ornate Mithril Helm
    LBIS:AddItem(specPreRaid, "16731", LBIS.L["Head"], "Alt") --Helm of Valor
    LBIS:AddItem(specPreRaid, "275006", LBIS.L["Head"], "Alt") --Krol'dok Warplate Helmet
    LBIS:AddItem(specPreRaid, "287022", LBIS.L["Shoulder"], "BIS") --Spaulders of Containment
    LBIS:AddItem(specPreRaid, "20057", LBIS.L["Shoulder"], "Alt") --Highlander's Plate Spaulders
    LBIS:AddItem(specPreRaid, "20212", LBIS.L["Shoulder"], "Alt") --Defiler's Plate Spaulders
    LBIS:AddItem(specPreRaid, "271959", LBIS.L["Shoulder"], "Alt") --Theramore Spaulders
    LBIS:AddItem(specPreRaid, "272108", LBIS.L["Shoulder"], "Alt") --Darkspear Spaulders
    LBIS:AddItem(specPreRaid, "277236", LBIS.L["Shoulder"], "Alt") --Pauldrons of Vindication
    LBIS:AddItem(specPreRaid, "272414", LBIS.L["Back"], "BIS") --Howler's Furs
    LBIS:AddItem(specPreRaid, "20068", LBIS.L["Back"], "Alt") --Deathguard's Cloak
    LBIS:AddItem(specPreRaid, "20073", LBIS.L["Back"], "Alt") --Cloak of the Honor Guard
    LBIS:AddItem(specPreRaid, "22337", LBIS.L["Back"], "Alt") --Shroud of Domination
    LBIS:AddItem(specPreRaid, "13340", LBIS.L["Back"], "Alt") --Cape of the Black Baron
    LBIS:AddItem(specPreRaid, "18328", LBIS.L["Back"], "Alt") --Shadewood Cloak
    LBIS:AddItem(specPreRaid, "252484", LBIS.L["Chest"], "BIS") --Timbermaw Tunic
    LBIS:AddItem(specPreRaid, "226862", LBIS.L["Chest"], "Alt") --Breastplate of Heroism
    LBIS:AddItem(specPreRaid, "12895", LBIS.L["Chest"], "Alt") --Breastplate of the Chromatic Flight
    LBIS:AddItem(specPreRaid, "226872", LBIS.L["Chest"], "Alt") --Chestguard of Heroism
    LBIS:AddItem(specPreRaid, "16730", LBIS.L["Chest"], "Alt") --Breastplate of Valor
    LBIS:AddItem(specPreRaid, "250594", LBIS.L["Chest"], "Alt") --Blessed Plate Chest
    LBIS:AddItem(specPreRaid, "12936", LBIS.L["Wrist"], "BIS") --Battleborn Armbraces
    LBIS:AddItem(specPreRaid, "19578", LBIS.L["Wrist"], "Alt") --Berserker Bracers
    LBIS:AddItem(specPreRaid, "13400", LBIS.L["Wrist"], "Alt") --Vambraces of the Sadist
    LBIS:AddItem(specPreRaid, "18533", LBIS.L["Wrist"], "Alt") --Gordok Bracers of Power
    LBIS:AddItem(specPreRaid, "15860", LBIS.L["Wrist"], "Alt") --Blinkstrike Armguards
    LBIS:AddItem(specPreRaid, "22205", LBIS.L["Wrist"], "Alt") --Black Steel Bindings
    LBIS:AddItem(specPreRaid, "226861", LBIS.L["Hands"], "BIS") --Gauntlets of Heroism
    LBIS:AddItem(specPreRaid, "13162", LBIS.L["Hands"], "Alt") --Reiver Claws
    LBIS:AddItem(specPreRaid, "18722", LBIS.L["Hands"], "Alt") --Death Grips
    LBIS:AddItem(specPreRaid, "11745", LBIS.L["Hands"], "Alt") --Fists of Phalanx
    LBIS:AddItem(specPreRaid, "18366", LBIS.L["Hands"], "Alt") --Gordok's Handguards
    LBIS:AddItem(specPreRaid, "250551", LBIS.L["Hands"], "Alt") --Officer's Gloves
    LBIS:AddItem(specPreRaid, "276742", LBIS.L["Waist"], "BIS") --Girdle of Extracted Answers
    LBIS:AddItem(specPreRaid, "19087", LBIS.L["Waist"], "Alt") --Frostwolf Plate Belt
    LBIS:AddItem(specPreRaid, "19091", LBIS.L["Waist"], "Alt") --Stormpike Plate Girdle
    LBIS:AddItem(specPreRaid, "260184", LBIS.L["Waist"], "Alt") --Cliff Walker's Cinch
    LBIS:AddItem(specPreRaid, "226864", LBIS.L["Waist"], "Alt") --Belt of Heroism
    LBIS:AddItem(specPreRaid, "13959", LBIS.L["Waist"], "Alt") --Omokk's Girth Restrainer
    LBIS:AddItem(specPreRaid, "13498", LBIS.L["Legs"], "BIS") --Handcrafted Mastersmith Leggings
    LBIS:AddItem(specPreRaid, "22651", LBIS.L["Legs"], "Alt") --Outrider's Plate Legguards
    LBIS:AddItem(specPreRaid, "22672", LBIS.L["Legs"], "Alt") --Sentinel's Plate Legguards
    LBIS:AddItem(specPreRaid, "16732", LBIS.L["Legs"], "Alt") --Legplates of Valor
    LBIS:AddItem(specPreRaid, "14554", LBIS.L["Legs"], "Alt") --Cloudkeeper Legplates
    LBIS:AddItem(specPreRaid, "226859", LBIS.L["Legs"], "Alt") --Legplates of Heroism
    LBIS:AddItem(specPreRaid, "226857", LBIS.L["Feet"], "BIS") --Battleboots of Heroism
    LBIS:AddItem(specPreRaid, "20048", LBIS.L["Feet"], "Alt") --Highlander's Plate Greaves
    LBIS:AddItem(specPreRaid, "20208", LBIS.L["Feet"], "Alt") --Defiler's Plate Greaves
    LBIS:AddItem(specPreRaid, "12555", LBIS.L["Feet"], "Alt") --Battlechaser's Greaves
    LBIS:AddItem(specPreRaid, "275627", LBIS.L["Feet"], "Alt") --Clutchlord's Stompers
    LBIS:AddItem(specPreRaid, "13070", LBIS.L["Feet"], "Alt") --Sapphiron's Scale Boots
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "BIS") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "Alt") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "11933", LBIS.L["Neck"], "Alt") --Imperial Jewel
    LBIS:AddItem(specPreRaid, "274955", LBIS.L["Neck"], "Alt") --Clobrok's Block Rock
    LBIS:AddItem(specPreRaid, "17044", LBIS.L["Neck"], "Alt") --Will of the Martyr
    LBIS:AddItem(specPreRaid, "277202", LBIS.L["Neck"], "Alt") --Artifact Seeker's Pendant
    LBIS:AddItem(specPreRaid, "17713", LBIS.L["Ring"], "BIS") --Blackstone Ring
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "284102", LBIS.L["Ring"], "Alt") --Signet of the Soulless Rider
    LBIS:AddItem(specPreRaid, "12548", LBIS.L["Ring"], "Alt") --Magni's Will
    LBIS:AddItem(specPreRaid, "19510", LBIS.L["Ring"], "Alt") --Legionnaire's Band
    LBIS:AddItem(specPreRaid, "19514", LBIS.L["Ring"], "Alt") --Protector's Band
    LBIS:AddItem(specPreRaid, "13098", LBIS.L["Ring"], "Alt") --Painweaver Band
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "BIS") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "18466", LBIS.L["Trinket"], "BIS") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "Alt") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "19289", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specPreRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specPreRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specPreRaid, "12590", LBIS.L["Main Hand"], "BIS") --Felstriker
    LBIS:AddItem(specPreRaid, "14555", LBIS.L["Main Hand"], "Alt") --Alcor's Sunrazor
    LBIS:AddItem(specPreRaid, "13952", LBIS.L["Main Hand"], "Alt") --Iceblade Hacker
    LBIS:AddItem(specPreRaid, "12709", LBIS.L["Main Hand"], "Alt") --Pip's Skinner
    LBIS:AddItem(specPreRaid, "13368", LBIS.L["Main Hand"], "Alt") --Bonescraper
    LBIS:AddItem(specPreRaid, "10847", LBIS.L["Main Hand"], "Alt") --Dragon's Call
    LBIS:AddItem(specPreRaid, "1169", LBIS.L["Off Hand"], "BIS") --Blackskull Shield
    LBIS:AddItem(specPreRaid, "13375", LBIS.L["Off Hand"], "Alt") --Crest of Retribution
    LBIS:AddItem(specPreRaid, "1979", LBIS.L["Off Hand"], "Alt") --Wall of the Dead
    LBIS:AddItem(specPreRaid, "1168", LBIS.L["Off Hand"], "Alt") --Skullflame Shield
    LBIS:AddItem(specPreRaid, "13243", LBIS.L["Off Hand"], "Alt") --Argent Defender
    LBIS:AddItem(specPreRaid, "1204", LBIS.L["Off Hand"], "Alt") --The Green Tower
    LBIS:AddItem(specPreRaid, "18323", LBIS.L["Ranged"], "BIS") --Satyr's Bow
    LBIS:AddItem(specPreRaid, "280020", LBIS.L["Ranged"], "Alt") --Deep Jungle Rifle
    LBIS:AddItem(specPreRaid, "10624", LBIS.L["Ranged"], "Alt") --Stinging Bow
    LBIS:AddItem(specPreRaid, "12653", LBIS.L["Ranged"], "Alt") --Riphook
    LBIS:AddItem(specPreRaid, "13039", LBIS.L["Ranged"], "Alt") --Skull Splitting Crossbow
    LBIS:AddItem(specPreRaid, "280083", LBIS.L["Ranged"], "Alt") --Truesight Rifle

    LBIS:AddItem(specRaid, "12640", LBIS.L["Head"], "BIS") --Lionheart Helm
    LBIS:AddItem(specRaid, "280904", LBIS.L["Head"], "Alt") --Helm of Glory
    LBIS:AddItem(specRaid, "278258", LBIS.L["Head"], "Alt") --Greathelm of the Colossus
    LBIS:AddItem(specRaid, "20521", LBIS.L["Head"], "Alt") --Fury Visor
    LBIS:AddItem(specRaid, "278315", LBIS.L["Head"], "Alt") --Helm of the Unbreakable
    LBIS:AddItem(specRaid, "278432", LBIS.L["Head"], "Alt") --Helm of the Empty Vessel
    LBIS:AddItem(specRaid, "280903", LBIS.L["Shoulder"], "BIS") --Shoulders of Glory
    LBIS:AddItem(specRaid, "278613", LBIS.L["Shoulder"], "Alt") --Pit Lord Pauldrons
    LBIS:AddItem(specRaid, "278297", LBIS.L["Shoulder"], "Alt") --Thundercrest Pauldrons
    LBIS:AddItem(specRaid, "278915", LBIS.L["Shoulder"], "Alt") --Pauldrons of Shattered Summits
    LBIS:AddItem(specRaid, "280909", LBIS.L["Shoulder"], "Alt") --Pauldrons of Glory
    LBIS:AddItem(specRaid, "278526", LBIS.L["Shoulder"], "Alt") --Pauldrons of Zin-Azshari
    LBIS:AddItem(specRaid, "278446", LBIS.L["Back"], "BIS") --Cloak of the Verdant Conclave
    LBIS:AddItem(specRaid, "278215", LBIS.L["Back"], "Alt") --Drape of the Black Thorn
    LBIS:AddItem(specRaid, "278412", LBIS.L["Back"], "Alt") --Cloak of the Unerring
    LBIS:AddItem(specRaid, "18204", LBIS.L["Back"], "Alt") --Eskhandar's Pelt
    LBIS:AddItem(specRaid, "278514", LBIS.L["Back"], "Alt") --Shroud of Bygone Thrones
    LBIS:AddItem(specRaid, "20068", LBIS.L["Back"], "Alt") --Deathguard's Cloak
    LBIS:AddItem(specRaid, "280902", LBIS.L["Chest"], "BIS") --Breastplate of Glory
    LBIS:AddItem(specRaid, "279486", LBIS.L["Chest"], "Alt") --Dynastic Breastplate
    LBIS:AddItem(specRaid, "252484", LBIS.L["Chest"], "Alt") --Timbermaw Tunic
    LBIS:AddItem(specRaid, "226862", LBIS.L["Chest"], "Alt") --Breastplate of Heroism
    LBIS:AddItem(specRaid, "278500", LBIS.L["Chest"], "Alt") --Convergence Plate
    LBIS:AddItem(specRaid, "280908", LBIS.L["Chest"], "Alt") --Chestguard of Glory
    LBIS:AddItem(specRaid, "278685", LBIS.L["Wrist"], "BIS") --Armplates of Dominion
    LBIS:AddItem(specRaid, "278322", LBIS.L["Wrist"], "Alt") --Bearclaw Bracers
    LBIS:AddItem(specRaid, "278549", LBIS.L["Wrist"], "Alt") --Bracers of Royal Authority
    LBIS:AddItem(specRaid, "19578", LBIS.L["Wrist"], "Alt") --Berserker Bracers
    LBIS:AddItem(specRaid, "280211", LBIS.L["Wrist"], "Alt") --Bracers of Borrowed Power
    LBIS:AddItem(specRaid, "13400", LBIS.L["Wrist"], "Alt") --Vambraces of the Sadist
    LBIS:AddItem(specRaid, "280899", LBIS.L["Hands"], "BIS") --Gauntlets of Glory
    LBIS:AddItem(specRaid, "278277", LBIS.L["Hands"], "Alt") --Huntmaster's Gauntlets
    LBIS:AddItem(specRaid, "278239", LBIS.L["Hands"], "Alt") --Grips of Fading Life
    LBIS:AddItem(specRaid, "279493", LBIS.L["Hands"], "Alt") --Chillhowl's Dominion
    LBIS:AddItem(specRaid, "278537", LBIS.L["Hands"], "Alt") --Great-Horn Gauntlets
    LBIS:AddItem(specRaid, "271940", LBIS.L["Hands"], "Alt") --Theramore Gauntlets
    LBIS:AddItem(specRaid, "279517", LBIS.L["Waist"], "BIS") --Frost Giant Belt
    LBIS:AddItem(specRaid, "278989", LBIS.L["Waist"], "Alt") --Worldbreaker Belt
    LBIS:AddItem(specRaid, "278303", LBIS.L["Waist"], "Alt") --Shattering Star Girdle
    LBIS:AddItem(specRaid, "20041", LBIS.L["Waist"], "Alt") --Highlander's Plate Girdle
    LBIS:AddItem(specRaid, "20204", LBIS.L["Waist"], "Alt") --Defiler's Plate Girdle
    LBIS:AddItem(specRaid, "272403", LBIS.L["Waist"], "Alt") --Valiant's Waistguard
    LBIS:AddItem(specRaid, "278486", LBIS.L["Legs"], "BIS") --Mortal King Legguards
    LBIS:AddItem(specRaid, "278932", LBIS.L["Legs"], "Alt") --Undertow Legplates
    LBIS:AddItem(specRaid, "22651", LBIS.L["Legs"], "Alt") --Outrider's Plate Legguards
    LBIS:AddItem(specRaid, "22672", LBIS.L["Legs"], "Alt") --Sentinel's Plate Legguards
    LBIS:AddItem(specRaid, "278920", LBIS.L["Legs"], "Alt") --Talusguard Legplates
    LBIS:AddItem(specRaid, "13498", LBIS.L["Legs"], "Alt") --Handcrafted Mastersmith Leggings
    LBIS:AddItem(specRaid, "280900", LBIS.L["Feet"], "BIS") --Greaves of Glory
    LBIS:AddItem(specRaid, "278961", LBIS.L["Feet"], "Alt") --Earthshaker Sabatons
    LBIS:AddItem(specRaid, "278459", LBIS.L["Feet"], "Alt") --Direclaw Greaves
    LBIS:AddItem(specRaid, "280906", LBIS.L["Feet"], "Alt") --Sabatons of Glory
    LBIS:AddItem(specRaid, "278214", LBIS.L["Feet"], "Alt") --Rootbreaker Boots
    LBIS:AddItem(specRaid, "226857", LBIS.L["Feet"], "Alt") --Battleboots of Heroism
    LBIS:AddItem(specRaid, "278475", LBIS.L["Neck"], "BIS") --Gorget of Remorse
    LBIS:AddItem(specRaid, "279498", LBIS.L["Neck"], "Alt") --Locket of Forbidden Love
    LBIS:AddItem(specRaid, "278323", LBIS.L["Neck"], "Alt") --Great Bear's Mark
    LBIS:AddItem(specRaid, "278933", LBIS.L["Neck"], "Alt") --Riptide Pendant
    LBIS:AddItem(specRaid, "278271", LBIS.L["Neck"], "Alt") --Seed of Unreason
    LBIS:AddItem(specRaid, "18404", LBIS.L["Neck"], "Alt") --Onyxia Tooth Pendant
    LBIS:AddItem(specRaid, "278311", LBIS.L["Ring"], "BIS") --Ring of Last Light
    LBIS:AddItem(specRaid, "280212", LBIS.L["Ring"], "BIS") --Band of Fallen Ambition
    LBIS:AddItem(specRaid, "278506", LBIS.L["Ring"], "Alt") --Ring of Root and Star
    LBIS:AddItem(specRaid, "278921", LBIS.L["Ring"], "Alt") --Ring of Violet Diamonds
    LBIS:AddItem(specRaid, "278433", LBIS.L["Ring"], "Alt") --Loop of Lingering Echoes
    LBIS:AddItem(specRaid, "278945", LBIS.L["Ring"], "Alt") --The Uncertain Circle
    LBIS:AddItem(specRaid, "17713", LBIS.L["Ring"], "Alt") --Blackstone Ring
    LBIS:AddItem(specRaid, "19325", LBIS.L["Ring"], "Alt") --Don Julio's Band
    LBIS:AddItem(specRaid, "278426", LBIS.L["Ring"], "Alt") --Gloomrunner's Ring
    LBIS:AddItem(specRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specRaid, "19289", LBIS.L["Trinket"], "BIS") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specRaid, "18466", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specRaid, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(specRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specRaid, "17068", LBIS.L["Main Hand"], "BIS") --Deathbringer
    LBIS:AddItem(specRaid, "280207", LBIS.L["Main Hand"], "Alt") --Amalgamation Splitter
    LBIS:AddItem(specRaid, "17075", LBIS.L["Main Hand"], "Alt") --Vis'kag the Bloodletter
    LBIS:AddItem(specRaid, "278220", LBIS.L["Main Hand"], "Alt") --Stormwraith's Talon
    LBIS:AddItem(specRaid, "278224", LBIS.L["Main Hand"], "Alt") --Yjn'raathma, Sword of the Still Wind
    LBIS:AddItem(specRaid, "278555", LBIS.L["Main Hand"], "Alt") --Deepscar Knucklebreaker
    LBIS:AddItem(specRaid, "18168", LBIS.L["Off Hand"], "BIS") --Force Reactive Disk
    LBIS:AddItem(specRaid, "13375", LBIS.L["Off Hand"], "Alt") --Crest of Retribution
    LBIS:AddItem(specRaid, "1169", LBIS.L["Off Hand"], "Alt") --Blackskull Shield
    LBIS:AddItem(specRaid, "1979", LBIS.L["Off Hand"], "Alt") --Wall of the Dead
    LBIS:AddItem(specRaid, "278658", LBIS.L["Off Hand"], "Alt") --Crystalline Rampart
    LBIS:AddItem(specRaid, "1168", LBIS.L["Off Hand"], "Alt") --Skullflame Shield
    LBIS:AddItem(specRaid, "278666", LBIS.L["Ranged"], "BIS") --Crystalstring Hornbow
    LBIS:AddItem(specRaid, "278260", LBIS.L["Ranged"], "Alt") --Wraithfang Knives
    LBIS:AddItem(specRaid, "18323", LBIS.L["Ranged"], "Alt") --Satyr's Bow
    LBIS:AddItem(specRaid, "278540", LBIS.L["Ranged"], "Alt") --Starlight Throwing Knives
    LBIS:AddItem(specRaid, "280020", LBIS.L["Ranged"], "Alt") --Deep Jungle Rifle
    LBIS:AddItem(specRaid, "228165", LBIS.L["Ranged"], "Alt") --Dragonslayer's Javelin
end
