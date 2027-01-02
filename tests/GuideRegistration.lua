-- Run from the repository root with: lua tests/GuideRegistration.lua
local function read(path)
	local file = assert(io.open(path))
	local contents = file:read("*a")
	file:close()
	return contents
end

local registrations, entries = 0, 0
LBIS = { L = setmetatable({}, { __index = function(_, key) return key end }) }
function LBIS:RegisterSpec(...)
	assert(select("#", ...) == 3, "guide registrations must not include a URL")
	local class, spec, gearSet = ...
	assert(class and spec and gearSet)
	registrations = registrations + 1
	return { Class = class, Spec = spec, GearSet = gearSet }
end
function LBIS:AddItem(spec) assert(spec and spec.GearSet, "item must have a registered gear set"); entries = entries + 1 end
function LBIS:AddEnchant(spec) assert(spec and spec.GearSet, "enchant must have a registered gear set"); entries = entries + 1 end

local manifest = read("LoonBestInSlot/Guides/Guides.xml")
local guides = 0
for filename in manifest:gmatch('<Script file="([^"]+)"') do
	local path = "LoonBestInSlot/Guides/"..filename
	local source = read(path)
	assert(not source:match("https?://"), path.." must not contain URLs")
	local loader = assert(source:match("function LBIS:(%w+)%("))
	assert(load(source, "@"..path))()
	LBIS[loader](LBIS)
	guides = guides + 1
end
assert(guides > 0 and registrations >= guides and entries > 0, "guides must still register and load their entries")

strlen = string.len
strsplit = function(separator, value)
	local parts = {}
	for part in (value..separator):gmatch("(.-)"..separator) do table.insert(parts, part) end
	return table.unpack(parts)
end
dofile("LoonBestInSlot/Localization/localization.zones.lua")
dofile("LoonBestInSlot/Localization/localization.questnames.lua")
dofile("LoonBestInSlot/Localization/localization.quests.lua")
dofile("LoonBestInSlot/DB/ItemSources.lua")
assert(LBIS.ItemSources[6806].Source == LBIS.QuestNames[1394],
	"quest sources must resolve to their fallback titles when the client API is unavailable")
local raidSources = {
	{ 278457, "Council of Thorns", "Hyjal Summit" },
	{ 278615, "Chillhowl", "Barrow Deeps" },
	{ 278552, "Onyxia", "Onyxia's Lair" },
	{ 278224, "Tracker Stillwind", "Hyjal Summit" },
	{ 278259, "Time-Lost Battalion", "Hyjal Summit" },
	{ 278269, "Time-Lost Battalion", "Hyjal Summit" },
}
for _, expected in ipairs(raidSources) do
	local source = assert(LBIS.ItemSources[expected[1]])
	assert(source.SourceType == "Drop" and source.Source == expected[2] and source.SourceLocation == expected[3],
		"incorrect raid source for item "..expected[1])
end
for _, entry in ipairs({ { 280452, 279040 }, { 280455, 279031 }, { 280999, 279028 } }) do
	local source = assert(LBIS.ItemSources[entry[1]])
	local token = assert(LBIS.ItemSources[entry[2]])
	assert(source.SourceType == "Tier Token" and source.SourceNumber == tostring(entry[2])
		and source.Source == token.Source and source.SourceLocation == token.SourceLocation,
		"tier item source must match its token for item "..entry[1])
end
local craftedBoots = assert(LBIS.ItemSources[273907])
assert(craftedBoots.SourceType == "Profession" and craftedBoots.Source == "Tailoring (300)",
	"crafted Manaflare Boots must retain their profession source")
local watchersRings = {
	Friendly = { 275968, 275969, 275970, 275971 },
	Honored = { 275972, 275973, 275974, 275975 },
	Revered = { 275976, 275977, 275979, 275980 },
	Exalted = { 275981, 275982, 275983, 275984 },
}
for standing, itemIds in pairs(watchersRings) do
	for _, itemId in ipairs(itemIds) do
		local source = assert(LBIS.ItemSources[itemId])
		assert(source.SourceType == "Reputation" and source.Source == "The Watchers"
			and source.SourceLocation == standing and source.SourceFaction == "B",
			"incorrect Watchers reputation source for item "..itemId)
	end
end
dofile("LoonBestInSlot/DB/EnchantSources.lua")
dofile("LoonBestInSlot/Data/Model.lua")
function LBIS:Error() end
for filename in manifest:gmatch('<Script file="([^"]+)"') do
	local source = read("LoonBestInSlot/Guides/"..filename)
	local loader = assert(source:match("function LBIS:(%w+)%("))
	LBIS[loader](LBIS)
end
local balanceSets = LBIS:GetGuideGearSets("BalanceDruid")
assert(balanceSets.PreRaid and balanceSets.Raid, "the imported balance guide must load both gear sets")
dofile("LoonBestInSlot/Core/Common.lua")
LBIS:ClearGuideData()
LBISSettings = { SelectedImportSource = "Loon" }
LBIS:LoadGuides()
balanceSets = LBIS:GetGuideGearSets("BalanceDruid")
assert(balanceSets.PreRaid and balanceSets.Raid, "the Loon source loader must load the bundled guide files")
print("Guide registration regression checks passed")
