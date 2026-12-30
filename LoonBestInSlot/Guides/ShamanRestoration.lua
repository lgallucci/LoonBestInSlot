function LBIS:LoadShamanRestoration()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Shaman"], LBIS.L["Restoration"], LBIS.L["PreRaid"])
    local specRaid = LBIS:RegisterSpec(LBIS.L["Shaman"], LBIS.L["Restoration"], LBIS.L["Raid"])

    LBIS:AddEnchant(specPreRaid, "15404", LBIS.L["Head"]) --Lesser Arcanum of Voracity (+8 Intellect)
    LBIS:AddEnchant(specPreRaid, "20028", LBIS.L["Chest"]) --Enchant Chest - Major Intellect
    LBIS:AddEnchant(specPreRaid, "23802", LBIS.L["Wrist"]) --Enchant Bracer - Healing Power
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Hands"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "22844", LBIS.L["Legs"]) --Arcanum of Focus
    LBIS:AddEnchant(specPreRaid, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(specPreRaid, "1248636", LBIS.L["Main Hand"]) --Enchant 2H Weapon - Mighty Healing Power
    LBIS:AddEnchant(specRaid, "15404", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Intellect)
    LBIS:AddEnchant(specRaid, "20028", LBIS.L["Chest"]) --Enchant Chest - Major Intellect
    LBIS:AddEnchant(specRaid, "23802", LBIS.L["Wrist"]) --Enchant Bracer - Healing Power
    LBIS:AddEnchant(specRaid, "1254770", LBIS.L["Hands"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specRaid, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(specRaid, "1248805", LBIS.L["Main Hand"]) --Enchant Weapon - Revelation
    LBIS:AddEnchant(specRaid, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom

    LBIS:AddItem(specPreRaid, "12960", LBIS.L["Head"], "BIS") --Tribal War Feathers
    LBIS:AddItem(specPreRaid, "254137", LBIS.L["Head"], "Alt") --Earthenweave Crown
    LBIS:AddItem(specPreRaid, "13102", LBIS.L["Head"], "Alt") --Cassandra's Grace
    LBIS:AddItem(specPreRaid, "18727", LBIS.L["Head"], "Alt") --Crimson Felt Hat
    LBIS:AddItem(specPreRaid, "16693", LBIS.L["Head"], "Alt") --Devout Crown
    LBIS:AddItem(specPreRaid, "9534", LBIS.L["Head"], "Alt") --Engineer's Guild Headpiece
    LBIS:AddItem(specPreRaid, "16718", LBIS.L["Shoulder"], "BIS") --Wildheart Spaulders
    LBIS:AddItem(specPreRaid, "272957", LBIS.L["Shoulder"], "Alt") --Theramore Shoulderguards
    LBIS:AddItem(specPreRaid, "272958", LBIS.L["Shoulder"], "Alt") --Darkspear Shoulderguards
    LBIS:AddItem(specPreRaid, "22234", LBIS.L["Shoulder"], "Alt") --Mantle of Lost Hope
    LBIS:AddItem(specPreRaid, "227011", LBIS.L["Shoulder"], "Alt") --Mantle of The Five Thunders
    LBIS:AddItem(specPreRaid, "15067", LBIS.L["Shoulder"], "Alt") --Ironfeather Shoulders
    LBIS:AddItem(specPreRaid, "18510", LBIS.L["Back"], "BIS") --Hide of the Wild
    LBIS:AddItem(specPreRaid, "272413", LBIS.L["Back"], "Alt") --Drape of Recovery
    LBIS:AddItem(specPreRaid, "18389", LBIS.L["Back"], "Alt") --Cloak of the Cosmos
    LBIS:AddItem(specPreRaid, "19526", LBIS.L["Back"], "Alt") --Battle Healer's Cloak
    LBIS:AddItem(specPreRaid, "19530", LBIS.L["Back"], "Alt") --Caretaker's Cape
    LBIS:AddItem(specPreRaid, "274613", LBIS.L["Back"], "Alt") --Priestess Cloak
    LBIS:AddItem(specPreRaid, "13346", LBIS.L["Chest"], "BIS") --Robes of the Exalted
    LBIS:AddItem(specPreRaid, "12462", LBIS.L["Chest"], "Alt") --Embrace of the Wind Serpent
    LBIS:AddItem(specPreRaid, "10020", LBIS.L["Chest"], "Alt") --Stormcloth Vest
    LBIS:AddItem(specPreRaid, "940", LBIS.L["Chest"], "Alt") --Robes of Insight
    LBIS:AddItem(specPreRaid, "14138", LBIS.L["Chest"], "Alt") --Mooncloth Vest
    LBIS:AddItem(specPreRaid, "15047", LBIS.L["Chest"], "Alt") --Red Dragonscale Breastplate
    LBIS:AddItem(specPreRaid, "13969", LBIS.L["Wrist"], "BIS") --Loomguard Armbraces
    LBIS:AddItem(specPreRaid, "18525", LBIS.L["Wrist"], "Alt") --Bracers of Prosperity
    LBIS:AddItem(specPreRaid, "19595", LBIS.L["Wrist"], "Alt") --Dryad's Wrist Bindings
    LBIS:AddItem(specPreRaid, "227009", LBIS.L["Wrist"], "Alt") --Bracers of The Five Thunders
    LBIS:AddItem(specPreRaid, "12626", LBIS.L["Wrist"], "Alt") --Funeral Cuffs
    LBIS:AddItem(specPreRaid, "13208", LBIS.L["Wrist"], "Alt") --Bleak Howler Armguards
    LBIS:AddItem(specPreRaid, "18527", LBIS.L["Hands"], "BIS") --Harmonious Gauntlets
    LBIS:AddItem(specPreRaid, "12554", LBIS.L["Hands"], "Alt") --Hands of the Exalted Herald
    LBIS:AddItem(specPreRaid, "271945", LBIS.L["Hands"], "Alt") --Theramore Handwraps
    LBIS:AddItem(specPreRaid, "272097", LBIS.L["Hands"], "Alt") --Raider Handwraps
    LBIS:AddItem(specPreRaid, "252551", LBIS.L["Hands"], "Alt") --Mender's Leather Gauntlets
    LBIS:AddItem(specPreRaid, "252587", LBIS.L["Hands"], "Alt") --Mender's Mail Gauntlets
    LBIS:AddItem(specPreRaid, "18391", LBIS.L["Waist"], "BIS") --Eyestalk Cord
    LBIS:AddItem(specPreRaid, "18327", LBIS.L["Waist"], "Alt") --Whipvine Cord
    LBIS:AddItem(specPreRaid, "252477", LBIS.L["Waist"], "Alt") --Mender's Leather Waistguard
    LBIS:AddItem(specPreRaid, "252591", LBIS.L["Waist"], "Alt") --Mender's Mail Belt
    LBIS:AddItem(specPreRaid, "227010", LBIS.L["Waist"], "Alt") --Sash of The Five Thunders
    LBIS:AddItem(specPreRaid, "11783", LBIS.L["Waist"], "Alt") --Chillsteel Girdle
    LBIS:AddItem(specPreRaid, "18386", LBIS.L["Legs"], "BIS") --Padre's Trousers
    LBIS:AddItem(specPreRaid, "12945", LBIS.L["Legs"], "Alt") --Legplates of the Chromatic Defier
    LBIS:AddItem(specPreRaid, "12756", LBIS.L["Legs"], "Alt") --Leggings of Arcana
    LBIS:AddItem(specPreRaid, "227012", LBIS.L["Legs"], "Alt") --Leggings of The Five Thunders
    LBIS:AddItem(specPreRaid, "18682", LBIS.L["Legs"], "Alt") --Ghoul Skin Leggings
    LBIS:AddItem(specPreRaid, "16694", LBIS.L["Legs"], "Alt") --Devout Skirt
    LBIS:AddItem(specPreRaid, "18507", LBIS.L["Feet"], "BIS") --Boots of the Full Moon
    LBIS:AddItem(specPreRaid, "13282", LBIS.L["Feet"], "Alt") --Ogreseer Tower Boots
    LBIS:AddItem(specPreRaid, "15802", LBIS.L["Feet"], "Alt") --Mooncloth Boots
    LBIS:AddItem(specPreRaid, "22247", LBIS.L["Feet"], "Alt") --Faith Healer's Boots
    LBIS:AddItem(specPreRaid, "227007", LBIS.L["Feet"], "Alt") --Slippers of The Five Thunders
    LBIS:AddItem(specPreRaid, "227015", LBIS.L["Feet"], "Alt") --Greaves of The Five Thunders
    LBIS:AddItem(specPreRaid, "13141", LBIS.L["Neck"], "BIS") --Tooth of Gnarr
    LBIS:AddItem(specPreRaid, "14558", LBIS.L["Neck"], "Alt") --Lady Maye's Pendant
    LBIS:AddItem(specPreRaid, "13960", LBIS.L["Neck"], "Alt") --Heart of the Fiend
    LBIS:AddItem(specPreRaid, "10769", LBIS.L["Neck"], "Alt") --Glowing Eye of Mordresh
    LBIS:AddItem(specPreRaid, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(specPreRaid, "19426", LBIS.L["Neck"], "Alt") --Orb of the Darkmoon
    LBIS:AddItem(specPreRaid, "18395", LBIS.L["Ring"], "BIS") --Emerald Flame Ring
    LBIS:AddItem(specPreRaid, "16058", LBIS.L["Ring"], "BIS") --Fordring's Seal
    LBIS:AddItem(specPreRaid, "272407", LBIS.L["Ring"], "Alt") --Blessed Band of Light
    LBIS:AddItem(specPreRaid, "13178", LBIS.L["Ring"], "Alt") --Rosewine Circle
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "22257", LBIS.L["Ring"], "Alt") --Bloodclot Band
    LBIS:AddItem(specPreRaid, "6440", LBIS.L["Ring"], "Alt") --Brainlash
    LBIS:AddItem(specPreRaid, "18022", LBIS.L["Ring"], "Alt") --Royal Seal of Alexis
    LBIS:AddItem(specPreRaid, "11819", LBIS.L["Trinket"], "BIS") --Second Wind
    LBIS:AddItem(specPreRaid, "272439", LBIS.L["Trinket"], "BIS") --Serenity Field
    LBIS:AddItem(specPreRaid, "11302", LBIS.L["Trinket"], "Alt") --Uther's Strength
    LBIS:AddItem(specPreRaid, "18471", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specPreRaid, "11832", LBIS.L["Trinket"], "Alt") --Burst of Knowledge
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
    LBIS:AddItem(specPreRaid, "20503", LBIS.L["Trinket"], "Alt") --Enamored Water Spirit
    LBIS:AddItem(specPreRaid, "272438", LBIS.L["Trinket"], "Alt") --Weakness Analyzer
    LBIS:AddItem(specPreRaid, "276744", LBIS.L["Trinket"], "Alt") --Zarla's Snack Pouch
    LBIS:AddItem(specPreRaid, "812", LBIS.L["Main Hand"], "BIS") --Glowing Brightwood Staff
    LBIS:AddItem(specPreRaid, "13249", LBIS.L["Main Hand"], "Alt") --Argent Crusader
    LBIS:AddItem(specPreRaid, "18717", LBIS.L["Main Hand"], "Alt") --Hammer of the Grand Crusader
    LBIS:AddItem(specPreRaid, "22394", LBIS.L["Main Hand"], "Alt") --Staff of Metanoia
    LBIS:AddItem(specPreRaid, "18311", LBIS.L["Main Hand"], "Alt") --Quel'dorai Channeling Rod
    LBIS:AddItem(specPreRaid, "22333", LBIS.L["Main Hand"], "Alt") --Hammer of Divine Might
    LBIS:AddItem(specPreRaid, "228176", LBIS.L["Ranged"], "BIS") --Totem of Thunder
    LBIS:AddItem(specPreRaid, "23199", LBIS.L["Ranged"], "Alt") --Totem of the Storm
    LBIS:AddItem(specPreRaid, "249398", LBIS.L["Ranged"], "Alt") --Polished Driftwood Icon
    LBIS:AddItem(specPreRaid, "249443", LBIS.L["Ranged"], "Alt") --Totem of Ancestral Protection
    LBIS:AddItem(specPreRaid, "272432", LBIS.L["Ranged"], "Alt") --Totem of the Maelstrom
    LBIS:AddItem(specPreRaid, "272433", LBIS.L["Ranged"], "Alt") --Burning Totem

    LBIS:AddItem(specRaid, "278940", LBIS.L["Head"], "BIS") --Circlet of Preserved Moments
    LBIS:AddItem(specRaid, "278914", LBIS.L["Head"], "Alt") --Crystalheart Skullcap
    LBIS:AddItem(specRaid, "252561", LBIS.L["Head"], "Alt") --Living Crown
    LBIS:AddItem(specRaid, "278247", LBIS.L["Head"], "Alt") --Hood of Twisted Renewal
    LBIS:AddItem(specRaid, "278450", LBIS.L["Head"], "Alt") --Phantomspeaker Mask
    LBIS:AddItem(specRaid, "278280", LBIS.L["Head"], "Alt") --Tempestwing Circlet
    LBIS:AddItem(specRaid, "278481", LBIS.L["Shoulder"], "BIS") --Final Bloom Spaulders
    LBIS:AddItem(specRaid, "278263", LBIS.L["Shoulder"], "Alt") --Spritewing Mantle
    LBIS:AddItem(specRaid, "278922", LBIS.L["Shoulder"], "Alt") --Legion Commander Mantle
    LBIS:AddItem(specRaid, "278442", LBIS.L["Shoulder"], "Alt") --Sunken Spaulders
    LBIS:AddItem(specRaid, "279487", LBIS.L["Shoulder"], "Alt") --Shoulders of the First Priestess
    LBIS:AddItem(specRaid, "279482", LBIS.L["Shoulder"], "Alt") --Mantle of Malignant Ascension
    LBIS:AddItem(specRaid, "278317", LBIS.L["Back"], "BIS") --Shroud of Vitality
    LBIS:AddItem(specRaid, "280205", LBIS.L["Back"], "Alt") --Cloak of Wild Majesty
    LBIS:AddItem(specRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specRaid, "18389", LBIS.L["Back"], "Alt") --Cloak of the Cosmos
    LBIS:AddItem(specRaid, "17078", LBIS.L["Back"], "Alt") --Sapphiron Drape
    LBIS:AddItem(specRaid, "272413", LBIS.L["Back"], "Alt") --Drape of Recovery
    LBIS:AddItem(specRaid, "278422", LBIS.L["Chest"], "BIS") --Gloomhide Chestguard
    LBIS:AddItem(specRaid, "278255", LBIS.L["Chest"], "Alt") --Echoesworn Brigandine
    LBIS:AddItem(specRaid, "278420", LBIS.L["Chest"], "Alt") --Robe of Unseen Whispers
    LBIS:AddItem(specRaid, "278608", LBIS.L["Chest"], "Alt") --Demonhide Harness
    LBIS:AddItem(specRaid, "227016", LBIS.L["Chest"], "Alt") --Tunic of The Five Thunders
    LBIS:AddItem(specRaid, "280950", LBIS.L["Chest"], "Alt") --Spiritcaller Breastplate
    LBIS:AddItem(specRaid, "278321", LBIS.L["Wrist"], "BIS") --Snowdrift Bindings
    LBIS:AddItem(specRaid, "278257", LBIS.L["Wrist"], "Alt") --Spiritbound Wristguards
    LBIS:AddItem(specRaid, "278978", LBIS.L["Wrist"], "Alt") --Bracers of Unending Watch
    LBIS:AddItem(specRaid, "278505", LBIS.L["Wrist"], "Alt") --Shackles of Lost Sisters
    LBIS:AddItem(specRaid, "279494", LBIS.L["Wrist"], "Alt") --Vambraces of Echoing Stone
    LBIS:AddItem(specRaid, "278434", LBIS.L["Wrist"], "Alt") --Specterskin Bracers
    LBIS:AddItem(specRaid, "278947", LBIS.L["Hands"], "BIS") --Hands of the Ancestors
    LBIS:AddItem(specRaid, "278923", LBIS.L["Hands"], "Alt") --Grips of Tortured Worlds
    LBIS:AddItem(specRaid, "278508", LBIS.L["Hands"], "Alt") --Last Seer's Handwraps
    LBIS:AddItem(specRaid, "278971", LBIS.L["Hands"], "Alt") --Gloves of Distant Self
    LBIS:AddItem(specRaid, "272097", LBIS.L["Hands"], "Alt") --Raider Handwraps
    LBIS:AddItem(specRaid, "280949", LBIS.L["Hands"], "Alt") --Spiritcaller Gauntlets
    LBIS:AddItem(specRaid, "278272", LBIS.L["Waist"], "BIS") --Belt of Restorative Gales
    LBIS:AddItem(specRaid, "278392", LBIS.L["Waist"], "Alt") --Grovemender's Cinch
    LBIS:AddItem(specRaid, "278295", LBIS.L["Waist"], "Alt") --Girdle of Soothing Winds
    LBIS:AddItem(specRaid, "278986", LBIS.L["Waist"], "Alt") --Defiance Waistcord
    LBIS:AddItem(specRaid, "279514", LBIS.L["Waist"], "Alt") --Springtide Sash
    LBIS:AddItem(specRaid, "278548", LBIS.L["Waist"], "Alt") --Sash of the Broodmother
    LBIS:AddItem(specRaid, "278408", LBIS.L["Legs"], "BIS") --Chaps of Faded Reverie
    LBIS:AddItem(specRaid, "278970", LBIS.L["Legs"], "Alt") --Legwraps of Gathering Flame
    LBIS:AddItem(specRaid, "278967", LBIS.L["Legs"], "Alt") --Kilt of Eternal Devotion
    LBIS:AddItem(specRaid, "278448", LBIS.L["Legs"], "Alt") --Lucid Slumber Leggings
    LBIS:AddItem(specRaid, "280947", LBIS.L["Legs"], "Alt") --Spiritcaller Pants
    LBIS:AddItem(specRaid, "18386", LBIS.L["Legs"], "Alt") --Padre's Trousers
    LBIS:AddItem(specRaid, "278556", LBIS.L["Feet"], "BIS") --Sayaadstep Sandals
    LBIS:AddItem(specRaid, "278522", LBIS.L["Feet"], "Alt") --Footpads of the Sisterhood
    LBIS:AddItem(specRaid, "279492", LBIS.L["Feet"], "Alt") --Boots of Gentle Rain
    LBIS:AddItem(specRaid, "278455", LBIS.L["Feet"], "Alt") --Footwraps of Serenity
    LBIS:AddItem(specRaid, "280945", LBIS.L["Feet"], "Alt") --Spiritcaller Greaves
    LBIS:AddItem(specRaid, "278306", LBIS.L["Feet"], "Alt") --Moonstep Slippers
    LBIS:AddItem(specRaid, "278913", LBIS.L["Neck"], "BIS") --Umbrinoth's Heart
    LBIS:AddItem(specRaid, "1443", LBIS.L["Neck"], "Alt") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(specRaid, "14558", LBIS.L["Neck"], "Alt") --Lady Maye's Pendant
    LBIS:AddItem(specRaid, "13141", LBIS.L["Neck"], "Alt") --Tooth of Gnarr
    LBIS:AddItem(specRaid, "18723", LBIS.L["Neck"], "Alt") --Animated Chain Necklace
    LBIS:AddItem(specRaid, "22327", LBIS.L["Neck"], "Alt") --Amulet of the Redeemed
    LBIS:AddItem(specRaid, "278498", LBIS.L["Ring"], "BIS") --Astraea's Promise
    LBIS:AddItem(specRaid, "278519", LBIS.L["Ring"], "BIS") --Votive Ring
    LBIS:AddItem(specRaid, "280213", LBIS.L["Ring"], "Alt") --Darkened Apotheosis Signet
    LBIS:AddItem(specRaid, "275983", LBIS.L["Ring"], "Alt") --Warden's Signet of Resolve
    LBIS:AddItem(specRaid, "16058", LBIS.L["Ring"], "Alt") --Fordring's Seal
    LBIS:AddItem(specRaid, "22334", LBIS.L["Ring"], "Alt") --Band of Mending
    LBIS:AddItem(specRaid, "275979", LBIS.L["Ring"], "Alt") --Watcher's Signet of Resolve
    LBIS:AddItem(specRaid, "18395", LBIS.L["Ring"], "Alt") --Emerald Flame Ring
    LBIS:AddItem(specRaid, "11819", LBIS.L["Trinket"], "BIS") --Second Wind
    LBIS:AddItem(specRaid, "272439", LBIS.L["Trinket"], "BIS") --Serenity Field
    LBIS:AddItem(specRaid, "19288", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Blue Dragon
    LBIS:AddItem(specRaid, "11832", LBIS.L["Trinket"], "Alt") --Burst of Knowledge
    LBIS:AddItem(specRaid, "17064", LBIS.L["Trinket"], "Alt") --Shard of the Scale
    LBIS:AddItem(specRaid, "11302", LBIS.L["Trinket"], "Alt") --Uther's Strength
    LBIS:AddItem(specRaid, "18471", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specRaid, "272438", LBIS.L["Trinket"], "Alt") --Weakness Analyzer
    LBIS:AddItem(specRaid, "272681", LBIS.L["Main Hand"], "BIS") --Premier High Warlord's Battle Mace
    LBIS:AddItem(specRaid, "278551", LBIS.L["Main Hand"], "Alt") --Matron's Call
    LBIS:AddItem(specRaid, "278223", LBIS.L["Main Hand"], "Alt") --Fang of the Forlorn
    LBIS:AddItem(specRaid, "278664", LBIS.L["Main Hand"], "Alt") --Gallowsbough
    LBIS:AddItem(specRaid, "13360", LBIS.L["Main Hand"], "Alt") --Gift of the Elven Magi
    LBIS:AddItem(specRaid, "18491", LBIS.L["Main Hand"], "Alt") --Lorespinner
    LBIS:AddItem(specRaid, "278405", LBIS.L["Off Hand"], "BIS") --Despair's End
    LBIS:AddItem(specRaid, "17067", LBIS.L["Off Hand"], "Alt") --Ancient Cornerstone Grimoire
    LBIS:AddItem(specRaid, "272686", LBIS.L["Off Hand"], "Alt") --Premier High Warlord's Tome of Mending
    LBIS:AddItem(specRaid, "15805", LBIS.L["Off Hand"], "Alt") --Penelope's Rose
    LBIS:AddItem(specRaid, "19312", LBIS.L["Off Hand"], "Alt") --Lei of the Lifegiver
    LBIS:AddItem(specRaid, "22319", LBIS.L["Off Hand"], "Alt") --Tome of Divine Right
    LBIS:AddItem(specRaid, "272431", LBIS.L["Ranged"], "BIS") --Tidal Totem
    LBIS:AddItem(specRaid, "22345", LBIS.L["Ranged"], "Alt") --Totem of Tides
    LBIS:AddItem(specRaid, "22395", LBIS.L["Ranged"], "Alt") --Totem of Rage
    LBIS:AddItem(specRaid, "23199", LBIS.L["Ranged"], "Alt") --Totem of the Storm
    LBIS:AddItem(specRaid, "23200", LBIS.L["Ranged"], "Alt") --Totem of Sustaining
    LBIS:AddItem(specRaid, "228176", LBIS.L["Ranged"], "Alt") --Totem of Thunder
end
