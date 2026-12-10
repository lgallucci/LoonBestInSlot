function LBIS:LoadPaladinProtection()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Paladin"], LBIS.L["Protection"], "PreRaid", "https://www.wowhead.com/forever/guide/classes/paladin/protection/bis-gear")

    LBIS:AddEnchant(specPreRaid, "15400", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "22599", LBIS.L["Shoulder"]) --Chromatic Mantle of the Dawn
    LBIS:AddEnchant(specPreRaid, "22597", LBIS.L["Shoulder"]) --Nature Mantle of the Dawn
    LBIS:AddEnchant(specPreRaid, "1249060", LBIS.L["Neck"]) --Enchant Necklace - Deflection
    LBIS:AddEnchant(specPreRaid, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(specPreRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20015", LBIS.L["Back"]) --Enchant Cloak - Superior Defense
    LBIS:AddEnchant(specPreRaid, "20026", LBIS.L["Chest"]) --Enchant Chest - Major Stamina
    LBIS:AddEnchant(specPreRaid, "19057", LBIS.L["Chest"].."~"..LBIS.L["Hands"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Legs"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "1248665", LBIS.L["Wrist"]) --Enchant Bracer - Superior Deflection
    LBIS:AddEnchant(specPreRaid, "20011", LBIS.L["Wrist"]) --Enchant Bracer - Superior Stamina
    LBIS:AddEnchant(specPreRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specPreRaid, "20010", LBIS.L["Wrist"]) --Enchant Bracer - Superior Strength
    LBIS:AddEnchant(specPreRaid, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(specPreRaid, "1213622", LBIS.L["Hands"]) --Enchant Gloves - Holy Power
    LBIS:AddEnchant(specPreRaid, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(specPreRaid, "20020", LBIS.L["Feet"]) --Enchant Boots - Greater Stamina
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed
    LBIS:AddEnchant(specPreRaid, "23800", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Agility
    LBIS:AddEnchant(specPreRaid, "1248760", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Recovery
    LBIS:AddEnchant(specPreRaid, "20034", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(specPreRaid, "13898", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Fiery Weapon
    LBIS:AddEnchant(specPreRaid, "20032", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Lifestealing
    LBIS:AddEnchant(specPreRaid, "6296", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Fiery Blaze Enchantment
    LBIS:AddEnchant(specPreRaid, "20017", LBIS.L["Off Hand"]) --Enchant Shield - Greater Stamina
    LBIS:AddEnchant(specPreRaid, "13689", LBIS.L["Off Hand"]) --Enchant Shield - Lesser Block
    LBIS:AddEnchant(specPreRaid, "16623", LBIS.L["Off Hand"]) --Thorium Shield Spike
    LBIS:AddEnchant(specPreRaid, "9781", LBIS.L["Off Hand"]) --Mithril Shield Spike

    LBIS:AddItem(specPreRaid, "250599", LBIS.L["Head"], "BIS") --Stalwart Helm
    LBIS:AddItem(specPreRaid, "250597", LBIS.L["Head"], "Alt") --Enriched Thorium Helm
    LBIS:AddItem(specPreRaid, "226989", LBIS.L["Head"], "Alt") --Soulforge Faceguard
    LBIS:AddItem(specPreRaid, "272743", LBIS.L["Head"], "Alt") --Premier Chevalier Headguard
    LBIS:AddItem(specPreRaid, "276071", LBIS.L["Head"], "Alt") --The Black Helm
    LBIS:AddItem(specPreRaid, "12952", LBIS.L["Head"], "Alt") --Gyth's Skull
    LBIS:AddItem(specPreRaid, "18718", LBIS.L["Head"], "Alt") --Grand Crusader's Helm
    LBIS:AddItem(specPreRaid, "10388", LBIS.L["Head"], "Alt") --Hyperion Helm
    LBIS:AddItem(specPreRaid, "14552", LBIS.L["Shoulder"], "BIS") --Stockade Pauldrons
    LBIS:AddItem(specPreRaid, "226969", LBIS.L["Shoulder"], "BIS") --Soulforge Spaulders
    LBIS:AddItem(specPreRaid, "226987", LBIS.L["Shoulder"], "Alt") --Soulforge Pauldrons
    LBIS:AddItem(specPreRaid, "250578", LBIS.L["Shoulder"], "Alt") --Warder's Pauldrons
    LBIS:AddItem(specPreRaid, "16733", LBIS.L["Shoulder"], "Alt") --Spaulders of Valor
    LBIS:AddItem(specPreRaid, "18384", LBIS.L["Shoulder"], "Alt") --Bile-etched Spaulders
    LBIS:AddItem(specPreRaid, "12557", LBIS.L["Shoulder"], "Alt") --Ebonsteel Spaulders
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "18511", LBIS.L["Back"], "Alt") --Shifting Cloak
    LBIS:AddItem(specPreRaid, "18495", LBIS.L["Back"], "Alt") --Redoubt Cloak
    LBIS:AddItem(specPreRaid, "272415", LBIS.L["Back"], "Alt") --Stalwart Cloak
    LBIS:AddItem(specPreRaid, "280045", LBIS.L["Back"], "Alt") --Regal Direhorn Drape
    LBIS:AddItem(specPreRaid, "226992", LBIS.L["Chest"], "BIS") --Soulforge Chestguards
    LBIS:AddItem(specPreRaid, "12895", LBIS.L["Chest"], "Alt") --Breastplate of the Chromatic Flight
    LBIS:AddItem(specPreRaid, "250595", LBIS.L["Chest"], "Alt") --Enriched Thorium Breastplate
    LBIS:AddItem(specPreRaid, "22089", LBIS.L["Chest"], "Alt") --Soulforge Breastplate
    LBIS:AddItem(specPreRaid, "14624", LBIS.L["Chest"], "Alt") --Deathbone Chestplate
    LBIS:AddItem(specPreRaid, "18312", LBIS.L["Chest"], "Alt") --Energized Chestplate
    LBIS:AddItem(specPreRaid, "226985", LBIS.L["Wrist"], "BIS") --Soulforge Wristguards
    LBIS:AddItem(specPreRaid, "250583", LBIS.L["Wrist"], "Alt") --Warder's Wristguards
    LBIS:AddItem(specPreRaid, "22088", LBIS.L["Wrist"], "Alt") --Soulforge Bracers
    LBIS:AddItem(specPreRaid, "287023", LBIS.L["Wrist"], "Alt") --Iron-Wrought Cuffs
    LBIS:AddItem(specPreRaid, "250590", LBIS.L["Wrist"], "Alt") --Blessed Plate Bracers
    LBIS:AddItem(specPreRaid, "226990", LBIS.L["Hands"], "BIS") --Soulforge Handguards
    LBIS:AddItem(specPreRaid, "250553", LBIS.L["Hands"], "Alt") --Warder's Gloves
    LBIS:AddItem(specPreRaid, "226975", LBIS.L["Hands"], "Alt") --Soulforge Gauntlets
    LBIS:AddItem(specPreRaid, "14622", LBIS.L["Hands"], "Alt") --Deathbone Gauntlets
    LBIS:AddItem(specPreRaid, "18383", LBIS.L["Hands"], "Alt") --Force Imbued Gauntlets
    LBIS:AddItem(specPreRaid, "12639", LBIS.L["Hands"], "Alt") --Stronghold Gauntlets
    LBIS:AddItem(specPreRaid, "250573", LBIS.L["Waist"], "BIS") --Warder's Waistguard
    LBIS:AddItem(specPreRaid, "272404", LBIS.L["Waist"], "BIS") --Vindicator's Belt
    LBIS:AddItem(specPreRaid, "14620", LBIS.L["Waist"], "Alt") --Deathbone Girdle
    LBIS:AddItem(specPreRaid, "226971", LBIS.L["Waist"], "Alt") --Soulforge Belt
    LBIS:AddItem(specPreRaid, "226986", LBIS.L["Waist"], "Alt") --Soulforge Waistguard
    LBIS:AddItem(specPreRaid, "22753", LBIS.L["Legs"], "BIS") --Sentinel's Lamellar Legguards
    LBIS:AddItem(specPreRaid, "226988", LBIS.L["Legs"], "Alt") --Soulforge Legguards
    LBIS:AddItem(specPreRaid, "250596", LBIS.L["Legs"], "Alt") --Enriched Thorium Leggings
    LBIS:AddItem(specPreRaid, "22328", LBIS.L["Legs"], "Alt") --Legplates of Vigilance
    LBIS:AddItem(specPreRaid, "14623", LBIS.L["Legs"], "Alt") --Deathbone Legguards
    LBIS:AddItem(specPreRaid, "11927", LBIS.L["Legs"], "Alt") --Legplates of the Eternal Guardian
    LBIS:AddItem(specPreRaid, "284261", LBIS.L["Legs"], "Alt") --Magically Fortified Legguards
    LBIS:AddItem(specPreRaid, "18690", LBIS.L["Legs"], "Alt") --Wraithplate Leggings
    LBIS:AddItem(specPreRaid, "287013", LBIS.L["Legs"], "Alt") --Krol'dok Warplate Legplates
    LBIS:AddItem(specPreRaid, "226974", LBIS.L["Feet"], "BIS") --Soulforge Warboots
    LBIS:AddItem(specPreRaid, "250563", LBIS.L["Feet"], "Alt") --Warder's Sabatons
    LBIS:AddItem(specPreRaid, "14621", LBIS.L["Feet"], "Alt") --Deathbone Sabatons
    LBIS:AddItem(specPreRaid, "226991", LBIS.L["Feet"], "Alt") --Soulforge Sabatons
    LBIS:AddItem(specPreRaid, "22270", LBIS.L["Feet"], "Alt") --Entrenching Boots
    LBIS:AddItem(specPreRaid, "275736", LBIS.L["Neck"], "BIS") --Horn of Ve'han
    LBIS:AddItem(specPreRaid, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(specPreRaid, "22403", LBIS.L["Neck"], "Alt") --Nacreous Shell Necklace
    LBIS:AddItem(specPreRaid, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(specPreRaid, "13091", LBIS.L["Neck"], "Alt") --Medallion of Grand Marshal Morris
    LBIS:AddItem(specPreRaid, "15856", LBIS.L["Neck"], "Alt") --Archlight Talisman
    LBIS:AddItem(specPreRaid, "13177", LBIS.L["Neck"], "Alt") --Talisman of Evasion
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "272409", LBIS.L["Ring"], "BIS") --Ring of Awareness
    LBIS:AddItem(specPreRaid, "10795", LBIS.L["Ring"], "Alt") --Drakeclaw Band
    LBIS:AddItem(specPreRaid, "22339", LBIS.L["Ring"], "Alt") --Rune Band of Wizardry
    LBIS:AddItem(specPreRaid, "22433", LBIS.L["Ring"], "Alt") --Don Mauricio's Band of Domination
    LBIS:AddItem(specPreRaid, "11669", LBIS.L["Ring"], "Alt") --Naglering
    LBIS:AddItem(specPreRaid, "17045", LBIS.L["Ring"], "Alt") --Blood of the Martyr
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "Alt") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "14557", LBIS.L["Trinket"], "Alt") --The Lion Horn of Stormwind
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "272440", LBIS.L["Trinket"], "Alt") --Defender's Grip Stabilizer
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "Alt") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "20512", LBIS.L["Trinket"], "Alt") --Sanctified Orb
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "11810", LBIS.L["Trinket"], "Alt") --Force of Will
    LBIS:AddItem(specPreRaid, "20071", LBIS.L["Trinket"], "Alt") --Talisman of Arathor
    LBIS:AddItem(specPreRaid, "19289", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specPreRaid, "22383", LBIS.L["Main Hand"], "BIS") --Sageblade
    LBIS:AddItem(specPreRaid, "2243", LBIS.L["Main Hand"], "BIS") --Hand of Edward the Odd
    LBIS:AddItem(specPreRaid, "871", LBIS.L["Main Hand"], "Alt") --Flurry Axe
    LBIS:AddItem(specPreRaid, "22332", LBIS.L["Main Hand"], "Alt") --Blade of Necromancy
    LBIS:AddItem(specPreRaid, "13952", LBIS.L["Main Hand"], "Alt") --Iceblade Hacker
    LBIS:AddItem(specPreRaid, "18048", LBIS.L["Main Hand"], "Alt") --Mastersmith's Hammer
    LBIS:AddItem(specPreRaid, "227935", LBIS.L["Main Hand"], "Alt") --Hammer of the Fallen Thane
    LBIS:AddItem(specPreRaid, "281586", LBIS.L["Main Hand"], "Alt") --Elderwild Construction Hammer
    LBIS:AddItem(specPreRaid, "15219", LBIS.L["Main Hand"], "Alt") --Dimensional Blade
    LBIS:AddItem(specPreRaid, "15863", LBIS.L["Main Hand"], "Alt") --Grave Scepter
    LBIS:AddItem(specPreRaid, "11784", LBIS.L["Main Hand"], "Alt") --Arbiter's Blade
    LBIS:AddItem(specPreRaid, "19321", LBIS.L["Off Hand"], "BIS") --The Immovable Object
    LBIS:AddItem(specPreRaid, "1169", LBIS.L["Off Hand"], "Alt") --Blackskull Shield
    LBIS:AddItem(specPreRaid, "12602", LBIS.L["Off Hand"], "Alt") --Draconian Deflector
    LBIS:AddItem(specPreRaid, "22336", LBIS.L["Off Hand"], "Alt") --Draconian Aegis of the Legion
    LBIS:AddItem(specPreRaid, "1168", LBIS.L["Off Hand"], "Alt") --Skullflame Shield
    LBIS:AddItem(specPreRaid, "18696", LBIS.L["Off Hand"], "Alt") --Intricately Runed Shield
    LBIS:AddItem(specPreRaid, "280063", LBIS.L["Off Hand"], "Alt") --Bloodfur Bulwark
    LBIS:AddItem(specPreRaid, "23203", LBIS.L["Ranged"], "BIS") --Libram of Fervor
    LBIS:AddItem(specPreRaid, "272435", LBIS.L["Ranged"], "Alt") --Libram of Law
    LBIS:AddItem(specPreRaid, "279247", LBIS.L["Ranged"], "Alt") --Steadfast Libram
    LBIS:AddItem(specPreRaid, "249397", LBIS.L["Ranged"], "BIS") --Tenets of the Silver Hand
end
