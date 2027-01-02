-- Run from the repository root with: lua tests/GuideSourceReload.lua
strlen = string.len
strtrim = function(value) return value:match("^%s*(.-)%s*$") end
strsplit = function(separator, value)
	local parts = {}
	for part in (value..separator):gmatch("(.-)"..separator) do table.insert(parts, part) end
	return table.unpack(parts)
end

LBIS = { L = setmetatable({}, { __index = function(_, key) return key end }), UIText = {} }
LBISSettings = { SelectedImportSource = "Loon", Tooltip = {} }
LBISServerSettings = { CustomSpecs = {}, CustomList = {}, CustomGuideSets = {} }
LBIS.ItemSlotOrder = { Head = 1 }
LBIS.ItemSources = {
	[1] = { SourceType = "Profession", SourceNumber = "101" },
	[2] = { SourceType = "Drop" },
	[3] = { SourceType = "Profession", SourceNumber = "103" },
}
LBIS.EnchantSources = {
	[11] = { IsSpell = "True", DesignId = "111" },
	[12] = { IsSpell = "False", DesignId = "112" },
}
dofile("LoonBestInSlot/Data/Model.lua")
dofile("LoonBestInSlot/Data/GearSets.lua")
dofile("LoonBestInSlot/Core/Common.lua")

local loads, invalidations, settingsRefreshes = {}, 0, 0
LBIS.BrowserWindow = { InvalidateGuideRows = function() invalidations = invalidations + 1 end }
function LBIS:RefreshSettings() settingsRefreshes = settingsRefreshes + 1 end
function LBIS:LoadLoonGuides()
	loads.Loon = (loads.Loon or 0) + 1
	local spec = self:RegisterSpec("Mage", "Fire", "Raid")
	self:AddItem(spec, "1", "Head", "BIS")
	self:AddEnchant(spec, "11", "Head")
end
LBIS.GuideSourceLoaders.Other = function()
	loads.Other = (loads.Other or 0) + 1
	local spec = LBIS:RegisterSpec("Mage", "Fire", "Raid")
	LBIS:AddItem(spec, "2", "Head", "Alt")
	LBIS:AddEnchant(spec, "12", "Head")
end

LBIS:LoadGuides()
local oldDraft = LBIS.GearSets:GetGearSets("FireMage")
local customId = assert(LBIS:RegisterCustomSpec("Mage", "Personal", "My set"))
LBISServerSettings.CustomGuideSets[customId]["My set"].Head = { { Id = 3, Rank = "Custom" } }
LBIS:ApplyUserGuide(customId)
local savedSets = LBISServerSettings.CustomGuideSets
assert(LBIS.Aliases[101] and LBIS.Aliases[111] and LBIS.Aliases[103])

LBIS:SetImportSource("Other")
assert(LBISSettings.SelectedImportSource == "Other" and loads.Other == 1 and invalidations == 1)
assert(not LBIS.ItemsByIdAndSpec[1] and not LBIS.SpellsByIdAndSpec[11]
	and not LBIS.Aliases[101] and not LBIS.Aliases[111], "old source indexes must be discarded")
assert(LBIS.ItemsByIdAndSpec[2].FireMage and LBIS.ItemsByIdAndSpec[12].FireMage
	and LBIS.Aliases[112], "new items, enchants and aliases must be indexed")
assert(LBISServerSettings.CustomGuideSets == savedSets and LBIS.ClassSpec[customId].Custom
	and LBIS.ItemsByIdAndSpec[3][customId].UserCreated and LBIS.Aliases[103],
	"saved custom guides and their indexes must survive source changes")
local newDraft = LBIS.GearSets:GetGearSets("FireMage")
assert(newDraft ~= oldDraft and newDraft.Raid.Head[1].Id == 2, "drafts must be rebuilt from the new source")
assert(LBIS.ItemsBySpecAndId.FireMage[2].SortOrder == 0, "sort order must reset when guides reload")
LBIS:SetImportSource("Other")
assert(loads.Other == 1 and invalidations == 1 and settingsRefreshes == 1,
	"reselecting the loaded source must not rebuild guides")
local ok = pcall(function() LBIS:SetImportSource("Unknown") end)
assert(not ok and LBISSettings.SelectedImportSource == "Other" and LBIS.ItemsByIdAndSpec[2],
	"an unknown source must be rejected before clearing the active guides")
LBIS:SaveCustomOverride("FireMage", { Personal = { Head = { { Id = 3, Rank = "Custom" } } } })
LBIS:SetImportSource("Loon")
assert(loads.Loon == 2 and not LBIS.ItemsByIdAndSpec[2] and LBIS.ItemsByIdAndSpec[3].FireMage.UserCreated
	and LBIS.SpellsByIdAndSpec[11] and LBIS.ItemsByIdAndSpec[3][customId],
	"switching back must rebuild the original source and preserve custom guides and overrides")
LBIS:DeleteCustomSpec("FireMage")
assert(LBIS.ItemsByIdAndSpec[1].FireMage and not LBIS.ItemsByIdAndSpec[3].FireMage,
	"restoring an overridden guide must restore the newly selected source")

strfind = string.find
LBIS.SettingsTransfer = { AddOptions = function() end }
function LBIS:MigrateLocaleFallback() end
local options
local config = {
	RegisterOptionsTable = function(_, _, value) options = value end,
	AddToBlizOptions = function() return nil, 1 end,
	NotifyChange = function() end,
}
LibStub = function() return config end
dofile("LoonBestInSlot/Settings/Settings.lua")
LBIS:CreateSettings()
local importSource = options.args.general.args.importSource
importSource.set(nil, "Other")
assert(LBISSettings.SelectedImportSource == "Other" and loads.Other == 2,
	"the settings dropdown must reload guides even before the browser is created")
local refreshes = 0
LBIS.BrowserWindow.Window = {}
LBIS.BrowserWindow.RefreshItems = function() refreshes = refreshes + 1 end
importSource.set(nil, "Loon")
assert(LBISSettings.SelectedImportSource == "Loon" and loads.Loon == 3 and refreshes == 1,
	"the settings dropdown must refresh an existing browser after reloading")
LBIS.GuideSourceLoaders.Broken = function() error("fixture loader failed") end
assert(not pcall(function() LBIS:SetImportSource("Broken") end), "loader failures must surface")
LBIS:SetImportSource("Loon")
assert(loads.Loon == 4 and LBIS.ItemsByIdAndSpec[1]
	and LBIS.ItemsByIdAndSpec[3][customId],
	"the previous source must be reloadable after a failed provider")

print("Guide source reload checks passed")
