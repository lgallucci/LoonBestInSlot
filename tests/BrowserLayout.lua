-- Run from the repository root with: lua tests/BrowserLayout.lua
local state = dofile("tests/support/BrowserFixture.lua")
local now, frames, lines = state.now, state.frames, state.lines
local dropdowns, fontStrings = state.dropdowns, state.fontStrings
local sets, refreshItems = state.sets, state.refreshItems

assert(StaticPopupDialogs.LBIS_CREATE_CUSTOM_SPEC.text == LBIS.UIText.CreateCustomSpecPrompt)
assert(StaticPopupDialogs.LBIS_DELETE_GEAR_SET.text == LBIS.UIText.DeleteGearSetPrompt)
assert(StaticPopupDialogs.LBIS_CREATE_GEAR_SET.button1 == LBIS.UIText.Create)
assert(StaticPopupDialogs.LBIS_CREATE_GEAR_SET.button1 == "Client Create"
	and StaticPopupDialogs.LBIS_CREATE_GEAR_SET.button2 == "Client Cancel")
assert(dropdowns[3].options.title == LBIS.UIText.GearSetLabel)
assert(dropdowns[1].options.title == LBIS.UIText.SpecLabel)
assert(dropdowns[1].options.actionItems[1].text == LBIS.UIText.CreateCustomSpec)
local refreshesBeforeSource = state.refreshes
dropdowns[5].options.changeFunc(dropdowns[5], "Loon")
assert(state.lastImportSource == "Loon" and state.refreshes == refreshesBeforeSource + 1,
	"the browser import source dropdown must select through the reload path and refresh")

local window = LBIS.BrowserWindow.Window
local rankFilter, clearFilters, filtersButton = window.RankFilter, window.ClearFiltersButton, window.FiltersButton
assert(filtersButton.visible and filtersButton.text == LBIS.UIText.Filters.." +"
	and not rankFilter.visible and not dropdowns[4].visible and not dropdowns[5].visible
	and not dropdowns[6].visible
	and not dropdowns[6].visible
	and not clearFilters.visible and frames.ScrollFrame.points.TOPLEFT[2] == -91,
	"the item browser must start with one primary row and collapsed advanced filters")
local primaryEnd = 0
for _, dropdown in ipairs({ dropdowns[1], dropdowns[3], dropdowns[2] }) do
	local x = dropdown.points.TOPLEFT[2]
	assert(x - dropdown.Label:GetStringWidth() - 5 >= primaryEnd, "primary filters must not overlap")
	primaryEnd = x + dropdown:GetWidth()
end
assert(filtersButton.points.TOPLEFT[2] >= primaryEnd
	and filtersButton.points.TOPLEFT[2] + filtersButton:GetWidth() <= 775,
	"the filters button must fit after the primary filters")
assert(dropdowns[1].points.TOPLEFT[3] == -36
	and filtersButton.points.TOPLEFT[3] == dropdowns[1].points.TOPLEFT[3] - 2
	and lines[1].start[3] == -75,
	"the single filter row must have balanced spacing above the column headings")

LBISSettings.SelectedGuideSource = LBIS.L["Custom"]
LBIS.BrowserWindow:RefreshSpecList()
LBIS.BrowserWindow:RefreshCustomSpecButton()
assert(#dropdowns[1].options.items == 0,
	"Custom guide source must allow an empty spec list")
assert(#dropdowns[1].options.actionItems == 1
	and #dropdowns[1].options.actionItems[1].items > 0
	and dropdowns[1].options.actionItems[1].items[1].text == "Mage",
	"Create Custom Spec must remain available when no custom specs exist")

LBIS.ClassSpec.PersonalMage = {
	Class = "Mage", Spec = "Personal", Name = "Mage: Personal", Custom = true,
}
LBISSettings.SelectedGuideSource = LBIS.L["Imported"]
LBIS.BrowserWindow:RefreshSpecList()
for _, class in ipairs(dropdowns[1].options.items) do
	for _, item in ipairs(class.items) do
		assert(item.value ~= "Mage: Personal", "Imported guides must hide custom specs")
	end
end
LBISSettings.SelectedGuideSource = LBIS.L["Custom"]
LBIS.BrowserWindow:RefreshSpecList()
assert(#dropdowns[1].options.items == 1
	and #dropdowns[1].options.items[1].items == 1
	and dropdowns[1].options.items[1].items[1].value == "Mage: Personal",
	"Custom guides must show only custom specs")
LBISSettings.SelectedGuideSource = LBIS.L["All"]
LBISSettings.SelectedSpec = "Mage: Fire"
LBIS.BrowserWindow:RefreshSpecList()
LBIS.ClassSpec.PersonalMage = nil
assert(filtersButton.backdrop and filtersButton.backdrop.bgFile == "Interface\\Buttons\\WHITE8X8"
	and not filtersButton.Selected, "filter buttons must use the subdued custom skin")
for _, dropdown in ipairs(dropdowns) do
	local border, background = dropdown.textures[1], dropdown.textures[2]
	assert(not dropdown.Background.visible and not dropdown.Arrow.visible
		and dropdown.Text.justifyH == "LEFT" and dropdown.Text.points.LEFT[3] == 8
		and dropdown.Text.points.RIGHT[3] == -20 and background.color[1] == filtersButton.backdropColor[1]
		and border.color[1] == filtersButton.backdropBorderColor[1],
		"dropdowns must use the same subdued palette and a bounded text area")
	assert(dropdown.Label.textColor[1] == .85 and dropdown.Label.textColor[2] == .78
		and dropdown.Label.textColor[3] == .67, "filter labels must use the muted accent color")
	dropdown.Background:Show()
	dropdown.Arrow:Show()
	dropdown.scripts.OnSizeChanged(dropdown)
	assert(not dropdown.Background.visible and not dropdown.Arrow.visible,
		"resizing must not restore the native dropdown artwork")
end
local normalColor = filtersButton.backdropColor[1]
local initialTooltip, originalSourceDisplay = GameTooltip, LBIS.GetSourceTypeDisplay
GameTooltip = {
	lines = {},
	SetOwner = function(self, owner) self.owner = owner end,
	SetText = function(self, text) self.text = text end,
	AddLine = function(self, text) table.insert(self.lines, text) end,
	Show = function(self) self.shown = true end,
	Hide = function(self) self.shown = false end,
	IsOwned = function(self, owner) return self.owner == owner end,
}
LBIS.GetSourceTypeDisplay = function(_, value) return value end
local specDropdown = dropdowns[1]
specDropdown.scripts.OnEnter(specDropdown)
assert(specDropdown.textures[2].color[1] > normalColor and GameTooltip.text == LBISSettings.SelectedSpec,
	"dropdown hover must highlight the control and preserve the selection tooltip")
specDropdown.scripts.OnLeave(specDropdown)
assert(specDropdown.textures[2].color[1] == normalColor and not GameTooltip.shown,
	"dropdown hover styling and tooltip must clear together")
filtersButton.scripts.OnEnter(filtersButton)
assert(filtersButton.backdropColor[1] > normalColor and #GameTooltip.lines == 3 and GameTooltip.shown,
	"the custom button must highlight and summarize the advanced filters on hover")
filtersButton.scripts.OnLeave(filtersButton)
assert(filtersButton.backdropColor[1] == normalColor and not GameTooltip.shown,
	"the hover style and summary must clear on leave")
GameTooltip, LBIS.GetSourceTypeDisplay = initialTooltip, originalSourceDisplay
filtersButton.scripts.OnClick()
assert(window.AdvancedFiltersExpanded and filtersButton.Selected and filtersButton.text == LBIS.UIText.Filters.." -"
	and rankFilter.visible and dropdowns[4].visible and dropdowns[5].visible
	and dropdowns[6].visible and clearFilters.visible,
	"the filters button must expand the advanced controls")
local scrollTop = frames.ScrollFrame.points.TOPLEFT[2]
local headers = LBIS.BrowserWindow.Window.ColumnHeaders
for _, label in ipairs({ rankFilter.Label, headers.Slot, headers.Item, headers.Source, headers.Status,
	table.unpack(headers.EditPositions) }) do
	assert(label.textColor[1] == .85 and label.textColor[2] == .78 and label.textColor[3] == .67,
		"filter and column headings must share the muted accent color")
end
assert(headers.visible and headers.height == 15 and headers.Item.text == LBIS.UIText.Items
	and headers.Source.text == LBIS.UIText.SourceLabel and headers.Status.text == LBIS.UIText.StatusHeader
	and headers.Slot.visible,
	"the item list must have a compact, localized heading strip")
assert(headers.Item.points.TOPLEFT[1] == 100 and headers.Source.points.TOPLEFT[1] == headers
	and headers.Source.points.TOPLEFT[2] == frames.ScrollFrame:GetWidth() * .5
	and headers.Status.points.TOPRIGHT[1] == -2,
	"headings must align with the slot, item, source and ownership columns")
assert(headers.Slot:GetStringWidth() <= 94
	and headers.Item:GetStringWidth() < 775 * .5 - 100
	and headers.Source:GetStringWidth() + headers.Status:GetStringWidth() < 775 * .5 - 4,
	"translated headings must fit without overlapping")
for _, row in ipairs({ { dropdowns[1], dropdowns[3], dropdowns[2] },
	{ rankFilter, dropdowns[4], dropdowns[5], dropdowns[6] } }) do
	local previousRight = 0
	for _, dropdown in ipairs(row) do
		local x = dropdown.points.TOPLEFT[2]
		assert(x - dropdown.Label:GetStringWidth() - 5 >= previousRight, "filter labels must not overlap")
		previousRight = x + dropdown:GetWidth()
		assert(previousRight <= 775, "filters must fit in the browser")
	end
end
assert(clearFilters.visible and clearFilters.points.TOPLEFT[2] >=
	dropdowns[6].points.TOPLEFT[2] + dropdowns[6]:GetWidth()
	and clearFilters.points.TOPLEFT[2] + clearFilters:GetWidth()
		== filtersButton.points.TOPLEFT[2] + filtersButton:GetWidth(),
	"clear filters must fit after the zone filter and align with the filters button")
assert(dropdowns[6]:GetWidth() >= 80 and dropdowns[6]:GetWidth() <= 220,
	"the zone filter must use available space for long names")
local originalRankWidth, originalZoneWidth = rankFilter:GetWidth(), dropdowns[6]:GetWidth()
rankFilter:SetWidth(originalRankWidth + 40)
LBIS.BrowserWindow:LayoutFilters()
assert(dropdowns[6]:GetWidth() <= originalZoneWidth
	and clearFilters.points.TOPLEFT[2] + clearFilters:GetWidth() <= 775,
	"longer translated controls must reduce the zone width instead of overlapping")
rankFilter:SetWidth(originalRankWidth)
LBIS.BrowserWindow:LayoutFilters()
assert(dropdowns[1]:GetWidth() > 165, "the spec filter must be wider than before")
assert(dropdowns[3]:GetWidth() < 140 and rankFilter:GetWidth() < 90,
	"gear set and rank controls must remain compact")
local specLabelLeft = dropdowns[1].points.TOPLEFT[2] - dropdowns[1].Label:GetStringWidth() - 5
local rankLabelLeft = rankFilter.points.TOPLEFT[2] - rankFilter.Label:GetStringWidth() - 5
assert(dropdowns[1].points.TOPLEFT[3] == dropdowns[3].points.TOPLEFT[3]
	and dropdowns[1].points.TOPLEFT[3] == dropdowns[2].points.TOPLEFT[3]
	and (rankFilter.points.TOPLEFT[2] == dropdowns[1].points.TOPLEFT[2]
		or rankLabelLeft == specLabelLeft)
	and rankFilter.points.TOPLEFT[3] == dropdowns[6].points.TOPLEFT[3] - 2
	and rankFilter.points.TOPLEFT[3] == clearFilters.points.TOPLEFT[3]
	and rankFilter.points.TOPLEFT[3] < dropdowns[1].points.TOPLEFT[3],
	"rank must align beneath spec, and buttons must be vertically centered with dropdowns")
assert(scrollTop <= rankFilter.points.TOPLEFT[3] - 24,
	"scroll viewer must begin below the second filter row")
assert(lines[1].start[3] == scrollTop + 16 and lines[1].finish[3] == scrollTop + 16,
	"the heading strip must fit between the separator and scroll viewer")
LBISSettings.OpenTab = "ItemList"
LBISSettings.SelectedGearSet = "PreRaid"
local previousReselectRefreshes = state.refreshes
dropdowns[1].options.changeFunc(dropdowns[1], "Mage: Fire")
assert(state.refreshes == previousReselectRefreshes + 1 and dropdowns[3].selected == "PreRaid",
	"reselecting a spec must preserve its gear set")
dropdowns[1].options.changeFunc(dropdowns[1], "Mage: Frost")
assert(LBISSettings.SelectedGearSet == "All" and dropdowns[3].selected == "All",
	"changing specs must reset the gear set even when both specs have that set")
LBISSettings.OpenTab = "CustomEditList"
LBISSettings.SelectedGearSet, LBISSettings.SelectedEditGearSet = "PreRaid", "PreRaid"
dropdowns[1].options.changeFunc(dropdowns[1], "Mage: Fire")
assert(LBISSettings.SelectedGearSet == "All" and dropdowns[3].selected == "PreRaid",
	"changing specs in Edit must reset the item filter without selecting All for editing")
LBISSettings.OpenTab = "ItemList"
LBIS.BrowserWindow:RefreshGearSetDropdown()
LBIS.BrowserWindow.Window.ShowUnavailable()
assert(StaticPopupDialogs.MY_ADDON_COPY_LINK == nil, "the unused link popup must not be registered")
local createSpec = dropdowns[1].options.actionItems[1].items[1]
createSpec.func()
assert(state.popup.name == "LBIS_CREATE_CUSTOM_SPEC" and state.popup.data == "Mage")
StaticPopupDialogs[state.popup.name].OnAccept({ EditBox = { GetText = function() return "Personal" end } }, state.popup.data)
assert(state.popup.name == "LBIS_CREATE_CUSTOM_SPEC_GEAR_SET" and state.popup.text == "Mage: Personal"
	and state.registrations == 0, "a spec must not be created before its gear set is named")
local newSpecData = state.popup.data
LBISSettings.SelectedGearSet = "PreRaid"
StaticPopupDialogs[state.popup.name].OnAccept({ EditBox = { GetText = function() return " Dungeon " end } }, newSpecData)
assert(state.registrations == 1 and LBIS.ClassSpec.PersonalMage.InitialSet == " Dungeon "
	and LBISSettings.SelectedSpec == "Mage: Personal" and LBISSettings.SelectedEditGearSet == "Dungeon",
	"the named gear set must be passed to the new spec and selected for editing")
assert(state.settingsRefreshes == 1, "creating a spec must refresh its gear set options")
assert(LBISSettings.SelectedGearSet == "All" and dropdowns[3].selected == "All",
	"creating and selecting a spec must reset the gear set filter")
local rowsCreated = 0
local function createRow() rowsCreated = rowsCreated + 1; return 20 end
LBIS.BrowserWindow:CreateItemRow({}, {}, "CustomSpecRow", 0, createRow)
LBIS.BrowserWindow.CreateCustomSpecCallback("Mage", "Personal")
LBIS.BrowserWindow:CreateItemRow({}, {}, "CustomSpecRow", 0, createRow)
assert(rowsCreated == 1, "reselecting a custom spec must preserve its cached rows")
assert(state.settingsRefreshes == 1, "reselecting an existing spec must not refresh settings")
local row = frames.CustomSpecRow
assert(not row.RowHighlight.visible and row.RowHighlight.color[4] > 0 and row.RowHighlight.color[4] <= .1,
	"rows must start with a subtle hidden highlight")
row.scripts.OnEnter(row)
assert(row.RowHighlight.visible, "entering a row must show its highlight")
row.scripts.OnLeave(row)
assert(not row.RowHighlight.visible, "leaving a row must hide its highlight")
local child, entered, left = state.widget(), false, false
child:SetScript("OnEnter", function() entered = true end)
child:SetScript("OnLeave", function() left = true end)
LBIS.BrowserWindow:BindRowHover(row, child)
child.scripts.OnEnter(child)
assert(entered and row.RowHighlight.visible, "child controls must retain their handler and highlight their row")
child.scripts.OnLeave(child)
assert(left and not row.RowHighlight.visible, "leaving a child must retain its handler and clear the highlight")
row.scripts.OnEnter(row)
row.scripts.OnHide(row)
assert(not row.RowHighlight.visible, "hidden cached rows must not retain their highlight")
row.SpecItem = { Id = 123 }
LBIS.BrowserWindow:InvalidateGuideRows()
assert(not row.visible and rawget(row, "SpecItem") == nil, "reloading guides must release and hide cached guide rows")
local updatedItem = { Id = 456 }
LBIS.BrowserWindow:CreateItemRow(updatedItem, {}, "CustomSpecRow", 0, createRow, function(frame, item)
	frame.SpecItem = item
end)
assert(row.visible and row.SpecItem == updatedItem, "cached rows must accept entries from the new source")
local itemDivider = lines[#lines]
LBISSettings.OpenTab = "EnchantList"
LBIS.BrowserWindow:CreateItemRow({}, {}, "EnchantColorRow", 0, createRow)
local enchantDivider = lines[#lines]
assert(enchantDivider.color[4] == itemDivider.color[4] and enchantDivider.color[4] > 0
	and enchantDivider.color[4] <= .3,
	"item and enchant row dividers must share a subtle appearance")
LBISSettings.OpenTab = "CustomEditList"
LBIS.BrowserWindow:CreateItemRow({}, {}, "EditColorRow", 0, createRow)
local editDivider = lines[#lines]
assert(editDivider.color[4] == itemDivider.color[4],
	"edit row dividers must match the other browser rows")
LBISSettings.OpenTab = "ItemList"
createSpec.func()
LBISSettings.SelectedGearSet = "PreRaid"
StaticPopupDialogs[state.popup.name].OnAccept({ EditBox = { GetText = function() return "Fire" end } }, state.popup.data)
assert(state.popup.name == "LBIS_CREATE_CUSTOM_SPEC" and state.registrations == 1 and LBISSettings.SelectedSpec == "Mage: Fire",
	"selecting an existing spec must not create another gear set")
assert(LBISSettings.SelectedGearSet == "All", "selecting an existing spec must reset the gear set filter")
LBIS.ClassSpec.PersonalMage.Custom = true
LBISSettings.SelectedSpec, LBISSettings.SelectedGearSet = "Mage: Personal", "PreRaid"
LBIS.BrowserWindow:DeleteCustomSpec("PersonalMage")
assert(state.settingsRefreshes == 2, "deleting a custom spec must refresh its gear set options")
assert(LBISSettings.SelectedSpec == "Mage: Fire" and LBISSettings.SelectedGearSet == "All"
	and dropdowns[3].selected == "All", "deleting a selected custom spec must reset the replacement's gear set")
local gearDropdown = dropdowns[3]
LBISSettings.OpenTab = "CustomEditList"
LBIS.BrowserWindow:RefreshGearSetDropdown()
LBIS.BrowserWindow:LayoutFilters()
local deleteButton = LBIS.BrowserWindow.Window.DeleteCustomSpecButton
assert(gearDropdown.selected == "PreRaid"
	and gearDropdown.points.TOPLEFT[2] - gearDropdown.Label:GetStringWidth() - 5
		>= dropdowns[1].points.TOPLEFT[2] + dropdowns[1]:GetWidth()
	and deleteButton.points.TOPLEFT[2] >= gearDropdown.points.TOPLEFT[2] + gearDropdown:GetWidth()
	and deleteButton.points.TOPLEFT[2] + deleteButton:GetWidth() <= 775
	and deleteButton.points.TOPLEFT[3] == gearDropdown.points.TOPLEFT[3] - 2,
	"the edit controls must fit in spec, gear set, delete order with aligned backgrounds")
assert(#gearDropdown.options.actionItems == 3, "the edit menu must offer set creation, renaming and deletion")
gearDropdown.options.actionItems[1].func()
assert(state.popup.name == "LBIS_CREATE_GEAR_SET" and state.popup.data == "FireMage")
StaticPopupDialogs[state.popup.name].OnAccept({ EditBox = { GetText = function() return "Raid" end } }, state.popup.data)
LBIS.BrowserWindow:RefreshGearSetDropdown()
assert(gearDropdown.selected == "Raid" and #gearDropdown.options.items == 2, "created sets must be selectable")
assert(state.settingsRefreshes == 3, "creating a gear set must refresh settings")
gearDropdown.options.actionItems[2].func()
assert(state.popup.name == "LBIS_RENAME_GEAR_SET" and state.popup.text == "Raid")
local renameSetData = state.popup.data
LBISSettings.SelectedEditGearSet = "PreRaid"
StaticPopupDialogs[state.popup.name].OnAccept({ EditBox = { GetText = function() return "Other" end } }, renameSetData)
assert(sets.Raid and state.errors == 1 and state.settingsRefreshes == 3,
	"stale rename prompts must not rename a set or refresh settings")
LBISSettings.SelectedEditGearSet = "Raid"
StaticPopupDialogs[state.popup.name].OnAccept({ EditBox = { GetText = function() return "Other" end } }, renameSetData)
assert(sets.Other and not sets.Raid and state.settingsRefreshes == 4, "renaming must refresh settings and the browser")
gearDropdown.options.actionItems[3].func()
assert(state.popup.name == "LBIS_DELETE_GEAR_SET" and state.popup.text == "Other")
LBISSettings.SelectedEditGearSet = "PreRaid"
StaticPopupDialogs[state.popup.name].OnAccept({}, state.popup.data)
assert(sets.Other and state.errors == 2 and state.settingsRefreshes == 4,
	"stale delete confirmations must not remove a set or refresh settings")
LBISSettings.SelectedEditGearSet = "Other"
StaticPopupDialogs[state.popup.name].OnAccept({}, state.popup.data)
LBIS.BrowserWindow:RefreshGearSetDropdown()
assert(gearDropdown.selected == "PreRaid" and not sets.Other, "deleting a set must select an available set")
assert(state.settingsRefreshes == 5, "deleting a gear set must refresh settings")
LBIS.BrowserWindow:RefreshCustomSpecButton()
assert(dropdowns[1].options.actionItems[2].text == LBIS.UIText.RenameSpec,
	"the Edit spec menu must offer rename or copy")
dropdowns[1].options.actionItems[2].func()
assert(state.popup.name == "LBIS_RENAME_SPEC" and state.popup.text == "Mage: Fire")
local renameSpecData = state.popup.data
local editBox = {
	SetText = function(self, text) self.text = text end,
	SetFocus = function(self) self.focused = true end,
	HighlightText = function(self) self.highlighted = true end,
	GetText = function() return "Copy" end,
}
StaticPopupDialogs[state.popup.name].OnShow({ EditBox = editBox }, renameSpecData)
assert(editBox.text == "Fire" and editBox.focused and editBox.highlighted,
	"the rename prompt must start with the selected spec name")
LBISSettings.SelectedSpec = "Mage: Frost"
StaticPopupDialogs[state.popup.name].OnAccept({ EditBox = editBox }, renameSpecData)
assert(not LBIS.ClassSpec.CopyMage and state.errors == 3, "stale spec rename prompts must not copy a spec")
LBISSettings.SelectedSpec = "Mage: Fire"
StaticPopupDialogs[state.popup.name].OnAccept({ EditBox = editBox }, renameSpecData)
assert(LBIS.ClassSpec.FireMage and LBIS.ClassSpec.CopyMage and LBISSettings.SelectedSpec == "Mage: Copy"
	and dropdowns[1].selected == "Mage: Copy", "copying a built-in spec must select its new custom copy")
LBISSettings.OpenTab = "ItemList"
LBISSettings.SelectedGearSet = "Raid"
LBIS.BrowserWindow:RefreshGearSetDropdown()
assert(gearDropdown.selected == "All" and gearDropdown.options.items[1] == "All"
	and not gearDropdown.options.actionItems, "the item filter must reset stale sets and hide edit actions")
local allButton, bisButton = rankFilter.Buttons[LBIS.L.All], rankFilter.Buttons.BIS
assert(allButton.Selected and not bisButton.Selected,
	"the current rank must be visibly selected")
bisButton.scripts.OnClick()
assert(LBISSettings.SelectedRank == "BIS" and bisButton.Selected
	and not allButton.Selected, "selecting BIS must update the rank filter")
allButton.scripts.OnClick()
assert(LBISSettings.SelectedRank == "All" and allButton.Selected
	and not bisButton.Selected, "selecting All must clear the rank filter")
LBISSettings.SelectedSpec, LBISSettings.SelectedGearSet = "Mage: Fire", "PreRaid"
LBISSettings.SelectedEditGearSet = "Personal set"
dropdowns[2].options.changeFunc(dropdowns[2], "Head")
assert(filtersButton.text == LBIS.UIText.Filters.." -", "the visible slot filter must not count as hidden")
dropdowns[4].options.changeFunc(dropdowns[4], "Quest")
dropdowns[6].options.changeFunc(dropdowns[6], "A zone")
bisButton.scripts.OnClick()
assert(filtersButton.text == LBIS.UIText.Filters.." (3) -", "active advanced filters must be counted")
filtersButton.scripts.OnClick()
assert(not window.AdvancedFiltersExpanded and filtersButton.text == LBIS.UIText.Filters.." (3) +"
	and not rankFilter.visible and not dropdowns[4].visible and not dropdowns[5].visible
	and not dropdowns[6].visible
	and not clearFilters.visible and frames.ScrollFrame.points.TOPLEFT[2] == -91
	and LBISSettings.SelectedRank == "BIS" and LBISSettings.SelectedSourceType == "Quest"
	and LBISSettings.SelectedZone == "A zone",
	"collapsing filters must retain selections and indicate active hidden filters")
filtersButton.scripts.OnClick()
local previousRefreshes = state.refreshes
LBISSettings.SelectedImportSource = "Other"
clearFilters.scripts.OnClick()
assert(LBISSettings.SelectedSlot == "All" and LBISSettings.SelectedRank == "All"
	and LBISSettings.SelectedSourceType == "All" and LBISSettings.SelectedZone == "All"
	and LBISSettings.SelectedImportSource == "Loon"
	and dropdowns[2].selected == "All" and dropdowns[4].selected == "All"
	and dropdowns[5].selected == "Loon" and dropdowns[6].selected == "All" and allButton.Selected
	and not bisButton.Selected and filtersButton.text == LBIS.UIText.Filters.." -"
	and state.refreshes == previousRefreshes + 1,
	"clearing filters must reset their values and visible controls with one refresh")
assert(state.lastImportSource == "Loon", "clearing filters must reload the default import source")
assert(LBISSettings.SelectedSpec == "Mage: Fire" and LBISSettings.SelectedGearSet == "PreRaid"
	and LBISSettings.SelectedEditGearSet == "Personal set",
	"clearing filters must preserve the spec and gear sets")
local oldTooltip = GameTooltip
GameTooltip = {
	SetOwner = function(self, owner) self.owner = owner end,
	SetText = function(self, text) self.text = text end,
	Show = function(self) self.shown = true end,
	Hide = function(self) self.shown = false end,
	IsOwned = function(self, owner) return self.owner == owner end,
}
LBISSettings.SelectedGearSet = "A very long custom gear set name"
gearDropdown.scripts.OnEnter(gearDropdown)
assert(GameTooltip.text == "A very long custom gear set name" and GameTooltip.shown,
	"gear set hover must show the full selected name")
gearDropdown.scripts.OnLeave(gearDropdown)
assert(not GameTooltip.shown, "gear set hover must close its tooltip")
LBISSettings.SelectedGearSet = "PreRaid"
LBISSettings.SelectedSpec = "A very long selected spec name"
dropdowns[1].scripts.OnEnter(dropdowns[1])
assert(GameTooltip.text == LBISSettings.SelectedSpec, "spec hover must show the full selected name")
dropdowns[1].scripts.OnLeave(dropdowns[1])
LBISSettings.SelectedSpec = "Mage: Fire"
LBISSettings.OpenTab = "CustomEditList"
gearDropdown.scripts.OnEnter(gearDropdown)
assert(GameTooltip.text == "Personal set", "gear set hover must use the editor selection on the edit tab")
gearDropdown.scripts.OnLeave(gearDropdown)
GameTooltip = oldTooltip
LBIS.ItemList = { UpdateItems = function() end }
LBIS.EnchantList = { UpdateItems = function() end }
LBIS.CustomEditList.UpdateItems = function() end
for _, tab in ipairs({ "EnchantList", "CustomEditList", "ItemList" }) do
	LBISSettings.OpenTab = tab
	refreshItems(LBIS.BrowserWindow)
	assert(clearFilters.visible == (tab == "ItemList"),
		"clear filters must only appear on the item tab")
	assert(filtersButton.visible == (tab == "ItemList"), "advanced filters are only available on the item tab")
	local lineTop = tab == "ItemList" and -92 or -75
	assert(frames.ScrollFrame.points.TOPLEFT[2] == lineTop - 16
		and lines[1].start[3] == lineTop,
		"the scroll area must stay below the visible filter rows on every tab")
	assert(headers.visible, "headings must remain fixed above the scroll area")
	for index, position in ipairs(headers.EditPositions) do
		assert(position.visible == (tab == "CustomEditList"), "numbered headings must appear only in the editor")
		assert(position.text == tostring(index) and position.points.TOP[1] == headers
			and position.points.TOP[2] == "TOPLEFT"
			and position.points.TOP[3] == LBIS.CustomEditList:GetItemColumnX(index) + 16,
			"numbered headings must align with the item icon centers")
	end
	if tab == "CustomEditList" then
		assert(headers.Slot.visible and not headers.Item.visible and not headers.Source.visible
			and not headers.Status.visible, "the editor must show only its slot and numbered headings")
	else
		assert(headers.Item.visible and headers.Source.visible, "list headings must be restored after editing")
		assert(headers.Item.text == (tab == "ItemList" and LBIS.UIText.Items or LBIS.UIText.Enchants)
			and headers.Status.visible == (tab == "ItemList"),
			"headings must match the selected list")
		if tab == "EnchantList" then
			assert(headers.Slot.visible and headers.Slot.text == LBIS.UIText.SlotLabel
				and headers.Item.points.TOPLEFT[1] == 100
				and headers.Source.points.TOPLEFT[1] == headers
				and headers.Source.points.TOPLEFT[2] == frames.ScrollFrame:GetWidth() * .6
				and headers.Slot:GetStringWidth() <= 94
				and headers.Item:GetStringWidth() < frames.ScrollFrame:GetWidth() * .6 - 100
				and headers.Source:GetStringWidth() < frames.ScrollFrame:GetWidth() * .4,
				"enchant headings must align with the separate slot, enchant and source columns")
		else
			assert(headers.Slot.visible and headers.Item.points.TOPLEFT[1] == 100
				and headers.Source.points.TOPLEFT[2] == frames.ScrollFrame:GetWidth() * .5,
				"switching back must restore the aligned item headings")
		end
	end
end

dofile("LoonBestInSlot/UI/NewFeaturesWindow.lua")
LBIS.BuildItemCache = function() end
LBISSettings.WindowScale = 1
LBISServerSettings = { LastFeaturesWindowDate = os.time({ year = 2025, month = 1, day = 1, hour = 12 }) }
LBIS.BrowserWindow:OpenWindow()
local featureWindow = frames.NewFeaturesWindow
assert(featureWindow and featureWindow.showCount == 1 and LBISServerSettings.LastFeaturesWindowDate == now,
	"an existing user must see the new announcement once")
LBIS.BrowserWindow:OpenWindow()
assert(featureWindow.showCount == 1, "the announcement must not reopen on every browser visit")
LBISServerSettings.LastFeaturesWindowDate = nil
LBIS.BrowserWindow:OpenWindow()
assert(featureWindow.showCount == 2, "a new user must see the announcement")
frames.LootBrowserWindowFeatureButton.scripts.OnClick()
assert(featureWindow.showCount == 3, "the feature button must reopen the announcement")
local foundHeading, foundInstructions = false, false
for _, fontString in ipairs(fontStrings) do
	if fontString.text == LBIS.UIText.EditYourGuides then foundHeading = true end
	if fontString.text == LBIS.UIText.EditAnyGuideHelp then
		foundInstructions = true
	end
end
assert(foundHeading and foundInstructions, "the announcement must describe editing guides")

local unavailable, emptyCallbackCalled = false, false
window.Container.GetNumChildren = function() return 1 end
window.Container.GetChildren = function() return row end
window.ShowUnavailable = function() unavailable = true end
row:Show()
LBISSettings.SelectedSpec = ""
LBIS.BrowserWindow:UpdateItemsForSpec(function() emptyCallbackCalled = true end)
assert(unavailable and not row.visible and not emptyCallbackCalled and not window.GuideDivider.visible,
	"an empty source must hide old rows and show that the guide is unavailable")

local lineCount, divider = #lines, window.GuideDivider
for _ = 1, 25 do
	LBISSettings.SelectedSpec = "Mage: Fire"
	LBIS.BrowserWindow:UpdateItemsForSpec(function() end)
	assert(divider.visible and window.GuideDivider == divider,
		"the guide divider must be reused when showing a spec")
	LBISSettings.SelectedSpec = ""
	LBIS.BrowserWindow:UpdateItemsForSpec(function() end)
	assert(not divider.visible, "the guide divider must be hidden when no spec is selected")
end
assert(#lines == lineCount, "repeated refreshes must not allocate additional guide dividers")

LBISSettings.SelectedSpec, LBISSettings.OpenTab = "Mage: Fire", "ItemList"
local sourceRowCreations = 0
for index = 1, 50 do
	LBIS.BrowserWindow:InvalidateGuideRows()
	local name = index % 2 == 0 and "SourceCacheFirst" or "SourceCacheSecond"
	LBIS.BrowserWindow:CreateItemRow({}, {}, name, 0, function()
		sourceRowCreations = sourceRowCreations + 1
		return 20
	end, function() end)
end
assert(sourceRowCreations == 2 and #lines == lineCount + 2,
	"repeatedly switching between the same guide rows must reuse their frames and dividers")

print("Browser layout regression checks passed")
