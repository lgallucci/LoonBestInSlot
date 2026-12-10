function LBIS:LoadPaladinRetribution()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Paladin"], LBIS.L["Retribution"], "PreRaid", "https://www.wowhead.com/forever/guide/classes/paladin/retribution/bis-gear")

    LBIS:AddEnchant(specPreRaid, "20034", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(specPreRaid, "1219580", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Spellblasting
    LBIS:AddEnchant(specPreRaid, "7218", LBIS.L["Main Hand"].."~"..LBIS.L["Two Hand"]) --Iron Counterweight
    LBIS:AddEnchant(specPreRaid, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specPreRaid, "1249057", LBIS.L["Neck"]) --Enchant Necklace - Spell Power
    LBIS:AddEnchant(specPreRaid, "1249019", LBIS.L["Neck"]) --Enchant Necklace - Strength
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "1220624", LBIS.L["Wrist"]) --Enchant Bracer - Greater Spellpower
    LBIS:AddEnchant(specPreRaid, "20010", LBIS.L["Wrist"]) --Enchant Bracer - Superior Strength
    LBIS:AddEnchant(specPreRaid, "1213622", LBIS.L["Hands"]) --Enchant Gloves - Holy Power
    LBIS:AddEnchant(specPreRaid, "13948", LBIS.L["Hands"]) --Enchant Gloves - Minor Haste
    LBIS:AddEnchant(specPreRaid, "20013", LBIS.L["Hands"]) --Enchant Gloves - Greater Strength
    LBIS:AddEnchant(specPreRaid, "15397", LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(specPreRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility

    LBIS:AddItem(specPreRaid, "12640", LBIS.L["Head"], "BIS") --Lionheart Helm
    LBIS:AddItem(specPreRaid, "250599", LBIS.L["Head"], "Alt") --Stalwart Helm
    LBIS:AddItem(specPreRaid, "226976", LBIS.L["Head"], "Alt") --Soulforge Greathelm
    LBIS:AddItem(specPreRaid, "252605", LBIS.L["Head"], "Alt") --Black Dragonscale Helm
    LBIS:AddItem(specPreRaid, "13404", LBIS.L["Head"], "Alt") --Mask of the Unforgiven
    LBIS:AddItem(specPreRaid, "252604", LBIS.L["Head"], "Alt") --Blue Dragonscale Helm
    LBIS:AddItem(specPreRaid, "284086", LBIS.L["Head"], "Alt") --Scarlet Executioner's Guise
    LBIS:AddItem(specPreRaid, "22411", LBIS.L["Head"], "Alt") --Helm of the Executioner
    LBIS:AddItem(specPreRaid, "12587", LBIS.L["Head"], "Alt") --Eye of Rend
    LBIS:AddItem(specPreRaid, "279253", LBIS.L["Head"], "Alt") --Outlaw's Collar
    LBIS:AddItem(specPreRaid, "22267", LBIS.L["Head"], "Alt") --Spellweaver's Turban
    LBIS:AddItem(specPreRaid, "226969", LBIS.L["Shoulder"], "BIS") --Soulforge Spaulders
    LBIS:AddItem(specPreRaid, "20184", LBIS.L["Shoulder"], "Alt") --Defiler's Lamellar Spaulders
    LBIS:AddItem(specPreRaid, "20058", LBIS.L["Shoulder"], "Alt") --Highlander's Lamellar Spaulders
    LBIS:AddItem(specPreRaid, "271955", LBIS.L["Shoulder"], "Alt") --Theramore Pauldrons
    LBIS:AddItem(specPreRaid, "272106", LBIS.L["Shoulder"], "Alt") --Darkspear Epaulets
    LBIS:AddItem(specPreRaid, "12927", LBIS.L["Shoulder"], "Alt") --Truestrike Shoulders
    LBIS:AddItem(specPreRaid, "16729", LBIS.L["Shoulder"], "Alt") --Lightforge Spaulders
    LBIS:AddItem(specPreRaid, "12082", LBIS.L["Shoulder"], "Alt") --Wyrmhide Spaulders
    LBIS:AddItem(specPreRaid, "275737", LBIS.L["Shoulder"], "Alt") --Hermit's Pauldron
    LBIS:AddItem(specPreRaid, "13374", LBIS.L["Shoulder"], "Alt") --Soulstealer Mantle
    LBIS:AddItem(specPreRaid, "14503", LBIS.L["Shoulder"], "Alt") --Death's Clutch
    LBIS:AddItem(specPreRaid, "277117", LBIS.L["Shoulder"], "Alt") --Savage Gladiator Shoulders
    LBIS:AddItem(specPreRaid, "287022", LBIS.L["Shoulder"], "Alt") --Spaulders of Containment
    LBIS:AddItem(specPreRaid, "19050", LBIS.L["Shoulder"], "Alt") --Mantle of the Timbermaw
    LBIS:AddItem(specPreRaid, "272411", LBIS.L["Back"], "BIS") --Arcanoweave Cloak
    LBIS:AddItem(specPreRaid, "272414", LBIS.L["Back"], "Alt") --Howler's Furs
    LBIS:AddItem(specPreRaid, "272415", LBIS.L["Back"], "Alt") --Stalwart Cloak
    LBIS:AddItem(specPreRaid, "18496", LBIS.L["Back"], "Alt") --Heliotrope Cloak
    LBIS:AddItem(specPreRaid, "284866", LBIS.L["Back"], "Alt") --Windserpent Scaled Cloak
    LBIS:AddItem(specPreRaid, "13340", LBIS.L["Back"], "Alt") --Cape of the Black Baron
    LBIS:AddItem(specPreRaid, "286994", LBIS.L["Back"], "Alt") --Tattered Kirin Tor Cloak
    LBIS:AddItem(specPreRaid, "18734", LBIS.L["Back"], "Alt") --Pale Moon Cloak
    LBIS:AddItem(specPreRaid, "22337", LBIS.L["Back"], "Alt") --Shroud of Domination
    LBIS:AddItem(specPreRaid, "20068", LBIS.L["Back"], "Alt") --Deathguard's Cloak
    LBIS:AddItem(specPreRaid, "20073", LBIS.L["Back"], "Alt") --Cloak of the Honor Guard
    LBIS:AddItem(specPreRaid, "252484", LBIS.L["Chest"], "BIS") --Timbermaw Tunic
    LBIS:AddItem(specPreRaid, "226973", LBIS.L["Chest"], "BIS") --Soulforge Breastplate
    LBIS:AddItem(specPreRaid, "252483", LBIS.L["Chest"], "Alt") --Dawn Armor
    LBIS:AddItem(specPreRaid, "280057", LBIS.L["Chest"], "Alt") --Robes of Dark Summons
    LBIS:AddItem(specPreRaid, "280084", LBIS.L["Chest"], "Alt") --Furbolg Rib Protector
    LBIS:AddItem(specPreRaid, "11726", LBIS.L["Chest"], "Alt") --Savage Gladiator Chain
    LBIS:AddItem(specPreRaid, "18530", LBIS.L["Chest"], "Alt") --Ogre Forged Hauberk
    LBIS:AddItem(specPreRaid, "13944", LBIS.L["Chest"], "Alt") --Tombstone Breastplate
    LBIS:AddItem(specPreRaid, "282027", LBIS.L["Chest"], "Alt") --Scales of the Devourer
    LBIS:AddItem(specPreRaid, "13168", LBIS.L["Chest"], "Alt") --Plate of the Shaman King
    LBIS:AddItem(specPreRaid, "226970", LBIS.L["Wrist"], "BIS") --Soulforge Bracers
    LBIS:AddItem(specPreRaid, "19578", LBIS.L["Wrist"], "Alt") --Berserker Bracers
    LBIS:AddItem(specPreRaid, "19587", LBIS.L["Wrist"], "Alt") --Forest Stalker's Bracers
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "13400", LBIS.L["Wrist"], "Alt") --Vambraces of the Sadist
    LBIS:AddItem(specPreRaid, "280061", LBIS.L["Wrist"], "Alt") --Spike Crested Bracers
    LBIS:AddItem(specPreRaid, "280010", LBIS.L["Wrist"], "Alt") --Gargantuan Wristguards
    LBIS:AddItem(specPreRaid, "12966", LBIS.L["Wrist"], "Alt") --Blackmist Armguards
    LBIS:AddItem(specPreRaid, "12936", LBIS.L["Wrist"], "Alt") --Battleborn Armbraces
    LBIS:AddItem(specPreRaid, "13211", LBIS.L["Wrist"], "Alt") --Slashclaw Bracers
    LBIS:AddItem(specPreRaid, "226975", LBIS.L["Hands"], "BIS") --Soulforge Gauntlets
    LBIS:AddItem(specPreRaid, "271940", LBIS.L["Hands"], "Alt") --Theramore Gauntlets
    LBIS:AddItem(specPreRaid, "280028", LBIS.L["Hands"], "Alt") --Heartflame Gauntlets
    LBIS:AddItem(specPreRaid, "18367", LBIS.L["Hands"], "Alt") --Gordok's Gauntlets
    LBIS:AddItem(specPreRaid, "12632", LBIS.L["Hands"], "Alt") --Storm Gauntlets
    LBIS:AddItem(specPreRaid, "14615", LBIS.L["Hands"], "Alt") --Bloodmail Gauntlets
    LBIS:AddItem(specPreRaid, "15063", LBIS.L["Hands"], "Alt") --Devilsaur Gauntlets
    LBIS:AddItem(specPreRaid, "21278", LBIS.L["Hands"], "Alt") --Stormshroud Gloves
    LBIS:AddItem(specPreRaid, "18722", LBIS.L["Hands"], "Alt") --Death Grips
    LBIS:AddItem(specPreRaid, "226971", LBIS.L["Waist"], "BIS") --Soulforge Belt
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "Alt") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "272404", LBIS.L["Waist"], "Alt") --Vindicator's Belt
    LBIS:AddItem(specPreRaid, "20042", LBIS.L["Waist"], "Alt") --Highlander's Lamellar Girdle
    LBIS:AddItem(specPreRaid, "20177", LBIS.L["Waist"], "Alt") --Defiler's Lamellar Girdle
    LBIS:AddItem(specPreRaid, "19044", LBIS.L["Waist"], "Alt") --Might of the Timbermaw
    LBIS:AddItem(specPreRaid, "13959", LBIS.L["Waist"], "Alt") --Omokk's Girth Restrainer
    LBIS:AddItem(specPreRaid, "18393", LBIS.L["Waist"], "Alt") --Warpwood Binding
    LBIS:AddItem(specPreRaid, "287032", LBIS.L["Waist"], "Alt") --Den Champion's Binding
    LBIS:AddItem(specPreRaid, "22232", LBIS.L["Waist"], "Alt") --Marksman's Girdle
    LBIS:AddItem(specPreRaid, "16723", LBIS.L["Waist"], "Alt") --Lightforge Belt
    LBIS:AddItem(specPreRaid, "13142", LBIS.L["Waist"], "Alt") --Brigam Girdle
    LBIS:AddItem(specPreRaid, "252606", LBIS.L["Legs"], "BIS") --Pristine Scorpid Leggings
    LBIS:AddItem(specPreRaid, "252486", LBIS.L["Legs"], "Alt") --Ironfeather Leggings
    LBIS:AddItem(specPreRaid, "22753", LBIS.L["Legs"], "Alt") --Sentinel's Lamellar Legguards
    LBIS:AddItem(specPreRaid, "22651", LBIS.L["Legs"], "Alt") --Outrider's Plate Legguards
    LBIS:AddItem(specPreRaid, "13498", LBIS.L["Legs"], "Alt") --Handcrafted Mastersmith Leggings
    LBIS:AddItem(specPreRaid, "14554", LBIS.L["Legs"], "Alt") --Cloudkeeper Legplates
    LBIS:AddItem(specPreRaid, "15065", LBIS.L["Legs"], "Alt") --Warbear Woolies
    LBIS:AddItem(specPreRaid, "15062", LBIS.L["Legs"], "Alt") --Devilsaur Leggings
    LBIS:AddItem(specPreRaid, "12963", LBIS.L["Legs"], "Alt") --Blademaster Leggings
    LBIS:AddItem(specPreRaid, "18736", LBIS.L["Legs"], "Alt") --Plaguehound Leggings
    LBIS:AddItem(specPreRaid, "226974", LBIS.L["Feet"], "BIS") --Soulforge Warboots
    LBIS:AddItem(specPreRaid, "287033", LBIS.L["Feet"], "Alt") --Furbolg Berserker's Boots
    LBIS:AddItem(specPreRaid, "14616", LBIS.L["Feet"], "Alt") --Bloodmail Boots
    LBIS:AddItem(specPreRaid, "20049", LBIS.L["Feet"], "Alt") --Highlander's Lamellar Greaves
    LBIS:AddItem(specPreRaid, "20181", LBIS.L["Feet"], "Alt") --Defiler's Lamellar Greaves
    LBIS:AddItem(specPreRaid, "13967", LBIS.L["Feet"], "Alt") --Windreaver Greaves
    LBIS:AddItem(specPreRaid, "18692", LBIS.L["Feet"], "Alt") --Death Knight Sabatons
    LBIS:AddItem(specPreRaid, "260185", LBIS.L["Feet"], "Alt") --Hippogryph Hide Boots
    LBIS:AddItem(specPreRaid, "22231", LBIS.L["Feet"], "Alt") --Kayser's Boots of Precision
    LBIS:AddItem(specPreRaid, "22403", LBIS.L["Neck"], "BIS") --Nacreous Shell Necklace
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "Alt") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "19491", LBIS.L["Neck"], "Alt") --Amulet of the Darkmoon
    LBIS:AddItem(specPreRaid, "22150", LBIS.L["Neck"], "Alt") --Beads of Ogre Might
    LBIS:AddItem(specPreRaid, "14558", LBIS.L["Neck"], "Alt") --Lady Maye's Pendant
    LBIS:AddItem(specPreRaid, "12929", LBIS.L["Neck"], "Alt") --Emberfury Talisman
    LBIS:AddItem(specPreRaid, "18317", LBIS.L["Neck"], "Alt") --Tempest Talisman
    LBIS:AddItem(specPreRaid, "23125", LBIS.L["Neck"], "Alt") --Chains of the Lich
    LBIS:AddItem(specPreRaid, "12103", LBIS.L["Neck"], "Alt") --Star of Mystaria
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "272406", LBIS.L["Ring"], "BIS") --Channeler's Ring
    LBIS:AddItem(specPreRaid, "20682", LBIS.L["Ring"], "Alt") --Elemental Focus Band
    LBIS:AddItem(specPreRaid, "22339", LBIS.L["Ring"], "Alt") --Rune Band of Wizardry
    LBIS:AddItem(specPreRaid, "22433", LBIS.L["Ring"], "Alt") --Don Mauricio's Band of Domination
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "Alt") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "17713", LBIS.L["Ring"], "Alt") --Blackstone Ring
    LBIS:AddItem(specPreRaid, "18500", LBIS.L["Ring"], "Alt") --Tarnished Elven Ring
    LBIS:AddItem(specPreRaid, "12548", LBIS.L["Ring"], "Alt") --Magni's Will
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "BIS") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "BIS") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "19289", LBIS.L["Trinket"], "BIS") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specPreRaid, "11815", LBIS.L["Trinket"], "BIS") --Hand of Justice
    LBIS:AddItem(specPreRaid, "260205", LBIS.L["Trinket"], "Alt") --Highborne Research Tablet
    LBIS:AddItem(specPreRaid, "13213", LBIS.L["Trinket"], "Alt") --Smolderweb's Eye
    LBIS:AddItem(specPreRaid, "19120", LBIS.L["Trinket"], "Alt") --Rune of the Guard Captain
    LBIS:AddItem(specPreRaid, "270225", LBIS.L["Trinket"], "Alt") --Jewel of the Guard Captain
    LBIS:AddItem(specPreRaid, "647", LBIS.L["Two Hand"], "BIS") --Destiny
    LBIS:AddItem(specPreRaid, "9418", LBIS.L["Two Hand"], "BIS") --Stoneslayer
    LBIS:AddItem(specPreRaid, "12592", LBIS.L["Two Hand"], "Alt") --Blackblade of Shahram
    LBIS:AddItem(specPreRaid, "13285", LBIS.L["Two Hand"], "Alt") --The Blackrock Slicer
    LBIS:AddItem(specPreRaid, "12583", LBIS.L["Two Hand"], "Alt") --Blackhand Doomsaw
    LBIS:AddItem(specPreRaid, "13348", LBIS.L["Two Hand"], "Alt") --Demonshear
    LBIS:AddItem(specPreRaid, "13393", LBIS.L["Two Hand"], "Alt") --Malown's Slam
    LBIS:AddItem(specPreRaid, "2915", LBIS.L["Two Hand"], "Alt") --Taran Icebreaker
    LBIS:AddItem(specPreRaid, "19323", LBIS.L["Two Hand"], "Alt") --The Unstoppable Force
    LBIS:AddItem(specPreRaid, "280056", LBIS.L["Two Hand"], "Alt") --Flameslash Crescent
    LBIS:AddItem(specPreRaid, "1263", LBIS.L["Two Hand"], "Alt") --Brain Hacker
    LBIS:AddItem(specPreRaid, "12790", LBIS.L["Two Hand"], "Alt") --Arcanite Champion
    LBIS:AddItem(specPreRaid, "12784", LBIS.L["Two Hand"], "Alt") --Arcanite Reaper
    LBIS:AddItem(specPreRaid, "12796", LBIS.L["Two Hand"], "Alt") --Hammer of the Titans
    LBIS:AddItem(specPreRaid, "250617", LBIS.L["Two Hand"], "Alt") --Stormcarver
    LBIS:AddItem(specPreRaid, "9449", LBIS.L["Two Hand"], "Alt") --Manual Crowd Pummeler
    LBIS:AddItem(specPreRaid, "23203", LBIS.L["Ranged"], "BIS") --Libram of Fervor
    LBIS:AddItem(specPreRaid, "272435", LBIS.L["Ranged"], "Alt") --Libram of Law
end
