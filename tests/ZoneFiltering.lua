-- Run from the repository root with: lua tests/ZoneFiltering.lua
local state = dofile("tests/support/ItemSourceFixture.lua")(dofile("tests/support/BrowserFixture.lua"))
local widget, fontStrings, dropdowns = state.widget, state.fontStrings, state.dropdowns
local clientAreas, assertSourceCaption = state.clientAreas, state.assertSourceCaption

BATTLE_PET_SOURCE_1 = "Client drop"
assert(dropdowns[5].options.displayFunc("Drop") == "Client drop",
	"the browser's source filter must use the client display translation")

local originalLocale = GetLocale
GetLocale = function() return "deDE" end
assert(LBIS:GetZoneDisplay("Alcaz Prison & Stormwind City~Unknown") ==
	"Client Alcaz & Client Stormwind~Unknown", "composite locations must preserve their separators")
assert(LBIS:GetZoneDisplay("Badlands, Eastern Kingdoms") == "Client Badlands, Eastern Kingdoms",
	"compound source descriptions must preserve their non-zone text")
assert(LBIS:GetZoneDisplay("Badlands - Scholomance") == "Client Badlands - Client Scholomance",
	"compound locations must translate both zone names")
assertSourceCaption("Drop", "0", LBIS.Z["Alcaz Prison"], "Source - Client Alcaz")
dofile("LoonBestInSlot/DB/ItemSources.lua")
local alcazSource = LBIS.ItemSources[276732]
local start = #fontStrings
LBIS.CreateItemRow(widget(), { Id = 276732, Slot = "Head", Bis = "BIS" }, alcazSource)
local foundAlcaz
for index = start + 1, #fontStrings do
	if fontStrings[index].text == "Overseer Wrex - Client Alcaz" then foundAlcaz = true end
end
assert(foundAlcaz and alcazSource.SourceLocation == "Client Alcaz",
	"item database source locations must use client area names")
assert(LBIS.ItemSources[279833].SourceLocation == "Client Stormwind & Client Alcaz",
	"compound item source locations must use both client area names")
local zoneDropdown = dropdowns[6]
zoneDropdown.options.changeFunc(zoneDropdown, "Client Alcaz")
assert(LBISSettings.SelectedZone == "Client Alcaz" and LBIS:IsInZone(alcazSource)
	and LBIS:IsInZone(LBIS.ItemSources[279833]),
	"client zone selections must match individual and compound source locations")
LBISSettings.SelectedZone = "Client Scholomance"
assert(LBIS:IsInZone({ SourceLocation = LBIS.Z["Darkmaster Gandling - Scholomance"] }),
	"client zone selections must match translated source aliases")
LBISSettings.SelectedZone = "Client Spire"
assert(LBIS:IsInZone({ SourceLocation = LBIS.Z["Lower Blackrock Spire"] }),
	"client zone selections must match wing aliases when their names differ")
LBISSettings.SelectedZone = "Client Alcaz"
for _, zone in ipairs(zoneDropdown.options.items) do
	if type(zone) == "table" then
		for _, dungeon in ipairs(zone.items) do
			assert(dungeon:match("^Area %d+$") or dungeon:match("^Client "),
				"missing client area for dungeon "..dungeon)
		end
	elseif zone ~= "All" then
		assert(zone:match("^Area %d+$") or zone:match("^Client "),
			"missing client area for raid "..zone)
	end
end
local liveZoneDropdown = LBIS:CreateDropdown(zoneDropdown.options, 220)
liveZoneDropdown:SetSelectedValue("Client Alcaz")
local zoneRadios = {}
local zoneMenu = {
	CreateRadio = function(_, text, isSelected, onSelect, value)
		table.insert(zoneRadios, { text = text, isSelected = isSelected, onSelect = onSelect, value = value })
	end,
	SetScrollMode = function() end,
}
zoneMenu.CreateButton = function() return zoneMenu end
liveZoneDropdown.setupMenu(nil, zoneMenu)
local alcazRadio, raidRadio
for _, radio in ipairs(zoneRadios) do
	if radio.value == "Client Alcaz" then alcazRadio = radio end
	if radio.value == LBIS.Z["Hyjal Summit"] then raidRadio = radio end
end
assert(alcazRadio and alcazRadio.text == "Client Alcaz" and alcazRadio.isSelected("Client Alcaz")
	and raidRadio and raidRadio.text == LBIS.Z["Hyjal Summit"],
	"nested dungeon and top-level raid options must use client names")
alcazRadio.onSelect(alcazRadio.value)
assert(LBISSettings.SelectedZone == "Client Alcaz" and
	liveZoneDropdown.translator({ data = "Client Alcaz" }) == "Client Alcaz",
	"selecting a zone must store and display its client name")
C_Map.GetAreaInfo = function(id) return clientAreas[id] end
clientAreas[16620] = "Alcaz Prison"
assert(LBIS.Z["Alcaz Prison"] == "Alcaz Prison",
	"mapped zones must use the client name even when it matches English")
clientAreas[16620] = ""
assert(LBIS.Z["Alcaz Prison"] == "Alcaz Prison", "empty client names must retain the zone key")
clientAreas[16620] = nil
assert(LBIS.Z["Alcaz Prison"] == "Alcaz Prison", "missing client names must retain the zone key")
C_Map = nil
assert(LBIS.Z["Alcaz Prison"] == "Alcaz Prison", "a missing area API must retain the zone key")
assert(LBIS.Z["Lower Blackrock Spire"] == "Saved Lower Spire",
	"unmapped locations must retain their legacy translations")
clientAreas[16620] = "Client Alcaz"
C_Map = { GetAreaInfo = function(id) return clientAreas[id] end }
GetLocale = originalLocale

dofile("LoonBestInSlot/UI/EnchantList.lua")
LBISSettings.SelectedSpec, LBISSettings.SelectedSlot = "Mage: Fire", "All"
LBIS.EnchantsBySpecAndId = { FireMage = { [123] = { Id = 123, Slot = "Head" } } }
LBIS.EnchantSources = { [123] = {
	Name = "Enchant", DesignId = "99999", TextureId = "", Source = "Source", SourceLocation = LBIS.Z["Alcaz Prison"],
} }
function LBIS.BrowserWindow:UpdateItemsForSpec(update) update(0) end
function LBIS.BrowserWindow:CreateItemRow(item, source, _, point, create)
	create(widget(), item, source)
	return point
end
for _, design in ipairs({ "99999", "2" }) do
	LBIS.EnchantSources[123].DesignId = design
	local start = #fontStrings
	LBIS.EnchantList:UpdateItems()
	local found
	for index = start + 1, #fontStrings do
		if fontStrings[index].text == "Client Alcaz" then found = true end
	end
	assert(found, "enchant locations must use client area names with and without a design item")
end
print("Zone filtering and enchant source checks passed")
