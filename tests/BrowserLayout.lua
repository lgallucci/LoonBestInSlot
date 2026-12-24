-- Run from the repository root with: lua tests/BrowserLayout.lua
local now = os.time({ year = 2026, month = 12, day = 18, hour = 12 })
time = function(value) return value and os.time(value) or now end
strlen = string.len
strtrim = function(value) return value:match("^%s*(.-)%s*$") end
tinsert = table.insert
UIParent = {}
UISpecialFrames = {}
StaticPopupDialogs = {}
PanelTemplates_TabResize = function() end
PanelTemplates_SetNumTabs = function() end
PanelTemplates_SetTab = function() end

local frames, lines, dropdowns, fontStrings = {}, {}, {}, {}
local function widget()
	local frame = { points = {}, scripts = {}, showCount = 0 }
	function frame:SetPoint(point, ...) self.points[point] = { ... } end
	function frame:SetScript(name, callback) self.scripts[name] = callback end
	function frame:SetText(text) self.text = text end
	function frame:GetStringWidth() return (utf8.len(self.text or "") or 0) * 7 end
	function frame:SetDefaultText(text) self.defaultText = text end
	function frame:SetSelectionTranslator(translator) self.translator = translator end
	function frame:SetupMenu(callback) self.setupMenu = callback end
	function frame:SetSize(width, height) self.width, self.height = width, height end
	function frame:SetWidth(width) self.width = width end
	function frame:Show() self.showCount = (self.showCount or 0) + 1 end
	function frame:GetName() return self.name end
	function frame:GetWidth() return self.width or 775 end
	function frame:GetHeight() return self.height or 500 end
	function frame:GetFrameLevel() return 1 end
	function frame:CreateFontString()
		local fontString = widget()
		table.insert(fontStrings, fontString)
		return fontString
	end
	function frame:CreateTexture() return widget() end
	function frame:CreateLine()
		local line = widget()
		function line:SetStartPoint(...) self.start = { ... } end
		function line:SetEndPoint(...) self.finish = { ... } end
		table.insert(lines, line)
		return line
	end
	return setmetatable(frame, { __index = function() return function() end end })
end
CreateFrame = function(_, name)
	local frame = widget()
	frame.name = name
	frame.Bg, frame.TopTileStreaks, frame.TitleContainer = widget(), widget(), widget()
	if name then frames[name] = frame end
	return frame
end

LBISSettings = {
	SelectedSpec = "Mage: Fire", SelectedSlot = "All", SelectedGearSet = "All",
	SelectedRank = "All", SelectedSourceType = "All", SelectedZone = "All", OpenTab = "ItemList",
}
LBIS = {
	L = setmetatable({}, { __index = function(_, key) return key end }),
	ClassSpec = {
		FireMage = { Class = "Mage", Spec = "Fire", Name = "Mage: Fire" },
		FrostMage = { Class = "Mage", Spec = "Frost", Name = "Mage: Frost" },
	},
	SearchFrame = { CreateSearch = function() end },
}
LBIS.L["Alcaz Prison"] = "Saved Alcaz"
LBIS.L["Stormwind City"] = "Saved Stormwind"
LBIS.L["Badlands"] = "Saved Badlands"
LBIS.L["Scholomance"] = "Saved Scholomance"
LBIS.L["Blackrock Spire"] = "Saved Spire"
LBIS.L["Lower Blackrock Spire"] = "Saved Lower Spire"
dofile("LoonBestInSlot/Localization/localization.ui.lua")
GetLocale = function() return os.getenv("LBIS_TEST_LOCALE") or "enUS" end
dofile("LoonBestInSlot/Localization/localization.ui.deDE.lua")
dofile("LoonBestInSlot/Localization/localization.ui.es.lua")
dofile("LoonBestInSlot/Localization/localization.ui.frFR.lua")
dofile("LoonBestInSlot/Localization/localization.ui.koKR.lua")
dofile("LoonBestInSlot/Localization/localization.ui.ruRU.lua")
dofile("LoonBestInSlot/Localization/localization.ui.zhCN.lua")
dofile("LoonBestInSlot/Localization/localization.ui.zhTW.lua")
CALENDAR_CREATE = "Client Create"
CANCEL = "Client Cancel"
dofile("LoonBestInSlot/Localization/localization.ui.client.lua")
local clientAreas = {
	[16620] = "Client Alcaz", [1519] = "Client Stormwind",
	[3] = "Client Badlands", [2057] = "Client Scholomance", [1583] = "Client Spire",
}
C_Map = { GetAreaInfo = function(id) return clientAreas[id] or "Area "..id end }
dofile("LoonBestInSlot/Localization/localization.zones.lua")
function LBIS:CreateDropdown(options, width)
	local dropdown = widget()
	dropdown.options = options
	dropdown:SetWidth(width)
	dropdown.Label = widget()
	dropdown.Label:SetText(options.title)
	function dropdown:SetSelectedValue(value) self.selected = value end
	table.insert(dropdowns, dropdown)
	return dropdown
end
function LBIS:RegisterTooltip() end
function LBIS:GetSpecId(name)
	for id, spec in pairs(self.ClassSpec) do
		if spec.Name == name then return id end
	end
end
local registrations = 0
function LBIS:RegisterCustomSpec(class, spec, gearSet)
	local name = class..": "..spec
	local existing = self:GetSpecId(name)
	if existing then return existing end
	registrations = registrations + 1
	self.ClassSpec[spec..class] = { Class = class, Spec = spec, Name = name, InitialSet = gearSet }
	return spec..class
end
function LBIS:DeleteCustomSpec(specId) self.ClassSpec[specId] = nil end
local errors = 0
function LBIS:Error() errors = errors + 1 end
local sets = { PreRaid = {} }
function LBIS:GetGuideGearSets() return sets end
LBIS.CustomEditList = {}
function LBIS.CustomEditList:ClearDraft() end
function LBIS.CustomEditList:GetGearSets() return sets end
function LBIS.CustomEditList:CreateGearSet(_, name)
	sets[name] = {}
	LBISSettings.SelectedEditGearSet = name
	return true
end
function LBIS.CustomEditList:DeleteGearSet(_, name)
	sets[name] = nil
	LBISSettings.SelectedEditGearSet = nil
	return true
end
local popup
StaticPopup_Show = function(name, text, _, data) popup = { name = name, text = text, data = data } end

dofile("LoonBestInSlot/UI/LootBrowser.lua")
dofile("LoonBestInSlot/UI/BrowserControls.lua")
assert(StaticPopupDialogs.LBIS_CREATE_CUSTOM_SPEC.text == LBIS.UIText.CreateCustomSpecPrompt)
assert(StaticPopupDialogs.LBIS_DELETE_GEAR_SET.text == LBIS.UIText.DeleteGearSetPrompt)
assert(StaticPopupDialogs.LBIS_CREATE_GEAR_SET.button1 == LBIS.UIText.Create)
assert(StaticPopupDialogs.LBIS_CREATE_GEAR_SET.button1 == "Client Create"
	and StaticPopupDialogs.LBIS_CREATE_GEAR_SET.button2 == "Client Cancel")
local refreshes = 0
local refreshItems = LBIS.BrowserWindow.RefreshItems
LBIS.BrowserWindow.RefreshItems = function(self)
	refreshes = refreshes + 1
	self:RefreshGearSetDropdown()
end
LBIS.BrowserWindow:CreateBrowserWindow()
assert(dropdowns[3].options.title == LBIS.UIText.GearSetLabel)
assert(dropdowns[1].options.title == LBIS.UIText.SpecLabel)
assert(dropdowns[1].options.actionItems[1].text == LBIS.UIText.CreateCustomSpec)

local scrollTop = frames.ScrollFrame.points.TOPLEFT[2]
for _, row in ipairs({ { 1, 2, 3 }, { 4, 5, 6 } }) do
	local previousRight = 0
	for _, index in ipairs(row) do
		local dropdown = dropdowns[index]
		local x = dropdown.points.TOPLEFT[2]
		assert(x - dropdown.Label:GetStringWidth() - 5 >= previousRight, "filter labels must not overlap")
		previousRight = x + dropdown:GetWidth()
		assert(previousRight <= 775, "filters must fit in the browser")
	end
end
assert(dropdowns[1]:GetWidth() > 165, "the spec filter must be wider than before")
assert(dropdowns[1].points.TOPLEFT[3] == dropdowns[3].points.TOPLEFT[3]
	and dropdowns[4].points.TOPLEFT[3] == dropdowns[6].points.TOPLEFT[3]
	and dropdowns[4].points.TOPLEFT[3] < dropdowns[1].points.TOPLEFT[3],
	"item filters must occupy two rows")
assert(scrollTop <= dropdowns[4].points.TOPLEFT[3] - 24,
	"scroll viewer must begin below the second filter row")
assert(lines[1].start[3] == scrollTop + 1 and lines[1].finish[3] == scrollTop + 1,
	"the separator must follow the scroll viewer")
LBISSettings.OpenTab = "ItemList"
LBISSettings.SelectedGearSet = "PreRaid"
dropdowns[1].options.changeFunc(dropdowns[1], "Mage: Fire")
assert(refreshes == 1 and dropdowns[3].selected == "PreRaid", "reselecting a spec must preserve its gear set")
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
assert(popup.name == "LBIS_CREATE_CUSTOM_SPEC" and popup.data == "Mage")
StaticPopupDialogs[popup.name].OnAccept({ EditBox = { GetText = function() return "Personal" end } }, popup.data)
assert(popup.name == "LBIS_CREATE_CUSTOM_SPEC_GEAR_SET" and popup.text == "Mage: Personal"
	and registrations == 0, "a spec must not be created before its gear set is named")
local newSpecData = popup.data
LBISSettings.SelectedGearSet = "PreRaid"
StaticPopupDialogs[popup.name].OnAccept({ EditBox = { GetText = function() return " Dungeon " end } }, newSpecData)
assert(registrations == 1 and LBIS.ClassSpec.PersonalMage.InitialSet == " Dungeon "
	and LBISSettings.SelectedSpec == "Mage: Personal" and LBISSettings.SelectedEditGearSet == "Dungeon",
	"the named gear set must be passed to the new spec and selected for editing")
assert(LBISSettings.SelectedGearSet == "All" and dropdowns[3].selected == "All",
	"creating and selecting a spec must reset the gear set filter")
local rowsCreated = 0
local function createRow() rowsCreated = rowsCreated + 1; return 20 end
LBIS.BrowserWindow:CreateItemRow({}, {}, "CustomSpecRow", 0, createRow)
LBIS.BrowserWindow.CreateCustomSpecCallback("Mage", "Personal")
LBIS.BrowserWindow:CreateItemRow({}, {}, "CustomSpecRow", 0, createRow)
assert(rowsCreated == 1, "reselecting a custom spec must preserve its cached rows")
createSpec.func()
LBISSettings.SelectedGearSet = "PreRaid"
StaticPopupDialogs[popup.name].OnAccept({ EditBox = { GetText = function() return "Fire" end } }, popup.data)
assert(popup.name == "LBIS_CREATE_CUSTOM_SPEC" and registrations == 1 and LBISSettings.SelectedSpec == "Mage: Fire",
	"selecting an existing spec must not create another gear set")
assert(LBISSettings.SelectedGearSet == "All", "selecting an existing spec must reset the gear set filter")
LBIS.ClassSpec.PersonalMage.Custom = true
LBISSettings.SelectedSpec, LBISSettings.SelectedGearSet = "Mage: Personal", "PreRaid"
LBIS.BrowserWindow:DeleteCustomSpec("PersonalMage")
assert(LBISSettings.SelectedSpec == "Mage: Fire" and LBISSettings.SelectedGearSet == "All"
	and dropdowns[3].selected == "All", "deleting a selected custom spec must reset the replacement's gear set")
local gearDropdown = dropdowns[3]
LBISSettings.OpenTab = "CustomEditList"
LBIS.BrowserWindow:RefreshGearSetDropdown()
LBIS.BrowserWindow:LayoutFilters()
local deleteButton = LBIS.BrowserWindow.Window.DeleteCustomSpecButton
assert(gearDropdown.selected == "PreRaid"
	and gearDropdown.points.TOPLEFT[2] - gearDropdown.Label:GetStringWidth() - 5
		>= deleteButton.points.TOPLEFT[2] + deleteButton:GetWidth()
	and gearDropdown.points.TOPLEFT[2] + gearDropdown:GetWidth() <= 775,
	"the edit gear set menu must select a set without overlapping the spec button")
assert(#gearDropdown.options.actionItems == 2, "the edit menu must offer set creation and deletion")
gearDropdown.options.actionItems[1].func()
assert(popup.name == "LBIS_CREATE_GEAR_SET" and popup.data == "FireMage")
StaticPopupDialogs[popup.name].OnAccept({ EditBox = { GetText = function() return "Raid" end } }, popup.data)
LBIS.BrowserWindow:RefreshGearSetDropdown()
assert(gearDropdown.selected == "Raid" and #gearDropdown.options.items == 2, "created sets must be selectable")
gearDropdown.options.actionItems[2].func()
assert(popup.name == "LBIS_DELETE_GEAR_SET" and popup.text == "Raid")
LBISSettings.SelectedEditGearSet = "PreRaid"
StaticPopupDialogs[popup.name].OnAccept({}, popup.data)
assert(sets.Raid and errors == 1, "stale delete confirmations must not remove a set")
LBISSettings.SelectedEditGearSet = "Raid"
StaticPopupDialogs[popup.name].OnAccept({}, popup.data)
LBIS.BrowserWindow:RefreshGearSetDropdown()
assert(gearDropdown.selected == "PreRaid" and not sets.Raid, "deleting a set must select an available set")
LBISSettings.OpenTab = "ItemList"
LBISSettings.SelectedGearSet = "Raid"
LBIS.BrowserWindow:RefreshGearSetDropdown()
assert(gearDropdown.selected == "All" and gearDropdown.options.items[1] == "All"
	and not gearDropdown.options.actionItems, "the item filter must reset stale sets and hide edit actions")
local rankDropdown = dropdowns[4]
assert(rankDropdown.options.items[1] == "All" and rankDropdown.options.items[2] == "BIS")
rankDropdown.options.changeFunc(rankDropdown, "BIS")
assert(LBISSettings.SelectedRank == "BIS", "selecting BIS must update the rank filter")
rankDropdown.options.changeFunc(rankDropdown, "All")
assert(LBISSettings.SelectedRank == "All", "selecting All must clear the rank filter")
LBIS.ItemList = { UpdateItems = function() end }
LBIS.EnchantList = { UpdateItems = function() end }
LBIS.CustomEditList.UpdateItems = function() end
for _, tab in ipairs({ "EnchantList", "CustomEditList", "ItemList" }) do
	LBISSettings.OpenTab = tab
	refreshItems(LBIS.BrowserWindow)
	local lineTop = tab == "ItemList" and -92 or -75
	assert(frames.ScrollFrame.points.TOPLEFT[2] == lineTop - 1 and lines[1].start[3] == lineTop,
		"the scroll area must stay below the visible filter rows on every tab")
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

strsplit = function(separator, text)
	local result = {}
	local start = 1
	while true do
		local position = text:find(separator, start, true)
		if not position then
			table.insert(result, text:sub(start))
			return table.unpack(result)
		end
		table.insert(result, text:sub(start, position - 1))
		start = position + #separator
	end
end
gsub, strfind = string.gsub, string.find
dofile("LoonBestInSlot/Localization/localization.questnames.lua")
dofile("LoonBestInSlot/Localization/localization.quests.lua")
dofile("LoonBestInSlot/Common.lua")
dofile("LoonBestInSlot/UI/BrowserFilters.lua")
dofile("LoonBestInSlot/UI/ItemRow.lua")
LBIS.UserItems = {}
LBIS.BrowserWindow.Window.ScrollFrame = widget()
LBIS.BrowserWindow.Window.ScrollFrame:SetWidth(500)
function LBIS:GetItemInfo(id, callback)
	callback({ Id = id, Link = "[Item]", Name = "Item", Type = "Armor", Texture = "icon" })
end
function LBIS:GetSpellInfo(id, callback)
	callback({ Id = id, Name = "Spell", Texture = "icon" })
end
function LBIS:SetTooltipOnButton() end
local function assertSourceCaption(sourceType, number, location, expected)
	local start = #fontStrings
	LBIS.CreateItemRow(widget(), { Id = 1, Slot = "Head", Bis = "BIS" },
		{ SourceType = sourceType, Source = "Source", SourceNumber = number, SourceLocation = location })
	for index = start + 1, #fontStrings do
		if fontStrings[index].text == expected then return end
	end
	error("Missing source caption: "..expected)
end
LBIS.L.Token = "Localized token"
LBIS.UIText.SourceLabel = "Localized source:"
SKILL = "Localized skill"
assertSourceCaption("Tier Token", "2", "", "Localized token:")
assertSourceCaption("Tier Token", "2~3", "", "Localized token:")
assertSourceCaption("Transmute", "2", "", "Localized source:")
assertSourceCaption("Profession", "0", "2", "Localized skill:")
SKILL = nil
assertSourceCaption("Profession", "0", "2", "Skill:")

local function assertProfessionSources(source, expectedText, expectedIds)
	local start = #fontStrings
	local oldGetSpellInfo, oldTooltip = LBIS.GetSpellInfo, LBIS.SetTooltipOnButton
	local requested, callbacks, shown = {}, {}, {}
	function LBIS:GetSpellInfo(id, callback)
		table.insert(requested, id)
		callbacks[id] = callback
	end
	function LBIS:SetTooltipOnButton(_, item, isSpell)
		if isSpell then table.insert(shown, item.Id) end
	end
	LBIS.CreateItemRow(widget(), { Id = 1, Slot = "Head", Bis = "BIS" }, source)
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
	local foundText, foundSkill = false, false
	for index = start + 1, #fontStrings do
		if fontStrings[index].text == expectedText then foundText = true end
		if fontStrings[index].text == "Skill:" then foundSkill = true end
	end
	assert(foundText and foundSkill, "mixed sources must display skills without exposing spell IDs")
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
CreateFrame = function(frameType, name, ...)
	local frame = createFrame(frameType, name, ...)
	if frameType == "Frame" and not name then questEventFrame = frame end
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
local questStart = #fontStrings
local questRow = widget()
LBIS.CreateItemRow(questRow, { Id = 900001, Slot = "Head", Bis = "BIS" }, questSource)
local questRow2 = widget()
LBIS.CreateItemRow(questRow2, { Id = 900001, Slot = "Head", Bis = "BIS" }, questSource)
assert(requests[1001] == 1 and requests[1002] == 1, "quest requests must be shared between rows")
titles[1001] = "Client quest"
questEventFrame.scripts.OnEvent(questEventFrame, "QUEST_DATA_LOAD_RESULT", 1001, true)
local updatedRows = 0
for index = questStart + 1, #fontStrings do
	if fontStrings[index].text == "Boss (2) - Dungeon\nClient quest & Other - Zone" then updatedRows = updatedRows + 1 end
end
assert(updatedRows == 2, "all existing rows must update while preserving mixed source formatting")
titles[1002] = "Other quest"
questRow2.SpecItem = { Id = 900002 }
questEventFrame.scripts.OnEvent(questEventFrame, "QUEST_DATA_LOAD_RESULT", 1002, true)
updatedRows = 0
for index = questStart + 1, #fontStrings do
	if fontStrings[index].text == "Boss (2) - Dungeon\nClient quest & Other quest - Zone" then updatedRows = updatedRows + 1 end
end
assert(updatedRows == 1, "an asynchronous update must not overwrite a reused row")
LBIS.QuestNames[1003] = "Quest fallback"
local professionQuest = {
	SourceType = "Quest~Profession", SourceNumber = "0~0", SourceLocation = "Quest Zone~1249152",
	Source = LBIS.Q[1003].."~Enchanting (300)",
}
LBIS:PrepareQuestSources({ professionQuest })
local professionQuestStart = #fontStrings
LBIS.CreateItemRow(widget(), { Id = 900003, Slot = "Head", Bis = "BIS" }, professionQuest)
titles[1003] = "Loaded quest"
questEventFrame.scripts.OnEvent(questEventFrame, "QUEST_DATA_LOAD_RESULT", 1003, true)
local foundProfessionQuest = false
for index = professionQuestStart + 1, #fontStrings do
	if fontStrings[index].text == "Loaded quest - Quest Zone\nEnchanting (300)" then
		foundProfessionQuest = true
	end
end
assert(foundProfessionQuest, "quest refreshes must continue hiding profession spell IDs")
C_QuestLog = nil
CreateFrame = createFrame

local originalLocale = GetLocale
GetLocale = function() return "deDE" end
assert(LBIS:GetZoneDisplay("Alcaz Prison & Stormwind City~Unknown") ==
	"Client Alcaz & Client Stormwind~Unknown", "composite locations must preserve their separators")
assert(LBIS:GetZoneDisplay("Badlands, Eastern Kingdoms") == "Client Badlands, Eastern Kingdoms",
	"compound source descriptions must preserve their non-zone text")
assert(LBIS:GetZoneDisplay("Badlands - Scholomance") == "Client Badlands - Client Scholomance",
	"compound locations must translate both zone names")
assertSourceCaption("Drop", "0", LBIS.Z["Alcaz Prison"], "Source - Client Alcaz")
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

BATTLE_PET_SOURCE_1, BATTLE_PET_SOURCE_2 = "Client drop", "Client quest"
assert(dropdowns[5].options.displayFunc("Drop") == "Client drop",
	"the browser's source filter must use the client display translation")
LBIS.L.Drop = "Saved drop"
BATTLE_PET_SOURCE_3, BATTLE_PET_SOURCE_4, REPUTATION = "Client vendor", "Client profession", "Client reputation"
for key, expected in pairs({
	["Saved drop"] = "Client drop", Quest = "Client quest", Vendor = "Client vendor",
	Profession = "Client profession", Reputation = "Client reputation",
}) do
	assert(LBIS:GetSourceTypeDisplay(key) == expected, "source type must use the client translation")
end
assertSourceCaption("Saved drop~Quest", "0", "", "|cFF7727FFClient drop|cFFFFD100/|cFFFFEF27Client quest")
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
print("Browser layout regression checks passed")
