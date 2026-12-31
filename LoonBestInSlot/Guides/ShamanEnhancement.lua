function LBIS:LoadShamanEnhancement()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Shaman"], LBIS.L["Enhancement"], LBIS.L["PreRaid"])
    local specRaid = LBIS:RegisterSpec(LBIS.L["Shaman"], LBIS.L["Enhancement"], LBIS.L["Raid"])

    LBIS:AddEnchant(specPreRaid, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specPreRaid, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1249019", LBIS.L["Neck"]) --Enchant Necklace - Strength
    LBIS:AddEnchant(specPreRaid, "1219580", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Spellblasting
    LBIS:AddEnchant(specRaid, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specRaid, "20028", LBIS.L["Chest"]) --Enchant Chest - Major Intellect
    LBIS:AddEnchant(specRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specRaid, "1248640", LBIS.L["Hands"]) --Enchant Gloves - Superior Strength
    LBIS:AddEnchant(specRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility
    LBIS:AddEnchant(specRaid, "1254770", LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specRaid, "1249019", LBIS.L["Neck"]) --Enchant Necklace - Strength
    LBIS:AddEnchant(specRaid, "1219580", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Spellblasting
    LBIS:AddEnchant(specRaid, "20034", LBIS.L["Main Hand"]) --Enchant Weapon - Crusader

    LBIS:AddItem(specPreRaid, "252605", LBIS.L["Head"], "BIS") --Black Dragonscale Helm
    LBIS:AddItem(specPreRaid, "227021", LBIS.L["Head"], "Alt") --Face of The Five Thunders
    LBIS:AddItem(specPreRaid, "20134", LBIS.L["Head"], "Alt") --Skyfury Helm
    LBIS:AddItem(specPreRaid, "227002", LBIS.L["Head"], "Alt") --Coif of The Five Thunders
    LBIS:AddItem(specPreRaid, "12752", LBIS.L["Head"], "Alt") --Cap of the Scarlet Savant
    LBIS:AddItem(specPreRaid, "227013", LBIS.L["Head"], "Alt") --Crown of The Five Thunders
    LBIS:AddItem(specPreRaid, "19050", LBIS.L["Shoulder"], "BIS") --Mantle of the Timbermaw
    LBIS:AddItem(specPreRaid, "18720", LBIS.L["Shoulder"], "Alt") --Shroud of the Nathrezim
    LBIS:AddItem(specPreRaid, "272957", LBIS.L["Shoulder"], "Alt") --Theramore Shoulderguards
    LBIS:AddItem(specPreRaid, "272958", LBIS.L["Shoulder"], "Alt") --Darkspear Shoulderguards
    LBIS:AddItem(specPreRaid, "20203", LBIS.L["Shoulder"], "Alt") --Defiler's Mail Pauldrons
    LBIS:AddItem(specPreRaid, "287022", LBIS.L["Shoulder"], "Alt") --Spaulders of Containment
    LBIS:AddItem(specPreRaid, "18496", LBIS.L["Back"], "BIS") --Heliotrope Cloak
    LBIS:AddItem(specPreRaid, "272578", LBIS.L["Back"], "Alt") --Premier Sergeant's Cloak
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "13376", LBIS.L["Back"], "Alt") --Royal Tribunal Cloak
    LBIS:AddItem(specPreRaid, "18389", LBIS.L["Back"], "Alt") --Cloak of the Cosmos
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "Alt") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "252483", LBIS.L["Chest"], "BIS") --Dawn Armor
    LBIS:AddItem(specPreRaid, "252484", LBIS.L["Chest"], "Alt") --Timbermaw Tunic
    LBIS:AddItem(specPreRaid, "227024", LBIS.L["Chest"], "Alt") --Chain of The Five Thunders
    LBIS:AddItem(specPreRaid, "15141", LBIS.L["Chest"], "Alt") --Onyxia Scale Breastplate
    LBIS:AddItem(specPreRaid, "11726", LBIS.L["Chest"], "Alt") --Savage Gladiator Chain
    LBIS:AddItem(specPreRaid, "18530", LBIS.L["Chest"], "Alt") --Ogre Forged Hauberk
    LBIS:AddItem(specPreRaid, "12966", LBIS.L["Wrist"], "BIS") --Blackmist Armguards
    LBIS:AddItem(specPreRaid, "19582", LBIS.L["Wrist"], "Alt") --Windtalker's Wristguards
    LBIS:AddItem(specPreRaid, "227017", LBIS.L["Wrist"], "Alt") --Bands of The Five Thunders
    LBIS:AddItem(specPreRaid, "16714", LBIS.L["Wrist"], "Alt") --Wildheart Bracers
    LBIS:AddItem(specPreRaid, "11962", LBIS.L["Wrist"], "Alt") --Manacle Cuffs
    LBIS:AddItem(specPreRaid, "252572", LBIS.L["Wrist"], "Alt") --Skirmisher's Mail Bracers
    LBIS:AddItem(specPreRaid, "14615", LBIS.L["Hands"], "BIS") --Bloodmail Gauntlets
    LBIS:AddItem(specPreRaid, "227022", LBIS.L["Hands"], "Alt") --Fists of The Five Thunders
    LBIS:AddItem(specPreRaid, "18367", LBIS.L["Hands"], "Alt") --Gordok's Gauntlets
    LBIS:AddItem(specPreRaid, "17007", LBIS.L["Hands"], "Alt") --Stonerender Gauntlets
    LBIS:AddItem(specPreRaid, "18387", LBIS.L["Hands"], "Alt") --Brightspark Gloves
    LBIS:AddItem(specPreRaid, "271950", LBIS.L["Hands"], "Alt") --Theramore Handguards
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "BIS") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "227008", LBIS.L["Waist"], "Alt") --Cord of The Five Thunders
    LBIS:AddItem(specPreRaid, "272410", LBIS.L["Waist"], "Alt") --Windseeker's Belt
    LBIS:AddItem(specPreRaid, "20046", LBIS.L["Waist"], "Alt") --Highlander's Lizardhide Girdle
    LBIS:AddItem(specPreRaid, "20171", LBIS.L["Waist"], "Alt") --Defiler's Lizardhide Girdle
    LBIS:AddItem(specPreRaid, "272399", LBIS.L["Waist"], "Alt") --Stormseeker's Girdle
    LBIS:AddItem(specPreRaid, "252486", LBIS.L["Legs"], "BIS") --Ironfeather Leggings
    LBIS:AddItem(specPreRaid, "252606", LBIS.L["Legs"], "Alt") --Pristine Scorpid Leggings
    LBIS:AddItem(specPreRaid, "22741", LBIS.L["Legs"], "Alt") --Outrider's Lizardhide Pants
    LBIS:AddItem(specPreRaid, "22750", LBIS.L["Legs"], "Alt") --Sentinel's Lizardhide Pants
    LBIS:AddItem(specPreRaid, "252603", LBIS.L["Legs"], "Alt") --Red Dragonscale Leggings
    LBIS:AddItem(specPreRaid, "227020", LBIS.L["Legs"], "Alt") --Legplates of The Five Thunders
    LBIS:AddItem(specPreRaid, "14616", LBIS.L["Feet"], "BIS") --Bloodmail Boots
    LBIS:AddItem(specPreRaid, "227023", LBIS.L["Feet"], "Alt") --Treads of The Five Thunders
    LBIS:AddItem(specPreRaid, "227007", LBIS.L["Feet"], "Alt") --Slippers of The Five Thunders
    LBIS:AddItem(specPreRaid, "18102", LBIS.L["Feet"], "Alt") --Dragonrider Boots
    LBIS:AddItem(specPreRaid, "11822", LBIS.L["Feet"], "Alt") --Omnicast Boots
    LBIS:AddItem(specPreRaid, "18322", LBIS.L["Feet"], "Alt") --Waterspout Boots
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "BIS") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "14558", LBIS.L["Neck"], "Alt") --Lady Maye's Pendant
    LBIS:AddItem(specPreRaid, "18317", LBIS.L["Neck"], "Alt") --Tempest Talisman
    LBIS:AddItem(specPreRaid, "1443", LBIS.L["Neck"], "Alt") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "Alt") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "12929", LBIS.L["Neck"], "Alt") --Emberfury Talisman
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "272406", LBIS.L["Ring"], "BIS") --Channeler's Ring
    LBIS:AddItem(specPreRaid, "22433", LBIS.L["Ring"], "Alt") --Don Mauricio's Band of Domination
    LBIS:AddItem(specPreRaid, "12548", LBIS.L["Ring"], "Alt") --Magni's Will
    LBIS:AddItem(specPreRaid, "13345", LBIS.L["Ring"], "Alt") --Seal of Rivendare
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "19510", LBIS.L["Ring"], "Alt") --Legionnaire's Band
    LBIS:AddItem(specPreRaid, "12543", LBIS.L["Ring"], "Alt") --Songstone of Ironforge
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "19289", LBIS.L["Trinket"], "BIS") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specPreRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specPreRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specPreRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specPreRaid, "19323", LBIS.L["Main Hand"], "BIS") --The Unstoppable Force
    LBIS:AddItem(specPreRaid, "13285", LBIS.L["Main Hand"], "Alt") --The Blackrock Slicer
    LBIS:AddItem(specPreRaid, "1263", LBIS.L["Main Hand"], "Alt") --Brain Hacker
    LBIS:AddItem(specPreRaid, "2915", LBIS.L["Main Hand"], "Alt") --Taran Icebreaker
    LBIS:AddItem(specPreRaid, "12784", LBIS.L["Main Hand"], "Alt") --Arcanite Reaper
    LBIS:AddItem(specPreRaid, "13372", LBIS.L["Main Hand"], "Alt") --Slavedriver's Cane
    LBIS:AddItem(specPreRaid, "23199", LBIS.L["Ranged"], "BIS") --Totem of the Storm
    LBIS:AddItem(specPreRaid, "272432", LBIS.L["Ranged"], "Alt") --Totem of the Maelstrom
    LBIS:AddItem(specPreRaid, "228176", LBIS.L["Ranged"], "Alt") --Totem of Thunder
    LBIS:AddItem(specPreRaid, "249398", LBIS.L["Ranged"], "Alt") --Polished Driftwood Icon
    LBIS:AddItem(specPreRaid, "249443", LBIS.L["Ranged"], "Alt") --Totem of Ancestral Protection
    LBIS:AddItem(specPreRaid, "272431", LBIS.L["Ranged"], "Alt") --Tidal Totem

    LBIS:AddItem(specRaid, "278488", LBIS.L["Head"], "BIS") --Thaloruun, Crown of the Wild King
    LBIS:AddItem(specRaid, "252605", LBIS.L["Head"], "Alt") --Black Dragonscale Helm
    LBIS:AddItem(specRaid, "278280", LBIS.L["Head"], "Alt") --Tempestwing Circlet
    LBIS:AddItem(specRaid, "278247", LBIS.L["Head"], "Alt") --Hood of Twisted Renewal
    LBIS:AddItem(specRaid, "280957", LBIS.L["Head"], "Alt") --Spiritcaller Crown
    LBIS:AddItem(specRaid, "227021", LBIS.L["Head"], "Alt") --Face of The Five Thunders
    LBIS:AddItem(specRaid, "280956", LBIS.L["Shoulder"], "BIS") --Spiritcaller Spaulders
    LBIS:AddItem(specRaid, "279482", LBIS.L["Shoulder"], "Alt") --Mantle of Malignant Ascension
    LBIS:AddItem(specRaid, "278263", LBIS.L["Shoulder"], "Alt") --Spritewing Mantle
    LBIS:AddItem(specRaid, "278442", LBIS.L["Shoulder"], "Alt") --Sunken Spaulders
    LBIS:AddItem(specRaid, "280962", LBIS.L["Shoulder"], "Alt") --Spiritcaller Mantle
    LBIS:AddItem(specRaid, "278660", LBIS.L["Shoulder"], "Alt") --Twin Fang Mantle
    LBIS:AddItem(specRaid, "278446", LBIS.L["Back"], "BIS") --Cloak of the Verdant Conclave
    LBIS:AddItem(specRaid, "278917", LBIS.L["Back"], "Alt") --Drape of the Black March
    LBIS:AddItem(specRaid, "278215", LBIS.L["Back"], "Alt") --Drape of the Black Thorn
    LBIS:AddItem(specRaid, "280205", LBIS.L["Back"], "Alt") --Cloak of Wild Majesty
    LBIS:AddItem(specRaid, "17078", LBIS.L["Back"], "Alt") --Sapphiron Drape
    LBIS:AddItem(specRaid, "18204", LBIS.L["Back"], "Alt") --Eskhandar's Pelt
    LBIS:AddItem(specRaid, "278509", LBIS.L["Chest"], "BIS") --Vest of the Lightless Sky
    LBIS:AddItem(specRaid, "280210", LBIS.L["Chest"], "Alt") --Ritualforged Breastplate
    LBIS:AddItem(specRaid, "252483", LBIS.L["Chest"], "Alt") --Dawn Armor
    LBIS:AddItem(specRaid, "278314", LBIS.L["Chest"], "Alt") --Chain of the Dark Elder
    LBIS:AddItem(specRaid, "278544", LBIS.L["Chest"], "Alt") --Wildfang Chainmail
    LBIS:AddItem(specRaid, "280955", LBIS.L["Chest"], "Alt") --Spiritcaller Armor
    LBIS:AddItem(specRaid, "278948", LBIS.L["Wrist"], "BIS") --Destructive Bindings
    LBIS:AddItem(specRaid, "278499", LBIS.L["Wrist"], "Alt") --Kindred Bands
    LBIS:AddItem(specRaid, "278977", LBIS.L["Wrist"], "Alt") --Nightwarden Bindings
    LBIS:AddItem(specRaid, "278542", LBIS.L["Wrist"], "Alt") --Dreamsap Wristguards
    LBIS:AddItem(specRaid, "278502", LBIS.L["Wrist"], "Alt") --Stillwind's Bindings
    LBIS:AddItem(specRaid, "278210", LBIS.L["Wrist"], "Alt") --Moonwake Bands
    LBIS:AddItem(specRaid, "278496", LBIS.L["Hands"], "BIS") --Starbreaker Gauntlets
    LBIS:AddItem(specRaid, "278971", LBIS.L["Hands"], "Alt") --Gloves of Distant Self
    LBIS:AddItem(specRaid, "278923", LBIS.L["Hands"], "Alt") --Grips of Tortured Worlds
    LBIS:AddItem(specRaid, "278205", LBIS.L["Hands"], "Alt") --Longwatch Handguards
    LBIS:AddItem(specRaid, "279485", LBIS.L["Hands"], "Alt") --Gloves of Unbound Thought
    LBIS:AddItem(specRaid, "280209", LBIS.L["Hands"], "Alt") --Gloves of Stolen Divinity
    LBIS:AddItem(specRaid, "278616", LBIS.L["Waist"], "BIS") --Winterhide Cinch
    LBIS:AddItem(specRaid, "278308", LBIS.L["Waist"], "Alt") --Moonsplitter Cord
    LBIS:AddItem(specRaid, "278416", LBIS.L["Waist"], "Alt") --Belt of Faded Steps
    LBIS:AddItem(specRaid, "278951", LBIS.L["Waist"], "Alt") --Darklash Girdle
    LBIS:AddItem(specRaid, "279497", LBIS.L["Waist"], "Alt") --Warbelt of the Wildlord
    LBIS:AddItem(specRaid, "18405", LBIS.L["Waist"], "Alt") --Belt of the Archmage
    LBIS:AddItem(specRaid, "280954", LBIS.L["Legs"], "BIS") --Spiritcaller Leggings
    LBIS:AddItem(specRaid, "278414", LBIS.L["Legs"], "Alt") --Miststalker Leggings
    LBIS:AddItem(specRaid, "278436", LBIS.L["Legs"], "Alt") --Leggings of Borrowed Flesh
    LBIS:AddItem(specRaid, "278443", LBIS.L["Legs"], "Alt") --Leggings of Ancient Council
    LBIS:AddItem(specRaid, "278611", LBIS.L["Legs"], "Alt") --Legguards of Bitter Cold
    LBIS:AddItem(specRaid, "252486", LBIS.L["Legs"], "Alt") --Ironfeather Leggings
    LBIS:AddItem(specRaid, "278444", LBIS.L["Feet"], "BIS") --Boots of Emerald Lightning
    LBIS:AddItem(specRaid, "278274", LBIS.L["Feet"], "Alt") --Summitrider Footpads
    LBIS:AddItem(specRaid, "278463", LBIS.L["Feet"], "Alt") --Shriekstep Slippers
    LBIS:AddItem(specRaid, "14616", LBIS.L["Feet"], "Alt") --Bloodmail Boots
    LBIS:AddItem(specRaid, "278211", LBIS.L["Feet"], "Alt") --Grovewalker Treads
    LBIS:AddItem(specRaid, "280953", LBIS.L["Feet"], "Alt") --Spiritcaller Treads
    LBIS:AddItem(specRaid, "279498", LBIS.L["Neck"], "BIS") --Locket of Forbidden Love
    LBIS:AddItem(specRaid, "278271", LBIS.L["Neck"], "Alt") --Seed of Unreason
    LBIS:AddItem(specRaid, "278475", LBIS.L["Neck"], "Alt") --Gorget of Remorse
    LBIS:AddItem(specRaid, "278933", LBIS.L["Neck"], "Alt") --Riptide Pendant
    LBIS:AddItem(specRaid, "278323", LBIS.L["Neck"], "Alt") --Great Bear's Mark
    LBIS:AddItem(specRaid, "15411", LBIS.L["Neck"], "Alt") --Mark of Fordring
    LBIS:AddItem(specRaid, "280212", LBIS.L["Ring"], "BIS") --Band of Fallen Ambition
    LBIS:AddItem(specRaid, "278921", LBIS.L["Ring"], "BIS") --Ring of Violet Diamonds
    LBIS:AddItem(specRaid, "278981", LBIS.L["Ring"], "Alt") --Signet of Darkhallow
    LBIS:AddItem(specRaid, "278426", LBIS.L["Ring"], "Alt") --Gloomrunner's Ring
    LBIS:AddItem(specRaid, "19325", LBIS.L["Ring"], "Alt") --Don Julio's Band
    LBIS:AddItem(specRaid, "278311", LBIS.L["Ring"], "Alt") --Ring of Last Light
    LBIS:AddItem(specRaid, "278395", LBIS.L["Ring"], "Alt") --Band of the Bound Wyrm
    LBIS:AddItem(specRaid, "278433", LBIS.L["Ring"], "Alt") --Loop of Lingering Echoes
    LBIS:AddItem(specRaid, "278945", LBIS.L["Ring"], "Alt") --The Uncertain Circle
    LBIS:AddItem(specRaid, "18403", LBIS.L["Ring"], "Alt") --Dragonslayer's Signet
    LBIS:AddItem(specRaid, "278547", LBIS.L["Ring"], "Alt") --Nighthunt Signet
    LBIS:AddItem(specRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specRaid, "19289", LBIS.L["Trinket"], "BIS") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specRaid, "278217", LBIS.L["Main Hand"], "BIS") --Wyr'raendor, the Rotcleaver
    LBIS:AddItem(specRaid, "278427", LBIS.L["Main Hand"], "Alt") --Worldspine Maul
    LBIS:AddItem(specRaid, "280206", LBIS.L["Main Hand"], "Alt") --Abysswalker Greathammer
    LBIS:AddItem(specRaid, "278669", LBIS.L["Main Hand"], "Alt") --Blackmaw Chopper
    LBIS:AddItem(specRaid, "19323", LBIS.L["Main Hand"], "Alt") --The Unstoppable Force
    LBIS:AddItem(specRaid, "13285", LBIS.L["Main Hand"], "Alt") --The Blackrock Slicer
    LBIS:AddItem(specRaid, "23199", LBIS.L["Ranged"], "BIS") --Totem of the Storm
    LBIS:AddItem(specRaid, "272432", LBIS.L["Ranged"], "Alt") --Totem of the Maelstrom
    LBIS:AddItem(specRaid, "228176", LBIS.L["Ranged"], "Alt") --Totem of Thunder
    LBIS:AddItem(specRaid, "249398", LBIS.L["Ranged"], "Alt") --Polished Driftwood Icon
    LBIS:AddItem(specRaid, "249443", LBIS.L["Ranged"], "Alt") --Totem of Ancestral Protection
    LBIS:AddItem(specRaid, "278963", LBIS.L["Ranged"], "Alt") --Totem of Elders
end
