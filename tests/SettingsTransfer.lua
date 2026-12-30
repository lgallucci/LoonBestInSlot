-- Run from the repository root with: lua tests/SettingsTransfer.lua
strlen = string.len
strtrim = function(value) return value:match("^%s*(.-)%s*$") end
strsplit = function(separator, value)
	local result = {}
	for part in (value..separator):gmatch("(.-)"..separator) do result[#result + 1] = part end
	return table.unpack(result)
end
local specs = {
	{ Class = "Mage", Spec = "Fire" },
	{ Class = "Mage", Spec = "Frost" },
}
local function setup(translations)
	LBIS = { L = setmetatable(translations or {}, { __index = function(_, key) return key end }) }
	LBISSettings = { Tooltip = {} }
	LBISServerSettings = { CustomSpecs = {}, CustomGuideSets = {}, CustomList = {} }
	LBIS.ItemSources, LBIS.EnchantSources = { [999] = {} }, {}
	LBIS.ItemSlotOrder = { [LBIS.L.Head] = 1, [LBIS.L["Main Hand"]] = 2 }
	LBIS.BrowserWindow = { cached = {}, EnsureSpecCache = function(self, name) self.cached[name] = true end }
	function LBIS:RefreshSettings() self.refreshed = (self.refreshed or 0) + 1 end
	function LBIS:Error(message) error(message) end
	dofile("LoonBestInSlot/Localization/localization.ui.lua")
	dofile("LoonBestInSlot/Core/Common.lua")
	dofile("LoonBestInSlot/Data/Model.lua")
	dofile("LoonBestInSlot/Data/GearSets.lua")
	dofile("LoonBestInSlot/Settings/SettingsTransfer.lua")
	local fire = LBIS:RegisterSpec(LBIS.L.Mage, LBIS.L.Fire, "PreRaid")
	LBIS:AddItem(fire, "999", LBIS.L.Head, "BIS")
	LBIS:RegisterSpec(LBIS.L.Mage, LBIS.L.Frost, "Raid")
	return fire
end

local fire = setup()
LBIS:SaveCustomOverride(fire.Id, {
	PreRaid = { Head = { { Id = 1, Rank = "BIS" }, { Id = 2, Rank = "Alt; |\"é" } } },
	Raid = { ["Main Hand"] = { { Id = 3, Rank = "" } } },
	Empty = {},
})
local customId = LBIS:RegisterCustomSpec("Mage", "My Spec", "Raid")
LBISServerSettings.CustomGuideSets[customId].Raid.Head = { { Id = 4 }, { Id = 5, Rank = "Preferred" } }
LBIS:ApplyUserGuide(customId)
local newId = LBIS:RegisterCustomSpec("Mage", "New Spec", "Alle")
LBISServerSettings.CustomGuideSets[newId].Alle.Head = { { Id = 6, Rank = "New" } }
LBIS:ApplyUserGuide(newId)
local text = assert(LBIS.SettingsTransfer:Export(specs))
assert(text:match("^LBIS1:[A-Za-z0-9+/=]+$"), "export must be a copyable, versioned string")

local destination = setup({ Mage = "Magier", Fire = "Feuer", Frost = "Frost",
	Head = "Kopf", ["Main Hand"] = "Waffenhand", Imported = "Importiert", All = "Alle" })
local localId = LBIS:RegisterCustomSpec("Magier", "My Spec", "Raid")
LBISServerSettings.CustomGuideSets[localId].Raid.Kopf = { { Id = 7, Rank = "Local" } }
LBISServerSettings.CustomGuideSets[localId]["Raid (Importiert)"] = {}
LBIS:ApplyUserGuide(localId)
local before = assert(LBIS.SettingsTransfer:Export(specs))
for _, bad in ipairs({ "", "LBIS2:"..text:sub(7), text:sub(1, -3), text.."!!!!",
	"LBIS1:AAAA", "LBIS1:MTowMTpY", "LBIS1:"..string.rep("A", 4000000) }) do
	local ok, message = LBIS.SettingsTransfer:Import(bad, specs)
	assert(not ok and message == LBIS.UIText.TransferInvalidData, "invalid input must report an error")
	assert(LBIS.SettingsTransfer:Export(specs) == before, "invalid input must not change saved guides")
end

local ok = LBIS.SettingsTransfer:Import(" \n"..text.."\n", specs)
assert(ok, "valid transfer must import")
local defaultSets = LBISServerSettings.CustomGuideSets[destination.Id]
assert(defaultSets.PreRaid.Kopf[1].Id == 999, "default guide sets must be retained")
assert(defaultSets["PreRaid (Importiert)"].Kopf[1].Id == 1
	and defaultSets["PreRaid (Importiert)"].Kopf[2].Rank == "Alt; |\"é"
	and defaultSets.Raid.Waffenhand[1].Id == 3 and defaultSets.Raid.Waffenhand[1].Rank == ""
	and next(defaultSets.Empty) == nil,
	"import must preserve localized slots, order, ranks and empty sets")
local customSets = LBISServerSettings.CustomGuideSets[localId]
assert(customSets.Raid.Kopf[1].Id == 7 and customSets["Raid (Importiert 2)"].Kopf[1].Id == 4
	and customSets["Raid (Importiert 2)"].Kopf[1].Rank == nil
	and customSets["Raid (Importiert 2)"].Kopf[2].Rank == "Preferred",
	"conflicting sets must be renamed without overwriting existing sets")
local importedId = LBIS:GetSpecId("Magier: New Spec")
assert(importedId and LBIS.ClassSpec[importedId].CustomOnly and LBISSettings.Tooltip[importedId]
	and LBISServerSettings.CustomGuideSets[importedId]["Alle (Importiert)"].Kopf[1].Id == 6
	and LBIS.BrowserWindow.cached["Magier: New Spec"],
	"new custom specs must be registered and a locally reserved set name renamed")
assert(LBIS.ItemsByIdAndSpec[1][destination.Id] and LBIS.ItemsByIdAndSpec[4][localId]
	and LBIS.BrowserWindow.cached[destination.Name] and LBIS.refreshed == 1,
	"imported guides must be indexed and available immediately")

local options = { args = {} }
local frames = dofile("tests/support/WowFrames.lua")()
UIParent = frames.widget()
CreateFrame = function(kind, name, parent, template)
	local frame = frames.CreateFrame(kind, name, parent)
	function frame:EnableMouse(enabled) self.mouseEnabled = enabled end
	if name then
		_G[name] = frame
		if template == "UIPanelScrollFrameTemplate" then _G[name.."ScrollBar"] = frames.widget() end
	end
	return frame
end
strmatch = string.match
table.wipe = function(values) for key in pairs(values) do values[key] = nil end end
geterrorhandler = function() return function(err) error(err) end end
ACCEPT = "Accept"
LibStub = nil
dofile("LoonBestInSlot/libs/LibStub.lua")
dofile("LoonBestInSlot/libs/AceGUI-3.0/AceGUI-3.0.lua")
dofile("LoonBestInSlot/libs/AceGUI-3.0/widgets/AceGUIWidget-MultiLineEditBox.lua")
local gui = LibStub("AceGUI-3.0")
LBIS.SettingsTransfer:AddOptions(options, specs)
local exportWidget = gui:Create(options.args.exportText.dialogControl)
assert(not exportWidget.button.visible and exportWidget.editBox.mouseEnabled and not options.args.importText.dialogControl,
	"only the export box must hide its Accept button and remain selectable")
gui:Release(exportWidget)
local reusedWidget = gui:Create(options.args.exportText.dialogControl)
assert(reusedWidget == exportWidget and not reusedWidget.button.visible and reusedWidget.editBox.mouseEnabled,
	"the export button must stay hidden when the widget is reused")
local importWidget = gui:Create("MultiLineEditBox")
assert(importWidget.button.visible and importWidget.editBox.mouseEnabled,
	"the import box must retain its Accept button")
options.args.export.func()
local copied = options.args.exportText.get()
assert(copied:match("^LBIS1:"), "Export must populate the copy box")
options.args.importText.set(nil, "bad")
assert(options.args.transferStatus.name() == LBIS.UIText.TransferInvalidData
	and options.args.importText.get() == "bad", "failed imports must show the error and keep the input")
LBIS.BrowserWindow.Window = {}
function LBIS.BrowserWindow:RefreshSpecList() self.specListRefreshed = true end
function LBIS.BrowserWindow:RefreshItems() self.itemsRefreshed = true end
options.args.importText.set(nil, copied)
assert(options.args.transferStatus.name() == LBIS.UIText.TransferImported
	and options.args.importText.get() == "" and LBIS.BrowserWindow.specListRefreshed
	and LBIS.BrowserWindow.itemsRefreshed,
	"successful imports must confirm, clear the input, and refresh an open browser")

setup()
local largeId = LBIS:RegisterCustomSpec("Mage", "Large", "Raid")
local largeItems = LBISServerSettings.CustomGuideSets[largeId].Raid
largeItems.Head = {}
for index = 1, 1500 do largeItems.Head[index] = { Id = index, Rank = "Rank "..index } end
local largeText = assert(LBIS.SettingsTransfer:Export(specs))
assert(#largeText > 20000, "large transfers must not be truncated")
setup()
assert(LBIS.SettingsTransfer:Import(largeText, specs))
assert(LBISServerSettings.CustomGuideSets.LargeMage.Raid.Head[1500].Rank == "Rank 1500",
	"large transfers must preserve all items and their ordering")
print("Settings transfer checks passed")
