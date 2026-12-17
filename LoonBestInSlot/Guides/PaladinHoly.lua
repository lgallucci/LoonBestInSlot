function LBIS:LoadPaladinHoly()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Paladin"], LBIS.L["Holy"], LBIS.L["PreRaid"], "https://mythicsim.com/wow-forever/bis/holy-paladin")

    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "20014", LBIS.L["Back"]) --Enchant Cloak - Greater Resistance
    LBIS:AddEnchant(specPreRaid, "20028", LBIS.L["Chest"]) --Enchant Chest - Major Intellect
    LBIS:AddEnchant(specPreRaid, "23802", LBIS.L["Wrist"]) --Enchant Bracer - Healing Power
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Hands"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(specPreRaid, "1248805", LBIS.L["Main Hand"]) --Enchant Weapon - Revelation
    LBIS:AddEnchant(specPreRaid, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom
    LBIS:AddEnchant(specPreRaid, "1248636", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Mighty Healing Power

    LBIS:AddItem(specPreRaid, "252561", LBIS.L["Head"], "BIS") --Living Crown
    LBIS:AddItem(specPreRaid, "16693", LBIS.L["Head"], "Alt") --Devout Crown
    LBIS:AddItem(specPreRaid, "10630", LBIS.L["Head"], "Alt") --Soulcatcher Halo
    LBIS:AddItem(specPreRaid, "12633", LBIS.L["Head"], "Alt") --Whitesoul Helm
    LBIS:AddItem(specPreRaid, "12960", LBIS.L["Head"], "Alt") --Tribal War Feathers
    LBIS:AddItem(specPreRaid, "252604", LBIS.L["Head"], "Alt") --Blue Dragonscale Helm
    LBIS:AddItem(specPreRaid, "20134", LBIS.L["Head"], "Alt") --Skyfury Helm
    LBIS:AddItem(specPreRaid, "18807", LBIS.L["Head"], "Alt") --Helm of Latent Power
    LBIS:AddItem(specPreRaid, "19050", LBIS.L["Shoulder"], "BIS") --Mantle of the Timbermaw
    LBIS:AddItem(specPreRaid, "226979", LBIS.L["Shoulder"], "Alt") --Soulforge Epaulets
    LBIS:AddItem(specPreRaid, "272957", LBIS.L["Shoulder"], "Alt") --Theramore Shoulderguards
    LBIS:AddItem(specPreRaid, "20061", LBIS.L["Shoulder"], "Alt") --Highlander's Epaulets
    LBIS:AddItem(specPreRaid, "16718", LBIS.L["Shoulder"], "Alt") --Wildheart Spaulders
    LBIS:AddItem(specPreRaid, "22234", LBIS.L["Shoulder"], "Alt") --Mantle of Lost Hope
    LBIS:AddItem(specPreRaid, "272958", LBIS.L["Shoulder"], "Alt") --Darkspear Shoulderguards
    LBIS:AddItem(specPreRaid, "20176", LBIS.L["Shoulder"], "Alt") --Defiler's Epaulets
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "BIS") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "18389", LBIS.L["Back"], "Alt") --Cloak of the Cosmos
    LBIS:AddItem(specPreRaid, "271907", LBIS.L["Back"], "Alt") --Expeditionary's Cape
    LBIS:AddItem(specPreRaid, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(specPreRaid, "274613", LBIS.L["Back"], "Alt") --Priestess Cloak
    LBIS:AddItem(specPreRaid, "272413", LBIS.L["Back"], "Alt") --Drape of Recovery
    LBIS:AddItem(specPreRaid, "272063", LBIS.L["Back"], "Alt") --Darkspear Raider's Cloak
    LBIS:AddItem(specPreRaid, "12110", LBIS.L["Back"], "Alt") --Raincaster Drape
    LBIS:AddItem(specPreRaid, "226973", LBIS.L["Chest"], "BIS") --Soulforge Breastplate
    LBIS:AddItem(specPreRaid, "250601", LBIS.L["Chest"], "Alt") --Breastplate of Salvation
    LBIS:AddItem(specPreRaid, "14138", LBIS.L["Chest"], "Alt") --Mooncloth Vest
    LBIS:AddItem(specPreRaid, "940", LBIS.L["Chest"], "Alt") --Robes of Insight
    LBIS:AddItem(specPreRaid, "18486", LBIS.L["Chest"], "Alt") --Mooncloth Robe
    LBIS:AddItem(specPreRaid, "226984", LBIS.L["Chest"], "Alt") --Soulforge Embrace
    LBIS:AddItem(specPreRaid, "13969", LBIS.L["Wrist"], "BIS") --Loomguard Armbraces
    LBIS:AddItem(specPreRaid, "12626", LBIS.L["Wrist"], "Alt") --Funeral Cuffs
    LBIS:AddItem(specPreRaid, "18741", LBIS.L["Wrist"], "Alt") --Morlune's Bracer
    LBIS:AddItem(specPreRaid, "18525", LBIS.L["Wrist"], "Alt") --Bracers of Prosperity
    LBIS:AddItem(specPreRaid, "18459", LBIS.L["Wrist"], "Alt") --Gallant's Wristguards
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "271945", LBIS.L["Hands"], "BIS") --Theramore Handwraps
    LBIS:AddItem(specPreRaid, "272097", LBIS.L["Hands"], "Alt") --Raider Handwraps
    LBIS:AddItem(specPreRaid, "226982", LBIS.L["Hands"], "Alt") --Soulforge Fists
    LBIS:AddItem(specPreRaid, "12554", LBIS.L["Hands"], "Alt") --Hands of the Exalted Herald
    LBIS:AddItem(specPreRaid, "867", LBIS.L["Hands"], "Alt") --Gloves of Holy Might
    LBIS:AddItem(specPreRaid, "18527", LBIS.L["Hands"], "Alt") --Harmonious Gauntlets
    LBIS:AddItem(specPreRaid, "254095", LBIS.L["Hands"], "Alt") --Gilded Gloves
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "BIS") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "20046", LBIS.L["Waist"], "Alt") --Highlander's Lizardhide Girdle
    LBIS:AddItem(specPreRaid, "18391", LBIS.L["Waist"], "Alt") --Eyestalk Cord
    LBIS:AddItem(specPreRaid, "18327", LBIS.L["Waist"], "Alt") --Whipvine Cord
    LBIS:AddItem(specPreRaid, "12466", LBIS.L["Waist"], "Alt") --Dawnspire Cord
    LBIS:AddItem(specPreRaid, "18702", LBIS.L["Waist"], "Alt") --Belt of the Ordained
    LBIS:AddItem(specPreRaid, "20171", LBIS.L["Waist"], "Alt") --Defiler's Lizardhide Girdle
    LBIS:AddItem(specPreRaid, "18386", LBIS.L["Legs"], "BIS") --Padre's Trousers
    LBIS:AddItem(specPreRaid, "250600", LBIS.L["Legs"], "Alt") --Martyr's Legplates
    LBIS:AddItem(specPreRaid, "226980", LBIS.L["Legs"], "Alt") --Soulforge Leggings
    LBIS:AddItem(specPreRaid, "252603", LBIS.L["Legs"], "Alt") --Red Dragonscale Leggings
    LBIS:AddItem(specPreRaid, "12756", LBIS.L["Legs"], "Alt") --Leggings of Arcana
    LBIS:AddItem(specPreRaid, "12945", LBIS.L["Legs"], "Alt") --Legplates of the Chromatic Defier
    LBIS:AddItem(specPreRaid, "226983", LBIS.L["Feet"], "BIS") --Soulforge Treads
    LBIS:AddItem(specPreRaid, "13282", LBIS.L["Feet"], "Alt") --Ogreseer Tower Boots
    LBIS:AddItem(specPreRaid, "15802", LBIS.L["Feet"], "Alt") --Mooncloth Boots
    LBIS:AddItem(specPreRaid, "18507", LBIS.L["Feet"], "Alt") --Boots of the Full Moon
    LBIS:AddItem(specPreRaid, "22247", LBIS.L["Feet"], "Alt") --Faith Healer's Boots
    LBIS:AddItem(specPreRaid, "13954", LBIS.L["Feet"], "Alt") --Verdant Footpads
    LBIS:AddItem(specPreRaid, "13141", LBIS.L["Neck"], "BIS") --Tooth of Gnarr
    LBIS:AddItem(specPreRaid, "19098", LBIS.L["Neck"], "Alt") --Stormpike Sage's Pendant
    LBIS:AddItem(specPreRaid, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(specPreRaid, "18397", LBIS.L["Neck"], "Alt") --Elder Magus Pendant
    LBIS:AddItem(specPreRaid, "17707", LBIS.L["Neck"], "Alt") --Gemshard Heart
    LBIS:AddItem(specPreRaid, "10769", LBIS.L["Neck"], "Alt") --Glowing Eye of Mordresh
    LBIS:AddItem(specPreRaid, "19096", LBIS.L["Neck"], "Alt") --Frostwolf Advisor's Pendant
    LBIS:AddItem(specPreRaid, "16058", LBIS.L["Ring"], "BIS") --Fordring's Seal
    LBIS:AddItem(specPreRaid, "18103", LBIS.L["Ring"], "BIS") --Band of Rumination
    LBIS:AddItem(specPreRaid, "12548", LBIS.L["Ring"], "Alt") --Magni's Will
    LBIS:AddItem(specPreRaid, "13345", LBIS.L["Ring"], "Alt") --Seal of Rivendare
    LBIS:AddItem(specPreRaid, "18395", LBIS.L["Ring"], "Alt") --Emerald Flame Ring
    LBIS:AddItem(specPreRaid, "22257", LBIS.L["Ring"], "Alt") --Bloodclot Band
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "20505", LBIS.L["Ring"], "Alt") --Chivalrous Signet
    LBIS:AddItem(specPreRaid, "13178", LBIS.L["Ring"], "Alt") --Rosewine Circle
    LBIS:AddItem(specPreRaid, "18371", LBIS.L["Trinket"], "BIS") --Mindtap Talisman
    LBIS:AddItem(specPreRaid, "11832", LBIS.L["Trinket"], "BIS") --Burst of Knowledge
    LBIS:AddItem(specPreRaid, "11819", LBIS.L["Trinket"], "Alt") --Second Wind
    LBIS:AddItem(specPreRaid, "10659", LBIS.L["Trinket"], "Alt") --Shard of the Splithooves
    LBIS:AddItem(specPreRaid, "274641", LBIS.L["Trinket"], "Alt") --Theka's Last Breath
    LBIS:AddItem(specPreRaid, "19288", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Blue Dragon
    LBIS:AddItem(specPreRaid, "271903", LBIS.L["Trinket"], "Alt") --Enriched Seal
    LBIS:AddItem(specPreRaid, "272061", LBIS.L["Trinket"], "Alt") --Darkspear Voodoo Seal
    LBIS:AddItem(specPreRaid, "18717", LBIS.L["Main Hand"], "BIS") --Hammer of the Grand Crusader
    LBIS:AddItem(specPreRaid, "22333", LBIS.L["Main Hand"], "Alt") --Hammer of Divine Might
    LBIS:AddItem(specPreRaid, "19323", LBIS.L["Main Hand"], "Alt") --The Unstoppable Force
    LBIS:AddItem(specPreRaid, "18538", LBIS.L["Main Hand"], "Alt") --Treant's Bane
    LBIS:AddItem(specPreRaid, "272436", LBIS.L["Ranged"], "BIS") --Libram of Economy
    LBIS:AddItem(specPreRaid, "22400", LBIS.L["Ranged"], "Alt") --Libram of Truth
    LBIS:AddItem(specPreRaid, "22401", LBIS.L["Ranged"], "Alt") --Libram of Hope
    LBIS:AddItem(specPreRaid, "23201", LBIS.L["Ranged"], "Alt") --Libram of Divinity
    LBIS:AddItem(specPreRaid, "249397", LBIS.L["Ranged"], "Alt") --Tenets of the Silver Hand
    LBIS:AddItem(specPreRaid, "249442", LBIS.L["Ranged"], "Alt") --Libram of Invocation
end
