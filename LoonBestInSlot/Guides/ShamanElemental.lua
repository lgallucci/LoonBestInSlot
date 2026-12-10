function LBIS:LoadShamanElemental()
    local spec0 = LBIS:RegisterSpec(LBIS.L["Shaman"], LBIS.L["Elemental"], "0", "https://www.wowhead.com/forever/guide/classes/shaman/elemental/bis-gear")

    LBIS:AddEnchant(spec0, "1248805", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Revelation
    LBIS:AddEnchant(spec0, "1219580", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Spellblasting
    LBIS:AddEnchant(spec0, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom
    LBIS:AddEnchant(spec0, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(spec0, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(spec0, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(spec0, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(spec0, "1248645", LBIS.L["Hands"]) --Enchant Gloves - Natural Power

    LBIS:AddItem(spec0, "227002", LBIS.L["Head"], "BIS") --Coif of The Five Thunders
    LBIS:AddItem(spec0, "22267", LBIS.L["Head"], "Alt") --Spellweaver's Turban
    LBIS:AddItem(spec0, "252604", LBIS.L["Head"], "Alt") --Blue Dragonscale Helm
    LBIS:AddItem(spec0, "13404", LBIS.L["Head"], "Alt") --Mask of the Unforgiven
    LBIS:AddItem(spec0, "15684", LBIS.L["Head"], "Alt") --Triumphant Skullcap
    LBIS:AddItem(spec0, "18727", LBIS.L["Head"], "Alt") --Crimson Felt Hat
    LBIS:AddItem(spec0, "227003", LBIS.L["Shoulder"], "BIS") --Pauldrons of The Five Thunders
    LBIS:AddItem(spec0, "19050", LBIS.L["Shoulder"], "Alt") --Mantle of the Timbermaw
    LBIS:AddItem(spec0, "19059", LBIS.L["Shoulder"], "Alt") --Argent Shoulders
    LBIS:AddItem(spec0, "15067", LBIS.L["Shoulder"], "Alt") --Ironfeather Shoulders
    LBIS:AddItem(spec0, "10274", LBIS.L["Shoulder"], "Alt") --Masterwork Pauldrons
    LBIS:AddItem(spec0, "18681", LBIS.L["Shoulder"], "Alt") --Burial Shawl
    LBIS:AddItem(spec0, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(spec0, "13386", LBIS.L["Back"], "Alt") --Archivist Cape
    LBIS:AddItem(spec0, "10249", LBIS.L["Back"], "Alt") --Master's Cloak
    LBIS:AddItem(spec0, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(spec0, "279270", LBIS.L["Back"], "Alt") --Cloak of Earth and Sky
    LBIS:AddItem(spec0, "280057", LBIS.L["Chest"], "BIS") --Robes of Dark Summons
    LBIS:AddItem(spec0, "15066", LBIS.L["Chest"], "Alt") --Ironfeather Breastplate
    LBIS:AddItem(spec0, "13314", LBIS.L["Chest"], "Alt") --Alanna's Embrace
    LBIS:AddItem(spec0, "227004", LBIS.L["Chest"], "Alt") --Vest of The Five Thunders
    LBIS:AddItem(spec0, "10266", LBIS.L["Chest"], "Alt") --Masterwork Breastplate
    LBIS:AddItem(spec0, "16666", LBIS.L["Chest"], "Alt") --Vest of Elements
    LBIS:AddItem(spec0, "227001", LBIS.L["Wrist"], "BIS") --Bindings of The Five Thunders
    LBIS:AddItem(spec0, "19595", LBIS.L["Wrist"], "BIS") --Dryad's Wrist Bindings
    LBIS:AddItem(spec0, "10265", LBIS.L["Wrist"], "Alt") --Masterwork Bracers
    LBIS:AddItem(spec0, "10800", LBIS.L["Wrist"], "Alt") --Darkwater Bracers
    LBIS:AddItem(spec0, "13409", LBIS.L["Wrist"], "Alt") --Tearfall Bracers
    LBIS:AddItem(spec0, "227006", LBIS.L["Hands"], "BIS") --Gauntlets of The Five Thunders
    LBIS:AddItem(spec0, "20133", LBIS.L["Hands"], "Alt") --Skyfury Gauntlets
    LBIS:AddItem(spec0, "12632", LBIS.L["Hands"], "Alt") --Storm Gauntlets
    LBIS:AddItem(spec0, "13258", LBIS.L["Hands"], "Alt") --Slaghide Gauntlets
    LBIS:AddItem(spec0, "13253", LBIS.L["Hands"], "Alt") --Hands of Power
    LBIS:AddItem(spec0, "227008", LBIS.L["Waist"], "BIS") --Cord of The Five Thunders
    LBIS:AddItem(spec0, "18405", LBIS.L["Waist"], "Alt") --Belt of the Archmage
    LBIS:AddItem(spec0, "18676", LBIS.L["Waist"], "Alt") --Sash of the Windreaver
    LBIS:AddItem(spec0, "11662", LBIS.L["Waist"], "Alt") --Ban'thok Sash
    LBIS:AddItem(spec0, "18721", LBIS.L["Waist"], "Alt") --Barrage Girdle
    LBIS:AddItem(spec0, "10269", LBIS.L["Waist"], "Alt") --Masterwork Girdle
    LBIS:AddItem(spec0, "252486", LBIS.L["Legs"], "BIS") --Ironfeather Leggings
    LBIS:AddItem(spec0, "252606", LBIS.L["Legs"], "Alt") --Pristine Scorpid Leggings
    LBIS:AddItem(spec0, "227005", LBIS.L["Legs"], "Alt") --Kilt of The Five Thunders
    LBIS:AddItem(spec0, "16579", LBIS.L["Legs"], "Alt") --General's Mail Leggings
    LBIS:AddItem(spec0, "10273", LBIS.L["Legs"], "Alt") --Masterwork Legplates
    LBIS:AddItem(spec0, "13170", LBIS.L["Legs"], "Alt") --Skyshroud Leggings
    LBIS:AddItem(spec0, "227007", LBIS.L["Feet"], "BIS") --Slippers of The Five Thunders
    LBIS:AddItem(spec0, "22240", LBIS.L["Feet"], "Alt") --Greaves of Withering Despair
    LBIS:AddItem(spec0, "10270", LBIS.L["Feet"], "Alt") --Masterwork Boots
    LBIS:AddItem(spec0, "18322", LBIS.L["Feet"], "Alt") --Waterspout Boots
    LBIS:AddItem(spec0, "22231", LBIS.L["Feet"], "Alt") --Kayser's Boots of Precision
    LBIS:AddItem(spec0, "11822", LBIS.L["Feet"], "Alt") --Omnicast Boots
    LBIS:AddItem(spec0, "22403", LBIS.L["Neck"], "BIS") --Nacreous Shell Necklace
    LBIS:AddItem(spec0, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(spec0, "12103", LBIS.L["Neck"], "Alt") --Star of Mystaria
    LBIS:AddItem(spec0, "23125", LBIS.L["Neck"], "Alt") --Chains of the Lich
    LBIS:AddItem(spec0, "18289", LBIS.L["Neck"], "Alt") --Barbed Thorn Necklace
    LBIS:AddItem(spec0, "275736", LBIS.L["Neck"], "Alt") --Horn of Ve'han
    LBIS:AddItem(spec0, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(spec0, "272406", LBIS.L["Ring"], "BIS") --Channeler's Ring
    LBIS:AddItem(spec0, "22339", LBIS.L["Ring"], "BIS") --Rune Band of Wizardry
    LBIS:AddItem(spec0, "20682", LBIS.L["Ring"], "Alt") --Elemental Focus Band
    LBIS:AddItem(spec0, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(spec0, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(spec0, "19325", LBIS.L["Ring"], "Alt") --Don Julio's Band
    LBIS:AddItem(spec0, "862", LBIS.L["Ring"], "Alt") --Runed Ring
    LBIS:AddItem(spec0, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(spec0, "272438", LBIS.L["Trinket"], "BIS") --Weakness Analyzer
    LBIS:AddItem(spec0, "18471", LBIS.L["Trinket"], "BIS") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(spec0, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(spec0, "13968", LBIS.L["Trinket"], "Alt") --Eye of the Beast
    LBIS:AddItem(spec0, "13213", LBIS.L["Trinket"], "Alt") --Smolderweb's Eye
    LBIS:AddItem(spec0, "249469", LBIS.L["Trinket"], "Alt") --Frozen Heart of the Mountain
    LBIS:AddItem(spec0, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(spec0, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(spec0, "270275", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Medallion
    LBIS:AddItem(spec0, "22268", LBIS.L["Trinket"], "Alt") --Draconic Infused Emblem
    LBIS:AddItem(spec0, "272856", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "BIS") --Premier Grand Marshal's Mageblade
    LBIS:AddItem(spec0, "272683", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "BIS") --Premier High Warlord's Spellblade
    LBIS:AddItem(spec0, "20070", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "BIS") --Sageclaw
    LBIS:AddItem(spec0, "20214", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "BIS") --Mindfang
    LBIS:AddItem(spec0, "2243", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Hand of Edward the Odd
    LBIS:AddItem(spec0, "13964", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Witchblade
    LBIS:AddItem(spec0, "18048", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Mastersmith's Hammer
    LBIS:AddItem(spec0, "287034", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Grove Subjugator's Blade
    LBIS:AddItem(spec0, "271928", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Clever Expeditionary's Spellblade
    LBIS:AddItem(spec0, "272083", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Darkspear Insurgent's Spellblade
    LBIS:AddItem(spec0, "272850", LBIS.L["Two Hand"], "BIS") --Premier Grand Marshal's Stave
    LBIS:AddItem(spec0, "272603", LBIS.L["Two Hand"], "BIS") --Premier High Warlord's War Staff
    LBIS:AddItem(spec0, "20220", LBIS.L["Two Hand"], "BIS") --Ironbark Staff
    LBIS:AddItem(spec0, "13937", LBIS.L["Two Hand"], "Alt") --Headmaster's Charge
    LBIS:AddItem(spec0, "22335", LBIS.L["Two Hand"], "Alt") --Lord Valthalak's Staff of Command
    LBIS:AddItem(spec0, "280082", LBIS.L["Two Hand"], "Alt") --Staff of Sorrow
    LBIS:AddItem(spec0, "280023", LBIS.L["Two Hand"], "Alt") --Nanaya's Control Spire
    LBIS:AddItem(spec0, "20556", LBIS.L["Two Hand"], "Alt") --Wildstaff
    LBIS:AddItem(spec0, "19315", LBIS.L["Off Hand"], "BIS") --Therazane's Touch
    LBIS:AddItem(spec0, "278158", LBIS.L["Off Hand"], "Alt") --Premier Grand Marshal's Tome of Power
    LBIS:AddItem(spec0, "272685", LBIS.L["Off Hand"], "Alt") --Premier High Warlord's Tome of Destruction
    LBIS:AddItem(spec0, "18316", LBIS.L["Off Hand"], "Alt") --Obsidian Bauble
    LBIS:AddItem(spec0, "11904", LBIS.L["Off Hand"], "Alt") --Spirit of Aquementas
    LBIS:AddItem(spec0, "22253", LBIS.L["Off Hand"], "Alt") --Tome of the Lost
    LBIS:AddItem(spec0, "23199", LBIS.L["Ranged"], "BIS") --Totem of the Storm
    LBIS:AddItem(spec0, "228176", LBIS.L["Ranged"], "Alt") --Totem of Thunder
    LBIS:AddItem(spec0, "272433", LBIS.L["Ranged"], "Alt") --Burning Totem
    LBIS:AddItem(spec0, "249398", LBIS.L["Ranged"], "Alt") --Polished Driftwood Icon
end
