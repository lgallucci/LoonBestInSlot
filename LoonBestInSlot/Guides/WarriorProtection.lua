function LBIS:LoadWarriorProtection()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Warrior"], LBIS.L["Protection"], "PreRaid", "https://www.wowhead.com/forever/guide/classes/warrior/protection/bis-gear")

    LBIS:AddEnchant(specPreRaid, "15400", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(specPreRaid, "15397", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(specPreRaid, "22599", LBIS.L["Shoulder"]) --Chromatic Mantle of the Dawn
    LBIS:AddEnchant(specPreRaid, "22597", LBIS.L["Shoulder"]) --Nature Mantle of the Dawn
    LBIS:AddEnchant(specPreRaid, "1249060", LBIS.L["Neck"]) --Enchant Necklace - Deflection
    LBIS:AddEnchant(specPreRaid, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(specPreRaid, "1249019", LBIS.L["Neck"]) --Enchant Necklace - Strength
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20015", LBIS.L["Back"]) --Enchant Cloak - Superior Defense
    LBIS:AddEnchant(specPreRaid, "20026", LBIS.L["Chest"]) --Enchant Chest - Major Stamina
    LBIS:AddEnchant(specPreRaid, "19057", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "1254772", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Forceful Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "20011", LBIS.L["Wrist"]) --Enchant Bracer - Superior Stamina
    LBIS:AddEnchant(specPreRaid, "1248665", LBIS.L["Wrist"]) --Enchant Bracer - Superior Deflection
    LBIS:AddEnchant(specPreRaid, "20010", LBIS.L["Wrist"]) --Enchant Bracer - Superior Strength
    LBIS:AddEnchant(specPreRaid, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(specPreRaid, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(specPreRaid, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(specPreRaid, "20020", LBIS.L["Feet"]) --Enchant Boots - Greater Stamina
    LBIS:AddEnchant(specPreRaid, "20023", LBIS.L["Feet"]) --Formula: Enchant Boots - Greater Agility
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed
    LBIS:AddEnchant(specPreRaid, "23800", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Agility
    LBIS:AddEnchant(specPreRaid, "1248760", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Recovery
    LBIS:AddEnchant(specPreRaid, "20034", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(specPreRaid, "13898", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Fiery Weapon
    LBIS:AddEnchant(specPreRaid, "23799", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Strength
    LBIS:AddEnchant(specPreRaid, "6296", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Fiery Blaze Enchantment
    LBIS:AddEnchant(specPreRaid, "20017", LBIS.L["Off Hand"]) --Enchant Shield - Greater Stamina
    LBIS:AddEnchant(specPreRaid, "13817", LBIS.L["Off Hand"]) --Enchant Shield - Stamina
    LBIS:AddEnchant(specPreRaid, "13689", LBIS.L["Off Hand"]) --Enchant Shield - Lesser Block
    LBIS:AddEnchant(specPreRaid, "16623", LBIS.L["Off Hand"]) --Thorium Shield Spike
    LBIS:AddEnchant(specPreRaid, "9781", LBIS.L["Off Hand"]) --Mithril Shield Spike

    LBIS:AddItem(specPreRaid, "12640", LBIS.L["Head"], "BIS") --Lionheart Helm
    LBIS:AddItem(specPreRaid, "22411", LBIS.L["Head"], "Alt") --Helm of the Executioner
    LBIS:AddItem(specPreRaid, "226869", LBIS.L["Head"], "Alt") --Faceguard of Heroism
    LBIS:AddItem(specPreRaid, "226860", LBIS.L["Head"], "Alt") --Crown of Heroism
    LBIS:AddItem(specPreRaid, "12620", LBIS.L["Head"], "Alt") --Enchanted Thorium Helm
    LBIS:AddItem(specPreRaid, "287019", LBIS.L["Head"], "Alt") --Defias Enforcer's Mask
    LBIS:AddItem(specPreRaid, "226867", LBIS.L["Shoulder"], "BIS") --Pauldrons of Heroism
    LBIS:AddItem(specPreRaid, "287022", LBIS.L["Shoulder"], "Alt") --Spaulders of Containment
    LBIS:AddItem(specPreRaid, "12557", LBIS.L["Shoulder"], "Alt") --Ebonsteel Spaulders
    LBIS:AddItem(specPreRaid, "20517", LBIS.L["Shoulder"], "Alt") --Razorsteel Shoulders
    LBIS:AddItem(specPreRaid, "272637", LBIS.L["Shoulder"], "Alt") --Premier Mortarplate Shoulders
    LBIS:AddItem(specPreRaid, "250577", LBIS.L["Shoulder"], "Alt") --Sentinel's Pauldrons
    LBIS:AddItem(specPreRaid, "272415", LBIS.L["Back"], "BIS") --Stalwart Cloak
    LBIS:AddItem(specPreRaid, "272414", LBIS.L["Back"], "Alt") --Howler's Furs
    LBIS:AddItem(specPreRaid, "18511", LBIS.L["Back"], "Alt") --Shifting Cloak
    LBIS:AddItem(specPreRaid, "13397", LBIS.L["Back"], "Alt") --Stoneskin Gargoyle Cape
    LBIS:AddItem(specPreRaid, "276737", LBIS.L["Back"], "Alt") --Cloak of the Tidemistress
    LBIS:AddItem(specPreRaid, "12895", LBIS.L["Chest"], "BIS") --Breastplate of the Chromatic Flight
    LBIS:AddItem(specPreRaid, "226862", LBIS.L["Chest"], "Alt") --Breastplate of Heroism
    LBIS:AddItem(specPreRaid, "11726", LBIS.L["Chest"], "Alt") --Savage Gladiator Chain
    LBIS:AddItem(specPreRaid, "226872", LBIS.L["Chest"], "Alt") --Chestguard of Heroism
    LBIS:AddItem(specPreRaid, "280073", LBIS.L["Chest"], "Alt") --Burnished Pridescales
    LBIS:AddItem(specPreRaid, "15413", LBIS.L["Chest"], "Alt") --Ornate Adamantium Breastplate
    LBIS:AddItem(specPreRaid, "226865", LBIS.L["Wrist"], "BIS") --Wristguards of Heroism
    LBIS:AddItem(specPreRaid, "12936", LBIS.L["Wrist"], "Alt") --Battleborn Armbraces
    LBIS:AddItem(specPreRaid, "280010", LBIS.L["Wrist"], "Alt") --Gargantuan Wristguards
    LBIS:AddItem(specPreRaid, "13400", LBIS.L["Wrist"], "Alt") --Vambraces of the Sadist
    LBIS:AddItem(specPreRaid, "280061", LBIS.L["Wrist"], "Alt") --Spike Crested Bracers
    LBIS:AddItem(specPreRaid, "226870", LBIS.L["Hands"], "BIS") --Handguards of Heroism
    LBIS:AddItem(specPreRaid, "226861", LBIS.L["Hands"], "Alt") --Gauntlets of Heroism
    LBIS:AddItem(specPreRaid, "14551", LBIS.L["Hands"], "Alt") --Edgemaster's Handguards
    LBIS:AddItem(specPreRaid, "13162", LBIS.L["Hands"], "Alt") --Reiver Claws
    LBIS:AddItem(specPreRaid, "280086", LBIS.L["Hands"], "Alt") --Octofinger Gauntlets
    LBIS:AddItem(specPreRaid, "12639", LBIS.L["Hands"], "Alt") --Stronghold Gauntlets
    LBIS:AddItem(specPreRaid, "867", LBIS.L["Hands"], "BIS") --Gloves of Holy Might
    LBIS:AddItem(specPreRaid, "272403", LBIS.L["Waist"], "BIS") --Valiant's Waistguard
    LBIS:AddItem(specPreRaid, "276742", LBIS.L["Waist"], "Alt") --Girdle of Extracted Answers
    LBIS:AddItem(specPreRaid, "13142", LBIS.L["Waist"], "Alt") --Brigam Girdle
    LBIS:AddItem(specPreRaid, "226866", LBIS.L["Waist"], "Alt") --Waistguard of Heroism
    LBIS:AddItem(specPreRaid, "13502", LBIS.L["Waist"], "Alt") --Handcrafted Mastersmith Girdle
    LBIS:AddItem(specPreRaid, "13498", LBIS.L["Legs"], "BIS") --Handcrafted Mastersmith Leggings
    LBIS:AddItem(specPreRaid, "22672", LBIS.L["Legs"], "Alt") --Sentinel's Plate Legguards
    LBIS:AddItem(specPreRaid, "226868", LBIS.L["Legs"], "Alt") --Legguards of Heroism
    LBIS:AddItem(specPreRaid, "280024", LBIS.L["Legs"], "Alt") --Legplates of Reinforced Crystal
    LBIS:AddItem(specPreRaid, "22328", LBIS.L["Legs"], "Alt") --Legplates of Vigilance
    LBIS:AddItem(specPreRaid, "287033", LBIS.L["Feet"], "BIS") --Furbolg Berserker's Boots
    LBIS:AddItem(specPreRaid, "226871", LBIS.L["Feet"], "Alt") --Sabatons of Heroism
    LBIS:AddItem(specPreRaid, "13259", LBIS.L["Feet"], "Alt") --Ribsteel Footguards
    LBIS:AddItem(specPreRaid, "13070", LBIS.L["Feet"], "Alt") --Sapphiron's Scale Boots
    LBIS:AddItem(specPreRaid, "18521", LBIS.L["Feet"], "Alt") --Grimy Metal Boots
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "BIS") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "22150", LBIS.L["Neck"], "Alt") --Beads of Ogre Might
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "Alt") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "275736", LBIS.L["Neck"], "Alt") --Horn of Ve'han
    LBIS:AddItem(specPreRaid, "17044", LBIS.L["Neck"], "Alt") --Will of the Martyr
    LBIS:AddItem(specPreRaid, "13091", LBIS.L["Neck"], "Alt") --Medallion of Grand Marshal Morris
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "Alt") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "17713", LBIS.L["Ring"], "Alt") --Blackstone Ring
    LBIS:AddItem(specPreRaid, "12548", LBIS.L["Ring"], "Alt") --Magni's Will
    LBIS:AddItem(specPreRaid, "13098", LBIS.L["Ring"], "Alt") --Painweaver Band
    LBIS:AddItem(specPreRaid, "2246", LBIS.L["Ring"], "Alt") --Myrmidon's Signet
    LBIS:AddItem(specPreRaid, "13373", LBIS.L["Ring"], "Alt") --Band of Flesh
    LBIS:AddItem(specPreRaid, "280015", LBIS.L["Ring"], "Alt") --Venomvessel Ring
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "BIS") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "18466", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "Alt") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "19289", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specPreRaid, "272440", LBIS.L["Trinket"], "Alt") --Defender's Grip Stabilizer
    LBIS:AddItem(specPreRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specPreRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "14557", LBIS.L["Trinket"], "Alt") --The Lion Horn of Stormwind
    LBIS:AddItem(specPreRaid, "11810", LBIS.L["Trinket"], "Alt") --Force of Will
    LBIS:AddItem(specPreRaid, "20071", LBIS.L["Trinket"], "Alt") --Talisman of Arathor
    LBIS:AddItem(specPreRaid, "11684", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "BIS") --Ironfoe
    LBIS:AddItem(specPreRaid, "13952", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Iceblade Hacker
    LBIS:AddItem(specPreRaid, "22384", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Persuader
    LBIS:AddItem(specPreRaid, "12590", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Felstriker
    LBIS:AddItem(specPreRaid, "15806", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Mirah's Song
    LBIS:AddItem(specPreRaid, "280022", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Scaleguard Scimitar
    LBIS:AddItem(specPreRaid, "12940", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Dal'Rend's Sacred Charge
    LBIS:AddItem(specPreRaid, "280012", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Talon of Tor'Rel
    LBIS:AddItem(specPreRaid, "2244", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Krol Blade
    LBIS:AddItem(specPreRaid, "17705", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Thrash Blade
    LBIS:AddItem(specPreRaid, "280029", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Cinderedge Crescent
    LBIS:AddItem(specPreRaid, "19321", LBIS.L["Off Hand"], "BIS") --The Immovable Object
    LBIS:AddItem(specPreRaid, "1169", LBIS.L["Off Hand"], "Alt") --Blackskull Shield
    LBIS:AddItem(specPreRaid, "18696", LBIS.L["Off Hand"], "Alt") --Intricately Runed Shield
    LBIS:AddItem(specPreRaid, "18673", LBIS.L["Off Hand"], "Alt") --Avalanchion's Stony Hide
    LBIS:AddItem(specPreRaid, "280063", LBIS.L["Off Hand"], "Alt") --Bloodfur Bulwark
    LBIS:AddItem(specPreRaid, "18499", LBIS.L["Off Hand"], "Alt") --Barrier Shield
    LBIS:AddItem(specPreRaid, "12602", LBIS.L["Off Hand"], "Alt") --Draconian Deflector
    LBIS:AddItem(specPreRaid, "18323", LBIS.L["Ranged"], "BIS") --Satyr's Bow
    LBIS:AddItem(specPreRaid, "280020", LBIS.L["Ranged"], "Alt") --Deep Jungle Rifle
    LBIS:AddItem(specPreRaid, "19107", LBIS.L["Ranged"], "Alt") --Bloodseeker
    LBIS:AddItem(specPreRaid, "12651", LBIS.L["Ranged"], "Alt") --Blackcrow
    LBIS:AddItem(specPreRaid, "280083", LBIS.L["Ranged"], "Alt") --Truesight Rifle
    LBIS:AddItem(specPreRaid, "16996", LBIS.L["Ranged"], "Alt") --Gorewood Bow
    LBIS:AddItem(specPreRaid, "2100", LBIS.L["Ranged"], "Alt") --Precisely Calibrated Boomstick
end
