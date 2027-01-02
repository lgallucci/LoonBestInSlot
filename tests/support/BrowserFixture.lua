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

local state = { registrations = 0, errors = 0, refreshes = 0 }
local mock = dofile("tests/support/WowFrames.lua")()
local widget, frames, lines, fontStrings = mock.widget, mock.frames, mock.lines, mock.fontStrings
local dropdowns = {}
CreateFrame = mock.CreateFrame

LBISSettings = {
	SelectedSpec = "Mage: Fire", SelectedSlot = "All", SelectedGearSet = "All",
	SelectedRank = "All", SelectedSourceType = "All", SelectedZone = "All", OpenTab = "ItemList",
	SelectedGuideSource = "All", SelectedImportSource = "Loon",
}
LBIS = {
	L = setmetatable({}, { __index = function(_, key) return key end }),
	ClassSpec = {
		FireMage = { Class = "Mage", Spec = "Fire", Name = "Mage: Fire" },
		FrostMage = { Class = "Mage", Spec = "Frost", Name = "Mage: Frost" },
	},
	SearchFrame = { CreateSearch = function() end, HideSearchFrame = function() end },
}
local clientAreas = dofile("tests/support/LocalizationFixture.lua")
function LBIS:CreateDropdown(options, width)
	local dropdown = widget()
	dropdown.options = options
	dropdown:SetWidth(width)
	dropdown.Background, dropdown.Arrow, dropdown.Text = widget(), widget(), widget()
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
function LBIS:RegisterCustomSpec(class, spec, gearSet)
	local name = class..": "..spec
	local existing = self:GetSpecId(name)
	if existing then return existing end
	state.registrations = state.registrations + 1
	self.ClassSpec[spec..class] = { Class = class, Spec = spec, Name = name, InitialSet = gearSet, Custom = true }
	return spec..class
end
function LBIS:DeleteCustomSpec(specId) self.ClassSpec[specId] = nil end
function LBIS:RenameOrCopySpec(specId, name)
	local original = self.ClassSpec[specId]
	local renamed = { Class = original.Class, Spec = name, Name = original.Class..": "..name, Custom = true, CustomOnly = true }
	self.ClassSpec[name..original.Class] = renamed
	if original.CustomOnly then self.ClassSpec[specId] = nil end
	LBISSettings.SelectedSpec = renamed.Name
	return name..original.Class
end
function LBIS:RefreshSettings() state.settingsRefreshes = (state.settingsRefreshes or 0) + 1 end
function LBIS:SetImportSource(source)
	state.lastImportSource = source
	state.importSourceChanges = (state.importSourceChanges or 0) + 1
	LBISSettings.SelectedImportSource = source
end
function LBIS:Error() state.errors = state.errors + 1 end
local sets = { PreRaid = {} }
function LBIS:GetGuideGearSets() return sets end
function LBIS:GetImportedGuideGearSets() return { PreRaid = {} } end
LBIS.CustomEditList = {}
LBIS.GearSets = {}
function LBIS.GearSets:ClearDraft() end
function LBIS.GearSets:GetGearSets() return sets end
function LBIS.GearSets:CreateGearSet(_, name)
	sets[name] = {}
	LBISSettings.SelectedEditGearSet = name
	return true
end
function LBIS.GearSets:DeleteGearSet(_, name)
	sets[name] = nil
	LBISSettings.SelectedEditGearSet = nil
	return true
end
function LBIS.GearSets:RenameGearSet(_, oldName, newName)
	sets[newName], sets[oldName] = sets[oldName], nil
	LBISSettings.SelectedEditGearSet = newName
	return true
end
StaticPopup_Show = function(name, text, _, data) state.popup = { name = name, text = text, data = data } end

dofile("LoonBestInSlot/UI/CustomEditList.lua")
dofile("LoonBestInSlot/UI/LootBrowser.lua")
dofile("LoonBestInSlot/UI/BrowserControls.lua")
local refreshItems = LBIS.BrowserWindow.RefreshItems
LBIS.BrowserWindow.RefreshItems = function(self)
	state.refreshes = state.refreshes + 1
	self:LayoutFilters()
	self:RefreshGearSetDropdown()
	self:RefreshCustomSpecButton()
end
LBIS.BrowserWindow:CreateBrowserWindow()
state.now, state.widget, state.frames, state.lines = now, widget, frames, lines
state.dropdowns, state.fontStrings, state.clientAreas = dropdowns, fontStrings, clientAreas
state.sets, state.refreshItems = sets, refreshItems
return state
