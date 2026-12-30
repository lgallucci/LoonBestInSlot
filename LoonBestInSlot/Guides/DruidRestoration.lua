function LBIS:LoadDruidRestoration()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Druid"], LBIS.L["Restoration"], LBIS.L["PreRaid"])
    local specRaid = LBIS:RegisterSpec(LBIS.L["Druid"], LBIS.L["Restoration"], LBIS.L["Raid"])

    LBIS:AddEnchant(specPreRaid, "15406", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Spirit)
    LBIS:AddEnchant(specPreRaid, "20028", LBIS.L["Chest"]) --Enchant Chest - Major Intellect
    LBIS:AddEnchant(specPreRaid, "23802", LBIS.L["Wrist"]) --Enchant Bracer - Healing Power
    LBIS:AddEnchant(specPreRaid, "13948", LBIS.L["Hands"]) --Enchant Gloves - Minor Haste
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Hands"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "20024", LBIS.L["Feet"]) --Enchant Boots - Spirit
    LBIS:AddEnchant(specPreRaid, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(specPreRaid, "1248636", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Mighty Healing Power
    LBIS:AddEnchant(specPreRaid, "1248757", LBIS.L["Main Hand"]) --Enchant Weapon - Insight
    LBIS:AddEnchant(specRaid, "15406", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Spirit)
    LBIS:AddEnchant(specRaid, "20028", LBIS.L["Chest"]) --Enchant Chest - Major Intellect
    LBIS:AddEnchant(specRaid, "23802", LBIS.L["Wrist"]) --Enchant Bracer - Healing Power
    LBIS:AddEnchant(specRaid, "1254770", LBIS.L["Hands"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specRaid, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(specRaid, "1248757", LBIS.L["Main Hand"]) --Enchant Weapon - Insight
    LBIS:AddEnchant(specRaid, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom

    LBIS:AddItem(specPreRaid, "252561", LBIS.L["Head"], "BIS") --Living Crown
    LBIS:AddItem(specPreRaid, "226786", LBIS.L["Head"], "Alt") --Feralheart Headdress
    LBIS:AddItem(specPreRaid, "260212", LBIS.L["Head"], "Alt") --Bad Hat
    LBIS:AddItem(specPreRaid, "226773", LBIS.L["Head"], "Alt") --Feralheart Cowl
    LBIS:AddItem(specPreRaid, "16693", LBIS.L["Head"], "Alt") --Devout Crown
    LBIS:AddItem(specPreRaid, "18490", LBIS.L["Head"], "Alt") --Insightful Hood
    LBIS:AddItem(specPreRaid, "16718", LBIS.L["Shoulder"], "BIS") --Wildheart Spaulders
    LBIS:AddItem(specPreRaid, "15067", LBIS.L["Shoulder"], "Alt") --Ironfeather Shoulders
    LBIS:AddItem(specPreRaid, "226785", LBIS.L["Shoulder"], "Alt") --Feralheart Mantle
    LBIS:AddItem(specPreRaid, "271953", LBIS.L["Shoulder"], "Alt") --Theramore Shoulderpads
    LBIS:AddItem(specPreRaid, "22405", LBIS.L["Shoulder"], "Alt") --Mantle of the Scarlet Crusade
    LBIS:AddItem(specPreRaid, "18720", LBIS.L["Shoulder"], "Alt") --Shroud of the Nathrezim
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "BIS") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "18389", LBIS.L["Back"], "Alt") --Cloak of the Cosmos
    LBIS:AddItem(specPreRaid, "272413", LBIS.L["Back"], "Alt") --Drape of Recovery
    LBIS:AddItem(specPreRaid, "19530", LBIS.L["Back"], "Alt") --Caretaker's Cape
    LBIS:AddItem(specPreRaid, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(specPreRaid, "276072", LBIS.L["Back"], "Alt") --Soulwoven Drape
    LBIS:AddItem(specPreRaid, "12462", LBIS.L["Chest"], "BIS") --Embrace of the Wind Serpent
    LBIS:AddItem(specPreRaid, "13346", LBIS.L["Chest"], "Alt") --Robes of the Exalted
    LBIS:AddItem(specPreRaid, "14138", LBIS.L["Chest"], "Alt") --Mooncloth Vest
    LBIS:AddItem(specPreRaid, "22272", LBIS.L["Chest"], "Alt") --Forest's Embrace
    LBIS:AddItem(specPreRaid, "226783", LBIS.L["Chest"], "Alt") --Feralheart Embrace
    LBIS:AddItem(specPreRaid, "15066", LBIS.L["Chest"], "Alt") --Ironfeather Breastplate
    LBIS:AddItem(specPreRaid, "13208", LBIS.L["Wrist"], "BIS") --Bleak Howler Armguards
    LBIS:AddItem(specPreRaid, "226782", LBIS.L["Wrist"], "Alt") --Feralheart Bindings
    LBIS:AddItem(specPreRaid, "18525", LBIS.L["Wrist"], "Alt") --Bracers of Prosperity
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "13958", LBIS.L["Wrist"], "Alt") --Wyrmthalak's Shackles
    LBIS:AddItem(specPreRaid, "276884", LBIS.L["Wrist"], "Alt") --Verek's Loyal Wraps
    LBIS:AddItem(specPreRaid, "12554", LBIS.L["Hands"], "BIS") --Hands of the Exalted Herald
    LBIS:AddItem(specPreRaid, "271945", LBIS.L["Hands"], "Alt") --Theramore Handwraps
    LBIS:AddItem(specPreRaid, "226784", LBIS.L["Hands"], "Alt") --Feralheart Gauntlets
    LBIS:AddItem(specPreRaid, "18409", LBIS.L["Hands"], "Alt") --Mooncloth Gloves
    LBIS:AddItem(specPreRaid, "254095", LBIS.L["Hands"], "Alt") --Gilded Gloves
    LBIS:AddItem(specPreRaid, "226777", LBIS.L["Hands"], "Alt") --Feralheart Hands
    LBIS:AddItem(specPreRaid, "14553", LBIS.L["Waist"], "BIS") --Sash of Mercy
    LBIS:AddItem(specPreRaid, "19047", LBIS.L["Waist"], "Alt") --Wisdom of the Timbermaw
    LBIS:AddItem(specPreRaid, "18391", LBIS.L["Waist"], "Alt") --Eyestalk Cord
    LBIS:AddItem(specPreRaid, "226780", LBIS.L["Waist"], "Alt") --Feralheart Cord
    LBIS:AddItem(specPreRaid, "18327", LBIS.L["Waist"], "Alt") --Whipvine Cord
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "Alt") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "18386", LBIS.L["Legs"], "BIS") --Padre's Trousers
    LBIS:AddItem(specPreRaid, "252486", LBIS.L["Legs"], "Alt") --Ironfeather Leggings
    LBIS:AddItem(specPreRaid, "226787", LBIS.L["Legs"], "Alt") --Feralheart Pants
    LBIS:AddItem(specPreRaid, "16694", LBIS.L["Legs"], "Alt") --Devout Skirt
    LBIS:AddItem(specPreRaid, "22752", LBIS.L["Legs"], "Alt") --Sentinel's Silk Leggings
    LBIS:AddItem(specPreRaid, "18682", LBIS.L["Legs"], "Alt") --Ghoul Skin Leggings
    LBIS:AddItem(specPreRaid, "226781", LBIS.L["Feet"], "BIS") --Feralheart Sandals
    LBIS:AddItem(specPreRaid, "13282", LBIS.L["Feet"], "Alt") --Ogreseer Tower Boots
    LBIS:AddItem(specPreRaid, "15802", LBIS.L["Feet"], "Alt") --Mooncloth Boots
    LBIS:AddItem(specPreRaid, "18507", LBIS.L["Feet"], "Alt") --Boots of the Full Moon
    LBIS:AddItem(specPreRaid, "226774", LBIS.L["Feet"], "Alt") --Feralheart Galoshes
    LBIS:AddItem(specPreRaid, "22247", LBIS.L["Feet"], "Alt") --Faith Healer's Boots
    LBIS:AddItem(specPreRaid, "1443", LBIS.L["Neck"], "BIS") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(specPreRaid, "22327", LBIS.L["Neck"], "Alt") --Amulet of the Redeemed
    LBIS:AddItem(specPreRaid, "14558", LBIS.L["Neck"], "Alt") --Lady Maye's Pendant
    LBIS:AddItem(specPreRaid, "18723", LBIS.L["Neck"], "Alt") --Animated Chain Necklace
    LBIS:AddItem(specPreRaid, "18317", LBIS.L["Neck"], "Alt") --Tempest Talisman
    LBIS:AddItem(specPreRaid, "10769", LBIS.L["Neck"], "Alt") --Glowing Eye of Mordresh
    LBIS:AddItem(specPreRaid, "16058", LBIS.L["Ring"], "BIS") --Fordring's Seal
    LBIS:AddItem(specPreRaid, "22334", LBIS.L["Ring"], "BIS") --Band of Mending
    LBIS:AddItem(specPreRaid, "18395", LBIS.L["Ring"], "Alt") --Emerald Flame Ring
    LBIS:AddItem(specPreRaid, "272407", LBIS.L["Ring"], "Alt") --Blessed Band of Light
    LBIS:AddItem(specPreRaid, "275738", LBIS.L["Ring"], "Alt") --Jereman's Bauble
    LBIS:AddItem(specPreRaid, "276073", LBIS.L["Ring"], "Alt") --Band of the Damned
    LBIS:AddItem(specPreRaid, "275740", LBIS.L["Ring"], "Alt") --Ring of Nature's Cycles
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "11819", LBIS.L["Trinket"], "BIS") --Second Wind
    LBIS:AddItem(specPreRaid, "18371", LBIS.L["Trinket"], "BIS") --Mindtap Talisman
    LBIS:AddItem(specPreRaid, "272439", LBIS.L["Trinket"], "Alt") --Serenity Field
    LBIS:AddItem(specPreRaid, "18470", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specPreRaid, "272438", LBIS.L["Trinket"], "Alt") --Weakness Analyzer
    LBIS:AddItem(specPreRaid, "11302", LBIS.L["Trinket"], "Alt") --Uther's Strength
    LBIS:AddItem(specPreRaid, "11832", LBIS.L["Trinket"], "Alt") --Burst of Knowledge
    LBIS:AddItem(specPreRaid, "812", LBIS.L["Main Hand"], "BIS") --Glowing Brightwood Staff
    LBIS:AddItem(specPreRaid, "18717", LBIS.L["Main Hand"], "Alt") --Hammer of the Grand Crusader
    LBIS:AddItem(specPreRaid, "13249", LBIS.L["Main Hand"], "Alt") --Argent Crusader
    LBIS:AddItem(specPreRaid, "22394", LBIS.L["Main Hand"], "Alt") --Staff of Metanoia
    LBIS:AddItem(specPreRaid, "22333", LBIS.L["Main Hand"], "Alt") --Hammer of Divine Might
    LBIS:AddItem(specPreRaid, "276069", LBIS.L["Main Hand"], "Alt") --Gravetoll Gavel
    LBIS:AddItem(specPreRaid, "272429", LBIS.L["Ranged"], "BIS") --Idol of Synthesis
    LBIS:AddItem(specPreRaid, "22397", LBIS.L["Ranged"], "Alt") --Idol of Ferocity
    LBIS:AddItem(specPreRaid, "22398", LBIS.L["Ranged"], "Alt") --Idol of Rejuvenation
    LBIS:AddItem(specPreRaid, "23197", LBIS.L["Ranged"], "Alt") --Idol of the Moon
    LBIS:AddItem(specPreRaid, "23198", LBIS.L["Ranged"], "Alt") --Idol of Brutality
    LBIS:AddItem(specPreRaid, "263411", LBIS.L["Ranged"], "Alt") --Idol of Shifting Tides

    LBIS:AddItem(specRaid, "278940", LBIS.L["Head"], "BIS") --Circlet of Preserved Moments
    LBIS:AddItem(specRaid, "252561", LBIS.L["Head"], "Alt") --Living Crown
    LBIS:AddItem(specRaid, "278247", LBIS.L["Head"], "Alt") --Hood of Twisted Renewal
    LBIS:AddItem(specRaid, "278318", LBIS.L["Head"], "Alt") --Headdress of Enduring Faith
    LBIS:AddItem(specRaid, "278929", LBIS.L["Head"], "Alt") --Moonmist Mask
    LBIS:AddItem(specRaid, "280977", LBIS.L["Head"], "Alt") --Grovekeeper Cover
    LBIS:AddItem(specRaid, "280976", LBIS.L["Shoulder"], "BIS") --Grovekeeper Pauldrons
    LBIS:AddItem(specRaid, "278263", LBIS.L["Shoulder"], "Alt") --Spritewing Mantle
    LBIS:AddItem(specRaid, "279487", LBIS.L["Shoulder"], "Alt") --Shoulders of the First Priestess
    LBIS:AddItem(specRaid, "278922", LBIS.L["Shoulder"], "Alt") --Legion Commander Mantle
    LBIS:AddItem(specRaid, "278442", LBIS.L["Shoulder"], "Alt") --Sunken Spaulders
    LBIS:AddItem(specRaid, "279482", LBIS.L["Shoulder"], "Alt") --Mantle of Malignant Ascension
    LBIS:AddItem(specRaid, "278317", LBIS.L["Back"], "BIS") --Shroud of Vitality
    LBIS:AddItem(specRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specRaid, "18389", LBIS.L["Back"], "Alt") --Cloak of the Cosmos
    LBIS:AddItem(specRaid, "272413", LBIS.L["Back"], "Alt") --Drape of Recovery
    LBIS:AddItem(specRaid, "17078", LBIS.L["Back"], "Alt") --Sapphiron Drape
    LBIS:AddItem(specRaid, "280205", LBIS.L["Back"], "Alt") --Cloak of Wild Majesty
    LBIS:AddItem(specRaid, "280974", LBIS.L["Chest"], "BIS") --Grovekeeper Chestguard
    LBIS:AddItem(specRaid, "278420", LBIS.L["Chest"], "Alt") --Robe of Unseen Whispers
    LBIS:AddItem(specRaid, "278255", LBIS.L["Chest"], "Alt") --Echoesworn Brigandine
    LBIS:AddItem(specRaid, "278608", LBIS.L["Chest"], "Alt") --Demonhide Harness
    LBIS:AddItem(specRaid, "12462", LBIS.L["Chest"], "Alt") --Embrace of the Wind Serpent
    LBIS:AddItem(specRaid, "13346", LBIS.L["Chest"], "Alt") --Robes of the Exalted
    LBIS:AddItem(specRaid, "278505", LBIS.L["Wrist"], "BIS") --Shackles of Lost Sisters
    LBIS:AddItem(specRaid, "278434", LBIS.L["Wrist"], "Alt") --Specterskin Bracers
    LBIS:AddItem(specRaid, "226782", LBIS.L["Wrist"], "Alt") --Feralheart Bindings
    LBIS:AddItem(specRaid, "13208", LBIS.L["Wrist"], "Alt") --Bleak Howler Armguards
    LBIS:AddItem(specRaid, "18525", LBIS.L["Wrist"], "Alt") --Bracers of Prosperity
    LBIS:AddItem(specRaid, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(specRaid, "280965", LBIS.L["Hands"], "BIS") --Grovekeeper Handguards
    LBIS:AddItem(specRaid, "278947", LBIS.L["Hands"], "Alt") --Hands of the Ancestors
    LBIS:AddItem(specRaid, "278508", LBIS.L["Hands"], "Alt") --Last Seer's Handwraps
    LBIS:AddItem(specRaid, "271945", LBIS.L["Hands"], "Alt") --Theramore Handwraps
    LBIS:AddItem(specRaid, "12554", LBIS.L["Hands"], "Alt") --Hands of the Exalted Herald
    LBIS:AddItem(specRaid, "278971", LBIS.L["Hands"], "Alt") --Gloves of Distant Self
    LBIS:AddItem(specRaid, "278272", LBIS.L["Waist"], "BIS") --Belt of Restorative Gales
    LBIS:AddItem(specRaid, "278986", LBIS.L["Waist"], "Alt") --Defiance Waistcord
    LBIS:AddItem(specRaid, "279491", LBIS.L["Waist"], "Alt") --Stagspeaker Sash
    LBIS:AddItem(specRaid, "278548", LBIS.L["Waist"], "Alt") --Sash of the Broodmother
    LBIS:AddItem(specRaid, "14553", LBIS.L["Waist"], "Alt") --Sash of Mercy
    LBIS:AddItem(specRaid, "279514", LBIS.L["Waist"], "Alt") --Springtide Sash
    LBIS:AddItem(specRaid, "280971", LBIS.L["Legs"], "BIS") --Grovekeeper Legguards
    LBIS:AddItem(specRaid, "278970", LBIS.L["Legs"], "Alt") --Legwraps of Gathering Flame
    LBIS:AddItem(specRaid, "278408", LBIS.L["Legs"], "Alt") --Chaps of Faded Reverie
    LBIS:AddItem(specRaid, "278448", LBIS.L["Legs"], "Alt") --Lucid Slumber Leggings
    LBIS:AddItem(specRaid, "18386", LBIS.L["Legs"], "Alt") --Padre's Trousers
    LBIS:AddItem(specRaid, "226787", LBIS.L["Legs"], "Alt") --Feralheart Pants
    LBIS:AddItem(specRaid, "280967", LBIS.L["Feet"], "BIS") --Grovekeeper Boots
    LBIS:AddItem(specRaid, "278556", LBIS.L["Feet"], "Alt") --Sayaadstep Sandals
    LBIS:AddItem(specRaid, "278522", LBIS.L["Feet"], "Alt") --Footpads of the Sisterhood
    LBIS:AddItem(specRaid, "278455", LBIS.L["Feet"], "Alt") --Footwraps of Serenity
    LBIS:AddItem(specRaid, "278966", LBIS.L["Feet"], "Alt") --Footpads of Secret Trysts
    LBIS:AddItem(specRaid, "278501", LBIS.L["Feet"], "Alt") --Blackthorne Boots
    LBIS:AddItem(specRaid, "278913", LBIS.L["Neck"], "BIS") --Umbrinoth's Heart
    LBIS:AddItem(specRaid, "1443", LBIS.L["Neck"], "Alt") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(specRaid, "18723", LBIS.L["Neck"], "Alt") --Animated Chain Necklace
    LBIS:AddItem(specRaid, "22327", LBIS.L["Neck"], "Alt") --Amulet of the Redeemed
    LBIS:AddItem(specRaid, "14558", LBIS.L["Neck"], "Alt") --Lady Maye's Pendant
    LBIS:AddItem(specRaid, "278495", LBIS.L["Neck"], "Alt") --King's Covenant
    LBIS:AddItem(specRaid, "278498", LBIS.L["Ring"], "BIS") --Astraea's Promise
    LBIS:AddItem(specRaid, "278519", LBIS.L["Ring"], "BIS") --Votive Ring
    LBIS:AddItem(specRaid, "275983", LBIS.L["Ring"], "Alt") --Warden's Signet of Resolve
    LBIS:AddItem(specRaid, "280213", LBIS.L["Ring"], "Alt") --Darkened Apotheosis Signet
    LBIS:AddItem(specRaid, "22334", LBIS.L["Ring"], "Alt") --Band of Mending
    LBIS:AddItem(specRaid, "275979", LBIS.L["Ring"], "Alt") --Watcher's Signet of Resolve
    LBIS:AddItem(specRaid, "16058", LBIS.L["Ring"], "Alt") --Fordring's Seal
    LBIS:AddItem(specRaid, "11819", LBIS.L["Trinket"], "BIS") --Second Wind
    LBIS:AddItem(specRaid, "272439", LBIS.L["Trinket"], "BIS") --Serenity Field
    LBIS:AddItem(specRaid, "19288", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Blue Dragon
    LBIS:AddItem(specRaid, "18470", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specRaid, "11302", LBIS.L["Trinket"], "Alt") --Uther's Strength
    LBIS:AddItem(specRaid, "18371", LBIS.L["Trinket"], "Alt") --Mindtap Talisman
    LBIS:AddItem(specRaid, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(specRaid, "272438", LBIS.L["Trinket"], "Alt") --Weakness Analyzer
    LBIS:AddItem(specRaid, "278551", LBIS.L["Main Hand"], "BIS") --Matron's Call
    LBIS:AddItem(specRaid, "278223", LBIS.L["Main Hand"], "Alt") --Fang of the Forlorn
    LBIS:AddItem(specRaid, "272857", LBIS.L["Main Hand"], "Alt") --Premier Grand Marshal's Warhammer
    LBIS:AddItem(specRaid, "278664", LBIS.L["Main Hand"], "Alt") --Gallowsbough
    LBIS:AddItem(specRaid, "13360", LBIS.L["Main Hand"], "Alt") --Gift of the Elven Magi
    LBIS:AddItem(specRaid, "18491", LBIS.L["Main Hand"], "Alt") --Lorespinner
    LBIS:AddItem(specRaid, "278405", LBIS.L["Off Hand"], "BIS") --Despair's End
    LBIS:AddItem(specRaid, "17067", LBIS.L["Off Hand"], "Alt") --Ancient Cornerstone Grimoire
    LBIS:AddItem(specRaid, "15805", LBIS.L["Off Hand"], "Alt") --Penelope's Rose
    LBIS:AddItem(specRaid, "278157", LBIS.L["Off Hand"], "Alt") --Premier Grand Marshal's Tome of Restoration
    LBIS:AddItem(specRaid, "19312", LBIS.L["Off Hand"], "Alt") --Lei of the Lifegiver
    LBIS:AddItem(specRaid, "22319", LBIS.L["Off Hand"], "Alt") --Tome of Divine Right
    LBIS:AddItem(specRaid, "279250", LBIS.L["Ranged"], "BIS") --Idol of Swiftness
    LBIS:AddItem(specRaid, "272429", LBIS.L["Ranged"], "Alt") --Idol of Synthesis
    LBIS:AddItem(specRaid, "22397", LBIS.L["Ranged"], "Alt") --Idol of Ferocity
    LBIS:AddItem(specRaid, "22398", LBIS.L["Ranged"], "Alt") --Idol of Rejuvenation
    LBIS:AddItem(specRaid, "23197", LBIS.L["Ranged"], "Alt") --Idol of the Moon
    LBIS:AddItem(specRaid, "23198", LBIS.L["Ranged"], "Alt") --Idol of Brutality
end
