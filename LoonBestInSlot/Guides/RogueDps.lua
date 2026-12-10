function LBIS:LoadRogueDps()
    local spec0 = LBIS:RegisterSpec(LBIS.L["Rogue"], LBIS.L["Dps"], "0", "https://www.wowhead.com/forever/guide/classes/rogue/combat/bis-gear")

    LBIS:AddEnchant(spec0, "20034", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Crusader
    LBIS:AddEnchant(spec0, "23800", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"]) --Enchant Weapon - Agility
    LBIS:AddEnchant(spec0, "15402", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity
    LBIS:AddEnchant(spec0, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(spec0, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(spec0, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(spec0, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(spec0, "1254772", LBIS.L["Chest"]) --Forceful Rugged Armor Kit
    LBIS:AddEnchant(spec0, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(spec0, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(spec0, "1328948", LBIS.L["Feet"]) --Enchant Boots - Speed
    LBIS:AddEnchant(spec0, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility

    LBIS:AddItem(spec0, "226829", LBIS.L["Head"], "BIS") --Darkmantle Cap
    LBIS:AddItem(spec0, "13404", LBIS.L["Head"], "Alt") --Mask of the Unforgiven
    LBIS:AddItem(spec0, "12587", LBIS.L["Head"], "Alt") --Eye of Rend
    LBIS:AddItem(spec0, "16707", LBIS.L["Head"], "Alt") --Shadowcraft Cap
    LBIS:AddItem(spec0, "271955", LBIS.L["Shoulder"], "BIS") --Theramore Pauldrons
    LBIS:AddItem(spec0, "272105", LBIS.L["Shoulder"], "BIS") --Darkspear Pauldrons
    LBIS:AddItem(spec0, "22008", LBIS.L["Shoulder"], "Alt") --Darkmantle Spaulders
    LBIS:AddItem(spec0, "12927", LBIS.L["Shoulder"], "Alt") --Truestrike Shoulders
    LBIS:AddItem(spec0, "16708", LBIS.L["Shoulder"], "Alt") --Shadowcraft Spaulders
    LBIS:AddItem(spec0, "15058", LBIS.L["Shoulder"], "Alt") --Stormshroud Shoulders
    LBIS:AddItem(spec0, "272414", LBIS.L["Back"], "BIS") --Howler's Furs
    LBIS:AddItem(spec0, "13340", LBIS.L["Back"], "BIS") --Cape of the Black Baron
    LBIS:AddItem(spec0, "20073", LBIS.L["Back"], "Alt") --Cloak of the Honor Guard
    LBIS:AddItem(spec0, "20068", LBIS.L["Back"], "Alt") --Deathguard's Cloak
    LBIS:AddItem(spec0, "11626", LBIS.L["Back"], "Alt") --Blackveil Cape
    LBIS:AddItem(spec0, "252483", LBIS.L["Chest"], "BIS") --Dawn Armor
    LBIS:AddItem(spec0, "252484", LBIS.L["Chest"], "Alt") --Timbermaw Tunic
    LBIS:AddItem(spec0, "226825", LBIS.L["Chest"], "Alt") --Darkmantle Tunic
    LBIS:AddItem(spec0, "16721", LBIS.L["Chest"], "Alt") --Shadowcraft Tunic
    LBIS:AddItem(spec0, "18375", LBIS.L["Wrist"], "BIS") --Bracers of the Eclipse
    LBIS:AddItem(spec0, "226830", LBIS.L["Wrist"], "Alt") --Darkmantle Bracers
    LBIS:AddItem(spec0, "13120", LBIS.L["Wrist"], "Alt") --Deepfury Bracers
    LBIS:AddItem(spec0, "16710", LBIS.L["Wrist"], "Alt") --Shadowcraft Bracers
    LBIS:AddItem(spec0, "15063", LBIS.L["Hands"], "BIS") --Devilsaur Gauntlets
    LBIS:AddItem(spec0, "226828", LBIS.L["Hands"], "BIS") --Darkmantle Grips
    LBIS:AddItem(spec0, "21278", LBIS.L["Hands"], "Alt") --Stormshroud Gloves
    LBIS:AddItem(spec0, "16712", LBIS.L["Hands"], "Alt") --Shadowcraft Gloves
    LBIS:AddItem(spec0, "272395", LBIS.L["Waist"], "BIS") --Assassin's Waistguard
    LBIS:AddItem(spec0, "20045", LBIS.L["Waist"], "Alt") --Highlander's Leather Girdle
    LBIS:AddItem(spec0, "20190", LBIS.L["Waist"], "Alt") --Defiler's Leather Girdle
    LBIS:AddItem(spec0, "19044", LBIS.L["Waist"], "Alt") --Might of the Timbermaw
    LBIS:AddItem(spec0, "22002", LBIS.L["Waist"], "Alt") --Darkmantle Belt
    LBIS:AddItem(spec0, "15062", LBIS.L["Legs"], "BIS") --Devilsaur Leggings
    LBIS:AddItem(spec0, "226827", LBIS.L["Legs"], "Alt") --Darkmantle Pants
    LBIS:AddItem(spec0, "16709", LBIS.L["Legs"], "Alt") --Shadowcraft Pants
    LBIS:AddItem(spec0, "15057", LBIS.L["Legs"], "Alt") --Stormshroud Pants
    LBIS:AddItem(spec0, "226831", LBIS.L["Feet"], "BIS") --Darkmantle Footpads
    LBIS:AddItem(spec0, "12553", LBIS.L["Feet"], "Alt") --Swiftwalker Boots
    LBIS:AddItem(spec0, "16711", LBIS.L["Feet"], "Alt") --Shadowcraft Boots
    LBIS:AddItem(spec0, "18506", LBIS.L["Feet"], "Alt") --Mongoose Boots
    LBIS:AddItem(spec0, "15411", LBIS.L["Neck"], "BIS") --Mark of Fordring
    LBIS:AddItem(spec0, "22150", LBIS.L["Neck"], "BIS") --Beads of Ogre Might
    LBIS:AddItem(spec0, "22340", LBIS.L["Neck"], "Alt") --Pendant of Celerity
    LBIS:AddItem(spec0, "11933", LBIS.L["Neck"], "Alt") --Imperial Jewel
    LBIS:AddItem(spec0, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(spec0, "272408", LBIS.L["Ring"], "BIS") --Cutthroat's Signet
    LBIS:AddItem(spec0, "17713", LBIS.L["Ring"], "Alt") --Blackstone Ring
    LBIS:AddItem(spec0, "18500", LBIS.L["Ring"], "Alt") --Tarnished Elven Ring
    LBIS:AddItem(spec0, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(spec0, "260205", LBIS.L["Trinket"], "BIS") --Highborne Research Tablet
    LBIS:AddItem(spec0, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(spec0, "13965", LBIS.L["Trinket"], "Alt") --Blackhand's Breadth
    LBIS:AddItem(spec0, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(spec0, "270275", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Medallion
    LBIS:AddItem(spec0, "19120", LBIS.L["Trinket"], "Alt") --Rune of the Guard Captain
    LBIS:AddItem(spec0, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(spec0, "1728", LBIS.L["Main Hand"], "BIS") --Teebu's Blazing Longsword
    LBIS:AddItem(spec0, "22384", LBIS.L["Main Hand"], "BIS") --Persuader
    LBIS:AddItem(spec0, "11684", LBIS.L["Main Hand"], "BIS") --Ironfoe
    LBIS:AddItem(spec0, "6622", LBIS.L["Main Hand"], "Alt") --Sword of Zeal
    LBIS:AddItem(spec0, "811", LBIS.L["Main Hand"], "Alt") --Axe of the Deep Woods
    LBIS:AddItem(spec0, "12940", LBIS.L["Main Hand"], "Alt") --Dal'Rend's Sacred Charge
    LBIS:AddItem(spec0, "2244", LBIS.L["Main Hand"], "Alt") --Krol Blade
    LBIS:AddItem(spec0, "10847", LBIS.L["Main Hand"], "Alt") --Dragon's Call
    LBIS:AddItem(spec0, "19104", LBIS.L["Main Hand"], "Alt") --Stormstrike Hammer
    LBIS:AddItem(spec0, "19103", LBIS.L["Main Hand"], "Alt") --Frostbite
    LBIS:AddItem(spec0, "250618", LBIS.L["Main Hand"], "Alt") --Bagh Nakh
    LBIS:AddItem(spec0, "13361", LBIS.L["Main Hand"], "Alt") --Skullforge Reaver
    LBIS:AddItem(spec0, "284101", LBIS.L["Main Hand"], "Alt") --Blade of Senseless Slaughter
    LBIS:AddItem(spec0, "19554", LBIS.L["Main Hand"], "Alt") --Protector's Sword
    LBIS:AddItem(spec0, "19550", LBIS.L["Main Hand"], "Alt") --Legionnaire's Sword
    LBIS:AddItem(spec0, "12797", LBIS.L["Main Hand"], "Alt") --Frostguard
    LBIS:AddItem(spec0, "13006", LBIS.L["Main Hand"], "Alt") --Mass of McGowan
    LBIS:AddItem(spec0, "280068", LBIS.L["Main Hand"], "Alt") --Bloody Claws of Attack
    LBIS:AddItem(spec0, "12590", LBIS.L["Main Hand"], "BIS") --Felstriker
    LBIS:AddItem(spec0, "12783", LBIS.L["Main Hand"], "Alt") --Heartseeker
    LBIS:AddItem(spec0, "19324", LBIS.L["Main Hand"], "Alt") --The Lobotomizer
    LBIS:AddItem(spec0, "14555", LBIS.L["Main Hand"], "Alt") --Alcor's Sunrazor
    LBIS:AddItem(spec0, "13368", LBIS.L["Main Hand"], "Alt") --Bonescraper
    LBIS:AddItem(spec0, "12709", LBIS.L["Main Hand"], "Alt") --Pip's Skinner
    LBIS:AddItem(spec0, "871", LBIS.L["Off Hand"], "BIS") --Flurry Axe
    LBIS:AddItem(spec0, "280012", LBIS.L["Off Hand"], "Alt") --Talon of Tor'Rel
    LBIS:AddItem(spec0, "18392", LBIS.L["Off Hand"], "Alt") --Distracting Dagger
    LBIS:AddItem(spec0, "15806", LBIS.L["Off Hand"], "Alt") --Mirah's Song
    LBIS:AddItem(spec0, "2163", LBIS.L["Off Hand"], "Alt") --Shadowblade
    LBIS:AddItem(spec0, "19100", LBIS.L["Off Hand"], "Alt") --Electrified Dagger
    LBIS:AddItem(spec0, "19099", LBIS.L["Off Hand"], "Alt") --Glacial Blade
    LBIS:AddItem(spec0, "18347", LBIS.L["Off Hand"], "Alt") --Well Balanced Axe
    LBIS:AddItem(spec0, "280021", LBIS.L["Off Hand"], "Alt") --Tooth of the Matriarch
    LBIS:AddItem(spec0, "2100", LBIS.L["Ranged"], "BIS") --Precisely Calibrated Boomstick
    LBIS:AddItem(spec0, "18323", LBIS.L["Ranged"], "BIS") --Satyr's Bow
    LBIS:AddItem(spec0, "280020", LBIS.L["Ranged"], "Alt") --Deep Jungle Rifle
    LBIS:AddItem(spec0, "12651", LBIS.L["Ranged"], "Alt") --Blackcrow
    LBIS:AddItem(spec0, "19107", LBIS.L["Ranged"], "Alt") --Bloodseeker
end
