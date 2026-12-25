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
time = function() return 0 end

local function widget()
	local frame = { children = {}, scripts = {}, points = {} }
	function frame:SetScript(name, callback) self.scripts[name] = callback end
	function frame:SetPoint(point, ...) self.points[point] = { ... } end
	function frame:SetText(text) self.text = text end
	function frame:SetTextColor(...) self.textColor = { ... } end
	function frame:GetText() return self.text end
	function frame:Show() self.shown = true end
	function frame:Hide() self.shown = false end
	function frame:Enable() self.enabled = true end
	function frame:Disable() self.enabled = false end
	function frame:IsEnabled() return self.enabled end
	function frame:CreateFontString(_, _, font)
		local text = widget()
		text.font = font
		table.insert(self.children, text)
		return text
	end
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
dofile("LoonBestInSlot/Localization/localization.ui.lua")
dofile("LoonBestInSlot/Localization/localization.zones.lua")
GameTooltip = {
	SetOwner = function(self, owner) self.owner = owner end,
	SetText = function(self, text) self.text = text end,
	Show = function(self) self.shown = true end,
	Hide = function(self) self.shown = false end,
	IsShown = function(self) return self.shown end,
	IsOwned = function(self, owner) return self.owner == owner end,
}
LBISSettings = { SelectedSpec = "Mage: Fire", SelectedGearSet = "All", SelectedEditGearSet = "PreRaid", SelectedRank = "All", Tooltip = { FireMage = true } }
LBISServerSettings = { CustomSpecs = {}, CustomList = {}, CustomGuideSets = {} }
dofile("LoonBestInSlot/Core/Common.lua")
LBIS.ItemSources = {}
LBIS.EnchantSources = { [2] = { IsSpell = "False" }, [25] = { IsSpell = "True" } }
for i = 1, 9 do
	LBIS.ItemSources[i] = { Name = "Item "..i, SourceFaction = "B" }
end
LBIS.ItemSources[10] = { Name = "Crafted", SourceFaction = "B", SourceType = "Profession", SourceNumber = "110" }
local errors = {}
function LBIS:Error(message, detail) errors[#errors + 1] = { message, detail } end
dofile("LoonBestInSlot/Data/Model.lua")
dofile("LoonBestInSlot/Data/GearSets.lua")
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
local draft = LBIS.GearSets:GetGearSets(default.Id)
assert(draft.PreRaid.Head[8].Id == 8 and LBIS.GearSets:GetGearSets(default.Id) == draft
	and not LBISServerSettings.CustomGuideSets[default.Id] and not default.Custom,
	"drafts must be available without the editor and must not create an override")
LBIS.GearSets:ClearDraft(default.Id)
assert(LBIS.GearSets:GetGearSets(default.Id) ~= draft,
	"clearing a draft must rebuild it from the shipped guide")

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
local addItem
LBIS.AutoComplete = { Clear = function() end, Create = function(_, _, _, callback) addItem = callback end }
local rows, cachedRows = {}, {}
local window = {
	SlotDropDown = widget(), GearSetDropDown = widget(), RankFilter = widget(),
	SourceDropDown = widget(), RaidDropDown = widget(), ScrollBar = widget(),
	Container = widget(), ScrollFrame = widget(), ColumnHeaders = widget(),
}
LBIS.BrowserWindow = { Window = window }
function LBIS.BrowserWindow:BindRowHover() end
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
local slotLabel = rows.Head.children[1]
assert(slotLabel.text == "Head" and slotLabel.font == "GameFontNormalSmall"
	and slotLabel.textColor[1] == 1 and slotLabel.textColor[2] == .73 and slotLabel.textColor[3] == .4,
	"edit overview slot labels must match the item and enchant rows")
for index, buttons in ipairs(rows.Head.CustomButtons) do
	assert(not buttons.PositionText
		and buttons.ItemButton.points.TOPLEFT[2] == LBIS.CustomEditList:GetItemColumnX(index),
		"item icons must align with the shared numbered columns without repeated row numbers")
end
assert(not rows.Head.EmptyText.shown and rows.Head.EmptyText.text == LBIS.UIText.NoItems,
	"the empty message must be localized and hidden for populated slots")
assert(rows.Head.MoreButton.points.LEFT[1] == rows.Head.CustomButtons[6].ItemButton
	and rows.Head.MoreButton.points.LEFT[2] == "RIGHT"
	and rows.Head.MoreButton.points.LEFT[3] == 6,
	"overflow must sit immediately after the sixth item")
local headItems = rows.Head.ItemList
headItems[1].Rank, headItems[2].Rank = "BIS", "BIS"
LBIS.CustomEditList:UpdateItems()
assert(rows.Head.CustomButtons[1].RankText.text == "BIS"
	and rows.Head.CustomButtons[2].RankText.text == "BIS",
	"multiple items must retain their independent BIS labels")
headItems[1].Rank, headItems[2].Rank = "Alt", "Alt"
LBIS.CustomEditList:UpdateItems()

local moreButton = rows.Head.MoreButton
moreButton.scripts.OnEnter(moreButton)
assert(moreButton.shown and GameTooltip.shown and GameTooltip.owner == moreButton
	and GameTooltip.text == LBIS.UIText.MoreItems:format(2), "overflow must explain the remaining item count")
moreButton.scripts.OnLeave(moreButton)
assert(not GameTooltip.shown, "overflow tooltip must close on mouse leave")
moreButton.scripts.OnEnter(moreButton)
local eighth = table.remove(headItems)
LBIS.CustomEditList:UpdateItems()
assert(rows.Head.MoreText.text == "+1" and GameTooltip.shown and GameTooltip.text == LBIS.UIText.MoreItem:format(1),
	"one remaining item must use the singular tooltip")
local seventh = table.remove(headItems)
LBIS.CustomEditList:UpdateItems()
assert(not moreButton.shown and not GameTooltip.shown and rows.Head.MoreText.text == "",
	"overflow and its tooltip must be hidden when all items fit")
table.insert(headItems, seventh)
table.insert(headItems, eighth)
LBIS.CustomEditList:UpdateItems()
local originalHeadItems = {}
for index, item in ipairs(headItems) do originalHeadItems[index] = item end
for index = #headItems, 1, -1 do table.remove(headItems, index) end
LBIS.CustomEditList:UpdateItems()
assert(rows.Head.EmptyText.shown and not moreButton.shown,
	"an empty slot must show its message and hide overflow")
for _, item in ipairs(originalHeadItems) do table.insert(headItems, item) end
LBIS.CustomEditList:UpdateItems()
assert(not rows.Head.EmptyText.shown and moreButton.shown,
	"reusing a populated row must hide the empty message and restore overflow")

local editButton = rows.Head.EditButton
editButton.scripts.OnEnter(editButton)
assert(GameTooltip.shown and GameTooltip.owner == editButton
	and GameTooltip.text == LBIS.UIText.EditSlotItems:format("Head"), "edit tooltip must identify the slot")
editButton.scripts.OnLeave(editButton)
assert(not GameTooltip.shown, "edit tooltip must close on mouse leave")
local handEdit = rows["Main Hand"].EditButton
handEdit.scripts.OnEnter(handEdit)
assert(GameTooltip.text == LBIS.UIText.EditSlotItems:format("Main Hand"),
	"each edit tooltip must use its own slot")
handEdit.scripts.OnLeave(handEdit)

rows.Head.EditButton.scripts.OnClick(nil, "LeftButton")
local editor = LBIS.SearchFrame.Frame.ItemListFrame
assert(LBIS.SearchFrame.Frame.Title.text == LBIS.UIText.EditingSlotSet:format("Head", "PreRaid")
	and LBIS.SearchFrame.Frame.SearchLabel.text == LBIS.UIText.AddAnItem
	and LBIS.SearchFrame.Frame.BackButton.text == LBIS.UIText.GearOverview
	and not window.ColumnHeaders.shown,
	"the editor must identify the slot and gear set, search section and way back")
for index, buttons in ipairs(editor.CustomButtons) do
	assert(buttons.ItemButton.points.TOPLEFT[2] == 30
		and buttons.ItemButton.points.TOPLEFT[3] == -8 - (index - 1) * 58,
		"editor items must appear in one vertical ordered column")
end
for _, action in ipairs({
	{ editor.CustomButtons[1].UpButton, LBIS.UIText.MoveUp },
	{ editor.CustomButtons[1].DownButton, LBIS.UIText.MoveDown },
	{ editor.CustomButtons[1].DeleteButton, LBIS.UIText.RemoveItem },
}) do
	action[1].scripts.OnEnter(action[1])
	assert(GameTooltip.shown and GameTooltip.text == action[2], "editor actions must explain themselves on hover")
	action[1].scripts.OnLeave(action[1])
	assert(not GameTooltip.shown)
end
assert(editor.PageText.text == "1 / 2")
assert(editor.CustomButtons[1].NumberText.text == "1: " and editor.CustomButtons[6].NumberText.text == "6: ",
	"the first page must show the first six positions")
assert(editor.CustomButtons[1].RankText.text == "Alt", "the editor must show only the default guide's rank")
editor.NextPage.scripts.OnClick()
assert(editor.PageText.text == "2 / 2")
assert(editor.CustomButtons[1].NumberText.text == "7: " and editor.CustomButtons[2].NumberText.text == "8: ",
	"the second page must continue numbering from the first")
assert(editor.CustomButtons[2].ItemId == 8, "last default item must be editable")
editor.CustomButtons[2].DeleteButton.scripts.OnClick(nil, "LeftButton")
assert(default.Custom and #LBISServerSettings.CustomSpecs == 1, "first edit must create an override")
local saved = LBISServerSettings.CustomGuideSets[default.Id]
assert(#saved.PreRaid.Head == 7 and saved.PreRaid.Head[7].Id == 7)
assert(saved.PreRaid["Main Hand"][1].Id == 9 and saved.PreRaid["Off Hand"][1].Id == 9)
assert(saved.PreRaid.Head[1].Rank == "Alt" and LBIS.ItemsByIdAndSpec[1][default.Id].Bis == "PreRaid Alt",
	"copying a default guide must preserve its rank without duplicating the gear set")
assert(LBIS.ItemsByIdAndSpec[7][default.Id] and not LBIS.ItemsByIdAndSpec[8], "active tooltip index must reflect edits")
assert(originalItems[8], "default guide must remain intact")
editor.CustomButtons[1].UpButton.scripts.OnClick(nil, "LeftButton")
assert(editor.PageText.text == "1 / 2" and saved.PreRaid.Head[6].Id == 7, "items must move across page boundaries")
assert(editor.CustomButtons[6].NumberText.text == "6: ", "moving an item to the previous page must update its position")
assert(#LBISServerSettings.CustomSpecs == 1, "subsequent edits must not duplicate the override")
local rankBox = editor.CustomButtons[1].RankText
rankBox:SetText("BIS")
rankBox.scripts.OnTextChanged(rankBox, true)
assert(saved.PreRaid.Head[1].Rank == "BIS" and LBIS.ItemsByIdAndSpec[1][default.Id].Bis == "PreRaid BIS",
	"editing a rank must update the guide and tooltip")
rankBox:SetText("Alt")
rankBox.scripts.OnTextChanged(rankBox, true)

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
	Head = { { Id = 10, Rank = "Crafted" }, { Id = 20, Rank = "Unknown source" } },
	["Main Hand"] = { { Id = 9, Rank = "Main" } },
	["Off Hand"] = { { Id = 9, Rank = "Off" } },
} }
LBIS:SaveCustomOverride(default.Id, alternate)
assert(LBIS:GetEntriesForId(110)[default.Id].Bis == "Custom Crafted", "custom crafted items must have recipe aliases")
assert(LBIS:GetEntriesForId(2)[default.Id].Bis == "", "an enchant sharing a removed item's ID must remain")
assert(LBIS.SpellsByIdAndSpec[25][default.Id], "spell enchants must remain")
shown = {}
LBIS.ItemList:UpdateItems()
assert(#shown == 4 and #errors == 1, "unknown sources and duplicate multi-slot items must remain visible")
assert(shown[3].Id == 9 and shown[3].Bis == "Custom Main" and shown[4].Id == 9 and shown[4].Bis == "Custom Off")
LBIS:SaveCustomOverride(default.Id, saved)

dofile("LoonBestInSlot/Data/Model.lua")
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
rows.Head.EditButton.scripts.OnClick(nil, "LeftButton")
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
LBISServerSettings.CustomList[default.Id] = { Head = {
	{ ItemId = 1, TooltipText = "Custom #1" },
	{ ItemId = 2, TooltipText = "Preferred healing" },
	3,
	{ Id = 4, Rank = "BIS" },
} }
LBIS:ConvertCustomList(LBISServerSettings.CustomList[default.Id].Head)
LBIS:LoadCustomSpecs()
assert(default.Custom and LBIS:GetEntriesForId(1)[default.Id].Bis == "Custom #1",
	"old default tooltip labels must not gain a duplicate Custom prefix")
assert(LBIS:GetEntriesForId(2)[default.Id].Bis == "Custom Preferred healing"
	and LBIS:GetEntriesForId(3)[default.Id].Bis == "Custom #3"
	and LBIS:GetEntriesForId(4)[default.Id].Bis == "Custom BIS",
	"old item tables, numeric items, and current entries must all migrate")
assert(#LBISServerSettings.CustomSpecs == 1, "legacy guides must be persisted as overrides")
local migrated = LBISServerSettings.CustomGuideSets[default.Id].Custom.Head
assert(migrated[1].Id == 1 and migrated[1].ItemId == 1 and migrated[1].TooltipText == "Custom #1"
	and migrated[2].Rank == "Preferred healing" and migrated[3].Rank == "#3"
	and not LBISServerSettings.CustomList[default.Id], "legacy slots must migrate into a gear set")
LBIS:LoadCustomSpecs()
assert(LBIS:GetEntriesForId(1)[default.Id].Bis == "Custom #1" and migrated[2].Rank == "Preferred healing",
	"reloading must not change previously migrated labels")
LBIS:DeleteCustomSpec(default.Id)
LBIS.CustomEditList:ClearDraft(default.Id)

LBISServerSettings.CustomSpecs = { { Class = "Mage", Spec = "Legacy" } }
LBISServerSettings.CustomGuideSets.LegacyMage = {
	Custom = { Head = { { ItemId = 5, TooltipText = "Custom #1" }, 6, { Id = 7, Rank = "Alt" } } },
	["Custom (Imported)"] = { Head = { { Id = 9, Rank = "Existing" } } },
}
LBISServerSettings.CustomList.LegacyMage = { Head = { { ItemId = 8, TooltipText = "Backup choice" } } }
LBIS:LoadCustomSpecs()
local recovered = LBISServerSettings.CustomGuideSets.LegacyMage.Custom.Head
assert(recovered[1].Id == 5 and recovered[1].Rank == "#1" and recovered[2].Id == 6 and recovered[2].Rank == "#2"
	and recovered[3].Id == 7 and recovered[3].Rank == "Alt",
	"legacy items already moved into gear sets must be recovered without changing current items")
assert(LBIS:GetEntriesForId(5).LegacyMage.Bis == "Custom #1" and LBIS:GetEntriesForId(6).LegacyMage.Bis == "Custom #2",
	"recovered custom-spec items must be indexed for tooltips")
LBISSettings.SelectedSpec, LBISSettings.SelectedEditGearSet = "Mage: Legacy", "Custom"
LBIS.CustomEditList:UpdateItems()
assert(rows.Head.ItemList == recovered and rows.Head.CustomButtons[1].ItemId == 5,
	"recovered items must be available in the editor")
local imported = LBISServerSettings.CustomGuideSets.LegacyMage["Custom (Imported 2)"]
assert(imported and imported.Head[1].Id == 8 and imported.Head[1].Rank == "Backup choice"
	and LBIS:GetEntriesForId(9).LegacyMage.Bis == "Custom (Imported) Existing"
	and not LBISServerSettings.CustomList.LegacyMage,
	"overlapping legacy and current lists must both survive migration without overwriting existing sets")
LBIS:LoadCustomSpecs()
assert(recovered[1].Rank == "#1" and LBIS:GetEntriesForId(5).LegacyMage.Bis == "Custom #1"
	and LBISServerSettings.CustomGuideSets.LegacyMage["Custom (Imported 2)"] == imported
	and not LBISServerSettings.CustomGuideSets.LegacyMage["Custom (Imported 3)"],
	"recovering a gear set must be idempotent")
dofile("LoonBestInSlot/Data/Model.lua")
default = loadDefault()
LBIS:LoadCustomSpecs()
assert(LBIS:GetEntriesForId(5).LegacyMage.Bis == "Custom #1"
	and LBIS:GetEntriesForId(8).LegacyMage.Bis == "Custom (Imported 2) Backup choice",
	"migrated items and their labels must survive a fresh model load")
LBIS:DeleteCustomSpec("LegacyMage")
LBISSettings.SelectedSpec = "Mage: Fire"

assert(LBIS.CustomEditList:CreateGearSet(default.Id, " Raid "), "a gear set should be created")
local sets = LBISServerSettings.CustomGuideSets[default.Id]
assert(sets.Raid and sets.PreRaid and #sets.PreRaid.Head == 8,
	"creating a set must preserve the default guide in the override")
assert(LBISSettings.SelectedEditGearSet == "Raid")
assert(not LBIS.CustomEditList:CreateGearSet(default.Id, "raid"), "duplicate names must be rejected")
assert(not LBIS.CustomEditList:CreateGearSet(default.Id, "All"), "the All filter must not be a set name")
assert(not LBIS.CustomEditList:CreateGearSet(default.Id, "  "), "empty names must be rejected")
sets.Raid.Head = {
	{ Id = 1, Rank = "BIS" }, { Id = 2, Rank = "enchant" },
	{ Id = 3, Rank = "alt" },
}
LBIS:SaveCustomOverride(default.Id, sets)
LBIS.CustomEditList:UpdateItems()
assert(rows.Head.ItemList == sets.Raid.Head, "the editor must use the selected set's items")
assert(rows.Head.EditButton == editButton, "cached gear rows must retain their edit button")
editButton.scripts.OnEnter(editButton)
assert(GameTooltip.text == LBIS.UIText.EditSlotItems:format(rows.Head.Slot),
	"the cached row's edit tooltip must use its current slot")
editButton.scripts.OnLeave(editButton)
rows.Head.EditButton.scripts.OnClick(nil, "LeftButton")
editor.CustomButtons[3].DeleteButton.scripts.OnClick(nil, "LeftButton")
assert(#sets.Raid.Head == 2 and #sets.PreRaid.Head == 8, "editing one set must not change another")
local otherId = LBIS:RegisterCustomSpec("Mage", "Other", "Starter")
assert(not LBIS:GetGuideGearSets(otherId).Raid, "gear sets must be scoped to their spec")
assert(LBIS.CustomEditList:CreateGearSet(otherId, "Other set"))
LBIS:DeleteCustomSpec(otherId)
LBISSettings.SelectedEditGearSet = "Raid"
local tooltip = LBIS:GetEntriesForId(1)[default.Id].Bis
assert(tooltip == "PreRaid Alt; Raid BIS", "shared items must show both sets in their tooltips")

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
LBISSettings.SelectedRank = "BIS"
shown = {}
LBIS.ItemList:UpdateItems()
assert(#shown == 3 and shown[1].Id == 9 and shown[2].Id == 9
	and shown[3].Id == 1 and shown[3].GearSet == "Raid",
	"BIS-only must show the matching membership, not another set's rank for the same item")
LBISSettings.SelectedGearSet = "PreRaid"
shown = {}
LBIS.ItemList:UpdateItems()
assert(#shown == 2 and shown[1].Id == 9 and shown[2].Id == 9, "BIS-only must respect the selected gear set")
LBISSettings.SelectedGearSet = "Raid"
shown = {}
LBIS.ItemList:UpdateItems()
assert(#shown == 1 and shown[1].Id == 1, "BIS-only must include matching custom guide items")
LBISSettings.SelectedRank = "All"
LBISSettings.SelectedGearSet = "All"

dofile("LoonBestInSlot/Data/Model.lua")
default = loadDefault()
LBIS:LoadCustomSpecs()
sets = LBISServerSettings.CustomGuideSets[default.Id]
assert(sets.Raid.Head[1].Id == 1 and #sets.PreRaid.Head == 8, "all sets and their items must survive reload")
assert(LBIS:GetEntriesForId(1)[default.Id].Bis == tooltip, "shared item tooltips must survive reload")
assert(LBIS.CustomEditList:DeleteGearSet(default.Id, "PreRaid"), "shipped sets must be deletable in an override")
assert(not sets.PreRaid and LBIS:GetEntriesForId(1)[default.Id].Bis == "Raid BIS")
assert(not LBIS:GetEntriesForId(8)[default.Id], "deleting a set must remove its items and tooltips")
assert(LBIS.CustomEditList:DeleteGearSet(default.Id, "Raid"), "the last set must be deletable")
assert(not next(sets) and not LBIS:GetEntriesForId(1)[default.Id], "deleting the last set must leave an empty guide")
assert(LBIS:GetEntriesForId(2)[default.Id].Bis == "", "removing shared items must restore their enchant tooltip")
assert(LBIS.CustomEditList:CreateGearSet(default.Id, "Empty"), "a set can be created after all sets are deleted")
dofile("LoonBestInSlot/Data/Model.lua")
default = loadDefault()
LBIS:LoadCustomSpecs()
assert(LBISServerSettings.CustomGuideSets[default.Id].Empty, "empty sets must survive reload")
LBIS:DeleteCustomSpec(default.Id)
assert(LBIS.ItemsByIdAndSpec[8][default.Id].GearSet == "PreRaid", "deleting an override must restore shipped sets")
table.insert(LBISServerSettings.CustomSpecs, { Class = "Mage", Spec = "Legacy" })
LBISServerSettings.CustomList.LegacyMage = { Head = { 3 } }
LBIS:ConvertCustomList(LBISServerSettings.CustomList.LegacyMage.Head)
LBIS:LoadCustomSpecs()
assert(LBIS.ClassSpec.LegacyMage.CustomOnly and LBISServerSettings.CustomGuideSets.LegacyMage.Custom.Head[1].Id == 3,
	"existing custom specs must migrate their saved slots")
assert(not LBISServerSettings.CustomList.LegacyMage and LBIS:GetEntriesForId(3).LegacyMage.Bis == "Custom #1",
	"migrated custom spec items must remain active")
local namedId = LBIS:RegisterCustomSpec("Mage", "Named", " Dungeon ")
dofile("LoonBestInSlot/Data/Model.lua")
loadDefault()
LBIS:LoadCustomSpecs()
assert(LBIS:GetGuideGearSets(namedId).Dungeon and not LBIS:GetGuideGearSets(namedId).Custom,
	"the named initial gear set must survive reload")
LBISSettings.SelectedSpec = "Mage: Named"
LBISSettings.SelectedEditGearSet = "Dungeon"
LBIS.BrowserWindow.CreateItemRow = createEditRow
LBIS.CustomEditList:UpdateItems()
rows.Head.EditButton.scripts.OnClick(nil, "LeftButton")
addItem(1)
local added = LBIS:GetGuideGearSets(namedId).Dungeon.Head[1]
assert(added.Id == 1 and added.Rank == "BIS" and LBIS:GetEntriesForId(1)[namedId].Bis == "Dungeon BIS",
	"new items must store a rank and display it with their gear set")
rankBox = editor.CustomButtons[1].RankText
rankBox:SetText("Alt")
rankBox.scripts.OnTextChanged(rankBox, true)
assert(added.Rank == "Alt" and LBIS:GetEntriesForId(1)[namedId].Rank == "Alt"
	and LBIS:GetEntriesForId(1)[namedId].Bis == "Dungeon Alt", "edited ranks must use the shared guide model")
shown = {}
function LBIS.BrowserWindow:CreateItemRow(item) table.insert(shown, item); return 0 end
LBIS.ItemList:UpdateItems()
assert(#shown == 1 and shown[1].Bis == "Dungeon Alt", "the item browser must show the gear set and edited rank")
dofile("LoonBestInSlot/Data/Model.lua")
loadDefault()
LBIS:LoadCustomSpecs()
assert(LBIS:GetEntriesForId(1)[namedId].Rank == "Alt" and LBIS:GetEntriesForId(1)[namedId].Bis == "Dungeon Alt",
	"edited ranks must survive reload")
rankBox:SetText("")
rankBox.scripts.OnTextChanged(rankBox, true)
assert(LBIS:GetEntriesForId(1)[namedId].Bis == "Dungeon", "an empty rank must show the gear set without a trailing space")
local manyItems = {}
for i = 1, 13 do manyItems[i] = { Id = 1, Rank = "BIS" } end
LBIS.SearchFrame:ShowSearchFrame("Head", manyItems, function() end, function() end)
editor.NextPage.scripts.OnClick()
assert(editor.CustomButtons[6].NumberText.text == "12: ", "the second page must end at position 12")
editor.NextPage.scripts.OnClick()
assert(editor.CustomButtons[1].NumberText.text == "13: " and not editor.CustomButtons[2].NumberText.shown,
	"the third page must start at position 13 and hide empty entries")
editor.CustomButtons[1].DeleteButton.scripts.OnClick(nil, "LeftButton")
assert(editor.PageText.text == "2 / 2" and editor.CustomButtons[6].NumberText.text == "12: ",
	"deleting the final item on a page must restore the previous page's positions")

local preRaid = LBIS:RegisterSpec("Druid", "Balance", "PreRaid")
local raid = LBIS:RegisterSpec("Druid", "Balance", "Raid")
assert(LBIS.ClassSpec[preRaid.Id] == preRaid, "additional gear sets must not replace the registered spec")
LBIS:AddItem(preRaid, "1", "Head", "Alt")
LBIS:AddItem(raid, "1", "Head", "BIS")
LBIS:AddItem(raid, "3", "Chest", "BIS")
LBIS:AddEnchant(preRaid, "25", "Head")
LBIS:AddEnchant(raid, "25", "Legs")
local shippedSets = LBIS:GetGuideGearSets(preRaid.Id)
assert(shippedSets.PreRaid.Head[1].Rank == "Alt" and shippedSets.Raid.Head[1].Rank == "BIS"
	and shippedSets.Raid.Chest[1].Id == 3, "shipped sets must retain shared items and their ranks")
assert(LBIS:GetEntriesForId(1)[preRaid.Id].Bis == "PreRaid Alt; Raid BIS",
	"shared shipped items must show both sets in tooltips")
assert(LBIS.EnchantsBySpecAndId[preRaid.Id][25].Slot == "Head~Legs",
	"shared enchants must retain slots from both sets")
LBISSettings.SelectedSpec = "Druid: Balance"
LBISSettings.SelectedGearSet = "PreRaid"
shown = {}
LBIS.ItemList:UpdateItems()
assert(#shown == 1 and shown[1].Id == 1 and shown[1].Bis == "PreRaid Alt",
	"the browser must display shared items in the pre-raid set")
LBISSettings.SelectedGearSet = "Raid"
shown = {}
LBIS.ItemList:UpdateItems()
assert(#shown == 2 and shown[1].Id == 1 and shown[1].Bis == "Raid BIS",
	"the browser must display shared items in the raid set")
LBIS:AddItem(raid, "4", "Hands", "bIs Mit")
LBIS:AddItem(raid, "5", "Legs", "BISCUIT")
LBIS:AddItem(raid, "6", "Waist", "")
LBISSettings.SelectedRank = "BIS"
LBISSettings.SelectedGearSet = "All"
shown = {}
LBIS.ItemList:UpdateItems()
assert(#shown == 3 and shown[1].Id == 1 and shown[2].Id == 3 and shown[3].Id == 4,
	"BIS-only must match case-insensitive whole-word ranks, including qualified ranks")
LBISSettings.SelectedRank = "All"
LBISServerSettings.CustomGuideSets[preRaid.Id] = { Custom = { Head = { { Id = 3, Rank = "Alt" } } } }
LBIS:ApplyUserGuide(preRaid.Id)
assert(not LBIS:GetEntriesForId(1)[preRaid.Id], "overrides must remove shared shipped item tooltips")
LBIS:RestoreDefaultGuide(preRaid.Id)
assert(LBIS:GetEntriesForId(1)[preRaid.Id].Bis == "PreRaid Alt; Raid BIS",
	"restoring shipped sets must restore shared tooltips")
print("Custom spec regression checks passed")
