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
	return {}
end
function LBIS:AddItem() entries = entries + 1 end
function LBIS:AddEnchant() entries = entries + 1 end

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
assert(guides > 0 and registrations == guides and entries > 0, "guides must still register and load their entries")
print("Guide registration regression checks passed")
