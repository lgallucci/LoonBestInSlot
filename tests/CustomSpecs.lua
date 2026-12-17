-- Run from the repository root with: lua tests/CustomSpecs.lua
strlen = string.len
strtrim = function(value) return value:match("^%s*(.-)%s*$") end
strsplit = function(separator, value)
	local parts = {}
	for part in (value..separator):gmatch("(.-)"..separator) do
		table.insert(parts, part)
	end
	return table.unpack(parts)
end
getn = function(value) return #value end

local function widget()
	local frame = { children = {}, scripts = {} }
	function frame:SetScript(name, callback) self.scripts[name] = callback end
	function frame:SetText(text) self.text = text end
	function frame:GetText() return self.text end
	function frame:Show() self.shown = true end
	function frame:Hide() self.shown = false end
	function frame:Enable() self.enabled = true end
	function frame:Disable() self.enabled = false end
	function frame:CreateFontString() return widget() end
	function frame:GetWidth() return 800 end
	function frame:GetHeight() return 500 end
	return setmetatable(frame, { __index = function() return function() end end })
end
CreateFrame = function(_, _, parent)
	local frame = widget()
	if parent then table.insert(parent.children, frame) end
	return frame
end

LBIS = { L = setmetatable({}, { __index = function(_, key) return key end }) }
LBISSettings = { SelectedSpec = "Mage: Fire", SelectedGearSet = "All", SelectedEditGearSet = "PreRaid", Tooltip = { FireMage = true } }
LBISServerSettings = { CustomSpecs = {}, CustomList = {}, CustomGuideSets = {} }
LBIS.ItemSources = {}
LBIS.EnchantSources = { [2] = { IsSpell = "False" }, [25] = { IsSpell = "True" } }
for i = 1, 9 do
	LBIS.ItemSources[i] = { Name = "Item "..i, SourceFaction = "B" }
end
LBIS.ItemSources[10] = { Name = "Crafted", SourceFaction = "B", SourceType = "Profession", SourceNumber = "110" }
local errors = {}
function LBIS:Error(message, detail) errors[#errors + 1] = { message, detail } end
dofile("LoonBestInSlot/Model.lua")
local function loadDefault()
	local spec = LBIS:RegisterSpec("Mage", "Fire", "PreRaid")
	LBIS:AddEnchant(spec, "2", "Head")
	LBIS:AddEnchant(spec, "25", "Head")
	for i = 1, 8 do LBIS:AddItem(spec, tostring(i), "Head", "Alt") end
	LBIS:AddItem(spec, "9", "Main Hand~Off Hand", "BIS")
	return spec
end
local default = loadDefault()
local originalItems = LBIS.ItemsBySpecAndId[default.Id]

LBIS.ItemSlotOrder = { Head = 1, ["Main Hand"] = 2, ["Off Hand"] = 3 }
function LBIS:spairs(values, order)
	local keys = {}
	for key in pairs(values) do keys[#keys + 1] = key end
	table.sort(keys, function(a, b) return order(values, a, b) end)
	local index = 0
	return function()
		index = index + 1
		local key = keys[index]
		if key then return key, values[key] end
	end
end
function LBIS:GetItemInfo(id, callback)
	callback({ Id = id, Name = "Item "..id, Link = "Item "..id, Type = "Armor", Texture = "texture" })
end
function LBIS:SetTooltipOnButton() end
LBIS.AutoComplete = { Clear = function() end, Create = function() end }
local rows, cachedRows = {}, {}
local window = {
	SlotDropDown = widget(), GearSetDropDown = widget(), RankDropDown = widget(),
	SourceDropDown = widget(), RaidDropDown = widget(), ScrollBar = widget(),
	Container = widget(), ScrollFrame = widget(),
}
LBIS.BrowserWindow = { Window = window }
function LBIS.BrowserWindow:UpdateItemsForSpec(callback) callback(0) end
function LBIS.BrowserWindow:CreateItemRow(slot, items, name, point, create, update)
	local row = cachedRows[name]
	if row then
		update(row, slot, items)
	else
		row = widget()
		create(row, slot, items)
		cachedRows[name] = row
	end
	rows[slot] = row
	return point
end
function LBIS.BrowserWindow:RefreshCustomSpecButton() end

dofile("LoonBestInSlot/UI/SearchFrame.lua")
dofile("LoonBestInSlot/UI/CustomEditList.lua")
LBIS.SearchFrame:CreateSearch()
LBIS.CustomEditList:UpdateItems()
assert(not default.Custom and #LBISServerSettings.CustomSpecs == 0, "viewing must not create an override")
assert(rows.Head.MoreText.text == "+2", "all default items should be available")

rows.Head.children[7].scripts.OnClick(nil, "LeftButton")
local editor = LBIS.SearchFrame.Frame.ItemListFrame
assert(editor.PageText.text == "1 / 2")
editor.NextPage.scripts.OnClick()
assert(editor.PageText.text == "2 / 2")
assert(editor.CustomButtons[2].ItemId == 8, "last default item must be editable")
editor.CustomButtons[2].DeleteButton.scripts.OnClick(nil, "LeftButton")
assert(default.Custom and #LBISServerSettings.CustomSpecs == 1, "first edit must create an override")
local saved = LBISServerSettings.CustomGuideSets[default.Id]
assert(#saved.PreRaid.Head == 7 and saved.PreRaid.Head[7].ItemId == 7)
assert(saved.PreRaid["Main Hand"][1].ItemId == 9 and saved.PreRaid["Off Hand"][1].ItemId == 9)
assert(LBIS.ItemsByIdAndSpec[7][default.Id] and not LBIS.ItemsByIdAndSpec[8], "active tooltip index must reflect edits")
assert(originalItems[8], "default guide must remain intact")
editor.CustomButtons[1].UpButton.scripts.OnClick(nil, "LeftButton")
assert(editor.PageText.text == "1 / 2" and saved.PreRaid.Head[6].ItemId == 7, "items must move across page boundaries")
assert(#LBISServerSettings.CustomSpecs == 1, "subsequent edits must not duplicate the override")

local createEditRow = LBIS.BrowserWindow.CreateItemRow
UnitFactionGroup = function() return "Alliance" end
function LBIS:IsInSlot() return true end
function LBIS:IsInSource() return true end
function LBIS:IsInZone() return true end
local shown = {}
function LBIS.BrowserWindow:CreateItemRow(item)
	table.insert(shown, item)
	return 0
end
window.ShowUnavailable = function() error("unexpected unavailable message") end
dofile("LoonBestInSlot/UI/ItemList.lua")
LBIS.ItemList:UpdateItems()
assert(#shown == 9, "custom items from all slots must be displayed")
for _, item in ipairs(shown) do assert(item.Id ~= 8, "removed item must not appear in the override") end
assert(LBIS:GetEntriesForId(8)[default.Id] == nil, "removed items must not retain default tooltips")

local alternate = { Custom = {
	Head = { { ItemId = 10, TooltipText = "Crafted" }, { ItemId = 20, TooltipText = "Unknown source" } },
	["Main Hand"] = { { ItemId = 9, TooltipText = "Main" } },
	["Off Hand"] = { { ItemId = 9, TooltipText = "Off" } },
} }
LBIS:SaveCustomOverride(default.Id, alternate)
assert(LBIS:GetEntriesForId(110)[default.Id].Bis == "Crafted", "custom crafted items must have recipe aliases")
assert(LBIS:GetEntriesForId(2)[default.Id].Bis == "", "an enchant sharing a removed item's ID must remain")
assert(LBIS.SpellsByIdAndSpec[25][default.Id], "spell enchants must remain")
shown = {}
LBIS.ItemList:UpdateItems()
assert(#shown == 4 and #errors == 1, "unknown sources and duplicate multi-slot items must remain visible")
assert(shown[3].Id == 9 and shown[3].Bis == "Main" and shown[4].Id == 9 and shown[4].Bis == "Off")
LBIS:SaveCustomOverride(default.Id, saved)

dofile("LoonBestInSlot/Model.lua")
default = loadDefault()
LBIS:LoadCustomSpecs()
assert(default.Custom and not default.CustomOnly, "override must survive reload")
LBIS:DeleteCustomSpec(default.Id)
assert(not default.Custom and LBIS.ClassSpec[default.Id] == default, "deleting an override must restore its default")
assert(not LBISServerSettings.CustomGuideSets[default.Id] and #LBISServerSettings.CustomSpecs == 0)
assert(LBIS.ItemsByIdAndSpec[8][default.Id].Bis == "PreRaid Alt", "deleting must restore the default tooltip index")
assert(LBIS.ItemsByIdAndSpec[2][default.Id].Bis == "PreRaid Alt", "restoring must replace the enchant index with the guide item")
shown = {}
LBIS.ItemList:UpdateItems()
assert(#shown == 9, "deleting the override must restore the default items")
local foundRestored = false
for _, item in ipairs(shown) do
	if item.Id == 8 then foundRestored = true end
end
assert(foundRestored, "the deleted default item must return")
LBIS.CustomEditList:ClearDraft(default.Id)
LBIS.BrowserWindow.CreateItemRow = createEditRow
LBIS.CustomEditList:UpdateItems()
rows.Head.children[7].scripts.OnClick(nil, "LeftButton")
editor.NextPage.scripts.OnClick()
assert(editor.CustomButtons[2].ItemId == 8, "reused editor rows must point to the restored guide")
assert(not default.Custom, "viewing the restored guide must not recreate its override")

local customId = LBIS:RegisterCustomSpec("Mage", "Personal", "My gear")
assert(LBIS.ClassSpec[customId].CustomOnly)
assert(LBIS:GetGuideGearSets(customId)["My gear"] and not LBIS:GetGuideGearSets(customId).Custom,
	"new specs must use the requested initial gear set")
LBIS:DeleteCustomSpec(customId)
assert(not LBIS.ClassSpec[customId] and not LBIS:GetSpecId("Mage: Personal"))
local errorCount = #errors
assert(not LBIS:RegisterCustomSpec("Mage", "Invalid", "") and not LBIS:RegisterCustomSpec("Mage", "Invalid", " All ")
	and not LBIS:RegisterCustomSpec("Mage", "Invalid", nil), "invalid initial gear set names must be rejected")
assert(#errors == errorCount + 3 and not LBIS:GetSpecId("Mage: Invalid"),
	"invalid gear set names must report errors without creating a spec")
LBISServerSettings.CustomList[default.Id] = { Head = { { ItemId = 1, TooltipText = "Legacy" } } }
LBIS:LoadCustomSpecs()
assert(default.Custom and LBIS:GetEntriesForId(1)[default.Id].Bis == "Legacy", "legacy custom lists must migrate into active guides")
assert(#LBISServerSettings.CustomSpecs == 1, "legacy guides must be persisted as overrides")
assert(LBISServerSettings.CustomGuideSets[default.Id].Custom.Head[1].ItemId == 1
	and not LBISServerSettings.CustomList[default.Id], "legacy slots must migrate into a gear set")
LBIS:DeleteCustomSpec(default.Id)
LBIS.CustomEditList:ClearDraft(default.Id)

assert(LBIS.CustomEditList:CreateGearSet(default.Id, " Raid "), "a gear set should be created")
local sets = LBISServerSettings.CustomGuideSets[default.Id]
assert(sets.Raid and sets.PreRaid and #sets.PreRaid.Head == 8,
	"creating a set must preserve the default guide in the override")
assert(LBISSettings.SelectedEditGearSet == "Raid")
assert(not LBIS.CustomEditList:CreateGearSet(default.Id, "raid"), "duplicate names must be rejected")
assert(not LBIS.CustomEditList:CreateGearSet(default.Id, "All"), "the All filter must not be a set name")
assert(not LBIS.CustomEditList:CreateGearSet(default.Id, "  "), "empty names must be rejected")
sets.Raid.Head = {
	{ ItemId = 1, TooltipText = "Raid BIS" }, { ItemId = 2, TooltipText = "Raid enchant" },
	{ ItemId = 3, TooltipText = "Raid alt" },
}
LBIS:SaveCustomOverride(default.Id, sets)
LBIS.CustomEditList:UpdateItems()
assert(rows.Head.ItemList == sets.Raid.Head, "the editor must use the selected set's items")
rows.Head.children[7].scripts.OnClick(nil, "LeftButton")
editor.CustomButtons[3].DeleteButton.scripts.OnClick(nil, "LeftButton")
assert(#sets.Raid.Head == 2 and #sets.PreRaid.Head == 8, "editing one set must not change another")
local otherId = LBIS:RegisterCustomSpec("Mage", "Other", "Starter")
assert(not LBIS:GetGuideGearSets(otherId).Raid, "gear sets must be scoped to their spec")
assert(LBIS.CustomEditList:CreateGearSet(otherId, "Other set"))
LBIS:DeleteCustomSpec(otherId)
LBISSettings.SelectedEditGearSet = "Raid"
local tooltip = LBIS:GetEntriesForId(1)[default.Id].Bis
assert(tooltip == "PreRaid: PreRaid Alt; Raid: Raid BIS", "shared items must show both sets in their tooltips")

function LBIS.BrowserWindow:CreateItemRow(item) table.insert(shown, item); return 0 end
shown = {}
LBISSettings.SelectedGearSet = "Raid"
LBIS.ItemList:UpdateItems()
assert(#shown == 2 and shown[1].Id == 1 and shown[2].Id == 2 and shown[1].GearSet == "Raid",
	"the item browser must filter by set")
shown = {}
LBISSettings.SelectedGearSet = "All"
LBIS.ItemList:UpdateItems()
assert(#shown == 12, "All must include items from both sets, including multi-slot items")

dofile("LoonBestInSlot/Model.lua")
default = loadDefault()
LBIS:LoadCustomSpecs()
sets = LBISServerSettings.CustomGuideSets[default.Id]
assert(sets.Raid.Head[1].ItemId == 1 and #sets.PreRaid.Head == 8, "all sets and their items must survive reload")
assert(LBIS:GetEntriesForId(1)[default.Id].Bis == tooltip, "shared item tooltips must survive reload")
assert(LBIS.CustomEditList:DeleteGearSet(default.Id, "PreRaid"), "shipped sets must be deletable in an override")
assert(not sets.PreRaid and LBIS:GetEntriesForId(1)[default.Id].Bis == "Raid BIS")
assert(not LBIS:GetEntriesForId(8)[default.Id], "deleting a set must remove its items and tooltips")
assert(LBIS.CustomEditList:DeleteGearSet(default.Id, "Raid"), "the last set must be deletable")
assert(not next(sets) and not LBIS:GetEntriesForId(1)[default.Id], "deleting the last set must leave an empty guide")
assert(LBIS:GetEntriesForId(2)[default.Id].Bis == "", "removing shared items must restore their enchant tooltip")
assert(LBIS.CustomEditList:CreateGearSet(default.Id, "Empty"), "a set can be created after all sets are deleted")
dofile("LoonBestInSlot/Model.lua")
default = loadDefault()
LBIS:LoadCustomSpecs()
assert(LBISServerSettings.CustomGuideSets[default.Id].Empty, "empty sets must survive reload")
LBIS:DeleteCustomSpec(default.Id)
assert(LBIS.ItemsByIdAndSpec[8][default.Id].GearSet == "PreRaid", "deleting an override must restore shipped sets")
table.insert(LBISServerSettings.CustomSpecs, { Class = "Mage", Spec = "Legacy" })
LBISServerSettings.CustomList.LegacyMage = { Head = { { ItemId = 3, TooltipText = "Old custom item" } } }
LBIS:LoadCustomSpecs()
assert(LBIS.ClassSpec.LegacyMage.CustomOnly and LBISServerSettings.CustomGuideSets.LegacyMage.Custom.Head[1].ItemId == 3,
	"existing custom specs must migrate their saved slots")
assert(not LBISServerSettings.CustomList.LegacyMage and LBIS:GetEntriesForId(3).LegacyMage.Bis == "Old custom item",
	"migrated custom spec items must remain active")
local namedId = LBIS:RegisterCustomSpec("Mage", "Named", " Dungeon ")
dofile("LoonBestInSlot/Model.lua")
loadDefault()
LBIS:LoadCustomSpecs()
assert(LBIS:GetGuideGearSets(namedId).Dungeon and not LBIS:GetGuideGearSets(namedId).Custom,
	"the named initial gear set must survive reload")
print("Custom spec regression checks passed")
