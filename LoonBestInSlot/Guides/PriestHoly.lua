function LBIS:LoadPriestHoly()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Priest"], LBIS.L["Holy"], LBIS.L["PreRaid"])
    local specRaid = LBIS:RegisterSpec(LBIS.L["Priest"], LBIS.L["Holy"], LBIS.L["Raid"])

    LBIS:AddEnchant(specPreRaid, "15404", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Intellect)
    LBIS:AddEnchant(specPreRaid, "20028", LBIS.L["Chest"]) --Enchant Chest - Major Intellect
    LBIS:AddEnchant(specPreRaid, "23802", LBIS.L["Wrist"]) --Enchant Bracer - Healing Power
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Hands"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(specPreRaid, "1248636", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Mighty Healing Power

    LBIS:AddEnchant(specRaid, "15404", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Intellect)
    LBIS:AddEnchant(specRaid, "20028", LBIS.L["Chest"]) --Enchant Chest - Major Intellect
    LBIS:AddEnchant(specRaid, "23802", LBIS.L["Wrist"]) --Enchant Bracer - Healing Power
    LBIS:AddEnchant(specRaid, "13948", LBIS.L["Hands"]) --Enchant Gloves - Minor Haste
    LBIS:AddEnchant(specRaid, "20024", LBIS.L["Feet"]) --Enchant Boots - Spirit
    LBIS:AddEnchant(specRaid, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(specRaid, "1248757", LBIS.L["Main Hand"]) --Enchant Weapon - Insight
    LBIS:AddEnchant(specRaid, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom

    LBIS:AddItem(specPreRaid, "16693", LBIS.L["Head"], "BIS") --Devout Crown
    LBIS:AddItem(specPreRaid, "13390", LBIS.L["Head"], "Alt") --The Postmaster's Band
    LBIS:AddItem(specPreRaid, "16698", LBIS.L["Head"], "Alt") --Dreadmist Mask
    LBIS:AddItem(specPreRaid, "13986", LBIS.L["Head"], "Alt") --Crown of Caer Darrow
    LBIS:AddItem(specPreRaid, "10751", LBIS.L["Head"], "Alt") --Gemburst Circlet
    LBIS:AddItem(specPreRaid, "14140", LBIS.L["Head"], "Alt") --Mooncloth Circlet
    LBIS:AddItem(specPreRaid, "16695", LBIS.L["Shoulder"], "BIS") --Devout Mantle
    LBIS:AddItem(specPreRaid, "22405", LBIS.L["Shoulder"], "Alt") --Mantle of the Scarlet Crusade
    LBIS:AddItem(specPreRaid, "22234", LBIS.L["Shoulder"], "Alt") --Mantle of Lost Hope
    LBIS:AddItem(specPreRaid, "271953", LBIS.L["Shoulder"], "Alt") --Theramore Shoulderpads
    LBIS:AddItem(specPreRaid, "13185", LBIS.L["Shoulder"], "Alt") --Sunderseer Mantle
    LBIS:AddItem(specPreRaid, "20061", LBIS.L["Shoulder"], "Alt") --Highlander's Epaulets
    LBIS:AddItem(specPreRaid, "272103", LBIS.L["Shoulder"], "Alt") --Darkspear Shoulderpads
    LBIS:AddItem(specPreRaid, "20176", LBIS.L["Shoulder"], "Alt") --Defiler's Epaulets
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "BIS") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "18389", LBIS.L["Back"], "Alt") --Cloak of the Cosmos
    LBIS:AddItem(specPreRaid, "19530", LBIS.L["Back"], "Alt") --Caretaker's Cape
    LBIS:AddItem(specPreRaid, "11623", LBIS.L["Back"], "Alt") --Spritecaster Cape
    LBIS:AddItem(specPreRaid, "272413", LBIS.L["Back"], "Alt") --Drape of Recovery
    LBIS:AddItem(specPreRaid, "274613", LBIS.L["Back"], "Alt") --Priestess Cloak
    LBIS:AddItem(specPreRaid, "19526", LBIS.L["Back"], "Alt") --Battle Healer's Cloak
    LBIS:AddItem(specPreRaid, "12110", LBIS.L["Back"], "Alt") --Raincaster Drape
    LBIS:AddItem(specPreRaid, "16690", LBIS.L["Chest"], "BIS") --Devout Robe
    LBIS:AddItem(specPreRaid, "14138", LBIS.L["Chest"], "Alt") --Mooncloth Vest
    LBIS:AddItem(specPreRaid, "12462", LBIS.L["Chest"], "Alt") --Embrace of the Wind Serpent
    LBIS:AddItem(specPreRaid, "13346", LBIS.L["Chest"], "Alt") --Robes of the Exalted
    LBIS:AddItem(specPreRaid, "14154", LBIS.L["Chest"], "Alt") --Truefaith Vestments
    LBIS:AddItem(specPreRaid, "13388", LBIS.L["Chest"], "Alt") --The Postmaster's Tunic
    LBIS:AddItem(specPreRaid, "226949", LBIS.L["Wrist"], "BIS") --Virtuous Bracers
    LBIS:AddItem(specPreRaid, "226953", LBIS.L["Wrist"], "Alt") --Virtuous Wraps
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "254061", LBIS.L["Wrist"], "Alt") --Nethergeld Cuffs
    LBIS:AddItem(specPreRaid, "16697", LBIS.L["Wrist"], "Alt") --Devout Bracers
    LBIS:AddItem(specPreRaid, "12626", LBIS.L["Wrist"], "Alt") --Funeral Cuffs
    LBIS:AddItem(specPreRaid, "271945", LBIS.L["Hands"], "BIS") --Theramore Handwraps
    LBIS:AddItem(specPreRaid, "272097", LBIS.L["Hands"], "Alt") --Raider Handwraps
    LBIS:AddItem(specPreRaid, "12554", LBIS.L["Hands"], "Alt") --Hands of the Exalted Herald
    LBIS:AddItem(specPreRaid, "254095", LBIS.L["Hands"], "Alt") --Gilded Gloves
    LBIS:AddItem(specPreRaid, "16692", LBIS.L["Hands"], "Alt") --Devout Gloves
    LBIS:AddItem(specPreRaid, "13253", LBIS.L["Hands"], "Alt") --Hands of Power
    LBIS:AddItem(specPreRaid, "16684", LBIS.L["Hands"], "Alt") --Magister's Gloves
    LBIS:AddItem(specPreRaid, "226948", LBIS.L["Waist"], "BIS") --Virtuous Belt
    LBIS:AddItem(specPreRaid, "226954", LBIS.L["Waist"], "Alt") --Virtuous Cord
    LBIS:AddItem(specPreRaid, "18327", LBIS.L["Waist"], "Alt") --Whipvine Cord
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "Alt") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "13403", LBIS.L["Waist"], "Alt") --Grimgore Noose
    LBIS:AddItem(specPreRaid, "16696", LBIS.L["Waist"], "Alt") --Devout Belt
    LBIS:AddItem(specPreRaid, "18386", LBIS.L["Legs"], "BIS") --Padre's Trousers
    LBIS:AddItem(specPreRaid, "16694", LBIS.L["Legs"], "Alt") --Devout Skirt
    LBIS:AddItem(specPreRaid, "22752", LBIS.L["Legs"], "Alt") --Sentinel's Silk Leggings
    LBIS:AddItem(specPreRaid, "11841", LBIS.L["Legs"], "Alt") --Senior Designer's Pantaloons
    LBIS:AddItem(specPreRaid, "13389", LBIS.L["Legs"], "Alt") --The Postmaster's Trousers
    LBIS:AddItem(specPreRaid, "12965", LBIS.L["Legs"], "Alt") --Spiritshroud Leggings
    LBIS:AddItem(specPreRaid, "22747", LBIS.L["Legs"], "Alt") --Outrider's Silk Leggings
    LBIS:AddItem(specPreRaid, "226952", LBIS.L["Feet"], "BIS") --Virtuous Sandals
    LBIS:AddItem(specPreRaid, "226959", LBIS.L["Feet"], "Alt") --Virtuous Slippers
    LBIS:AddItem(specPreRaid, "13282", LBIS.L["Feet"], "Alt") --Ogreseer Tower Boots
    LBIS:AddItem(specPreRaid, "15802", LBIS.L["Feet"], "Alt") --Mooncloth Boots
    LBIS:AddItem(specPreRaid, "18507", LBIS.L["Feet"], "Alt") --Boots of the Full Moon
    LBIS:AddItem(specPreRaid, "22247", LBIS.L["Feet"], "Alt") --Faith Healer's Boots
    LBIS:AddItem(specPreRaid, "18723", LBIS.L["Neck"], "BIS") --Animated Chain Necklace
    LBIS:AddItem(specPreRaid, "13960", LBIS.L["Neck"], "Alt") --Heart of the Fiend
    LBIS:AddItem(specPreRaid, "10829", LBIS.L["Neck"], "Alt") --Dragon's Eye
    LBIS:AddItem(specPreRaid, "13085", LBIS.L["Neck"], "Alt") --Horizon Choker
    LBIS:AddItem(specPreRaid, "13141", LBIS.L["Neck"], "Alt") --Tooth of Gnarr
    LBIS:AddItem(specPreRaid, "10769", LBIS.L["Neck"], "Alt") --Glowing Eye of Mordresh
    LBIS:AddItem(specPreRaid, "18395", LBIS.L["Ring"], "BIS") --Emerald Flame Ring
    LBIS:AddItem(specPreRaid, "16058", LBIS.L["Ring"], "BIS") --Fordring's Seal
    LBIS:AddItem(specPreRaid, "272407", LBIS.L["Ring"], "Alt") --Blessed Band of Light
    LBIS:AddItem(specPreRaid, "22257", LBIS.L["Ring"], "Alt") --Bloodclot Band
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "272406", LBIS.L["Ring"], "Alt") --Channeler's Ring
    LBIS:AddItem(specPreRaid, "18022", LBIS.L["Ring"], "Alt") --Royal Seal of Alexis
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "13392", LBIS.L["Ring"], "Alt") --The Postmaster's Seal
    LBIS:AddItem(specPreRaid, "19522", LBIS.L["Ring"], "Alt") --Lorekeeper's Ring
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "18371", LBIS.L["Trinket"], "BIS") --Mindtap Talisman
    LBIS:AddItem(specPreRaid, "11819", LBIS.L["Trinket"], "BIS") --Second Wind
    LBIS:AddItem(specPreRaid, "19288", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Blue Dragon
    LBIS:AddItem(specPreRaid, "19990", LBIS.L["Trinket"], "Alt") --Blessed Prayer Beads
    LBIS:AddItem(specPreRaid, "272439", LBIS.L["Trinket"], "Alt") --Serenity Field
    LBIS:AddItem(specPreRaid, "18469", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specPreRaid, "11302", LBIS.L["Trinket"], "Alt") --Uther's Strength
    LBIS:AddItem(specPreRaid, "812", LBIS.L["Main Hand"], "BIS") --Glowing Brightwood Staff
    LBIS:AddItem(specPreRaid, "13249", LBIS.L["Main Hand"], "Alt") --Argent Crusader
    LBIS:AddItem(specPreRaid, "22394", LBIS.L["Main Hand"], "Alt") --Staff of Metanoia
    LBIS:AddItem(specPreRaid, "18311", LBIS.L["Main Hand"], "Alt") --Quel'dorai Channeling Rod
    LBIS:AddItem(specPreRaid, "22406", LBIS.L["Main Hand"], "Alt") --Redemption
    LBIS:AddItem(specPreRaid, "20069", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "20220", LBIS.L["Main Hand"], "Alt") --Ironbark Staff
    LBIS:AddItem(specPreRaid, "22254", LBIS.L["Ranged"], "BIS") --Wand of Eternal Light
    LBIS:AddItem(specPreRaid, "18761", LBIS.L["Ranged"], "Alt") --Oblivion's Touch
    LBIS:AddItem(specPreRaid, "249385", LBIS.L["Ranged"], "Alt") --Brilliant Wand
    LBIS:AddItem(specPreRaid, "13938", LBIS.L["Ranged"], "Alt") --Bonecreeper Stylus
    LBIS:AddItem(specPreRaid, "9654", LBIS.L["Ranged"], "Alt") --Cairnstone Sliver
    LBIS:AddItem(specPreRaid, "13064", LBIS.L["Ranged"], "Alt") --Jaina's Firestarter

    LBIS:AddItem(specRaid, "278940", LBIS.L["Head"], "BIS") --Circlet of Preserved Moments
    LBIS:AddItem(specRaid, "278247", LBIS.L["Head"], "Alt") --Hood of Twisted Renewal
    LBIS:AddItem(specRaid, "278318", LBIS.L["Head"], "Alt") --Headdress of Enduring Faith
    LBIS:AddItem(specRaid, "280918", LBIS.L["Head"], "Alt") --Halo of Conviction
    LBIS:AddItem(specRaid, "278280", LBIS.L["Head"], "Alt") --Tempestwing Circlet
    LBIS:AddItem(specRaid, "226947", LBIS.L["Head"], "Alt") --Virtuous Crown
    LBIS:AddItem(specRaid, "278263", LBIS.L["Shoulder"], "BIS") --Spritewing Mantle
    LBIS:AddItem(specRaid, "279487", LBIS.L["Shoulder"], "Alt") --Shoulders of the First Priestess
    LBIS:AddItem(specRaid, "280917", LBIS.L["Shoulder"], "Alt") --Pauldrons of Conviction
    LBIS:AddItem(specRaid, "272103", LBIS.L["Shoulder"], "Alt") --Darkspear Shoulderpads
    LBIS:AddItem(specRaid, "18720", LBIS.L["Shoulder"], "Alt") --Shroud of the Nathrezim
    LBIS:AddItem(specRaid, "226951", LBIS.L["Shoulder"], "Alt") --Virtuous Mantle
    LBIS:AddItem(specRaid, "278317", LBIS.L["Back"], "BIS") --Shroud of Vitality
    LBIS:AddItem(specRaid, "280205", LBIS.L["Back"], "Alt") --Cloak of Wild Majesty
    LBIS:AddItem(specRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specRaid, "18389", LBIS.L["Back"], "Alt") --Cloak of the Cosmos
    LBIS:AddItem(specRaid, "17078", LBIS.L["Back"], "Alt") --Sapphiron Drape
    LBIS:AddItem(specRaid, "272413", LBIS.L["Back"], "Alt") --Drape of Recovery
    LBIS:AddItem(specRaid, "226945", LBIS.L["Chest"], "BIS") --Virtuous Robe
    LBIS:AddItem(specRaid, "226960", LBIS.L["Chest"], "Alt") --Virtuous Gown
    LBIS:AddItem(specRaid, "278420", LBIS.L["Chest"], "Alt") --Robe of Unseen Whispers
    LBIS:AddItem(specRaid, "280912", LBIS.L["Chest"], "Alt") --Robes of Conviction
    LBIS:AddItem(specRaid, "14154", LBIS.L["Chest"], "Alt") --Truefaith Vestments
    LBIS:AddItem(specRaid, "14138", LBIS.L["Chest"], "Alt") --Mooncloth Vest
    LBIS:AddItem(specRaid, "226949", LBIS.L["Wrist"], "BIS") --Virtuous Bracers
    LBIS:AddItem(specRaid, "226953", LBIS.L["Wrist"], "Alt") --Virtuous Wraps
    LBIS:AddItem(specRaid, "278505", LBIS.L["Wrist"], "Alt") --Shackles of Lost Sisters
    LBIS:AddItem(specRaid, "278434", LBIS.L["Wrist"], "Alt") --Specterskin Bracers
    LBIS:AddItem(specRaid, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(specRaid, "12626", LBIS.L["Wrist"], "Alt") --Funeral Cuffs
    LBIS:AddItem(specRaid, "226950", LBIS.L["Hands"], "BIS") --Virtuous Mitts
    LBIS:AddItem(specRaid, "226958", LBIS.L["Hands"], "Alt") --Virtuous Hands
    LBIS:AddItem(specRaid, "278508", LBIS.L["Hands"], "Alt") --Last Seer's Handwraps
    LBIS:AddItem(specRaid, "280913", LBIS.L["Hands"], "Alt") --Handguards of Conviction
    LBIS:AddItem(specRaid, "272097", LBIS.L["Hands"], "Alt") --Raider Handwraps
    LBIS:AddItem(specRaid, "278971", LBIS.L["Hands"], "Alt") --Gloves of Distant Self
    LBIS:AddItem(specRaid, "278272", LBIS.L["Waist"], "BIS") --Belt of Restorative Gales
    LBIS:AddItem(specRaid, "279491", LBIS.L["Waist"], "Alt") --Stagspeaker Sash
    LBIS:AddItem(specRaid, "278548", LBIS.L["Waist"], "Alt") --Sash of the Broodmother
    LBIS:AddItem(specRaid, "19047", LBIS.L["Waist"], "Alt") --Wisdom of the Timbermaw
    LBIS:AddItem(specRaid, "226948", LBIS.L["Waist"], "Alt") --Virtuous Belt
    LBIS:AddItem(specRaid, "272393", LBIS.L["Waist"], "Alt") --Magician's Cord
    LBIS:AddItem(specRaid, "278970", LBIS.L["Legs"], "BIS") --Legwraps of Gathering Flame
    LBIS:AddItem(specRaid, "278448", LBIS.L["Legs"], "Alt") --Lucid Slumber Leggings
    LBIS:AddItem(specRaid, "280915", LBIS.L["Legs"], "Alt") --Leggings of Conviction
    LBIS:AddItem(specRaid, "18386", LBIS.L["Legs"], "Alt") --Padre's Trousers
    LBIS:AddItem(specRaid, "280922", LBIS.L["Legs"], "Alt") --Pants of Conviction
    LBIS:AddItem(specRaid, "278520", LBIS.L["Legs"], "Alt") --Moonscribe Trousers
    LBIS:AddItem(specRaid, "226952", LBIS.L["Feet"], "BIS") --Virtuous Sandals
    LBIS:AddItem(specRaid, "226959", LBIS.L["Feet"], "Alt") --Virtuous Slippers
    LBIS:AddItem(specRaid, "278556", LBIS.L["Feet"], "Alt") --Sayaadstep Sandals
    LBIS:AddItem(specRaid, "278455", LBIS.L["Feet"], "Alt") --Footwraps of Serenity
    LBIS:AddItem(specRaid, "278501", LBIS.L["Feet"], "Alt") --Blackthorne Boots
    LBIS:AddItem(specRaid, "278306", LBIS.L["Feet"], "Alt") --Moonstep Slippers
    LBIS:AddItem(specRaid, "278913", LBIS.L["Neck"], "BIS") --Umbrinoth's Heart
    LBIS:AddItem(specRaid, "1443", LBIS.L["Neck"], "Alt") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(specRaid, "14558", LBIS.L["Neck"], "Alt") --Lady Maye's Pendant
    LBIS:AddItem(specRaid, "22327", LBIS.L["Neck"], "Alt") --Amulet of the Redeemed
    LBIS:AddItem(specRaid, "18723", LBIS.L["Neck"], "Alt") --Animated Chain Necklace
    LBIS:AddItem(specRaid, "13141", LBIS.L["Neck"], "Alt") --Tooth of Gnarr
    LBIS:AddItem(specRaid, "278498", LBIS.L["Ring"], "BIS") --Astraea's Promise
    LBIS:AddItem(specRaid, "278519", LBIS.L["Ring"], "BIS") --Votive Ring
    LBIS:AddItem(specRaid, "275983", LBIS.L["Ring"], "Alt") --Warden's Signet of Resolve
    LBIS:AddItem(specRaid, "280213", LBIS.L["Ring"], "Alt") --Darkened Apotheosis Signet
    LBIS:AddItem(specRaid, "22334", LBIS.L["Ring"], "Alt") --Band of Mending
    LBIS:AddItem(specRaid, "275979", LBIS.L["Ring"], "Alt") --Watcher's Signet of Resolve
    LBIS:AddItem(specRaid, "16058", LBIS.L["Ring"], "Alt") --Fordring's Seal
    LBIS:AddItem(specRaid, "18371", LBIS.L["Trinket"], "BIS") --Mindtap Talisman
    LBIS:AddItem(specRaid, "11819", LBIS.L["Trinket"], "BIS") --Second Wind
    LBIS:AddItem(specRaid, "19288", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Blue Dragon
    LBIS:AddItem(specRaid, "272439", LBIS.L["Trinket"], "Alt") --Serenity Field
    LBIS:AddItem(specRaid, "11832", LBIS.L["Trinket"], "Alt") --Burst of Knowledge
    LBIS:AddItem(specRaid, "17064", LBIS.L["Trinket"], "Alt") --Shard of the Scale
    LBIS:AddItem(specRaid, "18469", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specRaid, "278551", LBIS.L["Main Hand"], "BIS") --Matron's Call
    LBIS:AddItem(specRaid, "278223", LBIS.L["Main Hand"], "Alt") --Fang of the Forlorn
    LBIS:AddItem(specRaid, "272681", LBIS.L["Main Hand"], "Alt") --Premier High Warlord's Battle Mace
    LBIS:AddItem(specRaid, "278664", LBIS.L["Main Hand"], "Alt") --Gallowsbough
    LBIS:AddItem(specRaid, "13360", LBIS.L["Main Hand"], "Alt") --Gift of the Elven Magi
    LBIS:AddItem(specRaid, "18491", LBIS.L["Main Hand"], "Alt") --Lorespinner
    LBIS:AddItem(specRaid, "272686", LBIS.L["Off Hand"], "BIS") --Premier High Warlord's Tome of Mending
    LBIS:AddItem(specRaid, "278405", LBIS.L["Off Hand"], "Alt") --Despair's End
    LBIS:AddItem(specRaid, "17067", LBIS.L["Off Hand"], "Alt") --Ancient Cornerstone Grimoire
    LBIS:AddItem(specRaid, "15805", LBIS.L["Off Hand"], "Alt") --Penelope's Rose
    LBIS:AddItem(specRaid, "19312", LBIS.L["Off Hand"], "Alt") --Lei of the Lifegiver
    LBIS:AddItem(specRaid, "22319", LBIS.L["Off Hand"], "Alt") --Tome of Divine Right
    LBIS:AddItem(specRaid, "279246", LBIS.L["Ranged"], "BIS") --Torch of Light
    LBIS:AddItem(specRaid, "278667", LBIS.L["Ranged"], "Alt") --Sorrow's Reflection
    LBIS:AddItem(specRaid, "278226", LBIS.L["Ranged"], "Alt") --Wand of Forgotten Wails
    LBIS:AddItem(specRaid, "22254", LBIS.L["Ranged"], "Alt") --Wand of Eternal Light
    LBIS:AddItem(specRaid, "278305", LBIS.L["Ranged"], "Alt") --Wand of Pale Light
    LBIS:AddItem(specRaid, "18761", LBIS.L["Ranged"], "Alt") --Oblivion's Touch
end
