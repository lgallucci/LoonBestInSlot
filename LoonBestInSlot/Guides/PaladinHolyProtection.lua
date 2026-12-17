function LBIS:LoadPaladinHolyProtection()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Paladin"], LBIS.L["Holy Protection"], "0", "https://mythicsim.com/wow-forever/bis/holy-protection-paladin")

    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "15400", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(specPreRaid, "22599", LBIS.L["Shoulder"]) --Chromatic Mantle of the Dawn
    LBIS:AddEnchant(specPreRaid, "22597", LBIS.L["Shoulder"]) --Nature Mantle of the Dawn
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20015", LBIS.L["Back"]) --Enchant Cloak - Superior Defense
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "20026", LBIS.L["Chest"]) --Enchant Chest - Major Stamina
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "19057", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1248665", LBIS.L["Wrist"]) --Enchant Bracer - Superior Deflection
    LBIS:AddEnchant(specPreRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specPreRaid, "20011", LBIS.L["Wrist"]) --Enchant Bracer - Superior Stamina
    LBIS:AddEnchant(specPreRaid, "20010", LBIS.L["Wrist"]) --Enchant Bracer - Superior Strength
    LBIS:AddEnchant(specPreRaid, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(specPreRaid, "1213622", LBIS.L["Hands"]) --Enchant Gloves - Holy Power
    LBIS:AddEnchant(specPreRaid, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed
    LBIS:AddEnchant(specPreRaid, "20020", LBIS.L["Feet"]) --Enchant Boots - Greater Stamina
    LBIS:AddEnchant(specPreRaid, "1249060", LBIS.L["Neck"]) --Enchant Necklace - Deflection
    LBIS:AddEnchant(specPreRaid, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(specPreRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specPreRaid, "1248760", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Recovery
    LBIS:AddEnchant(specPreRaid, "23800", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Agility
    LBIS:AddEnchant(specPreRaid, "20034", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(specPreRaid, "20032", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Lifestealing
    LBIS:AddEnchant(specPreRaid, "13898", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Fiery Weapon
    LBIS:AddEnchant(specPreRaid, "6296", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Fiery Blaze Enchantment
    LBIS:AddEnchant(specPreRaid, "20017", LBIS.L["Off Hand"]) --Enchant Shield - Greater Stamina
    LBIS:AddEnchant(specPreRaid, "16623", LBIS.L["Off Hand"]) --Thorium Shield Spike
    LBIS:AddEnchant(specPreRaid, "13689", LBIS.L["Off Hand"]) --Enchant Shield - Lesser Block
    LBIS:AddEnchant(specPreRaid, "9781", LBIS.L["Off Hand"]) --Mithril Shield Spike

    LBIS:AddItem(specPreRaid, "250599", LBIS.L["Head"], "BIS") --Stalwart Helm
    LBIS:AddItem(specPreRaid, "226976", LBIS.L["Head"], "Alt") --Soulforge Greathelm
    LBIS:AddItem(specPreRaid, "226981", LBIS.L["Head"], "Alt") --Soulforge Crown
    LBIS:AddItem(specPreRaid, "12640", LBIS.L["Head"], "Alt") --Lionheart Helm
    LBIS:AddItem(specPreRaid, "226989", LBIS.L["Head"], "Alt") --Soulforge Faceguard
    LBIS:AddItem(specPreRaid, "12633", LBIS.L["Head"], "Alt") --Whitesoul Helm
    LBIS:AddItem(specPreRaid, "226969", LBIS.L["Shoulder"], "BIS") --Soulforge Spaulders
    LBIS:AddItem(specPreRaid, "226987", LBIS.L["Shoulder"], "Alt") --Soulforge Pauldrons
    LBIS:AddItem(specPreRaid, "226979", LBIS.L["Shoulder"], "Alt") --Soulforge Epaulets
    LBIS:AddItem(specPreRaid, "11632", LBIS.L["Shoulder"], "Alt") --Earthslag Shoulders
    LBIS:AddItem(specPreRaid, "250579", LBIS.L["Shoulder"], "Alt") --Prefect's Pauldrons
    LBIS:AddItem(specPreRaid, "272107", LBIS.L["Shoulder"], "Alt") --Darkspear Mantle
    LBIS:AddItem(specPreRaid, "20058", LBIS.L["Shoulder"], "Alt") --Highlander's Lamellar Spaulders
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "18389", LBIS.L["Back"], "Alt") --Cloak of the Cosmos
    LBIS:AddItem(specPreRaid, "13376", LBIS.L["Back"], "Alt") --Royal Tribunal Cloak
    LBIS:AddItem(specPreRaid, "11623", LBIS.L["Back"], "Alt") --Spritecaster Cape
    LBIS:AddItem(specPreRaid, "226973", LBIS.L["Chest"], "BIS") --Soulforge Breastplate
    LBIS:AddItem(specPreRaid, "250601", LBIS.L["Chest"], "Alt") --Breastplate of Salvation
    LBIS:AddItem(specPreRaid, "13168", LBIS.L["Chest"], "Alt") --Plate of the Shaman King
    LBIS:AddItem(specPreRaid, "226984", LBIS.L["Chest"], "Alt") --Soulforge Embrace
    LBIS:AddItem(specPreRaid, "18312", LBIS.L["Chest"], "Alt") --Energized Chestplate
    LBIS:AddItem(specPreRaid, "11633", LBIS.L["Chest"], "Alt") --Spiderfang Carapace
    LBIS:AddItem(specPreRaid, "16722", LBIS.L["Wrist"], "BIS") --Lightforge Bracers
    LBIS:AddItem(specPreRaid, "13400", LBIS.L["Wrist"], "Alt") --Vambraces of the Sadist
    LBIS:AddItem(specPreRaid, "281301", LBIS.L["Wrist"], "Alt") --Sacrificial Shackles
    LBIS:AddItem(specPreRaid, "19578", LBIS.L["Wrist"], "Alt") --Berserker Bracers
    LBIS:AddItem(specPreRaid, "15860", LBIS.L["Wrist"], "Alt") --Blinkstrike Armguards
    LBIS:AddItem(specPreRaid, "226975", LBIS.L["Hands"], "BIS") --Soulforge Gauntlets
    LBIS:AddItem(specPreRaid, "226990", LBIS.L["Hands"], "Alt") --Soulforge Handguards
    LBIS:AddItem(specPreRaid, "226982", LBIS.L["Hands"], "Alt") --Soulforge Fists
    LBIS:AddItem(specPreRaid, "250554", LBIS.L["Hands"], "Alt") --Prefect's Gloves
    LBIS:AddItem(specPreRaid, "276733", LBIS.L["Hands"], "Alt") --Grips of Control
    LBIS:AddItem(specPreRaid, "250555", LBIS.L["Hands"], "Alt") --Justicar's Gloves
    LBIS:AddItem(specPreRaid, "226971", LBIS.L["Waist"], "BIS") --Soulforge Belt
    LBIS:AddItem(specPreRaid, "16723", LBIS.L["Waist"], "Alt") --Lightforge Belt
    LBIS:AddItem(specPreRaid, "226978", LBIS.L["Waist"], "Alt") --Soulforge Cord
    LBIS:AddItem(specPreRaid, "226986", LBIS.L["Waist"], "Alt") --Soulforge Waistguard
    LBIS:AddItem(specPreRaid, "18702", LBIS.L["Waist"], "Alt") --Belt of the Ordained
    LBIS:AddItem(specPreRaid, "272404", LBIS.L["Waist"], "Alt") --Vindicator's Belt
    LBIS:AddItem(specPreRaid, "20042", LBIS.L["Waist"], "Alt") --Highlander's Lamellar Girdle
    LBIS:AddItem(specPreRaid, "250598", LBIS.L["Legs"], "BIS") --Champion's Legplates
    LBIS:AddItem(specPreRaid, "250600", LBIS.L["Legs"], "Alt") --Martyr's Legplates
    LBIS:AddItem(specPreRaid, "18739", LBIS.L["Legs"], "Alt") --Chitinous Plate Legguards
    LBIS:AddItem(specPreRaid, "16728", LBIS.L["Legs"], "Alt") --Lightforge Legplates
    LBIS:AddItem(specPreRaid, "13498", LBIS.L["Legs"], "Alt") --Handcrafted Mastersmith Leggings
    LBIS:AddItem(specPreRaid, "22651", LBIS.L["Legs"], "Alt") --Outrider's Plate Legguards
    LBIS:AddItem(specPreRaid, "22753", LBIS.L["Legs"], "Alt") --Sentinel's Lamellar Legguards
    LBIS:AddItem(specPreRaid, "226974", LBIS.L["Feet"], "BIS") --Soulforge Warboots
    LBIS:AddItem(specPreRaid, "226983", LBIS.L["Feet"], "Alt") --Soulforge Treads
    LBIS:AddItem(specPreRaid, "287033", LBIS.L["Feet"], "Alt") --Furbolg Berserker's Boots
    LBIS:AddItem(specPreRaid, "18692", LBIS.L["Feet"], "Alt") --Death Knight Sabatons
    LBIS:AddItem(specPreRaid, "22270", LBIS.L["Feet"], "Alt") --Entrenching Boots
    LBIS:AddItem(specPreRaid, "226991", LBIS.L["Feet"], "Alt") --Soulforge Sabatons
    LBIS:AddItem(specPreRaid, "22403", LBIS.L["Neck"], "BIS") --Nacreous Shell Necklace
    LBIS:AddItem(specPreRaid, "1443", LBIS.L["Neck"], "Alt") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(specPreRaid, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(specPreRaid, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(specPreRaid, "281636", LBIS.L["Neck"], "Alt") --Museum Keeper's Chain
    LBIS:AddItem(specPreRaid, "13141", LBIS.L["Neck"], "Alt") --Tooth of Gnarr
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "BIS") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "22433", LBIS.L["Ring"], "BIS") --Don Mauricio's Band of Domination
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "17045", LBIS.L["Ring"], "Alt") --Blood of the Martyr
    LBIS:AddItem(specPreRaid, "6440", LBIS.L["Ring"], "Alt") --Brainlash
    LBIS:AddItem(specPreRaid, "18395", LBIS.L["Ring"], "Alt") --Emerald Flame Ring
    LBIS:AddItem(specPreRaid, "11824", LBIS.L["Ring"], "Alt") --Cyclopean Band
    LBIS:AddItem(specPreRaid, "19518", LBIS.L["Ring"], "Alt") --Advisor's Ring
    LBIS:AddItem(specPreRaid, "19522", LBIS.L["Ring"], "Alt") --Lorekeeper's Ring
    LBIS:AddItem(specPreRaid, "20505", LBIS.L["Ring"], "Alt") --Chivalrous Signet
    LBIS:AddItem(specPreRaid, "19510", LBIS.L["Ring"], "Alt") --Legionnaire's Band
    LBIS:AddItem(specPreRaid, "18022", LBIS.L["Ring"], "Alt") --Royal Seal of Alexis
    LBIS:AddItem(specPreRaid, "1447", LBIS.L["Ring"], "Alt") --Ring of Saviors
    LBIS:AddItem(specPreRaid, "942", LBIS.L["Ring"], "Alt") --Freezing Band
    LBIS:AddItem(specPreRaid, "12548", LBIS.L["Ring"], "Alt") --Magni's Will
    LBIS:AddItem(specPreRaid, "19514", LBIS.L["Ring"], "Alt") --Protector's Band
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "BIS") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "20512", LBIS.L["Trinket"], "BIS") --Sanctified Orb
    LBIS:AddItem(specPreRaid, "18371", LBIS.L["Trinket"], "Alt") --Mindtap Talisman
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "11832", LBIS.L["Trinket"], "Alt") --Burst of Knowledge
    LBIS:AddItem(specPreRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specPreRaid, "219345", LBIS.L["Trinket"], "Alt") --Infernal Lasso
    LBIS:AddItem(specPreRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "Alt") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "2243", LBIS.L["Main Hand"], "BIS") --Hand of Edward the Odd
    LBIS:AddItem(specPreRaid, "22332", LBIS.L["Main Hand"], "Alt") --Blade of Necromancy
    LBIS:AddItem(specPreRaid, "22383", LBIS.L["Main Hand"], "Alt") --Sageblade
    LBIS:AddItem(specPreRaid, "871", LBIS.L["Main Hand"], "Alt") --Flurry Axe
    LBIS:AddItem(specPreRaid, "8190", LBIS.L["Main Hand"], "Alt") --Hanzo Sword
    LBIS:AddItem(specPreRaid, "15863", LBIS.L["Main Hand"], "Alt") --Grave Scepter
    LBIS:AddItem(specPreRaid, "13205", LBIS.L["Off Hand"], "BIS") --Rhombeard Protector
    LBIS:AddItem(specPreRaid, "1169", LBIS.L["Off Hand"], "Alt") --Blackskull Shield
    LBIS:AddItem(specPreRaid, "14528", LBIS.L["Off Hand"], "Alt") --Rattlecage Buckler
    LBIS:AddItem(specPreRaid, "9643", LBIS.L["Off Hand"], "Alt") --Optomatic Deflector
    LBIS:AddItem(specPreRaid, "22336", LBIS.L["Off Hand"], "Alt") --Draconian Aegis of the Legion
    LBIS:AddItem(specPreRaid, "13375", LBIS.L["Off Hand"], "Alt") --Crest of Retribution
    LBIS:AddItem(specPreRaid, "272435", LBIS.L["Ranged"], "BIS") --Libram of Law
    LBIS:AddItem(specPreRaid, "22401", LBIS.L["Ranged"], "Alt") --Libram of Hope
    LBIS:AddItem(specPreRaid, "272434", LBIS.L["Ranged"], "Alt") --Sentinel's Libram
    LBIS:AddItem(specPreRaid, "249442", LBIS.L["Ranged"], "Alt") --Libram of Invocation
    LBIS:AddItem(specPreRaid, "22400", LBIS.L["Ranged"], "Alt") --Libram of Truth
    LBIS:AddItem(specPreRaid, "23201", LBIS.L["Ranged"], "Alt") --Libram of Divinity
end
