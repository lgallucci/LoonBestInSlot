function LBIS:LoadRogueDps()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Rogue"], LBIS.L["Dps"], "PreRaid", "https://www.wowhead.com/forever/guide/classes/rogue/combat/bis-gear")

    LBIS:AddEnchant(specPreRaid, "20034", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(specPreRaid, "23800", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Agility
    LBIS:AddEnchant(specPreRaid, "15402", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(specPreRaid, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specPreRaid, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "1254772", LBIS.L["Chest"]) --Forceful Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(specPreRaid, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(specPreRaid, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed
    LBIS:AddEnchant(specPreRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility

    LBIS:AddItem(specPreRaid, "226829", LBIS.L["Head"], "BIS") --Darkmantle Cap
    LBIS:AddItem(specPreRaid, "13404", LBIS.L["Head"], "Alt") --Mask of the Unforgiven
    LBIS:AddItem(specPreRaid, "12587", LBIS.L["Head"], "Alt") --Eye of Rend
    LBIS:AddItem(specPreRaid, "16707", LBIS.L["Head"], "Alt") --Shadowcraft Cap
    LBIS:AddItem(specPreRaid, "271955", LBIS.L["Shoulder"], "BIS") --Theramore Pauldrons
    LBIS:AddItem(specPreRaid, "272105", LBIS.L["Shoulder"], "BIS") --Darkspear Pauldrons
    LBIS:AddItem(specPreRaid, "22008", LBIS.L["Shoulder"], "Alt") --Darkmantle Spaulders
    LBIS:AddItem(specPreRaid, "12927", LBIS.L["Shoulder"], "Alt") --Truestrike Shoulders
    LBIS:AddItem(specPreRaid, "16708", LBIS.L["Shoulder"], "Alt") --Shadowcraft Spaulders
    LBIS:AddItem(specPreRaid, "15058", LBIS.L["Shoulder"], "Alt") --Stormshroud Shoulders
    LBIS:AddItem(specPreRaid, "272414", LBIS.L["Back"], "BIS") --Howler's Furs
    LBIS:AddItem(specPreRaid, "13340", LBIS.L["Back"], "BIS") --Cape of the Black Baron
    LBIS:AddItem(specPreRaid, "20073", LBIS.L["Back"], "Alt") --Cloak of the Honor Guard
    LBIS:AddItem(specPreRaid, "20068", LBIS.L["Back"], "Alt") --Deathguard's Cloak
    LBIS:AddItem(specPreRaid, "11626", LBIS.L["Back"], "Alt") --Blackveil Cape
    LBIS:AddItem(specPreRaid, "252483", LBIS.L["Chest"], "BIS") --Dawn Armor
    LBIS:AddItem(specPreRaid, "252484", LBIS.L["Chest"], "Alt") --Timbermaw Tunic
    LBIS:AddItem(specPreRaid, "226825", LBIS.L["Chest"], "Alt") --Darkmantle Tunic
    LBIS:AddItem(specPreRaid, "16721", LBIS.L["Chest"], "Alt") --Shadowcraft Tunic
    LBIS:AddItem(specPreRaid, "18375", LBIS.L["Wrist"], "BIS") --Bracers of the Eclipse
    LBIS:AddItem(specPreRaid, "226830", LBIS.L["Wrist"], "Alt") --Darkmantle Bracers
    LBIS:AddItem(specPreRaid, "13120", LBIS.L["Wrist"], "Alt") --Deepfury Bracers
    LBIS:AddItem(specPreRaid, "16710", LBIS.L["Wrist"], "Alt") --Shadowcraft Bracers
    LBIS:AddItem(specPreRaid, "15063", LBIS.L["Hands"], "BIS") --Devilsaur Gauntlets
    LBIS:AddItem(specPreRaid, "226828", LBIS.L["Hands"], "BIS") --Darkmantle Grips
    LBIS:AddItem(specPreRaid, "21278", LBIS.L["Hands"], "Alt") --Stormshroud Gloves
    LBIS:AddItem(specPreRaid, "16712", LBIS.L["Hands"], "Alt") --Shadowcraft Gloves
    LBIS:AddItem(specPreRaid, "272395", LBIS.L["Waist"], "BIS") --Assassin's Waistguard
    LBIS:AddItem(specPreRaid, "20045", LBIS.L["Waist"], "Alt") --Highlander's Leather Girdle
    LBIS:AddItem(specPreRaid, "20190", LBIS.L["Waist"], "Alt") --Defiler's Leather Girdle
    LBIS:AddItem(specPreRaid, "19044", LBIS.L["Waist"], "Alt") --Might of the Timbermaw
    LBIS:AddItem(specPreRaid, "22002", LBIS.L["Waist"], "Alt") --Darkmantle Belt
    LBIS:AddItem(specPreRaid, "15062", LBIS.L["Legs"], "BIS") --Devilsaur Leggings
    LBIS:AddItem(specPreRaid, "226827", LBIS.L["Legs"], "Alt") --Darkmantle Pants
    LBIS:AddItem(specPreRaid, "16709", LBIS.L["Legs"], "Alt") --Shadowcraft Pants
    LBIS:AddItem(specPreRaid, "15057", LBIS.L["Legs"], "Alt") --Stormshroud Pants
    LBIS:AddItem(specPreRaid, "226831", LBIS.L["Feet"], "BIS") --Darkmantle Footpads
    LBIS:AddItem(specPreRaid, "12553", LBIS.L["Feet"], "Alt") --Swiftwalker Boots
    LBIS:AddItem(specPreRaid, "16711", LBIS.L["Feet"], "Alt") --Shadowcraft Boots
    LBIS:AddItem(specPreRaid, "18506", LBIS.L["Feet"], "Alt") --Mongoose Boots
    LBIS:AddItem(specPreRaid, "15411", LBIS.L["Neck"], "BIS") --Mark of Fordring
    LBIS:AddItem(specPreRaid, "22150", LBIS.L["Neck"], "BIS") --Beads of Ogre Might
    LBIS:AddItem(specPreRaid, "22340", LBIS.L["Neck"], "Alt") --Pendant of Celerity
    LBIS:AddItem(specPreRaid, "11933", LBIS.L["Neck"], "Alt") --Imperial Jewel
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "BIS") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "17713", LBIS.L["Ring"], "Alt") --Blackstone Ring
    LBIS:AddItem(specPreRaid, "18500", LBIS.L["Ring"], "Alt") --Tarnished Elven Ring
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "260205", LBIS.L["Trinket"], "BIS") --Highborne Research Tablet
    LBIS:AddItem(specPreRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specPreRaid, "270275", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Medallion
    LBIS:AddItem(specPreRaid, "19120", LBIS.L["Trinket"], "Alt") --Rune of the Guard Captain
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "1728", LBIS.L["Main Hand"], "BIS") --Teebu's Blazing Longsword
    LBIS:AddItem(specPreRaid, "22384", LBIS.L["Main Hand"], "BIS") --Persuader
    LBIS:AddItem(specPreRaid, "11684", LBIS.L["Main Hand"], "BIS") --Ironfoe
    LBIS:AddItem(specPreRaid, "6622", LBIS.L["Main Hand"], "Alt") --Sword of Zeal
    LBIS:AddItem(specPreRaid, "811", LBIS.L["Main Hand"], "Alt") --Axe of the Deep Woods
    LBIS:AddItem(specPreRaid, "12940", LBIS.L["Main Hand"], "Alt") --Dal'Rend's Sacred Charge
    LBIS:AddItem(specPreRaid, "2244", LBIS.L["Main Hand"], "Alt") --Krol Blade
    LBIS:AddItem(specPreRaid, "10847", LBIS.L["Main Hand"], "Alt") --Dragon's Call
    LBIS:AddItem(specPreRaid, "19104", LBIS.L["Main Hand"], "Alt") --Stormstrike Hammer
    LBIS:AddItem(specPreRaid, "19103", LBIS.L["Main Hand"], "Alt") --Frostbite
    LBIS:AddItem(specPreRaid, "250618", LBIS.L["Main Hand"], "Alt") --Bagh Nakh
    LBIS:AddItem(specPreRaid, "13361", LBIS.L["Main Hand"], "Alt") --Skullforge Reaver
    LBIS:AddItem(specPreRaid, "284101", LBIS.L["Main Hand"], "Alt") --Blade of Senseless Slaughter
    LBIS:AddItem(specPreRaid, "19554", LBIS.L["Main Hand"], "Alt") --Protector's Sword
    LBIS:AddItem(specPreRaid, "19550", LBIS.L["Main Hand"], "Alt") --Legionnaire's Sword
    LBIS:AddItem(specPreRaid, "12797", LBIS.L["Main Hand"], "Alt") --Frostguard
    LBIS:AddItem(specPreRaid, "13006", LBIS.L["Main Hand"], "Alt") --Mass of McGowan
    LBIS:AddItem(specPreRaid, "280068", LBIS.L["Main Hand"], "Alt") --Bloody Claws of Attack
    LBIS:AddItem(specPreRaid, "12590", LBIS.L["Main Hand"], "BIS") --Felstriker
    LBIS:AddItem(specPreRaid, "12783", LBIS.L["Main Hand"], "Alt") --Heartseeker
    LBIS:AddItem(specPreRaid, "19324", LBIS.L["Main Hand"], "Alt") --The Lobotomizer
    LBIS:AddItem(specPreRaid, "14555", LBIS.L["Main Hand"], "Alt") --Alcor's Sunrazor
    LBIS:AddItem(specPreRaid, "13368", LBIS.L["Main Hand"], "Alt") --Bonescraper
    LBIS:AddItem(specPreRaid, "12709", LBIS.L["Main Hand"], "Alt") --Pip's Skinner
    LBIS:AddItem(specPreRaid, "871", LBIS.L["Off Hand"], "BIS") --Flurry Axe
    LBIS:AddItem(specPreRaid, "280012", LBIS.L["Off Hand"], "Alt") --Talon of Tor'Rel
    LBIS:AddItem(specPreRaid, "18392", LBIS.L["Off Hand"], "Alt") --Distracting Dagger
    LBIS:AddItem(specPreRaid, "15806", LBIS.L["Off Hand"], "Alt") --Mirah's Song
    LBIS:AddItem(specPreRaid, "2163", LBIS.L["Off Hand"], "Alt") --Shadowblade
    LBIS:AddItem(specPreRaid, "19100", LBIS.L["Off Hand"], "Alt") --Electrified Dagger
    LBIS:AddItem(specPreRaid, "19099", LBIS.L["Off Hand"], "Alt") --Glacial Blade
    LBIS:AddItem(specPreRaid, "18347", LBIS.L["Off Hand"], "Alt") --Well Balanced Axe
    LBIS:AddItem(specPreRaid, "280021", LBIS.L["Off Hand"], "Alt") --Tooth of the Matriarch
    LBIS:AddItem(specPreRaid, "2100", LBIS.L["Ranged"], "BIS") --Precisely Calibrated Boomstick
    LBIS:AddItem(specPreRaid, "18323", LBIS.L["Ranged"], "BIS") --Satyr's Bow
    LBIS:AddItem(specPreRaid, "280020", LBIS.L["Ranged"], "Alt") --Deep Jungle Rifle
    LBIS:AddItem(specPreRaid, "12651", LBIS.L["Ranged"], "Alt") --Blackcrow
    LBIS:AddItem(specPreRaid, "19107", LBIS.L["Ranged"], "Alt") --Bloodseeker
end
