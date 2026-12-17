function LBIS:LoadWarriorFuryProtection()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Warrior"], LBIS.L["Fury Protection"], LBIS.L["PreRaid"], "https://mythicsim.com/wow-forever/bis/fury-protection-warrior")

    LBIS:AddEnchant(specPreRaid, "15400", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(specPreRaid, "15397", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(specPreRaid, "22599", LBIS.L["Shoulder"]) --Chromatic Mantle of the Dawn
    LBIS:AddEnchant(specPreRaid, "22597", LBIS.L["Shoulder"]) --Nature Mantle of the Dawn
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20015", LBIS.L["Back"]) --Enchant Cloak - Superior Defense
    LBIS:AddEnchant(specPreRaid, "1254772", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Forceful Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "20026", LBIS.L["Chest"]) --Enchant Chest - Major Stamina
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "19057", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1248665", LBIS.L["Wrist"]) --Enchant Bracer - Superior Deflection
    LBIS:AddEnchant(specPreRaid, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(specPreRaid, "20011", LBIS.L["Wrist"]) --Enchant Bracer - Superior Stamina
    LBIS:AddEnchant(specPreRaid, "20010", LBIS.L["Wrist"]) --Enchant Bracer - Superior Strength
    LBIS:AddEnchant(specPreRaid, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(specPreRaid, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed
    LBIS:AddEnchant(specPreRaid, "20023", LBIS.L["Feet"]) --Formula: Enchant Boots - Greater Agility
    LBIS:AddEnchant(specPreRaid, "20020", LBIS.L["Feet"]) --Enchant Boots - Greater Stamina
    LBIS:AddEnchant(specPreRaid, "1249060", LBIS.L["Neck"]) --Enchant Necklace - Deflection
    LBIS:AddEnchant(specPreRaid, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(specPreRaid, "1249019", LBIS.L["Neck"]) --Enchant Necklace - Strength
    LBIS:AddEnchant(specPreRaid, "1248760", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Recovery
    LBIS:AddEnchant(specPreRaid, "23800", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Agility
    LBIS:AddEnchant(specPreRaid, "23799", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Strength
    LBIS:AddEnchant(specPreRaid, "20034", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(specPreRaid, "13898", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Fiery Weapon
    LBIS:AddEnchant(specPreRaid, "6296", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Fiery Blaze Enchantment
    LBIS:AddEnchant(specPreRaid, "20017", LBIS.L["Off Hand"]) --Enchant Shield - Greater Stamina
    LBIS:AddEnchant(specPreRaid, "16623", LBIS.L["Off Hand"]) --Thorium Shield Spike
    LBIS:AddEnchant(specPreRaid, "13817", LBIS.L["Off Hand"]) --Enchant Shield - Stamina
    LBIS:AddEnchant(specPreRaid, "13689", LBIS.L["Off Hand"]) --Enchant Shield - Lesser Block
    LBIS:AddEnchant(specPreRaid, "9781", LBIS.L["Off Hand"]) --Mithril Shield Spike

    LBIS:AddItem(specPreRaid, "12640", LBIS.L["Head"], "BIS") --Lionheart Helm
    LBIS:AddItem(specPreRaid, "20521", LBIS.L["Head"], "Alt") --Fury Visor
    LBIS:AddItem(specPreRaid, "226860", LBIS.L["Head"], "Alt") --Crown of Heroism
    LBIS:AddItem(specPreRaid, "7937", LBIS.L["Head"], "Alt") --Ornate Mithril Helm
    LBIS:AddItem(specPreRaid, "275006", LBIS.L["Head"], "Alt") --Krol'dok Warplate Helmet
    LBIS:AddItem(specPreRaid, "16731", LBIS.L["Head"], "Alt") --Helm of Valor
    LBIS:AddItem(specPreRaid, "226858", LBIS.L["Shoulder"], "BIS") --Spaulders of Heroism
    LBIS:AddItem(specPreRaid, "226867", LBIS.L["Shoulder"], "Alt") --Pauldrons of Heroism
    LBIS:AddItem(specPreRaid, "20212", LBIS.L["Shoulder"], "Alt") --Defiler's Plate Spaulders
    LBIS:AddItem(specPreRaid, "272108", LBIS.L["Shoulder"], "Alt") --Darkspear Spaulders
    LBIS:AddItem(specPreRaid, "277236", LBIS.L["Shoulder"], "Alt") --Pauldrons of Vindication
    LBIS:AddItem(specPreRaid, "18384", LBIS.L["Shoulder"], "Alt") --Bile-etched Spaulders
    LBIS:AddItem(specPreRaid, "20057", LBIS.L["Shoulder"], "Alt") --Highlander's Plate Spaulders
    LBIS:AddItem(specPreRaid, "271959", LBIS.L["Shoulder"], "Alt") --Theramore Spaulders
    LBIS:AddItem(specPreRaid, "20068", LBIS.L["Back"], "BIS") --Deathguard's Cloak
    LBIS:AddItem(specPreRaid, "20073", LBIS.L["Back"], "Alt") --Cloak of the Honor Guard
    LBIS:AddItem(specPreRaid, "22337", LBIS.L["Back"], "Alt") --Shroud of Domination
    LBIS:AddItem(specPreRaid, "13340", LBIS.L["Back"], "Alt") --Cape of the Black Baron
    LBIS:AddItem(specPreRaid, "18328", LBIS.L["Back"], "Alt") --Shadewood Cloak
    LBIS:AddItem(specPreRaid, "272414", LBIS.L["Back"], "Alt") --Howler's Furs
    LBIS:AddItem(specPreRaid, "284100", LBIS.L["Back"], "Alt") --Horseman's Unyielding Shroud
    LBIS:AddItem(specPreRaid, "226862", LBIS.L["Chest"], "BIS") --Breastplate of Heroism
    LBIS:AddItem(specPreRaid, "226872", LBIS.L["Chest"], "Alt") --Chestguard of Heroism
    LBIS:AddItem(specPreRaid, "12895", LBIS.L["Chest"], "Alt") --Breastplate of the Chromatic Flight
    LBIS:AddItem(specPreRaid, "16730", LBIS.L["Chest"], "Alt") --Breastplate of Valor
    LBIS:AddItem(specPreRaid, "250594", LBIS.L["Chest"], "Alt") --Blessed Plate Chest
    LBIS:AddItem(specPreRaid, "16726", LBIS.L["Chest"], "Alt") --Lightforge Breastplate
    LBIS:AddItem(specPreRaid, "12936", LBIS.L["Wrist"], "BIS") --Battleborn Armbraces
    LBIS:AddItem(specPreRaid, "19578", LBIS.L["Wrist"], "Alt") --Berserker Bracers
    LBIS:AddItem(specPreRaid, "13400", LBIS.L["Wrist"], "Alt") --Vambraces of the Sadist
    LBIS:AddItem(specPreRaid, "18533", LBIS.L["Wrist"], "Alt") --Gordok Bracers of Power
    LBIS:AddItem(specPreRaid, "22205", LBIS.L["Wrist"], "Alt") --Black Steel Bindings
    LBIS:AddItem(specPreRaid, "250581", LBIS.L["Wrist"], "Alt") --Officer's Wristguards
    LBIS:AddItem(specPreRaid, "226861", LBIS.L["Hands"], "BIS") --Gauntlets of Heroism
    LBIS:AddItem(specPreRaid, "272095", LBIS.L["Hands"], "Alt") --Raider Gauntlets
    LBIS:AddItem(specPreRaid, "13162", LBIS.L["Hands"], "Alt") --Reiver Claws
    LBIS:AddItem(specPreRaid, "11745", LBIS.L["Hands"], "Alt") --Fists of Phalanx
    LBIS:AddItem(specPreRaid, "18722", LBIS.L["Hands"], "Alt") --Death Grips
    LBIS:AddItem(specPreRaid, "18366", LBIS.L["Hands"], "Alt") --Gordok's Handguards
    LBIS:AddItem(specPreRaid, "271940", LBIS.L["Hands"], "Alt") --Theramore Gauntlets
    LBIS:AddItem(specPreRaid, "226864", LBIS.L["Waist"], "BIS") --Belt of Heroism
    LBIS:AddItem(specPreRaid, "20204", LBIS.L["Waist"], "Alt") --Defiler's Plate Girdle
    LBIS:AddItem(specPreRaid, "272403", LBIS.L["Waist"], "Alt") --Valiant's Waistguard
    LBIS:AddItem(specPreRaid, "19087", LBIS.L["Waist"], "Alt") --Frostwolf Plate Belt
    LBIS:AddItem(specPreRaid, "260184", LBIS.L["Waist"], "Alt") --Cliff Walker's Cinch
    LBIS:AddItem(specPreRaid, "13959", LBIS.L["Waist"], "Alt") --Omokk's Girth Restrainer
    LBIS:AddItem(specPreRaid, "20041", LBIS.L["Waist"], "Alt") --Highlander's Plate Girdle
    LBIS:AddItem(specPreRaid, "19091", LBIS.L["Waist"], "Alt") --Stormpike Plate Girdle
    LBIS:AddItem(specPreRaid, "226859", LBIS.L["Legs"], "BIS") --Legplates of Heroism
    LBIS:AddItem(specPreRaid, "22651", LBIS.L["Legs"], "Alt") --Outrider's Plate Legguards
    LBIS:AddItem(specPreRaid, "14554", LBIS.L["Legs"], "Alt") --Cloudkeeper Legplates
    LBIS:AddItem(specPreRaid, "250598", LBIS.L["Legs"], "Alt") --Champion's Legplates
    LBIS:AddItem(specPreRaid, "280024", LBIS.L["Legs"], "Alt") --Legplates of Reinforced Crystal
    LBIS:AddItem(specPreRaid, "16732", LBIS.L["Legs"], "Alt") --Legplates of Valor
    LBIS:AddItem(specPreRaid, "22672", LBIS.L["Legs"], "Alt") --Sentinel's Plate Legguards
    LBIS:AddItem(specPreRaid, "226857", LBIS.L["Feet"], "BIS") --Battleboots of Heroism
    LBIS:AddItem(specPreRaid, "287033", LBIS.L["Feet"], "Alt") --Furbolg Berserker's Boots
    LBIS:AddItem(specPreRaid, "12555", LBIS.L["Feet"], "Alt") --Battlechaser's Greaves
    LBIS:AddItem(specPreRaid, "20208", LBIS.L["Feet"], "Alt") --Defiler's Plate Greaves
    LBIS:AddItem(specPreRaid, "275627", LBIS.L["Feet"], "Alt") --Clutchlord's Stompers
    LBIS:AddItem(specPreRaid, "13070", LBIS.L["Feet"], "Alt") --Sapphiron's Scale Boots
    LBIS:AddItem(specPreRaid, "20048", LBIS.L["Feet"], "Alt") --Highlander's Plate Greaves
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "BIS") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "Alt") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "11933", LBIS.L["Neck"], "Alt") --Imperial Jewel
    LBIS:AddItem(specPreRaid, "17044", LBIS.L["Neck"], "Alt") --Will of the Martyr
    LBIS:AddItem(specPreRaid, "12059", LBIS.L["Neck"], "Alt") --Conqueror's Medallion
    LBIS:AddItem(specPreRaid, "277202", LBIS.L["Neck"], "Alt") --Artifact Seeker's Pendant
    LBIS:AddItem(specPreRaid, "12929", LBIS.L["Neck"], "Alt") --Emberfury Talisman
    LBIS:AddItem(specPreRaid, "17713", LBIS.L["Ring"], "BIS") --Blackstone Ring
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "284102", LBIS.L["Ring"], "Alt") --Signet of the Soulless Rider
    LBIS:AddItem(specPreRaid, "19510", LBIS.L["Ring"], "Alt") --Legionnaire's Band
    LBIS:AddItem(specPreRaid, "13098", LBIS.L["Ring"], "Alt") --Painweaver Band
    LBIS:AddItem(specPreRaid, "284282", LBIS.L["Ring"], "Alt") --Queen Guard's Royal Seal
    LBIS:AddItem(specPreRaid, "2246", LBIS.L["Ring"], "Alt") --Myrmidon's Signet
    LBIS:AddItem(specPreRaid, "12548", LBIS.L["Ring"], "Alt") --Magni's Will
    LBIS:AddItem(specPreRaid, "19514", LBIS.L["Ring"], "Alt") --Protector's Band
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "BIS") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specPreRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specPreRaid, "19289", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specPreRaid, "12590", LBIS.L["Main Hand"], "BIS") --Felstriker
    LBIS:AddItem(specPreRaid, "14555", LBIS.L["Main Hand"], "Alt") --Alcor's Sunrazor
    LBIS:AddItem(specPreRaid, "12709", LBIS.L["Main Hand"], "Alt") --Pip's Skinner
    LBIS:AddItem(specPreRaid, "13368", LBIS.L["Main Hand"], "Alt") --Bonescraper
    LBIS:AddItem(specPreRaid, "12795", LBIS.L["Main Hand"], "Alt") --Blood Talon
    LBIS:AddItem(specPreRaid, "14024", LBIS.L["Main Hand"], "Alt") --Frightalon
    LBIS:AddItem(specPreRaid, "18756", LBIS.L["Off Hand"], "BIS") --Dreadguard's Protector
    LBIS:AddItem(specPreRaid, "13375", LBIS.L["Off Hand"], "Alt") --Crest of Retribution
    LBIS:AddItem(specPreRaid, "1979", LBIS.L["Off Hand"], "Alt") --Wall of the Dead
    LBIS:AddItem(specPreRaid, "7747", LBIS.L["Off Hand"], "Alt") --Vile Protector
    LBIS:AddItem(specPreRaid, "1168", LBIS.L["Off Hand"], "Alt") --Skullflame Shield
    LBIS:AddItem(specPreRaid, "1204", LBIS.L["Off Hand"], "Alt") --The Green Tower
    LBIS:AddItem(specPreRaid, "18323", LBIS.L["Ranged"], "BIS") --Satyr's Bow
    LBIS:AddItem(specPreRaid, "280020", LBIS.L["Ranged"], "Alt") --Deep Jungle Rifle
    LBIS:AddItem(specPreRaid, "12653", LBIS.L["Ranged"], "Alt") --Riphook
    LBIS:AddItem(specPreRaid, "280083", LBIS.L["Ranged"], "Alt") --Truesight Rifle
    LBIS:AddItem(specPreRaid, "10624", LBIS.L["Ranged"], "Alt") --Stinging Bow
    LBIS:AddItem(specPreRaid, "13039", LBIS.L["Ranged"], "Alt") --Skull Splitting Crossbow
end
