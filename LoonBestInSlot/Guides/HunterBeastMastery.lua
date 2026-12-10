function LBIS:LoadHunterBeastMastery()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Hunter"], LBIS.L["Beast Mastery"], "PreRaid", "https://www.wowhead.com/forever/guide/classes/hunter/beast-mastery/bis-gear")

    LBIS:AddEnchant(specPreRaid, "27837", LBIS.L["Two Hand"]) --Enchant 2H Weapon - Agility
    LBIS:AddEnchant(specPreRaid, "12460", LBIS.L["Ranged"]) --Sniper Scope
    LBIS:AddEnchant(specPreRaid, "22840", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Arcanum of Rapidity
    LBIS:AddEnchant(specPreRaid, "1249059", LBIS.L["Neck"]) --Enchant Necklace - Agility
    LBIS:AddEnchant(specPreRaid, "1219587", LBIS.L["Back"]) --Enchant Cloak - Agility
    LBIS:AddEnchant(specPreRaid, "20025", LBIS.L["Chest"]) --Enchant Chest - Greater Stats
    LBIS:AddEnchant(specPreRaid, "1248599", LBIS.L["Wrist"]) --Enchant Bracer - Superior Agility
    LBIS:AddEnchant(specPreRaid, "20012", LBIS.L["Hands"]) --Enchant Gloves - Greater Agility
    LBIS:AddEnchant(specPreRaid, "20023", LBIS.L["Feet"]) --Enchant Boots - Greater Agility

    LBIS:AddItem(specPreRaid, "252605", LBIS.L["Head"], "BIS") --Black Dragonscale Helm
    LBIS:AddItem(specPreRaid, "18421", LBIS.L["Head"], "Alt") --Backwood Helm
    LBIS:AddItem(specPreRaid, "226887", LBIS.L["Head"], "Alt") --Beastmaster's Cap
    LBIS:AddItem(specPreRaid, "280019", LBIS.L["Head"], "Alt") --Dinofrill Casque
    LBIS:AddItem(specPreRaid, "15439", LBIS.L["Head"], "Alt") --Supreme Crown
    LBIS:AddItem(specPreRaid, "15684", LBIS.L["Head"], "Alt") --Triumphant Skullcap
    LBIS:AddItem(specPreRaid, "271956", LBIS.L["Shoulder"], "BIS") --Theramore Epaulets
    LBIS:AddItem(specPreRaid, "272106", LBIS.L["Shoulder"], "BIS") --Darkspear Epaulets
    LBIS:AddItem(specPreRaid, "18742", LBIS.L["Shoulder"], "Alt") --Stratholme Militia Shoulderguard
    LBIS:AddItem(specPreRaid, "18686", LBIS.L["Shoulder"], "Alt") --Bone Golem Shoulders
    LBIS:AddItem(specPreRaid, "13116", LBIS.L["Shoulder"], "Alt") --Spaulders of the Unseen
    LBIS:AddItem(specPreRaid, "13358", LBIS.L["Shoulder"], "Alt") --Wyrmtongue Shoulders
    LBIS:AddItem(specPreRaid, "13340", LBIS.L["Back"], "BIS") --Cape of the Black Baron
    LBIS:AddItem(specPreRaid, "18496", LBIS.L["Back"], "Alt") --Heliotrope Cloak
    LBIS:AddItem(specPreRaid, "18511", LBIS.L["Back"], "Alt") --Shifting Cloak
    LBIS:AddItem(specPreRaid, "22269", LBIS.L["Back"], "Alt") --Shadow Prowler's Cloak
    LBIS:AddItem(specPreRaid, "13122", LBIS.L["Back"], "Alt") --Dark Phantom Cape
    LBIS:AddItem(specPreRaid, "15437", LBIS.L["Back"], "Alt") --Supreme Cape
    LBIS:AddItem(specPreRaid, "12552", LBIS.L["Back"], "Alt") --Blisterbane Wrap
    LBIS:AddItem(specPreRaid, "252483", LBIS.L["Chest"], "BIS") --Dawn Armor
    LBIS:AddItem(specPreRaid, "226886", LBIS.L["Chest"], "Alt") --Beastmaster's Tunic
    LBIS:AddItem(specPreRaid, "18530", LBIS.L["Chest"], "Alt") --Ogre Forged Hauberk
    LBIS:AddItem(specPreRaid, "16721", LBIS.L["Chest"], "Alt") --Shadowcraft Tunic
    LBIS:AddItem(specPreRaid, "11726", LBIS.L["Chest"], "Alt") --Savage Gladiator Chain
    LBIS:AddItem(specPreRaid, "10784", LBIS.L["Chest"], "Alt") --Atal'ai Breastplate
    LBIS:AddItem(specPreRaid, "280084", LBIS.L["Chest"], "Alt") --Furbolg Rib Protector
    LBIS:AddItem(specPreRaid, "15063", LBIS.L["Hands"], "BIS") --Devilsaur Gauntlets
    LBIS:AddItem(specPreRaid, "18349", LBIS.L["Hands"], "Alt") --Gauntlets of Accuracy
    LBIS:AddItem(specPreRaid, "18368", LBIS.L["Hands"], "Alt") --Gordok's Gloves
    LBIS:AddItem(specPreRaid, "271948", LBIS.L["Hands"], "Alt") --Theramore Gloves
    LBIS:AddItem(specPreRaid, "272099", LBIS.L["Hands"], "Alt") --Raider Gloves
    LBIS:AddItem(specPreRaid, "13963", LBIS.L["Hands"], "Alt") --Voone's Vice Grips
    LBIS:AddItem(specPreRaid, "226883", LBIS.L["Hands"], "Alt") --Beastmaster's Gauntlets
    LBIS:AddItem(specPreRaid, "21278", LBIS.L["Hands"], "Alt") --Stormshroud Gloves
    LBIS:AddItem(specPreRaid, "22232", LBIS.L["Waist"], "BIS") --Marksman's Girdle
    LBIS:AddItem(specPreRaid, "272397", LBIS.L["Waist"], "Alt") --Ranger's Belt
    LBIS:AddItem(specPreRaid, "22207", LBIS.L["Waist"], "Alt") --Sash of the Grand Hunt
    LBIS:AddItem(specPreRaid, "18393", LBIS.L["Waist"], "Alt") --Warpwood Binding
    LBIS:AddItem(specPreRaid, "20043", LBIS.L["Waist"], "Alt") --Highlander's Chain Girdle
    LBIS:AddItem(specPreRaid, "20150", LBIS.L["Waist"], "Alt") --Defiler's Chain Girdle
    LBIS:AddItem(specPreRaid, "22325", LBIS.L["Waist"], "Alt") --Belt of the Trickster
    LBIS:AddItem(specPreRaid, "15062", LBIS.L["Legs"], "BIS") --Devilsaur Leggings
    LBIS:AddItem(specPreRaid, "18736", LBIS.L["Legs"], "Alt") --Plaguehound Leggings
    LBIS:AddItem(specPreRaid, "17754", LBIS.L["Legs"], "Alt") --Infernal Trickster Leggings
    LBIS:AddItem(specPreRaid, "12903", LBIS.L["Legs"], "Alt") --Legguards of the Chromatic Defier
    LBIS:AddItem(specPreRaid, "226882", LBIS.L["Legs"], "Alt") --Beastmaster's Pants
    LBIS:AddItem(specPreRaid, "18524", LBIS.L["Legs"], "Alt") --Leggings of Destruction
    LBIS:AddItem(specPreRaid, "226881", LBIS.L["Feet"], "BIS") --Beastmaster's Treads
    LBIS:AddItem(specPreRaid, "280078", LBIS.L["Feet"], "Alt") --Apprentice's Protective Treads
    LBIS:AddItem(specPreRaid, "13402", LBIS.L["Feet"], "Alt") --Timmy's Galoshes
    LBIS:AddItem(specPreRaid, "16675", LBIS.L["Feet"], "Alt") --Beaststalker's Boots
    LBIS:AddItem(specPreRaid, "18506", LBIS.L["Feet"], "Alt") --Mongoose Boots
    LBIS:AddItem(specPreRaid, "11627", LBIS.L["Feet"], "Alt") --Fleetfoot Greaves
    LBIS:AddItem(specPreRaid, "13967", LBIS.L["Feet"], "Alt") --Windreaver Greaves
    LBIS:AddItem(specPreRaid, "19325", LBIS.L["Ring"], "BIS") --Don Julio's Band
    LBIS:AddItem(specPreRaid, "272408", LBIS.L["Ring"], "BIS") --Cutthroat's Signet
    LBIS:AddItem(specPreRaid, "18500", LBIS.L["Ring"], "Alt") --Tarnished Elven Ring
    LBIS:AddItem(specPreRaid, "17713", LBIS.L["Ring"], "Alt") --Blackstone Ring
    LBIS:AddItem(specPreRaid, "272406", LBIS.L["Ring"], "Alt") --Channeler's Ring
    LBIS:AddItem(specPreRaid, "260217", LBIS.L["Ring"], "Alt") --Eagle's Head Signet
    LBIS:AddItem(specPreRaid, "13098", LBIS.L["Ring"], "Alt") --Painweaver Band
    LBIS:AddItem(specPreRaid, "12017", LBIS.L["Ring"], "Alt") --Prismatic Band
    LBIS:AddItem(specPreRaid, "11980", LBIS.L["Ring"], "Alt") --Opal Ring
    LBIS:AddItem(specPreRaid, "13965", LBIS.L["Trinket"], "BIS") --Blackhand's Breadth
    LBIS:AddItem(specPreRaid, "22321", LBIS.L["Trinket"], "BIS") --Heart of Wyrmthalak
    LBIS:AddItem(specPreRaid, "260205", LBIS.L["Trinket"], "Alt") --Highborne Research Tablet
    LBIS:AddItem(specPreRaid, "280071", LBIS.L["Trinket"], "Alt") --Flamebreak Talisman
    LBIS:AddItem(specPreRaid, "280065", LBIS.L["Trinket"], "Alt") --Behemoth Bones
    LBIS:AddItem(specPreRaid, "18537", LBIS.L["Trinket"], "Alt") --Counterattack Lodestone
    LBIS:AddItem(specPreRaid, "18473", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specPreRaid, "280021", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Tooth of the Matriarch
    LBIS:AddItem(specPreRaid, "2163", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Shadowblade
    LBIS:AddItem(specPreRaid, "286613", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --King Mosh's Tooth
    LBIS:AddItem(specPreRaid, "12783", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Heartseeker
    LBIS:AddItem(specPreRaid, "250618", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Bagh Nakh
    LBIS:AddItem(specPreRaid, "12527", LBIS.L["Main Hand"].."~"..LBIS.L["Off Hand"], "Alt") --Ribsplitter
    LBIS:AddItem(specPreRaid, "250619", LBIS.L["Two Hand"], "BIS") --Legionite Glaive
    LBIS:AddItem(specPreRaid, "279910", LBIS.L["Two Hand"], "Alt") --Beastslayer's Trident
    LBIS:AddItem(specPreRaid, "274419", LBIS.L["Two Hand"], "Alt") --Bear Poking Stick
    LBIS:AddItem(specPreRaid, "22314", LBIS.L["Two Hand"], "Alt") --Huntsman's Harpoon
    LBIS:AddItem(specPreRaid, "18520", LBIS.L["Two Hand"], "Alt") --Barbarous Blade
    LBIS:AddItem(specPreRaid, "18725", LBIS.L["Two Hand"], "Alt") --Peacemaker
    LBIS:AddItem(specPreRaid, "19107", LBIS.L["Ranged"], "BIS") --Bloodseeker
    LBIS:AddItem(specPreRaid, "13023", LBIS.L["Ranged"], "BIS") --Eaglehorn Long Bow
    LBIS:AddItem(specPreRaid, "15296", LBIS.L["Ranged"], "Alt") --Hawkeye Bow
    LBIS:AddItem(specPreRaid, "280020", LBIS.L["Ranged"], "Alt") --Deep Jungle Rifle
    LBIS:AddItem(specPreRaid, "2099", LBIS.L["Ranged"], "Alt") --Dwarven Hand Cannon
    LBIS:AddItem(specPreRaid, "12653", LBIS.L["Ranged"], "Alt") --Riphook
    LBIS:AddItem(specPreRaid, "18680", LBIS.L["Ranged"], "Alt") --Ancient Bone Bow
end
