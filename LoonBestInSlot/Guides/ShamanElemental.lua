function LBIS:LoadShamanElemental()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Shaman"], LBIS.L["Elemental"], "PreRaid", "https://www.wowhead.com/forever/guide/classes/shaman/elemental/bis-gear")

    LBIS:AddEnchant(specPreRaid, "1248805", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Revelation
    LBIS:AddEnchant(specPreRaid, "1219580", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Spellblasting
    LBIS:AddEnchant(specPreRaid, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom
    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Chest"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specPreRaid, "1248645", LBIS.L["Hands"]) --Enchant Gloves - Natural Power

    LBIS:AddItem(specPreRaid, "227002", LBIS.L["Head"], "BIS") --Coif of The Five Thunders
    LBIS:AddItem(specPreRaid, "22267", LBIS.L["Head"], "Alt") --Spellweaver's Turban
    LBIS:AddItem(specPreRaid, "252604", LBIS.L["Head"], "Alt") --Blue Dragonscale Helm
    LBIS:AddItem(specPreRaid, "13404", LBIS.L["Head"], "Alt") --Mask of the Unforgiven
    LBIS:AddItem(specPreRaid, "15684", LBIS.L["Head"], "Alt") --Triumphant Skullcap
    LBIS:AddItem(specPreRaid, "18727", LBIS.L["Head"], "Alt") --Crimson Felt Hat
    LBIS:AddItem(specPreRaid, "227003", LBIS.L["Shoulder"], "BIS") --Pauldrons of The Five Thunders
    LBIS:AddItem(specPreRaid, "19050", LBIS.L["Shoulder"], "Alt") --Mantle of the Timbermaw
    LBIS:AddItem(specPreRaid, "19059", LBIS.L["Shoulder"], "Alt") --Argent Shoulders
    LBIS:AddItem(specPreRaid, "15067", LBIS.L["Shoulder"], "Alt") --Ironfeather Shoulders
    LBIS:AddItem(specPreRaid, "10274", LBIS.L["Shoulder"], "Alt") --Masterwork Pauldrons
    LBIS:AddItem(specPreRaid, "18681", LBIS.L["Shoulder"], "Alt") --Burial Shawl
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "13386", LBIS.L["Back"], "Alt") --Archivist Cape
    LBIS:AddItem(specPreRaid, "10249", LBIS.L["Back"], "Alt") --Master's Cloak
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "279270", LBIS.L["Back"], "Alt") --Cloak of Earth and Sky
    LBIS:AddItem(specPreRaid, "280057", LBIS.L["Chest"], "BIS") --Robes of Dark Summons
    LBIS:AddItem(specPreRaid, "15066", LBIS.L["Chest"], "Alt") --Ironfeather Breastplate
    LBIS:AddItem(specPreRaid, "13314", LBIS.L["Chest"], "Alt") --Alanna's Embrace
    LBIS:AddItem(specPreRaid, "227004", LBIS.L["Chest"], "Alt") --Vest of The Five Thunders
    LBIS:AddItem(specPreRaid, "10266", LBIS.L["Chest"], "Alt") --Masterwork Breastplate
    LBIS:AddItem(specPreRaid, "16666", LBIS.L["Chest"], "Alt") --Vest of Elements
    LBIS:AddItem(specPreRaid, "227001", LBIS.L["Wrist"], "BIS") --Bindings of The Five Thunders
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "BIS") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "10265", LBIS.L["Wrist"], "Alt") --Masterwork Bracers
    LBIS:AddItem(specPreRaid, "10800", LBIS.L["Wrist"], "Alt") --Darkwater Bracers
    LBIS:AddItem(specPreRaid, "13409", LBIS.L["Wrist"], "Alt") --Tearfall Bracers
    LBIS:AddItem(specPreRaid, "227006", LBIS.L["Hands"], "BIS") --Gauntlets of The Five Thunders
    LBIS:AddItem(specPreRaid, "20133", LBIS.L["Hands"], "Alt") --Skyfury Gauntlets
    LBIS:AddItem(specPreRaid, "12632", LBIS.L["Hands"], "Alt") --Storm Gauntlets
    LBIS:AddItem(specPreRaid, "13258", LBIS.L["Hands"], "Alt") --Slaghide Gauntlets
    LBIS:AddItem(specPreRaid, "13253", LBIS.L["Hands"], "Alt") --Hands of Power
    LBIS:AddItem(specPreRaid, "227008", LBIS.L["Waist"], "BIS") --Cord of The Five Thunders
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "Alt") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "18676", LBIS.L["Waist"], "Alt") --Sash of the Windreaver
    LBIS:AddItem(specPreRaid, "11662", LBIS.L["Waist"], "Alt") --Ban'thok Sash
    LBIS:AddItem(specPreRaid, "18721", LBIS.L["Waist"], "Alt") --Barrage Girdle
    LBIS:AddItem(specPreRaid, "10269", LBIS.L["Waist"], "Alt") --Masterwork Girdle
    LBIS:AddItem(specPreRaid, "252486", LBIS.L["Legs"], "BIS") --Ironfeather Leggings
    LBIS:AddItem(specPreRaid, "252606", LBIS.L["Legs"], "Alt") --Pristine Scorpid Leggings
    LBIS:AddItem(specPreRaid, "227005", LBIS.L["Legs"], "Alt") --Kilt of The Five Thunders
    LBIS:AddItem(specPreRaid, "16579", LBIS.L["Legs"], "Alt") --General's Mail Leggings
    LBIS:AddItem(specPreRaid, "10273", LBIS.L["Legs"], "Alt") --Masterwork Legplates
    LBIS:AddItem(specPreRaid, "13170", LBIS.L["Legs"], "Alt") --Skyshroud Leggings
    LBIS:AddItem(specPreRaid, "227007", LBIS.L["Feet"], "BIS") --Slippers of The Five Thunders
    LBIS:AddItem(specPreRaid, "22240", LBIS.L["Feet"], "Alt") --Greaves of Withering Despair
    LBIS:AddItem(specPreRaid, "10270", LBIS.L["Feet"], "Alt") --Masterwork Boots
    LBIS:AddItem(specPreRaid, "18322", LBIS.L["Feet"], "Alt") --Waterspout Boots
    LBIS:AddItem(specPreRaid, "22231", LBIS.L["Feet"], "Alt") --Kayser's Boots of Precision
    LBIS:AddItem(specPreRaid, "11822", LBIS.L["Feet"], "Alt") --Omnicast Boots
    LBIS:AddItem(specPreRaid, "22403", LBIS.L["Neck"], "BIS") --Nacreous Shell Necklace
    LBIS:AddItem(specPreRaid, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(specPreRaid, "12103", LBIS.L["Neck"], "Alt") --Star of Mystaria
    LBIS:AddItem(specPreRaid, "23125", LBIS.L["Neck"], "Alt") --Chains of the Lich
    LBIS:AddItem(specPreRaid, "18289", LBIS.L["Neck"], "Alt") --Barbed Thorn Necklace
    LBIS:AddItem(specPreRaid, "275736", LBIS.L["Neck"], "Alt") --Horn of Ve'han
    LBIS:AddItem(specPreRaid, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(specPreRaid, "272406", LBIS.L["Ring"], "BIS") --Channeler's Ring
    LBIS:AddItem(specPreRaid, "22339", LBIS.L["Ring"], "BIS") --Rune Band of Wizardry
    LBIS:AddItem(specPreRaid, "20682", LBIS.L["Ring"], "Alt") --Elemental Focus Band
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "Alt") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "862", LBIS.L["Ring"], "Alt") --Runed Ring
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "272438", LBIS.L["Trinket"], "BIS") --Weakness Analyzer
    LBIS:AddItem(specPreRaid, "18471", LBIS.L["Trinket"], "BIS") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "13968", LBIS.L["Trinket"], "Alt") --Eye of the Beast
    LBIS:AddItem(specPreRaid, "13213", LBIS.L["Trinket"], "Alt") --Smolderweb's Eye
    LBIS:AddItem(specPreRaid, "249469", LBIS.L["Trinket"], "Alt") --Frozen Heart of the Mountain
    LBIS:AddItem(specPreRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specPreRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specPreRaid, "270275", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Medallion
    LBIS:AddItem(specPreRaid, "22268", LBIS.L["Trinket"], "Alt") --Draconic Infused Emblem
    LBIS:AddItem(specPreRaid, "272856", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "BIS") --Premier Grand Marshal's Mageblade
    LBIS:AddItem(specPreRaid, "272683", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "BIS") --Premier High Warlord's Spellblade
    LBIS:AddItem(specPreRaid, "20070", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "BIS") --Sageclaw
    LBIS:AddItem(specPreRaid, "20214", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "BIS") --Mindfang
    LBIS:AddItem(specPreRaid, "2243", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Hand of Edward the Odd
    LBIS:AddItem(specPreRaid, "13964", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Witchblade
    LBIS:AddItem(specPreRaid, "18048", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Mastersmith's Hammer
    LBIS:AddItem(specPreRaid, "287034", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Grove Subjugator's Blade
    LBIS:AddItem(specPreRaid, "271928", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Clever Expeditionary's Spellblade
    LBIS:AddItem(specPreRaid, "272083", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Darkspear Insurgent's Spellblade
    LBIS:AddItem(specPreRaid, "272850", LBIS.L["Two Hand"], "BIS") --Premier Grand Marshal's Stave
    LBIS:AddItem(specPreRaid, "272603", LBIS.L["Two Hand"], "BIS") --Premier High Warlord's War Staff
    LBIS:AddItem(specPreRaid, "20220", LBIS.L["Two Hand"], "BIS") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "13937", LBIS.L["Two Hand"], "Alt") --Headmaster's Charge
    LBIS:AddItem(specPreRaid, "22335", LBIS.L["Two Hand"], "Alt") --Lord Valthalak's Staff of Command
    LBIS:AddItem(specPreRaid, "280082", LBIS.L["Two Hand"], "Alt") --Staff of Sorrow
    LBIS:AddItem(specPreRaid, "280023", LBIS.L["Two Hand"], "Alt") --Nanaya's Control Spire
    LBIS:AddItem(specPreRaid, "20556", LBIS.L["Two Hand"], "Alt") --Wildstaff
    LBIS:AddItem(specPreRaid, "19315", LBIS.L["Off Hand"], "BIS") --Therazane's Touch
    LBIS:AddItem(specPreRaid, "278158", LBIS.L["Off Hand"], "Alt") --Premier Grand Marshal's Tome of Power
    LBIS:AddItem(specPreRaid, "272685", LBIS.L["Off Hand"], "Alt") --Premier High Warlord's Tome of Destruction
    LBIS:AddItem(specPreRaid, "18316", LBIS.L["Off Hand"], "Alt") --Obsidian Bauble
    LBIS:AddItem(specPreRaid, "11904", LBIS.L["Off Hand"], "Alt") --Spirit of Aquementas
    LBIS:AddItem(specPreRaid, "22253", LBIS.L["Off Hand"], "Alt") --Tome of the Lost
    LBIS:AddItem(specPreRaid, "23199", LBIS.L["Ranged"], "BIS") --Totem of the Storm
    LBIS:AddItem(specPreRaid, "228176", LBIS.L["Ranged"], "Alt") --Totem of Thunder
    LBIS:AddItem(specPreRaid, "272433", LBIS.L["Ranged"], "Alt") --Burning Totem
    LBIS:AddItem(specPreRaid, "249398", LBIS.L["Ranged"], "Alt") --Polished Driftwood Icon
end
