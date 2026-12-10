function LBIS:LoadDruidBalance()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Druid"], LBIS.L["Balance"], "PreRaid", "https://www.wowhead.com/forever/guide/classes/druid/balance/bis-gear")

    LBIS:AddEnchant(specPreRaid, "1219580", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Spellblasting
    LBIS:AddEnchant(specPreRaid, "1248607", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Mighty Spell Power
    LBIS:AddEnchant(specPreRaid, "1248805", LBIS.L["Main Hand"]) --Enchant Weapon - Revelation
    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1213626", LBIS.L["Hands"]) --Enchant Gloves - Arcane Power
    LBIS:AddEnchant(specPreRaid, "1248645", LBIS.L["Hands"]) --Enchant Gloves - Natural Power
    LBIS:AddEnchant(specPreRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower

    LBIS:AddItem(specPreRaid, "226773", LBIS.L["Head"], "BIS") --Feralheart Cowl
    LBIS:AddItem(specPreRaid, "22267", LBIS.L["Head"], "Alt") --Spellweaver's Turban
    LBIS:AddItem(specPreRaid, "10250", LBIS.L["Head"], "Alt") --Master's Hat
    LBIS:AddItem(specPreRaid, "13404", LBIS.L["Head"], "Alt") --Mask of the Unforgiven
    LBIS:AddItem(specPreRaid, "226778", LBIS.L["Shoulder"], "BIS") --Feralheart Spaulders
    LBIS:AddItem(specPreRaid, "19050", LBIS.L["Shoulder"], "Alt") --Mantle of the Timbermaw
    LBIS:AddItem(specPreRaid, "19059", LBIS.L["Shoulder"], "Alt") --Argent Shoulders
    LBIS:AddItem(specPreRaid, "15067", LBIS.L["Shoulder"], "Alt") --Ironfeather Shoulders
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "13386", LBIS.L["Back"], "Alt") --Archivist Cape
    LBIS:AddItem(specPreRaid, "10249", LBIS.L["Back"], "Alt") --Master's Cloak
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "226776", LBIS.L["Chest"], "BIS") --Feralheart Vest
    LBIS:AddItem(specPreRaid, "280057", LBIS.L["Chest"], "Alt") --Robes of Dark Summons
    LBIS:AddItem(specPreRaid, "15066", LBIS.L["Chest"], "Alt") --Ironfeather Breastplate
    LBIS:AddItem(specPreRaid, "18385", LBIS.L["Chest"], "Alt") --Robe of Everlasting Night
    LBIS:AddItem(specPreRaid, "226775", LBIS.L["Wrist"], "BIS") --Feralheart Wraps
    LBIS:AddItem(specPreRaid, "10248", LBIS.L["Wrist"], "Alt") --Master's Bracers
    LBIS:AddItem(specPreRaid, "13409", LBIS.L["Wrist"], "Alt") --Tearfall Bracers
    LBIS:AddItem(specPreRaid, "10800", LBIS.L["Wrist"], "Alt") --Darkwater Bracers
    LBIS:AddItem(specPreRaid, "226777", LBIS.L["Hands"], "BIS") --Feralheart Hands
    LBIS:AddItem(specPreRaid, "13258", LBIS.L["Hands"], "Alt") --Slaghide Gauntlets
    LBIS:AddItem(specPreRaid, "13253", LBIS.L["Hands"], "Alt") --Hands of Power
    LBIS:AddItem(specPreRaid, "10251", LBIS.L["Hands"], "Alt") --Master's Gloves
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "BIS") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "11662", LBIS.L["Waist"], "Alt") --Ban'thok Sash
    LBIS:AddItem(specPreRaid, "226772", LBIS.L["Waist"], "Alt") --Feralheart Sash
    LBIS:AddItem(specPreRaid, "10255", LBIS.L["Waist"], "Alt") --Master's Belt
    LBIS:AddItem(specPreRaid, "252486", LBIS.L["Legs"], "BIS") --Ironfeather Leggings
    LBIS:AddItem(specPreRaid, "10252", LBIS.L["Legs"], "Alt") --Master's Leggings
    LBIS:AddItem(specPreRaid, "13170", LBIS.L["Legs"], "Alt") --Skyshroud Leggings
    LBIS:AddItem(specPreRaid, "10217", LBIS.L["Legs"], "Alt") --Elegant Leggings
    LBIS:AddItem(specPreRaid, "226774", LBIS.L["Feet"], "BIS") --Feralheart Galoshes
    LBIS:AddItem(specPreRaid, "15435", LBIS.L["Feet"], "Alt") --Supreme Shoes
    LBIS:AddItem(specPreRaid, "18322", LBIS.L["Feet"], "Alt") --Waterspout Boots
    LBIS:AddItem(specPreRaid, "11822", LBIS.L["Feet"], "Alt") --Omnicast Boots
    LBIS:AddItem(specPreRaid, "19426", LBIS.L["Neck"], "BIS") --Orb of the Darkmoon
    LBIS:AddItem(specPreRaid, "22403", LBIS.L["Neck"], "Alt") --Nacreous Shell Necklace
    LBIS:AddItem(specPreRaid, "23125", LBIS.L["Neck"], "Alt") --Chains of the Lich
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "BIS") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "BIS") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "22339", LBIS.L["Ring"], "BIS") --Rune Band of Wizardry
    LBIS:AddItem(specPreRaid, "272406", LBIS.L["Ring"], "Alt") --Channeler's Ring
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "Alt") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "22433", LBIS.L["Ring"], "Alt") --Don Mauricio's Band of Domination
    LBIS:AddItem(specPreRaid, "272438", LBIS.L["Trinket"], "BIS") --Weakness Analyzer
    LBIS:AddItem(specPreRaid, "13968", LBIS.L["Trinket"], "BIS") --Eye of the Beast
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "13213", LBIS.L["Trinket"], "Alt") --Smolderweb's Eye
    LBIS:AddItem(specPreRaid, "249469", LBIS.L["Trinket"], "Alt") --Frozen Heart of the Mountain
    LBIS:AddItem(specPreRaid, "20070", LBIS.L["Main Hand"], "BIS") --Sageclaw
    LBIS:AddItem(specPreRaid, "20214", LBIS.L["Main Hand"], "BIS") --Mindfang
    LBIS:AddItem(specPreRaid, "2243", LBIS.L["Main Hand"], "Alt") --Hand of Edward the Odd
    LBIS:AddItem(specPreRaid, "13964", LBIS.L["Main Hand"], "Alt") --Witchblade
    LBIS:AddItem(specPreRaid, "18048", LBIS.L["Main Hand"], "Alt") --Mastersmith's Hammer
    LBIS:AddItem(specPreRaid, "287034", LBIS.L["Main Hand"], "Alt") --Grove Subjugator's Blade
    LBIS:AddItem(specPreRaid, "271928", LBIS.L["Main Hand"], "Alt") --Clever Expeditionary's Spellblade
    LBIS:AddItem(specPreRaid, "18321", LBIS.L["Main Hand"], "Alt") --Energetic Rod
    LBIS:AddItem(specPreRaid, "17780", LBIS.L["Main Hand"], "Alt") --Blade of Eternal Darkness
    LBIS:AddItem(specPreRaid, "20069", LBIS.L["Two Hand"], "BIS") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "20220", LBIS.L["Two Hand"], "BIS") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "13937", LBIS.L["Two Hand"], "Alt") --Headmaster's Charge
    LBIS:AddItem(specPreRaid, "280023", LBIS.L["Two Hand"], "Alt") --Nanaya's Control Spire
    LBIS:AddItem(specPreRaid, "18534", LBIS.L["Two Hand"], "Alt") --Rod of the Ogre Magi
    LBIS:AddItem(specPreRaid, "22335", LBIS.L["Two Hand"], "Alt") --Lord Valthalak's Staff of Command
    LBIS:AddItem(specPreRaid, "280082", LBIS.L["Two Hand"], "Alt") --Staff of Sorrow
    LBIS:AddItem(specPreRaid, "18353", LBIS.L["Two Hand"], "Alt") --Stoneflower Staff
    LBIS:AddItem(specPreRaid, "276397", LBIS.L["Two Hand"], "Alt") --Hand of the Zealous
    LBIS:AddItem(specPreRaid, "873", LBIS.L["Two Hand"], "Alt") --Staff of Jordan
    LBIS:AddItem(specPreRaid, "19102", LBIS.L["Two Hand"], "Alt") --Crackling Staff
    LBIS:AddItem(specPreRaid, "19101", LBIS.L["Two Hand"], "Alt") --Whiteout Staff
    LBIS:AddItem(specPreRaid, "19315", LBIS.L["Off Hand"], "BIS") --Therazane's Touch
    LBIS:AddItem(specPreRaid, "18316", LBIS.L["Off Hand"], "Alt") --Obsidian Bauble
    LBIS:AddItem(specPreRaid, "11904", LBIS.L["Off Hand"], "Alt") --Spirit of Aquementas
    LBIS:AddItem(specPreRaid, "22253", LBIS.L["Off Hand"], "Alt") --Tome of the Lost
    LBIS:AddItem(specPreRaid, "272430", LBIS.L["Ranged"], "BIS") --Swarming Idol
    LBIS:AddItem(specPreRaid, "23197", LBIS.L["Ranged"], "Alt") --Idol of the Moon
    LBIS:AddItem(specPreRaid, "249441", LBIS.L["Ranged"], "Alt") --Talons of Wrath
end
