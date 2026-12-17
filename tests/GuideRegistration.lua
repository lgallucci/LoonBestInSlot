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
dofile("LoonBestInSlot/DB/ItemSources.lua")
local raidSources = {
	{ 278457, "Council of Thorns", "Hyjal Summit" },
	{ 278615, "Chillhowl", "Barrow Deeps" },
	{ 278552, "Onyxia", "Onyxia's Lair" },
	{ 280999, "Kathris", "Hyjal Summit" },
}
for _, expected in ipairs(raidSources) do
	local source = assert(LBIS.ItemSources[expected[1]])
	assert(source.SourceType == "Drop" and source.Source == expected[2] and source.SourceLocation == expected[3],
		"incorrect raid source for item "..expected[1])
end
dofile("LoonBestInSlot/DB/EnchantSources.lua")
dofile("LoonBestInSlot/Model.lua")
function LBIS:Error() end
for filename in manifest:gmatch('<Script file="([^"]+)"') do
	local source = read("LoonBestInSlot/Guides/"..filename)
	local loader = assert(source:match("function LBIS:(%w+)%("))
	LBIS[loader](LBIS)
end
local balanceSets = LBIS:GetGuideGearSets("BalanceDruid")
assert(balanceSets.PreRaid and balanceSets.Raid, "the imported balance guide must load both gear sets")
print("Guide registration regression checks passed")
