-- Run from the repository root with: lua tests/SearchEditor.lua
strtrim = function(value) return value:match("^%s*(.-)%s*$") end
getn = function(value) return #value end
IsShiftKeyDown = function() return false end
GameFontHighlightSmall = {}

local function widget(parent)
	local frame = { parent = parent, points = {}, scripts = {}, children = {}, shown = true, value = 0 }
	function frame:SetPoint(point, ...) self.points[point] = { ... } end
	function frame:ClearAllPoints() self.points = {} end
	function frame:SetScript(name, callback) self.scripts[name] = callback end
	function frame:SetSize(width, height) self.width, self.height = width, height end
	function frame:SetWidth(width) self.width = width end
	function frame:SetHeight(height) self.height = height end
	function frame:GetWidth() return rawget(self, "width") or 775 end
	function frame:GetHeight() return rawget(self, "height") or 300 end
	function frame:SetText(text) self.text = text end
	function frame:GetText() return self.text end
	function frame:Show() self.shown = true end
	function frame:Hide() self.shown = false end
	function frame:Enable() self.enabled = true end
	function frame:Disable() self.enabled = false end
	function frame:IsEnabled() return rawget(self, "enabled") end
	function frame:SetMinMaxValues(minimum, maximum) self.minimum, self.maximum = minimum, maximum end
	function frame:GetMinMaxValues() return self.minimum, self.maximum end
	function frame:GetValue() return self.value end
	function frame:SetValue(value)
		self.value = value
		if self.scripts.OnValueChanged then self.scripts.OnValueChanged(self, value) end
	end
	function frame:GetParent() return self.parent end
	function frame:SetVerticalScroll(value) self.scroll = value end
	function frame:LockHighlight() self.highlighted = true end
	function frame:UnlockHighlight() self.highlighted = false end
	function frame:ClearFocus() self.focused = false end
	function frame:CreateFontString() return widget(self) end
	return setmetatable(frame, { __index = function() return function() end end })
end
CreateFrame = function(_, _, parent)
	local frame = widget(parent)
	if parent then table.insert(parent.children, frame) end
	return frame
end
GameTooltip = {
	SetOwner = function(self, owner) self.owner = owner end,
	IsOwned = function(self, owner) return self.owner == owner end,
	SetItemByID = function(self, id) self.itemId = id end,
	Show = function(self) self.shown = true end,
	Hide = function(self) self.shown = false end,
}
local timers = {}
C_Timer = { NewTimer = function(_, callback)
	local timer = { callback = callback }
	function timer:Cancel() self.cancelled = true end
	table.insert(timers, timer)
	return timer
end }

LBIS = {}
GetLocale = function() return os.getenv("LBIS_TEST_LOCALE") or "enUS" end
dofile("LoonBestInSlot/Localization/localization.ui.lua")
for _, locale in ipairs({ "deDE", "es", "frFR", "koKR", "ruRU", "zhCN", "zhTW" }) do
	dofile("LoonBestInSlot/Localization/localization.ui."..locale..".lua")
end
LBISSettings = { SelectedEditGearSet = "PreRaid" }
LBISServerSettings = { ItemCache = {
	[1] = { Id = 1, Name = "Mighty [Helm]", Link = "[Mighty Helm]", Slot = "Head", Type = "Armor" },
	[2] = { Id = 2, Name = "Heavy Helm", Link = "[Heavy Helm]", Slot = "Head", Type = "Armor" },
	[3] = { Id = 3, Name = "Mighty Helm", Link = "[Mighty Helm]", Slot = "Hands", Type = "Armor" },
} }
function LBIS:GetItemInfo(id, callback) callback(LBISServerSettings.ItemCache[id]) end
function LBIS:SetTooltipOnButton() end
local window = {
	ScrollFrame = widget(), ScrollBar = widget(), Container = widget(), ColumnHeaders = widget(),
}
window.ScrollBar:Enable()
LBIS.BrowserWindow = { Window = window }
dofile("LoonBestInSlot/UI/AutoComplete.lua")
dofile("LoonBestInSlot/UI/SearchFrame.lua")
LBIS.SearchFrame:CreateSearch()
local items, saves, closes = {}, 0, 0
LBIS.SearchFrame:ShowSearchFrame("Head", items, function() closes = closes + 1 end, function() saves = saves + 1 end)

local editor, results = LBIS.SearchFrame.Frame, LBIS.AutoComplete
assert(editor.Title.text == LBIS.UIText.EditingSlotSet:format("Head", "PreRaid")
	and editor.SearchLabel.text == LBIS.UIText.AddAnItem and editor.CurrentLabel.text == LBIS.UIText.CurrentItems
	and editor.SaveStatus.text == LBIS.UIText.ChangesApplied and editor.BackButton.text == LBIS.UIText.GearOverview,
	"the editor must explain its context, sections, persistence, and navigation")
assert(utf8.len(LBIS.UIText.GearOverview) * 7 <= 174
	and utf8.len(LBIS.UIText.Add) * 7 <= 84
	and utf8.len(LBIS.UIText.ChangesApplied) * 7 <= 745,
	"translated navigation and save text must fit their available space")
assert(results.Frame.points.TOPLEFT[1] == editor and results.Frame.width == 260
	and editor.ItemListFrame.points.TOPLEFT[3] == 300
	and results.Frame.points.TOPLEFT[2] == "TOPLEFT"
	and results.Frame.points.TOPLEFT[3] + results.Frame.width < editor.ItemListFrame.points.TOPLEFT[3],
	"the bounded results panel must sit beside, not over, the current list")
assert(results.Status.text == LBIS.UIText.SearchHint and results.Status.shown and not results.AddButton.enabled
	and editor.ItemListFrame.EmptyText.shown, "an empty editor must explain search and show its empty list")

local function typeSearch(text)
	editor.SearchBox:SetText(text)
	editor.SearchBox.scripts.OnTextChanged(editor.SearchBox, true)
end
local function finishSearch()
	local timer = timers[#timers]
	assert(timer and not timer.cancelled)
	timer.callback()
end

typeSearch("hel")
assert(#timers == 0 and results.Status.text == LBIS.UIText.SearchHint and not results.AddButton.enabled,
	"short queries must not show stale results")
typeSearch("helm")
assert(results.Status.text == LBIS.UIText.Searching and not results.AddButton.enabled,
	"a pending search must not retain an earlier selection")
finishSearch()
assert(results.buttonCount == 2 and not results.Status.shown and results.AddButton.enabled
	and results.buttons[1].ItemId == 2 and results.buttons[2].ItemId == 1
	and results.buttons[1].highlighted, "search results must be slot-filtered, ordered, and selectable")
results.buttons[2].scripts.OnEnter(results.buttons[2])
assert(GameTooltip.shown and GameTooltip.itemId == 1, "hovering a result must show its item tooltip")
typeSearch("helm")
assert(not GameTooltip.shown, "clearing results must close a hovered result's tooltip")
finishSearch()
results.buttons[2].scripts.OnClick(results.buttons[2], "LeftButton")
assert(#items == 0 and saves == 0 and results.buttons[2].highlighted,
	"selecting a result must not add it")
results.AddButton.scripts.OnClick()
assert(#items == 1 and items[1].Id == 1 and items[1].Rank == "BIS" and saves == 1
	and not editor.ItemListFrame.EmptyText.shown and editor.SearchBox.text == ""
	and results.Status.text == LBIS.UIText.SearchHint and not results.AddButton.enabled,
	"the explicit Add action must append and save the selected item, then reset search")

typeSearch("zzzz")
finishSearch()
assert(results.buttonCount == 0 and results.Status.shown and results.Status.text == LBIS.UIText.NoSearchResults
	and not results.AddButton.enabled, "an unsuccessful search must clearly show no results")
editor.SearchBox.scripts.OnKeyDown(editor.SearchBox, "ENTER")
assert(#items == 1 and saves == 1, "Enter must not add an item when there are no results")

typeSearch("[Hel")
finishSearch()
assert(results.buttonCount == 1 and results.buttons[1].ItemId == 1,
	"search text containing Lua pattern characters must be matched literally")
editor.SearchBox.scripts.OnKeyDown(editor.SearchBox, "ENTER")
assert(#items == 2 and items[2].Id == 1 and items[2].Rank == "Alt" and saves == 2,
	"Enter must add the selected result without changing duplicate-item behavior")
LBISServerSettings.ItemCache[20] = {
	Id = 20, Name = "自然守护者", Link = "[自然守护者]", Slot = "Head", Type = "Armor",
}
typeSearch("自然")
finishSearch()
assert(results.buttonCount == 1 and results.buttons[1].ItemId == 20,
	"short non-Latin item names must remain searchable")

LBISServerSettings.ItemCache[21] = {
	Id = 21, Name = "Colossal Greatsword", Link = "[Colossal Greatsword]",
	Slot = "2H Weapon", Type = "Weapon", SubType = "Two-Handed Swords",
}
LBIS.SearchFrame:HideSearchFrame()
assert(LBIS.SearchFrame.ItemList == nil, "closing the editor must release its guide list")
LBIS.SearchFrame:ShowSearchFrame("Main Hand", items, function() closes = closes + 1 end, function() saves = saves + 1 end)
typeSearch("colossal")
finishSearch()
assert(results.buttonCount == 1 and results.buttons[1].ItemId == 21,
	"main-hand editing must include two-handed weapons")
LBIS.SearchFrame:HideSearchFrame()
LBIS.SearchFrame:ShowSearchFrame("Head", items, function() closes = closes + 1 end, function() saves = saves + 1 end)
closes = 0

for index = 4, 15 do
	LBISServerSettings.ItemCache[index] = {
		Id = index, Name = "Result "..index, Link = "[Result "..index.."]", Slot = "Head", Type = "Armor",
	}
end
results.Frame:SetHeight(48)
typeSearch("result")
finishSearch()
assert(results.buttonCount == 12 and results.Scrollbar.enabled
	and results.Scrollbar.maximum == 12 * results.rowHeight - 48,
	"a long result list must scroll within its bounded panel")
results.buttons[6].scripts.OnClick(results.buttons[6], "LeftButton")
assert(results.Scrollbar.value > 0 and results.Frame.scroll == results.Scrollbar.value,
	"selecting an off-screen result must scroll it into view")
editor.SearchBox.scripts.OnKeyDown(editor.SearchBox, "DOWN")
assert(results.selectedButtonIndex == 7, "keyboard navigation must change the selected result")

typeSearch("helm")
local pending = timers[#timers]
typeSearch("zzzz")
assert(pending.cancelled, "new input must cancel the previous search")
local pendingClose = timers[#timers]
editor.BackButton.scripts.OnClick(editor.BackButton, "LeftButton")
assert(pendingClose.cancelled and closes == 1 and window.Container.shown and window.ColumnHeaders.shown
	and window.ScrollBar.enabled and not editor.shown and not results.AddButton.enabled,
	"returning to the overview must cancel search and restore the previous browser state")
LBIS.SearchFrame:HideSearchFrame()
assert(closes == 1, "closing an already closed editor must not repeat its callback")
window.ScrollBar:Disable()
LBIS.SearchFrame:ShowSearchFrame("Head", items, function() closes = closes + 1 end, function() saves = saves + 1 end)
local rankBox = editor.ItemListFrame.CustomButtons[1].RankText
rankBox:SetText("Custom")
rankBox.scripts.OnTextChanged(rankBox, true)
assert(items[1].Rank == "Custom" and saves == 3, "default ranks must remain editable and save changes")
editor.ItemListFrame.CustomButtons[1].DeleteButton.scripts.OnClick(nil, "LeftButton")
assert(items[1].Rank == "Alt", "removing an item must not relabel remaining items")
editor.ItemListFrame.CustomButtons[1].DeleteButton.scripts.OnClick(nil, "LeftButton")
typeSearch("helm")
finishSearch()
results.AddButton.scripts.OnClick()
assert(#items == 1 and items[1].Rank == "BIS", "adding to an emptied slot must default to BIS")
LBIS.SearchFrame:HideSearchFrame()
assert(not window.ScrollBar.enabled and closes == 2, "returning must preserve a previously disabled scrollbar")

print("Search editor regression checks passed")
