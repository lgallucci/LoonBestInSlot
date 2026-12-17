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
LBISSettings = { SelectedSpec = "Mage: Fire", Tooltip = { FireMage = true } }
LBISServerSettings = { CustomSpecs = {}, CustomList = {} }
dofile("LoonBestInSlot/Model.lua")
local default = LBIS:RegisterSpec("Mage", "Fire", "PreRaid", "guide-url")
LBIS.ItemsBySpecAndId[default.Id] = {}
for i = 1, 8 do
	LBIS.ItemsBySpecAndId[default.Id][i] = {
		Id = i, Slot = "Head", SortOrder = i, Bis = "PreRaid Alt",
	}
end
LBIS.ItemsBySpecAndId[default.Id][9] = {
	Id = 9, Slot = "Main Hand~Off Hand", SortOrder = 9, Bis = "PreRaid BIS",
}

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
local saved = LBISServerSettings.CustomList[default.Id]
assert(#saved.Head == 7 and saved.Head[7].ItemId == 7)
assert(saved["Main Hand"][1].ItemId == 9 and saved["Off Hand"][1].ItemId == 9)
assert(LBIS.CustomEditList.Items[7][default.Id] and not LBIS.CustomEditList.Items[8])
assert(LBIS.ItemsBySpecAndId[default.Id][8], "default guide must remain intact")
editor.CustomButtons[1].UpButton.scripts.OnClick(nil, "LeftButton")
assert(editor.PageText.text == "1 / 2" and saved.Head[6].ItemId == 7, "items must move across page boundaries")
assert(#LBISServerSettings.CustomSpecs == 1, "subsequent edits must not duplicate the override")

local originalItems = LBIS.ItemsBySpecAndId[default.Id]
local createEditRow = LBIS.BrowserWindow.CreateItemRow
LBIS.ItemSources = {}
for i = 1, 9 do
	LBIS.ItemSources[i] = { Name = "Item "..i, SourceFaction = "B" }
end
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

dofile("LoonBestInSlot/Model.lua")
default = LBIS:RegisterSpec("Mage", "Fire", "PreRaid", "guide-url")
LBIS.ItemsBySpecAndId[default.Id] = originalItems
LBIS:LoadCustomSpecs()
assert(default.Custom and not default.CustomOnly and default.Uri == "guide-url", "override must survive reload")
LBIS:DeleteCustomSpec(default.Id)
assert(not default.Custom and LBIS.ClassSpec[default.Id] == default, "deleting an override must restore its default")
assert(not LBISServerSettings.CustomList[default.Id] and #LBISServerSettings.CustomSpecs == 0)
assert(not LBIS.CustomEditList.Items[7], "deleting must remove the tooltip index")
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

local customId = LBIS:RegisterCustomSpec("Mage", "Personal")
assert(LBIS.ClassSpec[customId].CustomOnly)
LBIS:DeleteCustomSpec(customId)
assert(not LBIS.ClassSpec[customId] and not LBIS:GetSpecId("Mage: Personal"))
print("Custom spec regression checks passed")
