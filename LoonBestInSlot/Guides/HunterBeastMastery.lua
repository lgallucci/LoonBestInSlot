function LBIS:LoadHunterBeastMastery()
    local spec0 = LBIS:RegisterSpec(LBIS.L["Hunter"], LBIS.L["Beast Mastery"], "0", "https://www.wowhead.com/forever/guide/classes/hunter/beast-mastery/bis-gear")

    LBIS:AddEnchant(spec0, "27837", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Agility
    LBIS:AddEnchant(spec0, "12460", LBIS.L["Ranged"]) --Sniper Scope
    LBIS:AddEnchant(spec0, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(spec0, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(spec0, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(spec0, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(spec0, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(spec0, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(spec0, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility

    LBIS:AddItem(spec0, "252605", LBIS.L["Head"], "BIS") --Black Dragonscale Helm
    LBIS:AddItem(spec0, "18421", LBIS.L["Head"], "Alt") --Backwood Helm
    LBIS:AddItem(spec0, "226887", LBIS.L["Head"], "Alt") --Beastmaster's Cap
    LBIS:AddItem(spec0, "280019", LBIS.L["Head"], "Alt") --Dinofrill Casque
    LBIS:AddItem(spec0, "15439", LBIS.L["Head"], "Alt") --Supreme Crown
    LBIS:AddItem(spec0, "15684", LBIS.L["Head"], "Alt") --Triumphant Skullcap
    LBIS:AddItem(spec0, "271956", LBIS.L["Shoulder"], "BIS") --Theramore Epaulets
    LBIS:AddItem(spec0, "272106", LBIS.L["Shoulder"], "BIS") --Darkspear Epaulets
    LBIS:AddItem(spec0, "18742", LBIS.L["Shoulder"], "Alt") --Stratholme Militia Shoulderguard
    LBIS:AddItem(spec0, "18686", LBIS.L["Shoulder"], "Alt") --Bone Golem Shoulders
    LBIS:AddItem(spec0, "13116", LBIS.L["Shoulder"], "Alt") --Spaulders of the Unseen
    LBIS:AddItem(spec0, "13358", LBIS.L["Shoulder"], "Alt") --Wyrmtongue Shoulders
    LBIS:AddItem(spec0, "13340", LBIS.L["Back"], "BIS") --Cape of the Black Baron
    LBIS:AddItem(spec0, "18496", LBIS.L["Back"], "Alt") --Heliotrope Cloak
    LBIS:AddItem(spec0, "18511", LBIS.L["Back"], "Alt") --Shifting Cloak
    LBIS:AddItem(spec0, "22269", LBIS.L["Back"], "Alt") --Shadow Prowler's Cloak
    LBIS:AddItem(spec0, "13122", LBIS.L["Back"], "Alt") --Dark Phantom Cape
    LBIS:AddItem(spec0, "15437", LBIS.L["Back"], "Alt") --Supreme Cape
    LBIS:AddItem(spec0, "12552", LBIS.L["Back"], "Alt") --Blisterbane Wrap
    LBIS:AddItem(spec0, "252483", LBIS.L["Chest"], "BIS") --Dawn Armor
    LBIS:AddItem(spec0, "226886", LBIS.L["Chest"], "Alt") --Beastmaster's Tunic
    LBIS:AddItem(spec0, "18530", LBIS.L["Chest"], "Alt") --Ogre Forged Hauberk
    LBIS:AddItem(spec0, "16721", LBIS.L["Chest"], "Alt") --Shadowcraft Tunic
    LBIS:AddItem(spec0, "11726", LBIS.L["Chest"], "Alt") --Savage Gladiator Chain
    LBIS:AddItem(spec0, "10784", LBIS.L["Chest"], "Alt") --Atal'ai Breastplate
    LBIS:AddItem(spec0, "280084", LBIS.L["Chest"], "Alt") --Furbolg Rib Protector
    LBIS:AddItem(spec0, "15063", LBIS.L["Hands"], "BIS") --Devilsaur Gauntlets
    LBIS:AddItem(spec0, "18349", LBIS.L["Hands"], "Alt") --Gauntlets of Accuracy
    LBIS:AddItem(spec0, "18368", LBIS.L["Hands"], "Alt") --Gordok's Gloves
    LBIS:AddItem(spec0, "271948", LBIS.L["Hands"], "Alt") --Theramore Gloves
    LBIS:AddItem(spec0, "272099", LBIS.L["Hands"], "Alt") --Raider Gloves
    LBIS:AddItem(spec0, "13963", LBIS.L["Hands"], "Alt") --Voone's Vice Grips
    LBIS:AddItem(spec0, "226883", LBIS.L["Hands"], "Alt") --Beastmaster's Gauntlets
    LBIS:AddItem(spec0, "21278", LBIS.L["Hands"], "Alt") --Stormshroud Gloves
    LBIS:AddItem(spec0, "22232", LBIS.L["Waist"], "BIS") --Marksman's Girdle
    LBIS:AddItem(spec0, "272397", LBIS.L["Waist"], "Alt") --Ranger's Belt
    LBIS:AddItem(spec0, "22207", LBIS.L["Waist"], "Alt") --Sash of the Grand Hunt
    LBIS:AddItem(spec0, "18393", LBIS.L["Waist"], "Alt") --Warpwood Binding
    LBIS:AddItem(spec0, "20043", LBIS.L["Waist"], "Alt") --Highlander's Chain Girdle
    LBIS:AddItem(spec0, "20150", LBIS.L["Waist"], "Alt") --Defiler's Chain Girdle
    LBIS:AddItem(spec0, "22325", LBIS.L["Waist"], "Alt") --Belt of the Trickster
    LBIS:AddItem(spec0, "15062", LBIS.L["Legs"], "BIS") --Devilsaur Leggings
    LBIS:AddItem(spec0, "18736", LBIS.L["Legs"], "Alt") --Plaguehound Leggings
    LBIS:AddItem(spec0, "17754", LBIS.L["Legs"], "Alt") --Infernal Trickster Leggings
    LBIS:AddItem(spec0, "12903", LBIS.L["Legs"], "Alt") --Legguards of the Chromatic Defier
    LBIS:AddItem(spec0, "226882", LBIS.L["Legs"], "Alt") --Beastmaster's Pants
    LBIS:AddItem(spec0, "18524", LBIS.L["Legs"], "Alt") --Leggings of Destruction
    LBIS:AddItem(spec0, "226881", LBIS.L["Feet"], "BIS") --Beastmaster's Treads
    LBIS:AddItem(spec0, "280078", LBIS.L["Feet"], "Alt") --Apprentice's Protective Treads
    LBIS:AddItem(spec0, "13402", LBIS.L["Feet"], "Alt") --Timmy's Galoshes
    LBIS:AddItem(spec0, "16675", LBIS.L["Feet"], "Alt") --Beaststalker's Boots
    LBIS:AddItem(spec0, "18506", LBIS.L["Feet"], "Alt") --Mongoose Boots
    LBIS:AddItem(spec0, "11627", LBIS.L["Feet"], "Alt") --Fleetfoot Greaves
    LBIS:AddItem(spec0, "13967", LBIS.L["Feet"], "Alt") --Windreaver Greaves
    LBIS:AddItem(spec0, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(spec0, "272408", LBIS.L["Ring"], "BIS") --Cutthroat's Signet
    LBIS:AddItem(spec0, "18500", LBIS.L["Ring"], "Alt") --Tarnished Elven Ring
    LBIS:AddItem(spec0, "17713", LBIS.L["Ring"], "Alt") --Blackstone Ring
    LBIS:AddItem(spec0, "272406", LBIS.L["Ring"], "Alt") --Channeler's Ring
    LBIS:AddItem(spec0, "260217", LBIS.L["Ring"], "Alt") --Eagle's Head Signet
    LBIS:AddItem(spec0, "13098", LBIS.L["Ring"], "Alt") --Painweaver Band
    LBIS:AddItem(spec0, "12017", LBIS.L["Ring"], "Alt") --Prismatic Band
    LBIS:AddItem(spec0, "11980", LBIS.L["Ring"], "Alt") --Opal Ring
    LBIS:AddItem(spec0, "13965", LBIS.L["Trinket"], "BIS") --Blackhand's Breadth
    LBIS:AddItem(spec0, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(spec0, "260205", LBIS.L["Trinket"], "Alt") --Highborne Research Tablet
    LBIS:AddItem(spec0, "280071", LBIS.L["Trinket"], "Alt") --Flamebreak Talisman
    LBIS:AddItem(spec0, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(spec0, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(spec0, "18473", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(spec0, "280021", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Tooth of the Matriarch
    LBIS:AddItem(spec0, "2163", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Shadowblade
    LBIS:AddItem(spec0, "286613", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --King Mosh's Tooth
    LBIS:AddItem(spec0, "12783", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Heartseeker
    LBIS:AddItem(spec0, "250618", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Bagh Nakh
    LBIS:AddItem(spec0, "12527", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Ribsplitter
    LBIS:AddItem(spec0, "250619", LBIS.L["Two Hand"], "BIS") --Legionite Glaive
    LBIS:AddItem(spec0, "279910", LBIS.L["Two Hand"], "Alt") --Beastslayer's Trident
    LBIS:AddItem(spec0, "274419", LBIS.L["Two Hand"], "Alt") --Bear Poking Stick
    LBIS:AddItem(spec0, "22314", LBIS.L["Two Hand"], "Alt") --Huntsman's Harpoon
    LBIS:AddItem(spec0, "18520", LBIS.L["Two Hand"], "Alt") --Barbarous Blade
    LBIS:AddItem(spec0, "18725", LBIS.L["Two Hand"], "Alt") --Peacemaker
    LBIS:AddItem(spec0, "19107", LBIS.L["Ranged"], "BIS") --Bloodseeker
    LBIS:AddItem(spec0, "13023", LBIS.L["Ranged"], "BIS") --Eaglehorn Long Bow
    LBIS:AddItem(spec0, "15296", LBIS.L["Ranged"], "Alt") --Hawkeye Bow
    LBIS:AddItem(spec0, "280020", LBIS.L["Ranged"], "Alt") --Deep Jungle Rifle
    LBIS:AddItem(spec0, "2099", LBIS.L["Ranged"], "Alt") --Dwarven Hand Cannon
    LBIS:AddItem(spec0, "12653", LBIS.L["Ranged"], "Alt") --Riphook
    LBIS:AddItem(spec0, "18680", LBIS.L["Ranged"], "Alt") --Ancient Bone Bow
end
