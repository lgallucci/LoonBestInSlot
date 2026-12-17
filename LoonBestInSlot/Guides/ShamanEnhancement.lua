function LBIS:LoadShamanEnhancement()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Shaman"], LBIS.L["Enhancement"], LBIS.L["PreRaid"], "https://mythicsim.com/wow-forever/bis/enhancement-shaman")

    LBIS:AddEnchant(specPreRaid, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Formula: Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "20010", LBIS.L["Wrist"]) --Formula: Enchant Bracer - Superior Strength
    LBIS:AddEnchant(specPreRaid, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(specPreRaid, "20023", LBIS.L["Feet"]) --Formula: Enchant Boots - Greater Agility
    LBIS:AddEnchant(specPreRaid, "1249019", LBIS.L["Neck"]) --Formula: Enchant Necklace - Strength
    LBIS:AddEnchant(specPreRaid, "20034", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Crusader

    LBIS:AddItem(specPreRaid, "252605", LBIS.L["Head"], "BIS") --Black Dragonscale Helm
    LBIS:AddItem(specPreRaid, "227021", LBIS.L["Head"], "Alt") --Face of The Five Thunders
    LBIS:AddItem(specPreRaid, "227002", LBIS.L["Head"], "Alt") --Coif of The Five Thunders
    LBIS:AddItem(specPreRaid, "20134", LBIS.L["Head"], "Alt") --Skyfury Helm
    LBIS:AddItem(specPreRaid, "12752", LBIS.L["Head"], "Alt") --Cap of the Scarlet Savant
    LBIS:AddItem(specPreRaid, "16667", LBIS.L["Head"], "Alt") --Coif of Elements
    LBIS:AddItem(specPreRaid, "19050", LBIS.L["Shoulder"], "BIS") --Mantle of the Timbermaw
    LBIS:AddItem(specPreRaid, "272957", LBIS.L["Shoulder"], "Alt") --Theramore Shoulderguards
    LBIS:AddItem(specPreRaid, "272958", LBIS.L["Shoulder"], "Alt") --Darkspear Shoulderguards
    LBIS:AddItem(specPreRaid, "18720", LBIS.L["Shoulder"], "Alt") --Shroud of the Nathrezim
    LBIS:AddItem(specPreRaid, "20203", LBIS.L["Shoulder"], "Alt") --Defiler's Mail Pauldrons
    LBIS:AddItem(specPreRaid, "15067", LBIS.L["Shoulder"], "Alt") --Ironfeather Shoulders
    LBIS:AddItem(specPreRaid, "18496", LBIS.L["Back"], "BIS") --Heliotrope Cloak
    LBIS:AddItem(specPreRaid, "272578", LBIS.L["Back"], "Alt") --Premier Sergeant's Cloak
    LBIS:AddItem(specPreRaid, "13376", LBIS.L["Back"], "Alt") --Royal Tribunal Cloak
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(specPreRaid, "18389", LBIS.L["Back"], "Alt") --Cloak of the Cosmos
    LBIS:AddItem(specPreRaid, "252483", LBIS.L["Chest"], "BIS") --Dawn Armor
    LBIS:AddItem(specPreRaid, "227024", LBIS.L["Chest"], "Alt") --Chain of The Five Thunders
    LBIS:AddItem(specPreRaid, "15141", LBIS.L["Chest"], "Alt") --Onyxia Scale Breastplate
    LBIS:AddItem(specPreRaid, "252484", LBIS.L["Chest"], "Alt") --Timbermaw Tunic
    LBIS:AddItem(specPreRaid, "227004", LBIS.L["Chest"], "Alt") --Vest of The Five Thunders
    LBIS:AddItem(specPreRaid, "16688", LBIS.L["Chest"], "Alt") --Magister's Robes
    LBIS:AddItem(specPreRaid, "12966", LBIS.L["Wrist"], "BIS") --Blackmist Armguards
    LBIS:AddItem(specPreRaid, "227017", LBIS.L["Wrist"], "Alt") --Bands of The Five Thunders
    LBIS:AddItem(specPreRaid, "16714", LBIS.L["Wrist"], "Alt") --Wildheart Bracers
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "11962", LBIS.L["Wrist"], "Alt") --Manacle Cuffs
    LBIS:AddItem(specPreRaid, "18458", LBIS.L["Wrist"], "Alt") --Modest Armguards
    LBIS:AddItem(specPreRaid, "14615", LBIS.L["Hands"], "BIS") --Bloodmail Gauntlets
    LBIS:AddItem(specPreRaid, "227022", LBIS.L["Hands"], "Alt") --Fists of The Five Thunders
    LBIS:AddItem(specPreRaid, "271945", LBIS.L["Hands"], "Alt") --Theramore Handwraps
    LBIS:AddItem(specPreRaid, "272097", LBIS.L["Hands"], "Alt") --Raider Handwraps
    LBIS:AddItem(specPreRaid, "18367", LBIS.L["Hands"], "Alt") --Gordok's Gauntlets
    LBIS:AddItem(specPreRaid, "18387", LBIS.L["Hands"], "Alt") --Brightspark Gloves
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "BIS") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "272399", LBIS.L["Waist"], "Alt") --Stormseeker's Girdle
    LBIS:AddItem(specPreRaid, "227008", LBIS.L["Waist"], "Alt") --Cord of The Five Thunders
    LBIS:AddItem(specPreRaid, "20046", LBIS.L["Waist"], "Alt") --Highlander's Lizardhide Girdle
    LBIS:AddItem(specPreRaid, "20171", LBIS.L["Waist"], "Alt") --Defiler's Lizardhide Girdle
    LBIS:AddItem(specPreRaid, "12606", LBIS.L["Waist"], "Alt") --Crystallized Girdle
    LBIS:AddItem(specPreRaid, "252486", LBIS.L["Legs"], "BIS") --Ironfeather Leggings
    LBIS:AddItem(specPreRaid, "22741", LBIS.L["Legs"], "Alt") --Outrider's Lizardhide Pants
    LBIS:AddItem(specPreRaid, "22750", LBIS.L["Legs"], "Alt") --Sentinel's Lizardhide Pants
    LBIS:AddItem(specPreRaid, "252606", LBIS.L["Legs"], "Alt") --Pristine Scorpid Leggings
    LBIS:AddItem(specPreRaid, "252603", LBIS.L["Legs"], "Alt") --Red Dragonscale Leggings
    LBIS:AddItem(specPreRaid, "12756", LBIS.L["Legs"], "Alt") --Leggings of Arcana
    LBIS:AddItem(specPreRaid, "14616", LBIS.L["Feet"], "BIS") --Bloodmail Boots
    LBIS:AddItem(specPreRaid, "22231", LBIS.L["Feet"], "Alt") --Kayser's Boots of Precision
    LBIS:AddItem(specPreRaid, "227007", LBIS.L["Feet"], "Alt") --Slippers of The Five Thunders
    LBIS:AddItem(specPreRaid, "227023", LBIS.L["Feet"], "Alt") --Treads of The Five Thunders
    LBIS:AddItem(specPreRaid, "18102", LBIS.L["Feet"], "Alt") --Dragonrider Boots
    LBIS:AddItem(specPreRaid, "11822", LBIS.L["Feet"], "Alt") --Omnicast Boots
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "BIS") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "1443", LBIS.L["Neck"], "Alt") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(specPreRaid, "18317", LBIS.L["Neck"], "Alt") --Tempest Talisman
    LBIS:AddItem(specPreRaid, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(specPreRaid, "281636", LBIS.L["Neck"], "Alt") --Museum Keeper's Chain
    LBIS:AddItem(specPreRaid, "13141", LBIS.L["Neck"], "Alt") --Tooth of Gnarr
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "272406", LBIS.L["Ring"], "BIS") --Channeler's Ring
    LBIS:AddItem(specPreRaid, "13345", LBIS.L["Ring"], "Alt") --Seal of Rivendare
    LBIS:AddItem(specPreRaid, "17045", LBIS.L["Ring"], "Alt") --Blood of the Martyr
    LBIS:AddItem(specPreRaid, "6440", LBIS.L["Ring"], "Alt") --Brainlash
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "12548", LBIS.L["Ring"], "Alt") --Magni's Will
    LBIS:AddItem(specPreRaid, "12545", LBIS.L["Ring"], "Alt") --Eye of Orgrimmar
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "19289", LBIS.L["Trinket"], "BIS") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specPreRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specPreRaid, "280074", LBIS.L["Trinket"], "Alt") --Scalding Flamehoof
    LBIS:AddItem(specPreRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specPreRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specPreRaid, "19323", LBIS.L["Main Hand"], "BIS") --The Unstoppable Force
    LBIS:AddItem(specPreRaid, "13285", LBIS.L["Main Hand"], "Alt") --The Blackrock Slicer
    LBIS:AddItem(specPreRaid, "18538", LBIS.L["Main Hand"], "Alt") --Treant's Bane
    LBIS:AddItem(specPreRaid, "2915", LBIS.L["Main Hand"], "Alt") --Taran Icebreaker
    LBIS:AddItem(specPreRaid, "250617", LBIS.L["Main Hand"], "Alt") --Stormcarver
    LBIS:AddItem(specPreRaid, "12784", LBIS.L["Main Hand"], "Alt") --Arcanite Reaper
    LBIS:AddItem(specPreRaid, "23199", LBIS.L["Ranged"], "BIS") --Totem of the Storm
    LBIS:AddItem(specPreRaid, "228176", LBIS.L["Ranged"], "Alt") --Totem of Thunder
    LBIS:AddItem(specPreRaid, "249398", LBIS.L["Ranged"], "Alt") --Polished Driftwood Icon
    LBIS:AddItem(specPreRaid, "249443", LBIS.L["Ranged"], "Alt") --Totem of Ancestral Protection
    LBIS:AddItem(specPreRaid, "272431", LBIS.L["Ranged"], "Alt") --Tidal Totem
    LBIS:AddItem(specPreRaid, "272433", LBIS.L["Ranged"], "Alt") --Burning Totem
end
