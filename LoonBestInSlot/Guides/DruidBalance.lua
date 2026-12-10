function LBIS:LoadDruidBalance()
    local spec0 = LBIS:RegisterSpec(LBIS.L["Druid"], LBIS.L["Balance"], "0", "https://www.wowhead.com/forever/guide/classes/druid/balance/bis-gear")

    LBIS:AddEnchant(spec0, "1219580", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Spellblasting
    LBIS:AddEnchant(spec0, "1248607", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Mighty Spell Power
    LBIS:AddEnchant(spec0, "1248805", LBIS.L["Main Hand"]) --Enchant Weapon - Revelation
    LBIS:AddEnchant(spec0, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(spec0, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(spec0, "1213626", LBIS.L["Hands"]) --Enchant Gloves - Arcane Power
    LBIS:AddEnchant(spec0, "1248645", LBIS.L["Hands"]) --Enchant Gloves - Natural Power
    LBIS:AddEnchant(spec0, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower

    LBIS:AddItem(spec0, "226773", LBIS.L["Head"], "BIS") --Feralheart Cowl
    LBIS:AddItem(spec0, "22267", LBIS.L["Head"], "Alt") --Spellweaver's Turban
    LBIS:AddItem(spec0, "10250", LBIS.L["Head"], "Alt") --Master's Hat
    LBIS:AddItem(spec0, "13404", LBIS.L["Head"], "Alt") --Mask of the Unforgiven
    LBIS:AddItem(spec0, "226778", LBIS.L["Shoulder"], "BIS") --Feralheart Spaulders
    LBIS:AddItem(spec0, "19050", LBIS.L["Shoulder"], "Alt") --Mantle of the Timbermaw
    LBIS:AddItem(spec0, "19059", LBIS.L["Shoulder"], "Alt") --Argent Shoulders
    LBIS:AddItem(spec0, "15067", LBIS.L["Shoulder"], "Alt") --Ironfeather Shoulders
    LBIS:AddItem(spec0, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(spec0, "13386", LBIS.L["Back"], "Alt") --Archivist Cape
    LBIS:AddItem(spec0, "10249", LBIS.L["Back"], "Alt") --Master's Cloak
    LBIS:AddItem(spec0, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(spec0, "226776", LBIS.L["Chest"], "BIS") --Feralheart Vest
    LBIS:AddItem(spec0, "280057", LBIS.L["Chest"], "Alt") --Robes of Dark Summons
    LBIS:AddItem(spec0, "15066", LBIS.L["Chest"], "Alt") --Ironfeather Breastplate
    LBIS:AddItem(spec0, "18385", LBIS.L["Chest"], "Alt") --Robe of Everlasting Night
    LBIS:AddItem(spec0, "226775", LBIS.L["Wrist"], "BIS") --Feralheart Wraps
    LBIS:AddItem(spec0, "10248", LBIS.L["Wrist"], "Alt") --Master's Bracers
    LBIS:AddItem(spec0, "13409", LBIS.L["Wrist"], "Alt") --Tearfall Bracers
    LBIS:AddItem(spec0, "10800", LBIS.L["Wrist"], "Alt") --Darkwater Bracers
    LBIS:AddItem(spec0, "226777", LBIS.L["Hands"], "BIS") --Feralheart Hands
    LBIS:AddItem(spec0, "13258", LBIS.L["Hands"], "Alt") --Slaghide Gauntlets
    LBIS:AddItem(spec0, "13253", LBIS.L["Hands"], "Alt") --Hands of Power
    LBIS:AddItem(spec0, "10251", LBIS.L["Hands"], "Alt") --Master's Gloves
    LBIS:AddItem(spec0, "18405", LBIS.L["Waist"], "BIS") --Belt of the Archmage
    LBIS:AddItem(spec0, "11662", LBIS.L["Waist"], "Alt") --Ban'thok Sash
    LBIS:AddItem(spec0, "226772", LBIS.L["Waist"], "Alt") --Feralheart Sash
    LBIS:AddItem(spec0, "10255", LBIS.L["Waist"], "Alt") --Master's Belt
    LBIS:AddItem(spec0, "252486", LBIS.L["Legs"], "BIS") --Ironfeather Leggings
    LBIS:AddItem(spec0, "10252", LBIS.L["Legs"], "Alt") --Master's Leggings
    LBIS:AddItem(spec0, "13170", LBIS.L["Legs"], "Alt") --Skyshroud Leggings
    LBIS:AddItem(spec0, "10217", LBIS.L["Legs"], "Alt") --Elegant Leggings
    LBIS:AddItem(spec0, "226774", LBIS.L["Feet"], "BIS") --Feralheart Galoshes
    LBIS:AddItem(spec0, "15435", LBIS.L["Feet"], "Alt") --Supreme Shoes
    LBIS:AddItem(spec0, "18322", LBIS.L["Feet"], "Alt") --Waterspout Boots
    LBIS:AddItem(spec0, "11822", LBIS.L["Feet"], "Alt") --Omnicast Boots
    LBIS:AddItem(spec0, "19426", LBIS.L["Neck"], "BIS") --Orb of the Darkmoon
    LBIS:AddItem(spec0, "22403", LBIS.L["Neck"], "Alt") --Nacreous Shell Necklace
    LBIS:AddItem(spec0, "23125", LBIS.L["Neck"], "Alt") --Chains of the Lich
    LBIS:AddItem(spec0, "12543", LBIS.L["Ring"], "BIS") --Songstone of Ironforge
    LBIS:AddItem(spec0, "12545", LBIS.L["Ring"], "BIS") --Eye of Orgrimmar
    LBIS:AddItem(spec0, "22339", LBIS.L["Ring"], "BIS") --Rune Band of Wizardry
    LBIS:AddItem(spec0, "272406", LBIS.L["Ring"], "Alt") --Channeler's Ring
    LBIS:AddItem(spec0, "19325", LBIS.L["Ring"], "Alt") --Don Julio's Band
    LBIS:AddItem(spec0, "22433", LBIS.L["Ring"], "Alt") --Don Mauricio's Band of Domination
    LBIS:AddItem(spec0, "272438", LBIS.L["Trinket"], "BIS") --Weakness Analyzer
    LBIS:AddItem(spec0, "13968", LBIS.L["Trinket"], "BIS") --Eye of the Beast
    LBIS:AddItem(spec0, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(spec0, "13213", LBIS.L["Trinket"], "Alt") --Smolderweb's Eye
    LBIS:AddItem(spec0, "249469", LBIS.L["Trinket"], "Alt") --Frozen Heart of the Mountain
    LBIS:AddItem(spec0, "20070", LBIS.L["Main Hand"], "BIS") --Sageclaw
    LBIS:AddItem(spec0, "20214", LBIS.L["Main Hand"], "BIS") --Mindfang
    LBIS:AddItem(spec0, "2243", LBIS.L["Main Hand"], "Alt") --Hand of Edward the Odd
    LBIS:AddItem(spec0, "13964", LBIS.L["Main Hand"], "Alt") --Witchblade
    LBIS:AddItem(spec0, "18048", LBIS.L["Main Hand"], "Alt") --Mastersmith's Hammer
    LBIS:AddItem(spec0, "287034", LBIS.L["Main Hand"], "Alt") --Grove Subjugator's Blade
    LBIS:AddItem(spec0, "271928", LBIS.L["Main Hand"], "Alt") --Clever Expeditionary's Spellblade
    LBIS:AddItem(spec0, "18321", LBIS.L["Main Hand"], "Alt") --Energetic Rod
    LBIS:AddItem(spec0, "17780", LBIS.L["Main Hand"], "Alt") --Blade of Eternal Darkness
    LBIS:AddItem(spec0, "20069", LBIS.L["Two Hand"], "BIS") --Ironbark Staff
    LBIS:AddItem(spec0, "20220", LBIS.L["Two Hand"], "BIS") --Ironbark Staff
    LBIS:AddItem(spec0, "13937", LBIS.L["Two Hand"], "Alt") --Headmaster's Charge
    LBIS:AddItem(spec0, "280023", LBIS.L["Two Hand"], "Alt") --Nanaya's Control Spire
    LBIS:AddItem(spec0, "18534", LBIS.L["Two Hand"], "Alt") --Rod of the Ogre Magi
    LBIS:AddItem(spec0, "22335", LBIS.L["Two Hand"], "Alt") --Lord Valthalak's Staff of Command
    LBIS:AddItem(spec0, "280082", LBIS.L["Two Hand"], "Alt") --Staff of Sorrow
    LBIS:AddItem(spec0, "18353", LBIS.L["Two Hand"], "Alt") --Stoneflower Staff
    LBIS:AddItem(spec0, "276397", LBIS.L["Two Hand"], "Alt") --Hand of the Zealous
    LBIS:AddItem(spec0, "873", LBIS.L["Two Hand"], "Alt") --Staff of Jordan
    LBIS:AddItem(spec0, "19102", LBIS.L["Two Hand"], "Alt") --Crackling Staff
    LBIS:AddItem(spec0, "19101", LBIS.L["Two Hand"], "Alt") --Whiteout Staff
    LBIS:AddItem(spec0, "19315", LBIS.L["Off Hand"], "BIS") --Therazane's Touch
    LBIS:AddItem(spec0, "18316", LBIS.L["Off Hand"], "Alt") --Obsidian Bauble
    LBIS:AddItem(spec0, "11904", LBIS.L["Off Hand"], "Alt") --Spirit of Aquementas
    LBIS:AddItem(spec0, "22253", LBIS.L["Off Hand"], "Alt") --Tome of the Lost
    LBIS:AddItem(spec0, "272430", LBIS.L["Ranged"], "BIS") --Swarming Idol
    LBIS:AddItem(spec0, "23197", LBIS.L["Ranged"], "Alt") --Idol of the Moon
    LBIS:AddItem(spec0, "249441", LBIS.L["Ranged"], "Alt") --Talons of Wrath
end
