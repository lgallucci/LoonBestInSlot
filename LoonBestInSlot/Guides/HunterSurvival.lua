function LBIS:LoadHunterSurvival()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Hunter"], LBIS.L["Survival"], "PreRaid", "https://www.wowhead.com/forever/guide/classes/hunter/survival/bis-gear")

    LBIS:AddEnchant(specPreRaid, "27837", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Agility
    LBIS:AddEnchant(specPreRaid, "12460", LBIS.L["Ranged"]) --Sniper Scope
    LBIS:AddEnchant(specPreRaid, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specPreRaid, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(specPreRaid, "13948", LBIS.L["Hands"]) --Enchant Gloves - Minor Haste
    LBIS:AddEnchant(specPreRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility

    LBIS:AddItem(specPreRaid, "252605", LBIS.L["Head"], "BIS") --Black Dragonscale Helm
    LBIS:AddItem(specPreRaid, "18421", LBIS.L["Head"], "Alt") --Backwood Helm
    LBIS:AddItem(specPreRaid, "22013", LBIS.L["Head"], "Alt") --Beastmaster's Cap
    LBIS:AddItem(specPreRaid, "13359", LBIS.L["Head"], "Alt") --Crown of Tyranny
    LBIS:AddItem(specPreRaid, "11735", LBIS.L["Head"], "Alt") --Ragefury Eyepatch
    LBIS:AddItem(specPreRaid, "12587", LBIS.L["Head"], "Alt") --Eye of Rend
    LBIS:AddItem(specPreRaid, "280019", LBIS.L["Head"], "Alt") --Dinofrill Casque
    LBIS:AddItem(specPreRaid, "10261", LBIS.L["Head"], "Alt") --Adventurer's Bandana
    LBIS:AddItem(specPreRaid, "15439", LBIS.L["Head"], "Alt") --Supreme Crown
    LBIS:AddItem(specPreRaid, "272106", LBIS.L["Shoulder"], "BIS") --Darkspear Epaulets
    LBIS:AddItem(specPreRaid, "271956", LBIS.L["Shoulder"], "BIS") --Theramore Epaulets
    LBIS:AddItem(specPreRaid, "14503", LBIS.L["Shoulder"], "Alt") --Death's Clutch
    LBIS:AddItem(specPreRaid, "18742", LBIS.L["Shoulder"], "Alt") --Stratholme Militia Shoulderguard
    LBIS:AddItem(specPreRaid, "12927", LBIS.L["Shoulder"], "Alt") --Truestrike Shoulders
    LBIS:AddItem(specPreRaid, "275737", LBIS.L["Shoulder"], "Alt") --Hermit's Pauldron
    LBIS:AddItem(specPreRaid, "18686", LBIS.L["Shoulder"], "Alt") --Bone Golem Shoulders
    LBIS:AddItem(specPreRaid, "13358", LBIS.L["Shoulder"], "Alt") --Wyrmtongue Shoulders
    LBIS:AddItem(specPreRaid, "13116", LBIS.L["Shoulder"], "Alt") --Spaulders of the Unseen
    LBIS:AddItem(specPreRaid, "13340", LBIS.L["Back"], "BIS") --Cape of the Black Baron
    LBIS:AddItem(specPreRaid, "272414", LBIS.L["Back"], "Alt") --Howler's Furs
    LBIS:AddItem(specPreRaid, "18496", LBIS.L["Back"], "Alt") --Heliotrope Cloak
    LBIS:AddItem(specPreRaid, "18511", LBIS.L["Back"], "Alt") --Shifting Cloak
    LBIS:AddItem(specPreRaid, "11626", LBIS.L["Back"], "Alt") --Blackveil Cape
    LBIS:AddItem(specPreRaid, "272578", LBIS.L["Back"], "Alt") --Premier Sergeant's Cloak
    LBIS:AddItem(specPreRaid, "22269", LBIS.L["Back"], "Alt") --Shadow Prowler's Cloak
    LBIS:AddItem(specPreRaid, "15437", LBIS.L["Back"], "Alt") --Supreme Cape
    LBIS:AddItem(specPreRaid, "12552", LBIS.L["Back"], "Alt") --Blisterbane Wrap
    LBIS:AddItem(specPreRaid, "252483", LBIS.L["Chest"], "BIS") --Dawn Armor
    LBIS:AddItem(specPreRaid, "22060", LBIS.L["Chest"], "Alt") --Beastmaster's Tunic
    LBIS:AddItem(specPreRaid, "280084", LBIS.L["Chest"], "Alt") --Furbolg Rib Protector
    LBIS:AddItem(specPreRaid, "252484", LBIS.L["Chest"], "Alt") --Timbermaw Tunic
    LBIS:AddItem(specPreRaid, "18530", LBIS.L["Chest"], "Alt") --Ogre Forged Hauberk
    LBIS:AddItem(specPreRaid, "11726", LBIS.L["Chest"], "Alt") --Savage Gladiator Chain
    LBIS:AddItem(specPreRaid, "16721", LBIS.L["Chest"], "Alt") --Shadowcraft Tunic
    LBIS:AddItem(specPreRaid, "15063", LBIS.L["Hands"], "BIS") --Devilsaur Gauntlets
    LBIS:AddItem(specPreRaid, "13963", LBIS.L["Hands"], "Alt") --Voone's Vice Grips
    LBIS:AddItem(specPreRaid, "21278", LBIS.L["Hands"], "Alt") --Stormshroud Gloves
    LBIS:AddItem(specPreRaid, "18349", LBIS.L["Hands"], "Alt") --Gauntlets of Accuracy
    LBIS:AddItem(specPreRaid, "12632", LBIS.L["Hands"], "Alt") --Storm Gauntlets
    LBIS:AddItem(specPreRaid, "272099", LBIS.L["Hands"], "Alt") --Raider Gloves
    LBIS:AddItem(specPreRaid, "271948", LBIS.L["Hands"], "Alt") --Theramore Gloves
    LBIS:AddItem(specPreRaid, "18368", LBIS.L["Hands"], "Alt") --Gordok's Gloves
    LBIS:AddItem(specPreRaid, "22410", LBIS.L["Hands"], "Alt") --Gauntlets of Deftness
    LBIS:AddItem(specPreRaid, "13258", LBIS.L["Hands"], "Alt") --Slaghide Gauntlets
    LBIS:AddItem(specPreRaid, "272397", LBIS.L["Waist"], "BIS") --Ranger's Belt
    LBIS:AddItem(specPreRaid, "18393", LBIS.L["Waist"], "Alt") --Warpwood Binding
    LBIS:AddItem(specPreRaid, "20150", LBIS.L["Waist"], "Alt") --Defiler's Chain Girdle
    LBIS:AddItem(specPreRaid, "20043", LBIS.L["Waist"], "Alt") --Highlander's Chain Girdle
    LBIS:AddItem(specPreRaid, "22325", LBIS.L["Waist"], "Alt") --Belt of the Trickster
    LBIS:AddItem(specPreRaid, "22232", LBIS.L["Waist"], "Alt") --Marksman's Girdle
    LBIS:AddItem(specPreRaid, "15062", LBIS.L["Legs"], "BIS") --Devilsaur Leggings
    LBIS:AddItem(specPreRaid, "18736", LBIS.L["Legs"], "Alt") --Plaguehound Leggings
    LBIS:AddItem(specPreRaid, "12963", LBIS.L["Legs"], "Alt") --Blademaster Leggings
    LBIS:AddItem(specPreRaid, "276746", LBIS.L["Legs"], "Alt") --Defias Enforcer's Legguards
    LBIS:AddItem(specPreRaid, "18524", LBIS.L["Legs"], "Alt") --Leggings of Destruction
    LBIS:AddItem(specPreRaid, "12903", LBIS.L["Legs"], "Alt") --Legguards of the Chromatic Defier
    LBIS:AddItem(specPreRaid, "16678", LBIS.L["Legs"], "Alt") --Beaststalker's Pants
    LBIS:AddItem(specPreRaid, "226882", LBIS.L["Legs"], "Alt") --Beastmaster's Pants
    LBIS:AddItem(specPreRaid, "22061", LBIS.L["Feet"], "BIS") --Beastmaster's Boots
    LBIS:AddItem(specPreRaid, "13967", LBIS.L["Feet"], "Alt") --Windreaver Greaves
    LBIS:AddItem(specPreRaid, "14616", LBIS.L["Feet"], "Alt") --Bloodmail Boots
    LBIS:AddItem(specPreRaid, "280078", LBIS.L["Feet"], "Alt") --Apprentice's Protective Treads
    LBIS:AddItem(specPreRaid, "275618", LBIS.L["Feet"], "Alt") --Scalegut Treaders
    LBIS:AddItem(specPreRaid, "16711", LBIS.L["Feet"], "Alt") --Shadowcraft Boots
    LBIS:AddItem(specPreRaid, "18506", LBIS.L["Feet"], "Alt") --Mongoose Boots
    LBIS:AddItem(specPreRaid, "16675", LBIS.L["Feet"], "Alt") --Beaststalker's Boots
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "13098", LBIS.L["Ring"], "BIS") --Painweaver Band
    LBIS:AddItem(specPreRaid, "22326", LBIS.L["Ring"], "Alt") --Amalgam's Band
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "Alt") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "272406", LBIS.L["Ring"], "Alt") --Channeler's Ring
    LBIS:AddItem(specPreRaid, "17713", LBIS.L["Ring"], "Alt") --Blackstone Ring
    LBIS:AddItem(specPreRaid, "18500", LBIS.L["Ring"], "Alt") --Tarnished Elven Ring
    LBIS:AddItem(specPreRaid, "18314", LBIS.L["Ring"], "Alt") --Ring of Demonic Guile
    LBIS:AddItem(specPreRaid, "260217", LBIS.L["Ring"], "Alt") --Eagle's Head Signet
    LBIS:AddItem(specPreRaid, "12017", LBIS.L["Ring"], "Alt") --Prismatic Band
    LBIS:AddItem(specPreRaid, "11980", LBIS.L["Ring"], "Alt") --Opal Ring
    LBIS:AddItem(specPreRaid, "18701", LBIS.L["Ring"], "Alt") --Innervating Band
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "BIS") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "272437", LBIS.L["Trinket"], "Alt") --Adaptive Combat Assistant
    LBIS:AddItem(specPreRaid, "19120", LBIS.L["Trinket"], "Alt") --Rune of the Guard Captain
    LBIS:AddItem(specPreRaid, "11815", LBIS.L["Trinket"], "Alt") --Hand of Justice
    LBIS:AddItem(specPreRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specPreRaid, "260205", LBIS.L["Trinket"], "Alt") --Highborne Research Tablet
    LBIS:AddItem(specPreRaid, "280071", LBIS.L["Trinket"], "Alt") --Flamebreak Talisman
    LBIS:AddItem(specPreRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specPreRaid, "19289", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Maelstrom
    LBIS:AddItem(specPreRaid, "1728", LBIS.L["Main Hand"], "BIS") --Teebu's Blazing Longsword
    LBIS:AddItem(specPreRaid, "6622", LBIS.L["Main Hand"], "Alt") --Sword of Zeal
    LBIS:AddItem(specPreRaid, "12940", LBIS.L["Main Hand"], "Alt") --Dal'Rend's Sacred Charge
    LBIS:AddItem(specPreRaid, "2244", LBIS.L["Main Hand"], "Alt") --Krol Blade
    LBIS:AddItem(specPreRaid, "811", LBIS.L["Main Hand"], "Alt") --Axe of the Deep Woods
    LBIS:AddItem(specPreRaid, "250618", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Bagh Nakh
    LBIS:AddItem(specPreRaid, "10847", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Dragon's Call
    LBIS:AddItem(specPreRaid, "19103", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Frostbite
    LBIS:AddItem(specPreRaid, "18392", LBIS.L["Off Hand"], "BIS") --Distracting Dagger
    LBIS:AddItem(specPreRaid, "14555", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Alcor's Sunrazor
    LBIS:AddItem(specPreRaid, "13368", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Bonescraper
    LBIS:AddItem(specPreRaid, "14024", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Frightalon
    LBIS:AddItem(specPreRaid, "22317", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Lefty's Brass Knuckle
    LBIS:AddItem(specPreRaid, "6660", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Julie's Dagger
    LBIS:AddItem(specPreRaid, "12590", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Felstriker
    LBIS:AddItem(specPreRaid, "286613", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --King Mosh's Tooth
    LBIS:AddItem(specPreRaid, "13285", LBIS.L["Two Hand"], "BIS") --The Blackrock Slicer
    LBIS:AddItem(specPreRaid, "12784", LBIS.L["Two Hand"], "Alt") --Arcanite Reaper
    LBIS:AddItem(specPreRaid, "13348", LBIS.L["Two Hand"], "Alt") --Demonshear
    LBIS:AddItem(specPreRaid, "11931", LBIS.L["Two Hand"], "Alt") --Dreadforge Retaliator
    LBIS:AddItem(specPreRaid, "22314", LBIS.L["Two Hand"], "Alt") --Huntsman's Harpoon
    LBIS:AddItem(specPreRaid, "19106", LBIS.L["Two Hand"], "Alt") --Ice Barbed Spear
    LBIS:AddItem(specPreRaid, "18323", LBIS.L["Ranged"], "BIS") --Satyr's Bow
    LBIS:AddItem(specPreRaid, "12651", LBIS.L["Ranged"], "Alt") --Blackcrow
    LBIS:AddItem(specPreRaid, "280020", LBIS.L["Ranged"], "Alt") --Deep Jungle Rifle
    LBIS:AddItem(specPreRaid, "18680", LBIS.L["Ranged"], "Alt") --Ancient Bone Bow
    LBIS:AddItem(specPreRaid, "280083", LBIS.L["Ranged"], "Alt") --Truesight Rifle
    LBIS:AddItem(specPreRaid, "287026", LBIS.L["Ranged"], "Alt") --Escape Plan
    LBIS:AddItem(specPreRaid, "19107", LBIS.L["Ranged"], "BIS") --Bloodseeker
    LBIS:AddItem(specPreRaid, "13040", LBIS.L["Ranged"], "Alt") --Heartseeking Crossbow
    LBIS:AddItem(specPreRaid, "18738", LBIS.L["Ranged"], "Alt") --Carapace Spine Crossbow
end
