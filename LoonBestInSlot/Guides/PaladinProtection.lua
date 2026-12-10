function LBIS:LoadPaladinProtection()
    local spec0 = LBIS:RegisterSpec(LBIS.L["Paladin"], LBIS.L["Protection"], "0", "https://www.wowhead.com/forever/guide/classes/paladin/protection/bis-gear")

    LBIS:AddEnchant(spec0, "15400", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(spec0, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(spec0, "22599", LBIS.L["Shoulder"]) --Chromatic Mantle of the Dawn
    LBIS:AddEnchant(spec0, "22597", LBIS.L["Shoulder"]) --Nature Mantle of the Dawn
    LBIS:AddEnchant(spec0, "1249060", LBIS.L["Neck"]) --Enchant Necklace - Deflection
    LBIS:AddEnchant(spec0, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(spec0, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(spec0, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(spec0, "20015", LBIS.L["Back"]) --Enchant Cloak - Superior Defense
    LBIS:AddEnchant(spec0, "20026", LBIS.L["Chest"]) --Enchant Chest - Major Stamina
    LBIS:AddEnchant(spec0, "19057", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Rugged Armor Kit
    LBIS:AddEnchant(spec0, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(spec0, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(spec0, "1248665", LBIS.L["Wrist"]) --Enchant Bracer - Superior Deflection
    LBIS:AddEnchant(spec0, "20011", LBIS.L["Wrist"]) --Enchant Bracer - Superior Stamina
    LBIS:AddEnchant(spec0, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(spec0, "20010", LBIS.L["Wrist"]) --Enchant Bracer - Superior Strength
    LBIS:AddEnchant(spec0, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(spec0, "1213622", LBIS.L["Hands"]) --Enchant Gloves - Holy Power
    LBIS:AddEnchant(spec0, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(spec0, "20020", LBIS.L["Feet"]) --Enchant Boots - Greater Stamina
    LBIS:AddEnchant(spec0, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed
    LBIS:AddEnchant(spec0, "23800", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Agility
    LBIS:AddEnchant(spec0, "1248760", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Recovery
    LBIS:AddEnchant(spec0, "20034", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(spec0, "13898", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Fiery Weapon
    LBIS:AddEnchant(spec0, "20032", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Lifestealing
    LBIS:AddEnchant(spec0, "6296", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Fiery Blaze Enchantment
    LBIS:AddEnchant(spec0, "20017", LBIS.L["Off Hand"]) --Enchant Shield - Greater Stamina
    LBIS:AddEnchant(spec0, "13689", LBIS.L["Off Hand"]) --Enchant Shield - Lesser Block
    LBIS:AddEnchant(spec0, "16623", LBIS.L["Off Hand"]) --Thorium Shield Spike
    LBIS:AddEnchant(spec0, "9781", LBIS.L["Off Hand"]) --Mithril Shield Spike

    LBIS:AddItem(spec0, "250599", LBIS.L["Head"], "BIS") --Stalwart Helm
    LBIS:AddItem(spec0, "250597", LBIS.L["Head"], "Alt") --Enriched Thorium Helm
    LBIS:AddItem(spec0, "226989", LBIS.L["Head"], "Alt") --Soulforge Faceguard
    LBIS:AddItem(spec0, "272743", LBIS.L["Head"], "Alt") --Premier Chevalier Headguard
    LBIS:AddItem(spec0, "276071", LBIS.L["Head"], "Alt") --The Black Helm
    LBIS:AddItem(spec0, "12952", LBIS.L["Head"], "Alt") --Gyth's Skull
    LBIS:AddItem(spec0, "18718", LBIS.L["Head"], "Alt") --Grand Crusader's Helm
    LBIS:AddItem(spec0, "10388", LBIS.L["Head"], "Alt") --Hyperion Helm
    LBIS:AddItem(spec0, "14552", LBIS.L["Shoulder"], "BIS") --Stockade Pauldrons
    LBIS:AddItem(spec0, "226969", LBIS.L["Shoulder"], "BIS") --Soulforge Spaulders
    LBIS:AddItem(spec0, "226987", LBIS.L["Shoulder"], "Alt") --Soulforge Pauldrons
    LBIS:AddItem(spec0, "250578", LBIS.L["Shoulder"], "Alt") --Warder's Pauldrons
    LBIS:AddItem(spec0, "16733", LBIS.L["Shoulder"], "Alt") --Spaulders of Valor
    LBIS:AddItem(spec0, "18384", LBIS.L["Shoulder"], "Alt") --Bile-etched Spaulders
    LBIS:AddItem(spec0, "12557", LBIS.L["Shoulder"], "Alt") --Ebonsteel Spaulders
    LBIS:AddItem(spec0, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(spec0, "18511", LBIS.L["Back"], "Alt") --Shifting Cloak
    LBIS:AddItem(spec0, "18495", LBIS.L["Back"], "Alt") --Redoubt Cloak
    LBIS:AddItem(spec0, "272415", LBIS.L["Back"], "Alt") --Stalwart Cloak
    LBIS:AddItem(spec0, "280045", LBIS.L["Back"], "Alt") --Regal Direhorn Drape
    LBIS:AddItem(spec0, "226992", LBIS.L["Chest"], "BIS") --Soulforge Chestguards
    LBIS:AddItem(spec0, "12895", LBIS.L["Chest"], "Alt") --Breastplate of the Chromatic Flight
    LBIS:AddItem(spec0, "250595", LBIS.L["Chest"], "Alt") --Enriched Thorium Breastplate
    LBIS:AddItem(spec0, "22089", LBIS.L["Chest"], "Alt") --Soulforge Breastplate
    LBIS:AddItem(spec0, "14624", LBIS.L["Chest"], "Alt") --Deathbone Chestplate
    LBIS:AddItem(spec0, "18312", LBIS.L["Chest"], "Alt") --Energized Chestplate
    LBIS:AddItem(spec0, "226985", LBIS.L["Wrist"], "BIS") --Soulforge Wristguards
    LBIS:AddItem(spec0, "250583", LBIS.L["Wrist"], "Alt") --Warder's Wristguards
    LBIS:AddItem(spec0, "22088", LBIS.L["Wrist"], "Alt") --Soulforge Bracers
    LBIS:AddItem(spec0, "287023", LBIS.L["Wrist"], "Alt") --Iron-Wrought Cuffs
    LBIS:AddItem(spec0, "250590", LBIS.L["Wrist"], "Alt") --Blessed Plate Bracers
    LBIS:AddItem(spec0, "226990", LBIS.L["Hands"], "BIS") --Soulforge Handguards
    LBIS:AddItem(spec0, "250553", LBIS.L["Hands"], "Alt") --Warder's Gloves
    LBIS:AddItem(spec0, "226975", LBIS.L["Hands"], "Alt") --Soulforge Gauntlets
    LBIS:AddItem(spec0, "14622", LBIS.L["Hands"], "Alt") --Deathbone Gauntlets
    LBIS:AddItem(spec0, "18383", LBIS.L["Hands"], "Alt") --Force Imbued Gauntlets
    LBIS:AddItem(spec0, "12639", LBIS.L["Hands"], "Alt") --Stronghold Gauntlets
    LBIS:AddItem(spec0, "250573", LBIS.L["Waist"], "BIS") --Warder's Waistguard
    LBIS:AddItem(spec0, "272404", LBIS.L["Waist"], "BIS") --Vindicator's Belt
    LBIS:AddItem(spec0, "14620", LBIS.L["Waist"], "Alt") --Deathbone Girdle
    LBIS:AddItem(spec0, "226971", LBIS.L["Waist"], "Alt") --Soulforge Belt
    LBIS:AddItem(spec0, "226986", LBIS.L["Waist"], "Alt") --Soulforge Waistguard
    LBIS:AddItem(spec0, "22753", LBIS.L["Legs"], "BIS") --Sentinel's Lamellar Legguards
    LBIS:AddItem(spec0, "226988", LBIS.L["Legs"], "Alt") --Soulforge Legguards
    LBIS:AddItem(spec0, "250596", LBIS.L["Legs"], "Alt") --Enriched Thorium Leggings
    LBIS:AddItem(spec0, "22328", LBIS.L["Legs"], "Alt") --Legplates of Vigilance
    LBIS:AddItem(spec0, "14623", LBIS.L["Legs"], "Alt") --Deathbone Legguards
    LBIS:AddItem(spec0, "11927", LBIS.L["Legs"], "Alt") --Legplates of the Eternal Guardian
    LBIS:AddItem(spec0, "284261", LBIS.L["Legs"], "Alt") --Magically Fortified Legguards
    LBIS:AddItem(spec0, "18690", LBIS.L["Legs"], "Alt") --Wraithplate Leggings
    LBIS:AddItem(spec0, "287013", LBIS.L["Legs"], "Alt") --Krol'dok Warplate Legplates
    LBIS:AddItem(spec0, "226974", LBIS.L["Feet"], "BIS") --Soulforge Warboots
    LBIS:AddItem(spec0, "250563", LBIS.L["Feet"], "Alt") --Warder's Sabatons
    LBIS:AddItem(spec0, "14621", LBIS.L["Feet"], "Alt") --Deathbone Sabatons
    LBIS:AddItem(spec0, "226991", LBIS.L["Feet"], "Alt") --Soulforge Sabatons
    LBIS:AddItem(spec0, "22270", LBIS.L["Feet"], "Alt") --Entrenching Boots
    LBIS:AddItem(spec0, "275736", LBIS.L["Neck"], "BIS") --Horn of Ve'han
    LBIS:AddItem(spec0, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(spec0, "22403", LBIS.L["Neck"], "Alt") --Nacreous Shell Necklace
    LBIS:AddItem(spec0, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(spec0, "13091", LBIS.L["Neck"], "Alt") --Medallion of Grand Marshal Morris
    LBIS:AddItem(spec0, "15856", LBIS.L["Neck"], "Alt") --Archlight Talisman
    LBIS:AddItem(spec0, "13177", LBIS.L["Neck"], "Alt") --Talisman of Evasion
    LBIS:AddItem(spec0, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(spec0, "272409", LBIS.L["Ring"], "BIS") --Ring of Awareness
    LBIS:AddItem(spec0, "10795", LBIS.L["Ring"], "Alt") --Drakeclaw Band
    LBIS:AddItem(spec0, "22339", LBIS.L["Ring"], "Alt") --Rune Band of Wizardry
    LBIS:AddItem(spec0, "22433", LBIS.L["Ring"], "Alt") --Don Mauricio's Band of Domination
    LBIS:AddItem(spec0, "11669", LBIS.L["Ring"], "Alt") --Naglering
    LBIS:AddItem(spec0, "17045", LBIS.L["Ring"], "Alt") --Blood of the Martyr
    LBIS:AddItem(spec0, "272408", LBIS.L["Ring"], "Alt") --Cutthroat's Signet
    LBIS:AddItem(spec0, "14557", LBIS.L["Trinket"], "Alt") --The Lion Horn of Stormwind
    LBIS:AddItem(spec0, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(spec0, "272440", LBIS.L["Trinket"], "Alt") --Defender's Grip Stabilizer
    LBIS:AddItem(spec0, "22321", LBIS.L["Trinket"], "Alt") --Heart of Wyrmthalak
    LBIS:AddItem(spec0, "20512", LBIS.L["Trinket"], "Alt") --Sanctified Orb
    LBIS:AddItem(spec0, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(spec0, "11810", LBIS.L["Trinket"], "Alt") --Force of Will
    LBIS:AddItem(spec0, "20071", LBIS.L["Trinket"], "Alt") --Talisman of Arathor
    LBIS:AddItem(spec0, "19289", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Maelstrom
    LBIS:AddItem(spec0, "22383", LBIS.L["Main Hand"], "BIS") --Sageblade
    LBIS:AddItem(spec0, "2243", LBIS.L["Main Hand"], "BIS") --Hand of Edward the Odd
    LBIS:AddItem(spec0, "871", LBIS.L["Main Hand"], "Alt") --Flurry Axe
    LBIS:AddItem(spec0, "22332", LBIS.L["Main Hand"], "Alt") --Blade of Necromancy
    LBIS:AddItem(spec0, "13952", LBIS.L["Main Hand"], "Alt") --Iceblade Hacker
    LBIS:AddItem(spec0, "18048", LBIS.L["Main Hand"], "Alt") --Mastersmith's Hammer
    LBIS:AddItem(spec0, "227935", LBIS.L["Main Hand"], "Alt") --Hammer of the Fallen Thane
    LBIS:AddItem(spec0, "281586", LBIS.L["Main Hand"], "Alt") --Elderwild Construction Hammer
    LBIS:AddItem(spec0, "15219", LBIS.L["Main Hand"], "Alt") --Dimensional Blade
    LBIS:AddItem(spec0, "15863", LBIS.L["Main Hand"], "Alt") --Grave Scepter
    LBIS:AddItem(spec0, "11784", LBIS.L["Main Hand"], "Alt") --Arbiter's Blade
    LBIS:AddItem(spec0, "19321", LBIS.L["Off Hand"], "BIS") --The Immovable Object
    LBIS:AddItem(spec0, "1169", LBIS.L["Off Hand"], "Alt") --Blackskull Shield
    LBIS:AddItem(spec0, "12602", LBIS.L["Off Hand"], "Alt") --Draconian Deflector
    LBIS:AddItem(spec0, "22336", LBIS.L["Off Hand"], "Alt") --Draconian Aegis of the Legion
    LBIS:AddItem(spec0, "1168", LBIS.L["Off Hand"], "Alt") --Skullflame Shield
    LBIS:AddItem(spec0, "18696", LBIS.L["Off Hand"], "Alt") --Intricately Runed Shield
    LBIS:AddItem(spec0, "280063", LBIS.L["Off Hand"], "Alt") --Bloodfur Bulwark
    LBIS:AddItem(spec0, "23203", LBIS.L["Ranged"], "BIS") --Libram of Fervor
    LBIS:AddItem(spec0, "272435", LBIS.L["Ranged"], "Alt") --Libram of Law
    LBIS:AddItem(spec0, "279247", LBIS.L["Ranged"], "Alt") --Steadfast Libram
    LBIS:AddItem(spec0, "249397", LBIS.L["Ranged"], "BIS") --Tenets of the Silver Hand
end
