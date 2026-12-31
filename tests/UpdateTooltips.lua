-- Run from the repository root with: lua tests/UpdateTooltips.lua
local secretSpellId = {}
local spellCallback
local itemCallback
local startup

issecretvalue = function(value) return value == secretSpellId end
Enum = { TooltipDataType = { Item = 1, Spell = 2 } }
TooltipDataProcessor = {
	AddTooltipPostCall = function(tooltipType, callback)
		if tooltipType == Enum.TooltipDataType.Spell then
			spellCallback = callback
		elseif tooltipType == Enum.TooltipDataType.Item then
			itemCallback = callback
		end
	end,
}
LBIS = {
	EventFrame = { UnregisterEvent = function() end },
	RegisterEvent = function(_, _, callback) startup = callback end,
	Startup = function() end,
	ClassSpec = { test = { Class = "Mage", Spec = "Fire" } },
	ENGLISH_CLASS = { Mage = "Mage" },
	L = { ["# Best for:"] = "Best for:" },
	SpellsByIdAndSpec = setmetatable({
		[123] = { test = { Bis = "Best" } },
	}, {
		__index = function(_, key)
			assert(key ~= secretSpellId, "secret spell ID used as a table key")
		end,
	}),
}
UnitClass = function() return "Mage" end
local activeSpec = "Fire"
C_SpecializationInfo = {
	GetSpecialization = function() return activeSpec and 1 end,
	GetSpecializationInfo = function() return 1, activeSpec end,
}
hooksecurefunc = function(object, method, callback)
	local original = object[method]
	object[method] = function(self, ...)
		original(self, ...)
		callback(self, ...)
	end
end
dofile("LoonBestInSlot/Localization/localization.ui.lua")
LBISSettings = { Tooltip = { test = true }, HiddenTooltipGearSets = {} }
RAID_CLASS_COLORS = { MAGE = { r = 1, g = 1, b = 1 } }
CLASS_ICON_TCOORDS = { MAGE = { 0, 1, 0, 1 } }

dofile("LoonBestInSlot/UI/UpdateTooltips.lua")
startup()

local function newTooltip()
	local tooltip = { lines = {}, textures = {}, scripts = {} }
	function tooltip:IsForbidden() return false end
	function tooltip:GetSpell() return nil, self.spellId end
	function tooltip:GetItem() return nil, self.itemLink end
	function tooltip:NumLines() return #self.lines end
	function tooltip:GetLeftLine(index) return self.lines[index].font end
	function tooltip:AddLine(text)
		table.insert(self.lines, { left = text, font = {} })
	end
	function tooltip:AddDoubleLine(left, right, lr, lg, lb, rr, rg, rb)
		table.insert(self.lines, { left = left, right = right, font = {}, rightColor = { rr, rg, rb } })
	end
	function tooltip:ClearLines() self.lines = {} end
	function tooltip:SetText(text) self.lines = { { left = text, font = {} } } end
	function tooltip:HookScript(name, callback) self.scripts[name] = callback end
	function tooltip:CreateTexture(_, layer, _, sublevel)
		local texture = { layer = layer, sublevel = sublevel, points = {} }
		function texture:SetColorTexture(...) self.color = { ... } end
		function texture:SetPoint(point, ...) self.points[point] = { ... } end
		function texture:ClearAllPoints() self.points = {} end
		function texture:SetHeight(height) self.height = height end
		function texture:SetWidth(width) self.width = width end
		function texture:Show() self.shown = true end
		function texture:Hide() self.shown = false end
		table.insert(self.textures, texture)
		return texture
	end
	return tooltip
end

local function checkTooltip(spellId, expectedLines)
	local tooltip = newTooltip()
	tooltip.spellId = spellId
	spellCallback(tooltip)
	assert(#tooltip.lines == expectedLines, "unexpected tooltip lines")
	return tooltip
end

checkTooltip(secretSpellId, 0)
checkTooltip(nil, 0)
checkTooltip(456, 0)
checkTooltip(123, 3)

local defaultItem = { Id = 42, Bis = "Default" }
LBIS.TierSources = {}
local activeItem = defaultItem
LBIS.GetEntriesForId = function() return activeItem and { test = activeItem } or {} end
local function checkItemTooltip(expected)
	local tooltip = newTooltip()
	tooltip.itemLink = "item:42"
	itemCallback(tooltip)
	local shown = {}
	for _, line in ipairs(tooltip.lines) do
		if line.right then table.insert(shown, line.right) end
	end
	assert(#shown == #expected)
	for index, text in ipairs(expected) do assert(shown[index] == text) end
	return tooltip
end

local itemTooltip = checkItemTooltip({ "Default" })
assert(#itemTooltip.textures == 5 and itemTooltip.LBISBox[1].color[4] >= .9,
	"the addon section must have an opaque background and a complete border")
local background = itemTooltip.LBISBox[1]
assert(background.layer == "BACKGROUND" and background.points.TOP[1] == itemTooltip.lines[2].font
	and background.points.BOTTOM[1] == itemTooltip.lines[3].font
	and background.points.LEFT[1] == itemTooltip and background.points.RIGHT[1] == itemTooltip,
	"the box must span only the addon section and the full tooltip width")
itemTooltip:ClearLines()
for _, texture in ipairs(itemTooltip.textures) do
	assert(not texture.shown, "clearing a tooltip must hide every part of the box")
end
itemCallback(itemTooltip)
assert(#itemTooltip.textures == 5 and background.shown, "reused tooltips must reuse their box")
itemTooltip:ClearLines()
itemTooltip:AddLine("Base item")
itemCallback(itemTooltip)
itemTooltip:AddLine("Another addon's text")
assert(background.points.TOP[1] == itemTooltip.lines[3].font
	and background.points.BOTTOM[1] == itemTooltip.lines[4].font,
	"the box must not cover tooltip lines added before or after the addon section")
itemTooltip.scripts.OnHide(itemTooltip)
for _, texture in ipairs(itemTooltip.textures) do
	assert(not texture.shown, "hiding a tooltip must hide every part of the box")
end
itemTooltip:ClearLines()
itemCallback(itemTooltip)
itemTooltip:SetText("Unrelated tooltip")
assert(not background.shown, "replacing a tooltip with plain text must hide the addon box")
LBIS.ClassSpec.test.Custom = true
activeItem = nil
checkItemTooltip({})
activeItem = { Id = 42, Bis = "Custom", UserCreated = true }
LBISSettings.Tooltip.test = false
checkItemTooltip({ "Custom" })
LBIS.ClassSpec.test.Custom = nil
LBISSettings.Tooltip.test = true
activeItem = defaultItem
checkItemTooltip({ "Default" })
LBISSettings.HiddenTooltipGearSets.Raid = true
activeItem = { Id = 42, Bis = "Raid BIS", GearSet = "Raid", Rank = "BIS" }
checkItemTooltip({})
LBISSettings.HiddenTooltipGearSets.Raid = nil
activeItem = { Id = 42, Bis = "PreRaid BIS; Raid BIS",
	GearSetStatuses = { PreRaid = "PreRaid BIS", Raid = "Raid BIS" } }
LBISSettings.HiddenTooltipGearSets.Raid = true
checkItemTooltip({ "PreRaid BIS" })
LBISSettings.HiddenTooltipGearSets.Raid = nil
activeItem = defaultItem

setmetatable(LBIS.L, { __index = function(_, key) return key end })
LBIS.ClassSpec.test.Id = "test"
LBIS.ClassSpec.test.GearSet = "Raid"
LBIS.ClassSpec.test.Custom = true
LBIS.ItemsBySpecAndId = { test = {} }
LBISServerSettings = { CustomGuideSets = { test = { PreRaid = {}, Raid = {} } } }
local options, notifications = nil, 0
LibStub = function(name)
	if name == "AceGUI-3.0" then return { GetWidgetVersion = function() return 1 end } end
	if name == "AceConfigRegistry-3.0" then
		return { NotifyChange = function(_, appName)
			assert(appName == "Loon Best In Slot" and options, "notify after registering the options")
			notifications = notifications + 1
		end }
	end
	assert(name == "AceConfig-3.0")
	return { RegisterOptionsTable = function(_, _, value) options = value end }
end
dofile("LoonBestInSlot/Settings/SettingsTransfer.lua")
dofile("LoonBestInSlot/Settings/Settings.lua")
LBIS:RefreshSettings()
assert(notifications == 1, "an open settings panel must be notified after the options are rebuilt")
assert(options.childGroups == "tab" and options.args.general.order < options.args.tooltip.order,
	"settings must display General and Tooltip tabs in that order")
local general = options.args.general.args
local args = options.args.tooltip.args
assert(general.showMinimapButton and general.hideObsolete and general.windowScale
	and general.export and general.exportText and general.importText
	and not general.showFireMage and not general.gearSetHeader
	and args.showFireMage and args.gearSetHeader and not args.showMinimapButton,
	"general and tooltip controls must appear only in their respective tabs")
LBISSettings.minimap = { hide = false }
LBIS.ShowHideMiniMap = function(_, hidden) LBISSettings.minimap.hide = hidden end
general.showMinimapButton.set(nil, false)
general.hideObsolete.set(nil, true)
general.windowScale.set(nil, 1.2)
assert(not general.showMinimapButton.get() and general.hideObsolete.get() and general.windowScale.get() == 1.2,
	"general settings must continue updating saved values")
local raid, preRaid = args.hideGearSet2, args.hideGearSet1
assert(raid.name == "Raid" and preRaid.name == "PreRaid" and raid.get() and preRaid.get(),
	"gear sets should be visible by default")
assert(args.showProtectionWarrior.order < args.specButtonsSpacer.order
	and args.specButtonsSpacer.width == "full"
	and args.specButtonsSpacer.order < args.selectAllSpecs.order
	and args.selectAllSpecs.order < args.deSelectAllSpecs.order
	and args.deSelectAllSpecs.order < args.gearSetHeader.order,
	"spec buttons must start on a new row after the specs and before gear sets")
activeItem = { Id = 42, Bis = "PreRaid BIS; Raid BIS",
	GearSetStatuses = { PreRaid = "PreRaid BIS", Raid = "Raid BIS" } }
raid.set(nil, false)
assert(not raid.get() and preRaid.get(), "unchecking a gear set must hide only that set")
checkItemTooltip({ "PreRaid BIS" })
LBIS:RefreshSettings()
assert(not options.args.tooltip.args.hideGearSet2.get(), "hidden gear sets must remain hidden after settings refresh")
preRaid.set(nil, false)
checkItemTooltip({})
preRaid.set(nil, true)
checkItemTooltip({ "PreRaid BIS" })
args.deSelectAllSpecs.func()
assert(not args.showFireMage.get() and not raid.get() and preRaid.get(),
	"deselect all must affect specs, not gear sets")
args.selectAllSpecs.func()
assert(args.showFireMage.get() and not raid.get() and preRaid.get(),
	"select all must affect specs, not gear sets")
raid.set(nil, true)
assert(raid.get() and LBISSettings.HiddenTooltipGearSets.Raid == nil,
	"checking a gear set must restore its visibility")
checkItemTooltip({ "PreRaid BIS; Raid BIS" })
LBIS:RefreshSettings()
assert(options.args.tooltip.args.hideGearSet2.get(), "visible gear sets must remain visible after settings refresh")

local function gearSetOptions()
	local result = {}
	for key, option in pairs(options.args.tooltip.args) do
		if key:match("^hideGearSet%d+$") then result[option.name] = option end
	end
	return result
end
LBISSettings.HiddenTooltipGearSets.Raid = true
LBISServerSettings.CustomGuideSets.test = { New = {} }
LBIS:RefreshSettings()
local gearSets = gearSetOptions()
assert(gearSets.New and not gearSets.PreRaid and not gearSets.Raid,
	"empty new sets must appear and overridden default sets must disappear")
assert(LBISSettings.HiddenTooltipGearSets.Raid, "removing an option must preserve its saved visibility")
LBIS.ClassSpec.other = { Id = "other", Class = "Mage", Spec = "Frost", GearSet = "Raid" }
LBIS:RefreshSettings()
gearSets = gearSetOptions()
assert(gearSets.Raid and not gearSets.Raid.get(),
	"a set used by another spec must remain available with its saved visibility")
LBIS.ClassSpec.other = nil
LBISServerSettings.CustomGuideSets.test = { Renamed = {} }
LBIS:RefreshSettings()
gearSets = gearSetOptions()
assert(gearSets.Renamed and not gearSets.New and not gearSets.Raid,
	"renamed and removed sets must update without a reload")
activeItem = defaultItem
issecretvalue = nil
checkTooltip(nil, 0)
checkTooltip(123, 3)

LBIS.ClassSpec = {
	fire = { Class = "Mage", Spec = "Fire" },
	frost = { Class = "Mage", Spec = "Frost" },
	arcane = { Class = "Mage", Spec = "Arcane" },
	rogue = { Class = "Rogue", Spec = "Subtlety" },
}
LBIS.ENGLISH_CLASS.Rogue = "Rogue"
RAID_CLASS_COLORS.ROGUE = { r = 1, g = 1, b = 0 }
CLASS_ICON_TCOORDS.ROGUE = { 0, 1, 0, 1 }
LBISSettings.Tooltip = { fire = true, frost = true, arcane = true, rogue = true }
LBISSettings.HiddenTooltipGearSets = {}
LBISSettings.SelectedSpec = "Rogue: Subtlety"
local entries = {
	fire = { Bis = "PreRaid Alt" },
	frost = { Bis = "Raid BIS" },
	rogue = { Bis = "PreRaid BIS" },
}
LBIS.GetEntriesForId = function() return entries end
activeSpec = "Frost"
local ordered = newTooltip()
ordered.itemLink = "item:42"
itemCallback(ordered)
assert(#ordered.lines == 5 and ordered.lines[3].left:find("Mage Frost", 1, true)
	and ordered.lines[3].right == "Raid BIS"
	and ordered.lines[4].left:find("Mage Fire", 1, true)
	and ordered.lines[4].right == "PreRaid Alt"
	and ordered.lines[5].left:find("Rogue Subtlety", 1, true)
	and ordered.lines[5].right == "PreRaid BIS"
	and ordered.lines[3].rightColor[1] == ordered.lines[5].rightColor[1]
	and ordered.lines[3].rightColor[2] == ordered.lines[5].rightColor[2]
	and ordered.lines[3].rightColor[3] == ordered.lines[5].rightColor[3],
	"the active player spec must come first, with every other spec and rank retained in aligned rows")
LBISSettings.Tooltip.frost = false
ordered:ClearLines()
itemCallback(ordered)
assert(#ordered.lines == 4 and ordered.lines[3].left:find("Mage Fire", 1, true)
	and ordered.lines[4].left:find("Rogue Subtlety", 1, true),
	"prioritization must not bypass disabled tooltip specs")
LBISSettings.Tooltip.frost = true
LBIS.SpellsByIdAndSpec[123] = entries
local spell = checkTooltip(123, 5)
assert(spell.lines[3].left:find("Mage Frost", 1, true) and spell.lines[3].right == "Raid BIS"
	and spell.LBISBox[1].shown, "spell tooltips must use the same ordering and boxed columns")

entries = {
	fire = { Bis = "BIS" },
	frost = { Bis = "BIS" },
	arcane = { Bis = "BIS" },
}
ordered:ClearLines()
itemCallback(ordered)
assert(#ordered.lines == 3 and ordered.lines[3].left:find("Frost, Arcane, Fire", 1, true),
	"a combined row must identify the active spec first without hiding the other specs")
activeSpec = nil
ordered:ClearLines()
itemCallback(ordered)
assert(#ordered.lines == 3 and ordered.lines[3].left:find("Mage", 1, true)
	and ordered.lines[3].left:find("Arcane, Fire, Frost", 1, true),
	"without an active specialization, all combined spec names must remain visible")
local specializationApi = C_SpecializationInfo
C_SpecializationInfo = nil
ordered:ClearLines()
itemCallback(ordered)
assert(ordered.lines[3].left:find("Arcane, Fire, Frost", 1, true),
	"missing specialization APIs must leave all entries available in a stable order")
C_SpecializationInfo = specializationApi
ordered:ClearLines()
entries = {}
itemCallback(ordered)
assert(not background.shown and not ordered.LBISBox[1].shown,
	"an item without entries must not retain an old addon background")
