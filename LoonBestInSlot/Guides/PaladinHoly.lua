function LBIS:LoadPaladinHoly()
    local specPreRaid = LBIS:RegisterSpec(LBIS.L["Paladin"], LBIS.L["Holy"], LBIS.L["PreRaid"])
    local specRaid = LBIS:RegisterSpec(LBIS.L["Paladin"], LBIS.L["Holy"], LBIS.L["Raid"])

    LBIS:AddEnchant(specPreRaid, "15404", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Intellect)
    LBIS:AddEnchant(specPreRaid, "20028", LBIS.L["Chest"]) --Enchant Chest - Major Intellect
    LBIS:AddEnchant(specPreRaid, "1248661", LBIS.L["Wrist"]) --Enchant Bracer - Superior Intellect
    LBIS:AddEnchant(specPreRaid, "1254770", LBIS.L["Hands"].."~"..LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specPreRaid, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(specPreRaid, "1248805", LBIS.L["Main Hand"]) --Enchant Weapon - Revelation
    LBIS:AddEnchant(specRaid, "15404", LBIS.L["Head"].."~"..LBIS.L["Legs"]) --Lesser Arcanum of Voracity (+8 Intellect)
    LBIS:AddEnchant(specRaid, "20028", LBIS.L["Chest"]) --Enchant Chest - Major Intellect
    LBIS:AddEnchant(specRaid, "23802", LBIS.L["Wrist"]) --Enchant Bracer - Healing Power
    LBIS:AddEnchant(specRaid, "13948", LBIS.L["Hands"]) --Enchant Gloves - Minor Haste
    LBIS:AddEnchant(specRaid, "1254770", LBIS.L["Feet"]) --Mystic Rugged Armor Kit
    LBIS:AddEnchant(specRaid, "1249058", LBIS.L["Neck"]) --Enchant Necklace - Healing Power
    LBIS:AddEnchant(specRaid, "1248805", LBIS.L["Main Hand"]) --Enchant Weapon - Revelation
    LBIS:AddEnchant(specRaid, "1219579", LBIS.L["Off Hand"]) --Enchant Off-Hand - Wisdom

    LBIS:AddItem(specPreRaid, "252561", LBIS.L["Head"], "BIS") --Living Crown
    LBIS:AddItem(specPreRaid, "226981", LBIS.L["Head"], "Alt") --Soulforge Crown
    LBIS:AddItem(specPreRaid, "16693", LBIS.L["Head"], "Alt") --Devout Crown
    LBIS:AddItem(specPreRaid, "10630", LBIS.L["Head"], "Alt") --Soulcatcher Halo
    LBIS:AddItem(specPreRaid, "12633", LBIS.L["Head"], "Alt") --Whitesoul Helm
    LBIS:AddItem(specPreRaid, "252604", LBIS.L["Head"], "Alt") --Blue Dragonscale Helm
    LBIS:AddItem(specPreRaid, "18807", LBIS.L["Head"], "Alt") --Helm of Latent Power
    LBIS:AddItem(specPreRaid, "20134", LBIS.L["Head"], "Alt") --Skyfury Helm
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
    LBIS:AddItem(specPreRaid, "15421", LBIS.L["Back"], "Alt") --Shroud of the Exile
    LBIS:AddItem(specPreRaid, "274613", LBIS.L["Back"], "Alt") --Priestess Cloak
    LBIS:AddItem(specPreRaid, "271907", LBIS.L["Back"], "Alt") --Expeditionary's Cape
    LBIS:AddItem(specPreRaid, "19121", LBIS.L["Back"], "Alt") --Deep Woodlands Cloak
    LBIS:AddItem(specPreRaid, "12110", LBIS.L["Back"], "Alt") --Raincaster Drape
    LBIS:AddItem(specPreRaid, "272063", LBIS.L["Back"], "Alt") --Darkspear Raider's Cloak
    LBIS:AddItem(specPreRaid, "226973", LBIS.L["Chest"], "BIS") --Soulforge Breastplate
    LBIS:AddItem(specPreRaid, "940", LBIS.L["Chest"], "Alt") --Robes of Insight
    LBIS:AddItem(specPreRaid, "250601", LBIS.L["Chest"], "Alt") --Breastplate of Salvation
    LBIS:AddItem(specPreRaid, "18486", LBIS.L["Chest"], "Alt") --Mooncloth Robe
    LBIS:AddItem(specPreRaid, "14138", LBIS.L["Chest"], "Alt") --Mooncloth Vest
    LBIS:AddItem(specPreRaid, "226984", LBIS.L["Chest"], "Alt") --Soulforge Embrace
    LBIS:AddItem(specPreRaid, "13969", LBIS.L["Wrist"], "BIS") --Loomguard Armbraces
    LBIS:AddItem(specPreRaid, "226977", LBIS.L["Wrist"], "Alt") --Soulforge Bindings
    LBIS:AddItem(specPreRaid, "12626", LBIS.L["Wrist"], "Alt") --Funeral Cuffs
    LBIS:AddItem(specPreRaid, "18525", LBIS.L["Wrist"], "Alt") --Bracers of Prosperity
    LBIS:AddItem(specPreRaid, "18741", LBIS.L["Wrist"], "Alt") --Morlune's Bracer
    LBIS:AddItem(specPreRaid, "18459", LBIS.L["Wrist"], "Alt") --Gallant's Wristguards
    LBIS:AddItem(specPreRaid, "271945", LBIS.L["Hands"], "BIS") --Theramore Handwraps
    LBIS:AddItem(specPreRaid, "272097", LBIS.L["Hands"], "Alt") --Raider Handwraps
    LBIS:AddItem(specPreRaid, "226982", LBIS.L["Hands"], "Alt") --Soulforge Fists
    LBIS:AddItem(specPreRaid, "867", LBIS.L["Hands"], "Alt") --Gloves of Holy Might
    LBIS:AddItem(specPreRaid, "12554", LBIS.L["Hands"], "Alt") --Hands of the Exalted Herald
    LBIS:AddItem(specPreRaid, "18527", LBIS.L["Hands"], "Alt") --Harmonious Gauntlets
    LBIS:AddItem(specPreRaid, "18309", LBIS.L["Hands"], "Alt") --Gloves of Restoration
    LBIS:AddItem(specPreRaid, "18405", LBIS.L["Waist"], "BIS") --Belt of the Archmage
    LBIS:AddItem(specPreRaid, "20046", LBIS.L["Waist"], "Alt") --Highlander's Lizardhide Girdle
    LBIS:AddItem(specPreRaid, "18391", LBIS.L["Waist"], "Alt") --Eyestalk Cord
    LBIS:AddItem(specPreRaid, "12466", LBIS.L["Waist"], "Alt") --Dawnspire Cord
    LBIS:AddItem(specPreRaid, "18702", LBIS.L["Waist"], "Alt") --Belt of the Ordained
    LBIS:AddItem(specPreRaid, "18327", LBIS.L["Waist"], "Alt") --Whipvine Cord
    LBIS:AddItem(specPreRaid, "20171", LBIS.L["Waist"], "Alt") --Defiler's Lizardhide Girdle
    LBIS:AddItem(specPreRaid, "18386", LBIS.L["Legs"], "BIS") --Padre's Trousers
    LBIS:AddItem(specPreRaid, "226980", LBIS.L["Legs"], "Alt") --Soulforge Leggings
    LBIS:AddItem(specPreRaid, "250600", LBIS.L["Legs"], "Alt") --Martyr's Legplates
    LBIS:AddItem(specPreRaid, "252603", LBIS.L["Legs"], "Alt") --Red Dragonscale Leggings
    LBIS:AddItem(specPreRaid, "12756", LBIS.L["Legs"], "Alt") --Leggings of Arcana
    LBIS:AddItem(specPreRaid, "12945", LBIS.L["Legs"], "Alt") --Legplates of the Chromatic Defier
    LBIS:AddItem(specPreRaid, "226983", LBIS.L["Feet"], "BIS") --Soulforge Treads
    LBIS:AddItem(specPreRaid, "15802", LBIS.L["Feet"], "Alt") --Mooncloth Boots
    LBIS:AddItem(specPreRaid, "13282", LBIS.L["Feet"], "Alt") --Ogreseer Tower Boots
    LBIS:AddItem(specPreRaid, "18507", LBIS.L["Feet"], "Alt") --Boots of the Full Moon
    LBIS:AddItem(specPreRaid, "22247", LBIS.L["Feet"], "Alt") --Faith Healer's Boots
    LBIS:AddItem(specPreRaid, "252472", LBIS.L["Feet"], "Alt") --Mender's Leather Boots
    LBIS:AddItem(specPreRaid, "13141", LBIS.L["Neck"], "BIS") --Tooth of Gnarr
    LBIS:AddItem(specPreRaid, "1443", LBIS.L["Neck"], "Alt") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(specPreRaid, "14558", LBIS.L["Neck"], "Alt") --Lady Maye's Pendant
    LBIS:AddItem(specPreRaid, "22149", LBIS.L["Neck"], "Alt") --Beads of Ogre Mojo
    LBIS:AddItem(specPreRaid, "19098", LBIS.L["Neck"], "Alt") --Stormpike Sage's Pendant
    LBIS:AddItem(specPreRaid, "281636", LBIS.L["Neck"], "Alt") --Museum Keeper's Chain
    LBIS:AddItem(specPreRaid, "19096", LBIS.L["Neck"], "Alt") --Frostwolf Advisor's Pendant
    LBIS:AddItem(specPreRaid, "16058", LBIS.L["Ring"], "BIS") --Fordring's Seal
    LBIS:AddItem(specPreRaid, "18103", LBIS.L["Ring"], "BIS") --Band of Rumination
    LBIS:AddItem(specPreRaid, "18395", LBIS.L["Ring"], "Alt") --Emerald Flame Ring
    LBIS:AddItem(specPreRaid, "13345", LBIS.L["Ring"], "Alt") --Seal of Rivendare
    LBIS:AddItem(specPreRaid, "12548", LBIS.L["Ring"], "Alt") --Magni's Will
    LBIS:AddItem(specPreRaid, "13178", LBIS.L["Ring"], "Alt") --Rosewine Circle
    LBIS:AddItem(specPreRaid, "13001", LBIS.L["Ring"], "Alt") --Maiden's Circle
    LBIS:AddItem(specPreRaid, "20505", LBIS.L["Ring"], "Alt") --Chivalrous Signet
    LBIS:AddItem(specPreRaid, "22257", LBIS.L["Ring"], "Alt") --Bloodclot Band
    LBIS:AddItem(specPreRaid, "11819", LBIS.L["Trinket"], "BIS") --Second Wind
    LBIS:AddItem(specPreRaid, "272439", LBIS.L["Trinket"], "BIS") --Serenity Field
    LBIS:AddItem(specPreRaid, "11832", LBIS.L["Trinket"], "Alt") --Burst of Knowledge
    LBIS:AddItem(specPreRaid, "18472", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specPreRaid, "280074", LBIS.L["Trinket"], "Alt") --Scalding Flamehoof
    LBIS:AddItem(specPreRaid, "19288", LBIS.L["Trinket"], "Alt") --Darkmoon Card: Blue Dragon
    LBIS:AddItem(specPreRaid, "271903", LBIS.L["Trinket"], "Alt") --Enriched Seal
    LBIS:AddItem(specPreRaid, "272061", LBIS.L["Trinket"], "Alt") --Darkspear Voodoo Seal
    LBIS:AddItem(specPreRaid, "10659", LBIS.L["Trinket"], "Alt") --Shard of the Splithooves
    LBIS:AddItem(specPreRaid, "11302", LBIS.L["Trinket"], "Alt") --Uther's Strength
    LBIS:AddItem(specPreRaid, "272438", LBIS.L["Trinket"], "Alt") --Weakness Analyzer
    LBIS:AddItem(specPreRaid, "20512", LBIS.L["Trinket"], "Alt") --Sanctified Orb
    LBIS:AddItem(specPreRaid, "12930", LBIS.L["Trinket"], "Alt") --Briarwood Reed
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

    LBIS:AddItem(specRaid, "278247", LBIS.L["Head"], "BIS") --Hood of Twisted Renewal
    LBIS:AddItem(specRaid, "278940", LBIS.L["Head"], "Alt") --Circlet of Preserved Moments
    LBIS:AddItem(specRaid, "278451", LBIS.L["Head"], "Alt") --Crown of Vigilance
    LBIS:AddItem(specRaid, "278280", LBIS.L["Head"], "Alt") --Tempestwing Circlet
    LBIS:AddItem(specRaid, "278450", LBIS.L["Head"], "Alt") --Phantomspeaker Mask
    LBIS:AddItem(specRaid, "252561", LBIS.L["Head"], "Alt") --Living Crown
    LBIS:AddItem(specRaid, "278263", LBIS.L["Shoulder"], "BIS") --Spritewing Mantle
    LBIS:AddItem(specRaid, "278481", LBIS.L["Shoulder"], "Alt") --Final Bloom Spaulders
    LBIS:AddItem(specRaid, "278442", LBIS.L["Shoulder"], "Alt") --Sunken Spaulders
    LBIS:AddItem(specRaid, "280935", LBIS.L["Shoulder"], "Alt") --Justice Epaulets
    LBIS:AddItem(specRaid, "279482", LBIS.L["Shoulder"], "Alt") --Mantle of Malignant Ascension
    LBIS:AddItem(specRaid, "278922", LBIS.L["Shoulder"], "Alt") --Legion Commander Mantle
    LBIS:AddItem(specRaid, "280205", LBIS.L["Back"], "BIS") --Cloak of Wild Majesty
    LBIS:AddItem(specRaid, "18510", LBIS.L["Back"], "Alt") --Hide of the Wild
    LBIS:AddItem(specRaid, "278317", LBIS.L["Back"], "Alt") --Shroud of Vitality
    LBIS:AddItem(specRaid, "17078", LBIS.L["Back"], "Alt") --Sapphiron Drape
    LBIS:AddItem(specRaid, "18389", LBIS.L["Back"], "Alt") --Cloak of the Cosmos
    LBIS:AddItem(specRaid, "18496", LBIS.L["Back"], "Alt") --Heliotrope Cloak
    LBIS:AddItem(specRaid, "278422", LBIS.L["Chest"], "BIS") --Gloomhide Chestguard
    LBIS:AddItem(specRaid, "278296", LBIS.L["Chest"], "Alt") --Aerieguard Breastplate
    LBIS:AddItem(specRaid, "278931", LBIS.L["Chest"], "Alt") --Breastplate of the Drowned Moon
    LBIS:AddItem(specRaid, "280934", LBIS.L["Chest"], "Alt") --Justice Tunic
    LBIS:AddItem(specRaid, "278608", LBIS.L["Chest"], "Alt") --Demonhide Harness
    LBIS:AddItem(specRaid, "278307", LBIS.L["Chest"], "Alt") --Starshaper Vestments
    LBIS:AddItem(specRaid, "278321", LBIS.L["Wrist"], "BIS") --Snowdrift Bindings
    LBIS:AddItem(specRaid, "278978", LBIS.L["Wrist"], "Alt") --Bracers of Unending Watch
    LBIS:AddItem(specRaid, "278657", LBIS.L["Wrist"], "Alt") --Deepwell Armguards
    LBIS:AddItem(specRaid, "279494", LBIS.L["Wrist"], "Alt") --Vambraces of Echoing Stone
    LBIS:AddItem(specRaid, "278257", LBIS.L["Wrist"], "Alt") --Spiritbound Wristguards
    LBIS:AddItem(specRaid, "278545", LBIS.L["Wrist"], "Alt") --Dawnbloom Bracers
    LBIS:AddItem(specRaid, "278923", LBIS.L["Hands"], "BIS") --Grips of Tortured Worlds
    LBIS:AddItem(specRaid, "278971", LBIS.L["Hands"], "Alt") --Gloves of Distant Self
    LBIS:AddItem(specRaid, "278947", LBIS.L["Hands"], "Alt") --Hands of the Ancestors
    LBIS:AddItem(specRaid, "279485", LBIS.L["Hands"], "Alt") --Gloves of Unbound Thought
    LBIS:AddItem(specRaid, "278407", LBIS.L["Hands"], "Alt") --Gloves of Flourishing Grace
    LBIS:AddItem(specRaid, "280931", LBIS.L["Hands"], "Alt") --Justice Gloves
    LBIS:AddItem(specRaid, "278392", LBIS.L["Waist"], "BIS") --Grovemender's Cinch
    LBIS:AddItem(specRaid, "278295", LBIS.L["Waist"], "Alt") --Girdle of Soothing Winds
    LBIS:AddItem(specRaid, "278916", LBIS.L["Waist"], "Alt") --Waistguard of Hidden Splendor
    LBIS:AddItem(specRaid, "278272", LBIS.L["Waist"], "Alt") --Belt of Restorative Gales
    LBIS:AddItem(specRaid, "278986", LBIS.L["Waist"], "Alt") --Defiance Waistcord
    LBIS:AddItem(specRaid, "278268", LBIS.L["Waist"], "Alt") --Girdle of Living Granite
    LBIS:AddItem(specRaid, "278408", LBIS.L["Legs"], "BIS") --Chaps of Faded Reverie
    LBIS:AddItem(specRaid, "278970", LBIS.L["Legs"], "Alt") --Legwraps of Gathering Flame
    LBIS:AddItem(specRaid, "278967", LBIS.L["Legs"], "Alt") --Kilt of Eternal Devotion
    LBIS:AddItem(specRaid, "280933", LBIS.L["Legs"], "Alt") --Justice Legplates
    LBIS:AddItem(specRaid, "278414", LBIS.L["Legs"], "Alt") --Miststalker Leggings
    LBIS:AddItem(specRaid, "250600", LBIS.L["Legs"], "Alt") --Martyr's Legplates
    LBIS:AddItem(specRaid, "280932", LBIS.L["Feet"], "BIS") --Justice Treads
    LBIS:AddItem(specRaid, "279496", LBIS.L["Feet"], "Alt") --Broodweaver's Sabatons
    LBIS:AddItem(specRaid, "278556", LBIS.L["Feet"], "Alt") --Sayaadstep Sandals
    LBIS:AddItem(specRaid, "278455", LBIS.L["Feet"], "Alt") --Footwraps of Serenity
    LBIS:AddItem(specRaid, "279492", LBIS.L["Feet"], "Alt") --Boots of Gentle Rain
    LBIS:AddItem(specRaid, "278522", LBIS.L["Feet"], "Alt") --Footpads of the Sisterhood
    LBIS:AddItem(specRaid, "278913", LBIS.L["Neck"], "BIS") --Umbrinoth's Heart
    LBIS:AddItem(specRaid, "1443", LBIS.L["Neck"], "Alt") --Jeweled Amulet of Cainwyn
    LBIS:AddItem(specRaid, "278453", LBIS.L["Neck"], "Alt") --Whisperchain Amulet
    LBIS:AddItem(specRaid, "18317", LBIS.L["Neck"], "Alt") --Tempest Talisman
    LBIS:AddItem(specRaid, "14558", LBIS.L["Neck"], "Alt") --Lady Maye's Pendant
    LBIS:AddItem(specRaid, "278271", LBIS.L["Neck"], "Alt") --Seed of Unreason
    LBIS:AddItem(specRaid, "278498", LBIS.L["Ring"], "BIS") --Astraea's Promise
    LBIS:AddItem(specRaid, "280213", LBIS.L["Ring"], "BIS") --Darkened Apotheosis Signet
    LBIS:AddItem(specRaid, "18403", LBIS.L["Ring"], "Alt") --Dragonslayer's Signet
    LBIS:AddItem(specRaid, "278519", LBIS.L["Ring"], "Alt") --Votive Ring
    LBIS:AddItem(specRaid, "22326", LBIS.L["Ring"], "Alt") --Amalgam's Band
    LBIS:AddItem(specRaid, "16058", LBIS.L["Ring"], "Alt") --Fordring's Seal
    LBIS:AddItem(specRaid, "275982", LBIS.L["Ring"], "Alt") --Warden's Signet of Brilliance
    LBIS:AddItem(specRaid, "275983", LBIS.L["Ring"], "Alt") --Warden's Signet of Resolve
    LBIS:AddItem(specRaid, "22334", LBIS.L["Ring"], "Alt") --Band of Mending
    LBIS:AddItem(specRaid, "11819", LBIS.L["Trinket"], "BIS") --Second Wind
    LBIS:AddItem(specRaid, "18371", LBIS.L["Trinket"], "BIS") --Mindtap Talisman
    LBIS:AddItem(specRaid, "13968", LBIS.L["Trinket"], "Alt") --Eye of the Beast
    LBIS:AddItem(specRaid, "278975", LBIS.L["Trinket"], "Alt") --Inverted Stopwatch
    LBIS:AddItem(specRaid, "272439", LBIS.L["Trinket"], "Alt") --Serenity Field
    LBIS:AddItem(specRaid, "270276", LBIS.L["Trinket"], "Alt") --Cleansed Vilebranch Icon
    LBIS:AddItem(specRaid, "18472", LBIS.L["Trinket"], "Alt") --Royal Seal of Eldre'Thalas
    LBIS:AddItem(specRaid, "11302", LBIS.L["Trinket"], "Alt") --Uther's Strength
    LBIS:AddItem(specRaid, "278985", LBIS.L["Main Hand"], "BIS") --Felbrand
    LBIS:AddItem(specRaid, "272857", LBIS.L["Main Hand"], "Alt") --Premier Grand Marshal's Warhammer
    LBIS:AddItem(specRaid, "278551", LBIS.L["Main Hand"], "Alt") --Matron's Call
    LBIS:AddItem(specRaid, "22315", LBIS.L["Main Hand"], "Alt") --Hammer of Revitalization
    LBIS:AddItem(specRaid, "276404", LBIS.L["Main Hand"], "Alt") --Masterwork Crimson Hammer
    LBIS:AddItem(specRaid, "278221", LBIS.L["Main Hand"], "Alt") --Eventide Blade
    LBIS:AddItem(specRaid, "278405", LBIS.L["Off Hand"], "BIS") --Despair's End
    LBIS:AddItem(specRaid, "17067", LBIS.L["Off Hand"], "Alt") --Ancient Cornerstone Grimoire
    LBIS:AddItem(specRaid, "22329", LBIS.L["Off Hand"], "Alt") --Scepter of Interminable Focus
    LBIS:AddItem(specRaid, "19312", LBIS.L["Off Hand"], "Alt") --Lei of the Lifegiver
    LBIS:AddItem(specRaid, "22319", LBIS.L["Off Hand"], "Alt") --Tome of Divine Right
    LBIS:AddItem(specRaid, "15805", LBIS.L["Off Hand"], "Alt") --Penelope's Rose
    LBIS:AddItem(specRaid, "272436", LBIS.L["Ranged"], "BIS") --Libram of Economy
    LBIS:AddItem(specRaid, "279248", LBIS.L["Ranged"], "Alt") --Libram of Infusion
    LBIS:AddItem(specRaid, "228175", LBIS.L["Ranged"], "Alt") --Libram of Holy Alacrity
    LBIS:AddItem(specRaid, "22400", LBIS.L["Ranged"], "Alt") --Libram of Truth
    LBIS:AddItem(specRaid, "22401", LBIS.L["Ranged"], "Alt") --Libram of Hope
    LBIS:AddItem(specRaid, "23201", LBIS.L["Ranged"], "Alt") --Libram of Divinity
end
