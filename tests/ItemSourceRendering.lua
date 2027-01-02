-- Run from the repository root with: lua tests/ItemSourceRendering.lua
local state = dofile("tests/support/ItemSourceFixture.lua")()
local widget, fontStrings = state.widget, state.fontStrings
local assertSourceCaption = state.assertSourceCaption

LBIS.L.Token = "Localized token"
LBIS.UIText.SourceLabel = "Localized source:"
SKILL = "Localized skill"
assertSourceCaption("Tier Token", "2", "", "Localized token:")
assertSourceCaption("Tier Token", "2~3", "", "Localized token:")
assertSourceCaption("Transmute", "2", "", "Localized source:")
assertSourceCaption("Profession", "0", "2", "Localized skill:")
SKILL = nil
assertSourceCaption("Profession", "0", "2", "Skill:")

local start = #fontStrings
local originalGetItemInfo = LBIS.GetItemInfo
function LBIS:GetItemInfo(id, callback)
	callback({ Id = id, Link = "|cffa335ee[Item]|r", Type = "Armor", Texture = "icon" })
end
LBIS.CreateItemRow(widget(), { Id = 1, Slot = "Head", Bis = "BIS" },
	{ SourceType = "Quest", Source = "A quest", SourceNumber = "0", SourceLocation = "A zone" })
local itemName, sourceType, sourceDetails
for index = start + 1, #fontStrings do
	local text = fontStrings[index]
	if text.text == "|cffa335eeItem|r" then itemName = text end
	if text.text == "|cFFFFB38AQuest" then sourceType = text end
	if text.text == "A quest - A zone" then sourceDetails = text end
end
assert(itemName and not rawget(itemName, "textColor") and sourceType and sourceDetails
	and sourceDetails.textColor[1] == .9 and sourceDetails.textColor[2] == .9
	and sourceDetails.textColor[3] == .9,
	"source details must be neutral without overriding item rarity colors")
LBIS.GetItemInfo = originalGetItemInfo

local delayedItem
function LBIS:GetItemInfo(id, callback) delayedItem = callback end
local invalidatedRow = widget()
LBIS.CreateItemRow(invalidatedRow, { Id = 1, Slot = "Head", Bis = "BIS" },
	{ SourceType = "Quest", Source = "A quest", SourceNumber = "0", SourceLocation = "A zone" })
invalidatedRow.SpecItem = false
delayedItem({ Id = 1, Link = "[Item]", Type = "Armor", Texture = "icon" })
assert(invalidatedRow.BisText.text == "(BIS)", "pending item loads must survive guide row invalidation")
LBIS.GetItemInfo = originalGetItemInfo

local sourceTooltips = {}
function LBIS:SetTooltipOnButton(_, item, isSpell, description)
	if description then table.insert(sourceTooltips, { id = item.Id, isSpell = isSpell, text = description }) end
end
LBIS.CreateItemRow(widget(), { Id = 1, Slot = "Head", Bis = "BIS" },
	{ SourceType = "Profession", Source = "Tailoring", SourceNumber = "0", SourceLocation = "2" })
LBIS.CreateItemRow(widget(), { Id = 1, Slot = "Head", Bis = "BIS" },
	{ SourceType = "Tier Token", Source = "Token", SourceNumber = "3", SourceLocation = "" })
assert(sourceTooltips[1].id == 2 and sourceTooltips[1].isSpell
	and sourceTooltips[1].text == LBIS.UIText.ProfessionSourceHelp
	and sourceTooltips[2].id == 3 and not sourceTooltips[2].isSpell
	and sourceTooltips[2].text == LBIS.UIText.ItemSourceHelp,
	"profession and item source icons must explain their purpose")

local tooltip = { lines = {} }
function tooltip:SetOwner(owner) self.owner = owner end
function tooltip:SetSpellByID(id) self.spellId = id end
function tooltip:SetText(text, _, _, _, _, wrap) self.text, self.wrap = text, wrap end
function tooltip:AddLine(text) table.insert(self.lines, text) end
function tooltip:Show() self.shown = true end
function tooltip:Hide() self.shown = false end
function tooltip:IsShown() return self.shown end
function tooltip:IsOwned(owner) return self.owner == owner end
GameTooltip, UIParent = tooltip, {}
IsShiftKeyDown = function() return false end
local spellButton = widget()
state.setTooltipOnButton(LBIS, spellButton, { Id = 2 }, true, LBIS.UIText.ProfessionSourceHelp)
spellButton.scripts.OnEnter(spellButton)
assert(tooltip.owner == spellButton and tooltip.spellId == 2 and tooltip.shown
	and tooltip.lines[2] == LBIS.UIText.ProfessionSourceHelp,
	"the profession explanation must be added to the existing spell tooltip")
spellButton.scripts.OnLeave(spellButton)
assert(not tooltip.shown, "the source tooltip must close on mouse leave")

local originalTooltipBinding = LBIS.SetTooltipOnButton
local boundItems = {}
function LBIS:SetTooltipOnButton(button, item)
	table.insert(boundItems, { button = button, item = item })
end
local scrollFrame = LBIS.BrowserWindow.Window.ScrollFrame
scrollFrame:SetWidth(765)
local layoutStart = #fontStrings
local layoutRow = widget()
local layoutHeight = LBIS.CreateItemRow(layoutRow, { Id = 1, Slot = "Main Hand~Off Hand", Bis = "A very long rank label" },
	{ SourceType = "Profession", Source = "Tailoring~Enchanting", SourceNumber = "0~0",
		SourceLocation = "2~3" })
local itemText, slotText, layoutSource, layoutDetails
for index = layoutStart + 1, #fontStrings do
	local region = fontStrings[index]
	if region.text == "Item" then itemText = region end
	if region.text == "Main Hand/Off Hand\n|cffccccccArmor|r" then slotText = region end
	if region.text == "|cFF33ADFFProfession" then layoutSource = region end
	if region.text == "Tailoring" then layoutDetails = region end
end
local sourceX = 765 * .5
assert(itemText and slotText and layoutSource and layoutDetails
	and slotText.points.TOPLEFT[3] == 6 and slotText.points.TOPLEFT[4] == -7
	and slotText.justifyV == "TOP" and slotText.width == 86
	and itemText.points.TOPLEFT[1].points.TOPLEFT[2] == 100
	and itemText.points.TOPLEFT[1].points.TOPLEFT[3] + itemText.points.TOPLEFT[4] == -7
	and 138 + itemText.width <= sourceX - 8
	and layoutRow.BisText.width == itemText.width
	and layoutSource.points.TOPLEFT[1] == sourceX and layoutSource.points.TOPLEFT[2] == -7
	and layoutRow.BisText.points.TOPLEFT[4] == layoutDetails.points.TOPLEFT[4]
	and layoutSource.width == layoutDetails.width
	and sourceX + layoutDetails.width <= 765 - (46 + 2 * 22 + 12),
	"slot, item, source and two source icons must occupy separate aligned columns")
assert(#layoutRow.SourceLines == 2 and layoutRow.SourceLines[1].text == "Tailoring"
	and layoutRow.SourceLines[2].text == "Enchanting" and layoutRow.SourceLines[2].visible
	and layoutRow.SourceLines[2].points.TOPLEFT[4] == layoutDetails.points.TOPLEFT[4] - 11
	and layoutHeight == 46,
	"two sources must appear on separate lines within a compact row")
assert(boundItems[2].button.allPoints == itemText and boundItems[2].item.Id == 1,
	"the item name must retain the item tooltip and click behavior")
layoutRow.SlotTextButton.scripts.OnEnter(layoutRow.SlotTextButton)
assert(tooltip.text == "Main Hand/Off Hand\nArmor" and tooltip.wrap,
	"the full slot and item type must remain available on hover")
layoutRow.SpecItem = { Id = 1, Bis = "Updated cached rank" }
layoutRow.BisTextButton.scripts.OnEnter(layoutRow.BisTextButton)
assert(tooltip.text == "Updated cached rank", "rank hover must follow cached-row updates")
layoutRow.SourceTextButton.scripts.OnEnter(layoutRow.SourceTextButton)
assert(tooltip.text == "Tailoring\nEnchanting" and tooltip.wrap,
	"source hover must show all untruncated source lines")
layoutRow.SourceTypeButton.scripts.OnEnter(layoutRow.SourceTypeButton)
assert(tooltip.text == layoutSource.text, "long source type labels must remain available on hover")
local singleStart, boundStart = #fontStrings, #boundItems
local singleHeight = LBIS.CreateItemRow(widget(), { Id = 1, Slot = "Head", Bis = "BIS" },
	{ SourceType = "Profession", Source = "Tailoring", SourceNumber = "0", SourceLocation = "2" })
local singleIcon = boundItems[boundStart + 3].button
local skillLabel
for index = singleStart + 1, #fontStrings do
	if fontStrings[index].text == "Skill:" then skillLabel = fontStrings[index] end
end
assert(singleIcon.width == 24 and singleIcon.height == 24
	and singleIcon.points.TOPRIGHT[2] == -15
	and singleHeight - (15 + singleIcon.height) >= 5
	and skillLabel and skillLabel.points.BOTTOMLEFT[1] == singleIcon
	and skillLabel.points.BOTTOMLEFT[4] == 2,
	"source icons and their labels must fit with padding above the row divider")
local threeIconRow = widget()
local threeIconHeight = LBIS.CreateItemRow(threeIconRow, { Id = 1, Slot = "Head", Bis = "BIS" },
	{ SourceType = "Profession", Source = "Tailoring~Enchanting~Alchemy",
		SourceNumber = "0~0~0", SourceLocation = "2~3~4" })
local threeIconDetails = threeIconRow.SourceLines[1]
assert(threeIconRow.SourceLines[3].text == "Alchemy" and threeIconHeight == 57
	and sourceX + threeIconDetails.width <= 765 - (46 + 3 * 22 + 2 * 12),
	"source text must leave room for three source icons")
local fourSourceRow = widget()
local fourSourceHeight = LBIS.CreateItemRow(fourSourceRow, { Id = 1, Slot = "Head", Bis = "BIS" },
	{ SourceType = "Drop~Vendor~Quest~Reputation", Source = "One~Two~Three~Four", SourceNumber = "0~0~0~0",
		SourceLocation = "A~B~C~D" })
assert(#fourSourceRow.SourceLines == 4 and fourSourceRow.SourceLines[4].text == "Four - D"
	and fourSourceHeight == 68, "all sources must be visible and rows must grow beyond three sources")
fourSourceRow.SourceTypeButton.scripts.OnEnter(fourSourceRow.SourceTypeButton)
assert(tooltip.text:find("Reputation", 1, true), "source type hover must include every source type")
scrollFrame:SetWidth(500)
LBIS.SetTooltipOnButton = originalTooltipBinding

local function assertProfessionSources(source, expectedText, expectedIds)
	local start = #fontStrings
	local oldGetSpellInfo, oldTooltip = LBIS.GetSpellInfo, LBIS.SetTooltipOnButton
	local requested, callbacks, shown = {}, {}, {}
	function LBIS:GetSpellInfo(id, callback)
		table.insert(requested, id)
		callbacks[id] = callback
	end
	function LBIS:SetTooltipOnButton(_, item, isSpell, description)
		if isSpell then
			assert(description == LBIS.UIText.ProfessionSourceHelp)
			table.insert(shown, item.Id)
		end
	end
	local row = widget()
	LBIS.CreateItemRow(row, { Id = 1, Slot = "Head", Bis = "BIS" }, source)
	assert(#requested == #expectedIds, "each distinct profession skill must be requested once")
	for index, id in ipairs(expectedIds) do
		assert(requested[index] == id, "profession skill requests must follow source order")
	end
	for index = #expectedIds, 1, -1 do
		local id = expectedIds[index]
		callbacks[id]({ Id = id, Texture = "skill" })
	end
	for index, id in ipairs(expectedIds) do
		assert(shown[index] == id, "profession skill buttons must follow source order")
	end
	local sourceLines, foundSkill = {}, false
	for _, line in ipairs(row.SourceLines) do
		if line.visible then table.insert(sourceLines, line.text) end
	end
	for index = start + 1, #fontStrings do
		if fontStrings[index].text == "Skill:" then foundSkill = true end
	end
	assert(table.concat(sourceLines, "\n") == expectedText and foundSkill,
		"mixed sources must display skills without exposing spell IDs")
	LBIS.GetSpellInfo, LBIS.SetTooltipOnButton = oldGetSpellInfo, oldTooltip
end
assertProfessionSources({
	SourceType = "Profession~Vendor", Source = "Enchanting (300)~Currency",
	SourceNumber = "0~15", SourceLocation = "1249152~Booty Bay",
}, "Enchanting (300)\nCurrency (15) - Booty Bay", { 1249152 })
assertProfessionSources({
	SourceType = "Vendor~Profession", Source = "Currency~Enchanting (300)",
	SourceNumber = "3~0", SourceLocation = "42~1249154",
}, "Currency (3) - 42\nEnchanting (300)", { 1249154 })
assertProfessionSources({
	SourceType = "Profession", Source = "Enchanting~Alchemy~Tailoring",
	SourceNumber = "0~0~0", SourceLocation = "10~20~10",
}, "Enchanting\nAlchemy\nTailoring", { 10, 20 })
assertProfessionSources({
	SourceType = "Quest~Profession", Source = "A quest~Enchanting (300)~Alchemy (225)",
	SourceNumber = "0~0~0", SourceLocation = "65~42~43",
}, "A quest - 65\nEnchanting (300)\nAlchemy (225)", { 42, 43 })
LBIS.L["Enchanting (300)"] = "Localized enchanting (300)"
assertProfessionSources({
	SourceType = "Profession~Vendor", Source = "Localized enchanting (300)~Enchanting (300)~Currency",
	SourceNumber = "0~0~2", SourceLocation = "10~20~Town",
}, "Localized enchanting (300)\nEnchanting (300) - 20\nCurrency (2) - Town", { 10 })
LBIS.L["Enchanting (300)"] = nil

local createFrame = CreateFrame
local questEventFrame
CreateFrame = function(frameType, name, parent, ...)
	local frame = createFrame(frameType, name, parent, ...)
	if frameType == "Frame" and not name and not parent then questEventFrame = frame end
	return frame
end
local titles, requests = {}, {}
C_QuestLog = {
	GetTitleForQuestID = function(id) return titles[id] end,
	RequestLoadQuestByID = function(id) requests[id] = (requests[id] or 0) + 1 end,
}
LBIS.QuestNames[1001] = "Fallback"
LBIS.QuestNames[1002] = "Other"
local questSource = {
	SourceType = "Drop~Quest", SourceNumber = "2~0", SourceLocation = "Dungeon~Zone",
	Source = "Boss~"..LBIS.Q[1001].." & "..LBIS.Q[1002],
}
LBIS:PrepareQuestSources({ questSource })
local questRow = widget()
LBIS.CreateItemRow(questRow, { Id = 900001, Slot = "Head", Bis = "BIS" }, questSource)
local questRow2 = widget()
LBIS.CreateItemRow(questRow2, { Id = 900001, Slot = "Head", Bis = "BIS" }, questSource)
assert(requests[1001] == 1 and requests[1002] == 1, "quest requests must be shared between rows")
titles[1001] = "Client quest"
questEventFrame.scripts.OnEvent(questEventFrame, "QUEST_DATA_LOAD_RESULT", 1001, true)
assert(questRow.SourceLines[1].text == "Boss (2) - Dungeon"
	and questRow.SourceLines[2].text == "Client quest & Other - Zone"
	and questRow2.SourceLines[2].text == "Client quest & Other - Zone",
	"all existing rows must update while preserving mixed source formatting")
questRow.SourceTextButton.scripts.OnEnter(questRow.SourceTextButton)
assert(tooltip.text == "Boss (2) - Dungeon\nClient quest & Other - Zone",
	"source hover must use the asynchronously refreshed quest title")
titles[1002] = "Other quest"
questRow2.SpecItem = { Id = 900002 }
questEventFrame.scripts.OnEvent(questEventFrame, "QUEST_DATA_LOAD_RESULT", 1002, true)
assert(questRow.SourceLines[2].text == "Client quest & Other quest - Zone"
	and questRow2.SourceLines[2].text == "Client quest & Other - Zone",
	"an asynchronous update must not overwrite a reused row")
LBIS.QuestNames[1003] = "Quest fallback"
local professionQuest = {
	SourceType = "Quest~Profession", SourceNumber = "0~0", SourceLocation = "Quest Zone~1249152",
	Source = LBIS.Q[1003].."~Enchanting (300)",
}
LBIS:PrepareQuestSources({ professionQuest })
local professionQuestRow = widget()
LBIS.CreateItemRow(professionQuestRow, { Id = 900003, Slot = "Head", Bis = "BIS" }, professionQuest)
titles[1003] = "Loaded quest"
questEventFrame.scripts.OnEvent(questEventFrame, "QUEST_DATA_LOAD_RESULT", 1003, true)
assert(professionQuestRow.SourceLines[1].text == "Loaded quest - Quest Zone"
	and professionQuestRow.SourceLines[2].text == "Enchanting (300)",
	"quest refreshes must continue hiding profession spell IDs")
C_QuestLog = nil
CreateFrame = createFrame

local originalLocale = GetLocale
GetLocale = function() return "deDE" end
LBIS.L["Final Passage"] = "Legacy translation"
dofile("LoonBestInSlot/DB/ItemSources.lua")
assertProfessionSources(LBIS.ItemSources[228175],
	"Enchanting (300)\nTarnished Undermine Real (15) - "..LBIS.Z["Booty Bay"], { 1249152 })
assertProfessionSources(LBIS.ItemSources[228176],
	"Enchanting (300)\nTarnished Undermine Real (15) - "..LBIS.Z["Booty Bay"], { 1249154 })
local generatedQuest = LBIS.ItemSources[6806]
assert(generatedQuest.Source == "Final Passage", "uncached quest titles must use English, not legacy translations")
C_QuestLog = {
	GetTitleForQuestID = function(id) if id == 1394 then return "Client Final Passage" end end,
	RequestLoadQuestByID = function() error("cached quest should not be requested") end,
}
LBIS:WatchQuestSource(generatedQuest, {}, function() end)
assert(generatedQuest.Source == "Client Final Passage", "generated item sources must use their client quest ID")
C_QuestLog = nil
GetLocale = originalLocale

BATTLE_PET_SOURCE_1, BATTLE_PET_SOURCE_2 = "Client drop", "Client quest"
LBIS.L.Drop = "Saved drop"
BATTLE_PET_SOURCE_3, BATTLE_PET_SOURCE_4, REPUTATION = "Client vendor", "Client profession", "Client reputation"
for key, expected in pairs({
	["Saved drop"] = "Client drop", Quest = "Client quest", Vendor = "Client vendor",
	Profession = "Client profession", Reputation = "Client reputation",
}) do
	assert(LBIS:GetSourceTypeDisplay(key) == expected, "source type must use the client translation")
end
assertSourceCaption("Saved drop~Quest", "0", "", "|cFF7727FFClient drop|cFFCCCCCC/|cFFFFB38AClient quest")
local selectedSource
local dropdown = LBIS:CreateDropdown({
	parent = {}, title = "", items = { "Saved drop", "Quest" }, defaultVal = "Saved drop",
	displayFunc = function(value) return LBIS:GetSourceTypeDisplay(value) end,
	changeFunc = function(_, value) selectedSource = value end,
}, 100)
assert(dropdown.Label.points.RIGHT[1] == dropdown and dropdown.Label.points.RIGHT[2] == "LEFT",
	"filter labels must be positioned to the left of their dropdowns")
local radios = {}
local menu = {
	CreateRadio = function(_, text, isSelected, onSelect, value)
		table.insert(radios, { text = text, isSelected = isSelected, onSelect = onSelect, value = value })
	end,
}
dropdown.setupMenu(nil, menu)
assert(dropdown.defaultText == "Client drop" and radios[1].text == "Client drop"
	and radios[1].value == "Saved drop" and radios[1].isSelected("Saved drop"))
radios[2].onSelect(radios[2].value)
assert(selectedSource == "Quest" and dropdown.translator({ data = "Quest" }) == "Client quest",
	"display translations must not change stored filter values")
dropdown:SetSelectedValue("Saved drop")
assert(dropdown.defaultText == "Client drop")
local previousLocale = GetLocale
GetLocale = function() return "deDE" end
BATTLE_PET_SOURCE_1 = "Drop"
assert(LBIS:GetSourceTypeDisplay("Saved drop") == "Saved drop",
	"an untranslated client string must not replace an existing translation")
BATTLE_PET_SOURCE_1 = nil
assert(LBIS:GetSourceTypeDisplay("Saved drop") == "Saved drop", "missing client strings must fall back")
GetLocale = previousLocale

print("Item source rendering regression checks passed")
