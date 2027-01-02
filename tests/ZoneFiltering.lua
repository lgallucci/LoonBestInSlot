-- Run from the repository root with: lua tests/ZoneFiltering.lua
local state = dofile("tests/support/ItemSourceFixture.lua")(dofile("tests/support/BrowserFixture.lua"))
local widget, fontStrings, dropdowns = state.widget, state.fontStrings, state.dropdowns
local clientAreas, assertSourceCaption = state.clientAreas, state.assertSourceCaption

BATTLE_PET_SOURCE_1 = "Client drop"
assert(dropdowns[4].options.displayFunc("Drop") == "Client drop",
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
local enchantRow, enchantRowHeight
function LBIS.BrowserWindow:CreateItemRow(item, source, _, point, create)
	enchantRow = widget()
	enchantRowHeight = create(enchantRow, item, source)
	return point
end
for _, design in ipairs({ "99999", "2" }) do
	LBIS.EnchantSources[123].DesignId = design
	local start = #fontStrings
	LBIS.EnchantList:UpdateItems()
	local found, sourceText, enchantName, slotText
	for index = start + 1, #fontStrings do
		if fontStrings[index].text == "Client Alcaz" then found = fontStrings[index] end
		if fontStrings[index].text == "Source" then sourceText = fontStrings[index] end
		if fontStrings[index].text == "Spell" then enchantName = fontStrings[index] end
		if fontStrings[index].text == "Head" then slotText = fontStrings[index] end
	end
	assert(found and sourceText and enchantName and slotText
		and sourceText.textColor[1] > found.textColor[1] and found.textColor[1] >= .9
		and slotText.textColor[1] > slotText.textColor[2] and slotText.textColor[2] > slotText.textColor[3]
		and sourceText.textColor[1] > sourceText.textColor[2] and sourceText.textColor[2] > sourceText.textColor[3],
		"enchant slots and sources must use readable warm accents with or without a design item")
	local icon = enchantName.points.LEFT[1]
	assert(slotText.points.LEFT[1] == enchantRow and slotText.points.LEFT[3] == 6
		and slotText.width == 86 and icon.points.TOPLEFT[2] == 100
		and enchantName.points.LEFT[2] == "RIGHT" and enchantName.points.LEFT[3] == 6
		and enchantName.width == LBIS.BrowserWindow.Window.ScrollFrame:GetWidth() * .6 - 150
		and enchantRowHeight == 46,
		"slot and enchant content must occupy distinct columns without changing row height")
	if design == "99999" then
		assert(sourceText.points.TOPLEFT[1] == LBIS.BrowserWindow.Window.ScrollFrame:GetWidth() * .6)
	else
		assert(sourceText.points.TOPLEFT[1].points.TOPLEFT[1] == LBIS.BrowserWindow.Window.ScrollFrame:GetWidth() * .6)
	end
end
local longName = "Enchant Gloves - A Longer Localized Enchantment Name"
LBIS.EnchantsBySpecAndId.FireMage[123].Slot = "Head~Chest~Hands"
function LBIS:GetSpellInfo(id, callback) callback({ Id = id, Name = longName, Texture = "icon" }) end
local start = #fontStrings
LBIS.EnchantList:UpdateItems()
local fullName, fullSlots
for index = start + 1, #fontStrings do
	if fontStrings[index].text == longName then fullName = fontStrings[index] end
	if fontStrings[index].text == "Head/Chest/Hands" then fullSlots = fontStrings[index] end
end
assert(fullName and fullSlots and fullName.wordWrap and fullName.nonSpaceWrap
	and fullSlots.wordWrap and fullSlots.nonSpaceWrap
	and not rawget(fullName, "height") and not rawget(fullSlots, "height"),
	"long enchant names and multi-slot labels must retain their text and be able to wrap")

local spellCallback, cachedEnchantRow
function LBIS:GetSpellInfo(id, callback) spellCallback = callback end
function LBIS.BrowserWindow:CreateItemRow(item, source, _, point, create, update)
	if cachedEnchantRow then
		update(cachedEnchantRow, item, source)
	else
		cachedEnchantRow = widget()
		cachedEnchantRow.SlotText = false
		create(cachedEnchantRow, item, source)
	end
	return point
end
LBIS.EnchantsBySpecAndId.FireMage[123] = { Id = 123, Slot = "Head" }
LBIS.EnchantList:UpdateItems()
LBIS.EnchantsBySpecAndId.FireMage[123] = { Id = 123, Slot = "Head~Chest" }
LBIS.EnchantList:UpdateItems()
spellCallback({ Id = 123, Name = "Spell", Texture = "icon" })
assert(cachedEnchantRow.SlotText.text == "Head/Chest",
	"a pending enchant load must display the newly selected guide's slots")
print("Zone filtering and enchant source checks passed")
