-- Run from the repository root with: lua tests/LocaleMigration.lua
time = function() return 0 end
strfind = string.find
strlen = string.len
strsplit = function(separator, value)
	local result = {}
	for part in (value..separator):gmatch("(.-)"..separator) do table.insert(result, part) end
	return table.unpack(result)
end
LBIS = { L = setmetatable({ Mage = "Magier" }, { __index = function(_, key) return key end }), ProfessionLabels = {} }
GetLocale = function() return "deDE" end
dofile("LoonBestInSlot/Localization/localization.deDE.lua")
dofile("LoonBestInSlot/Localization/localization.ui.lua")
dofile("LoonBestInSlot/Localization/localization.zones.lua")
dofile("LoonBestInSlot/Core/Common.lua")
dofile("LoonBestInSlot/Settings/SettingsMigration.lua")
dofile("LoonBestInSlot/Settings/SettingsTransfer.lua")
dofile("LoonBestInSlot/Settings/Settings.lua")
LibStub = function(name)
	if name == "AceConfig-3.0" then return { RegisterOptionsTable = function() end } end
	if name == "AceGUI-3.0" then return { GetWidgetVersion = function() return 1 end } end
	if name == "AceConfigRegistry-3.0" then return { NotifyChange = function() end } end
	return { AddToBlizOptions = function() return nil, 1 end }
end

local oldId, newId = "FireMagier", LBIS.L.Fire.."Magier"
local oldItem, existingItem = { Id = 101, Rank = "BIS" }, { Id = 102, Rank = "Alt" }

LBISSettings, LBISServerSettings = nil, nil
LBIS:CreateSettings()
assert(LBISSettings.LocaleSyntaxMigrated and LBISServerSettings.LocaleSyntaxMigrated
	and LBISSettings.SelectedSpec == "" and LBISSettings.SelectedGearSet == LBIS.L.All
	and not next(LBISServerSettings.CustomSpecs) and not next(LBISServerSettings.CustomGuideSets),
	"fresh settings must initialize without creating custom guides")

local preservedCache = { [101] = { Slot = "Head" } }
local preservedList = { Head = { oldItem } }
LBISSettings = {
	LocaleSyntaxMigrated = true, SelectedSpec = "Magier: Fire", SelectedSlot = "Head",
	Tooltip = { [oldId] = false },
}
LBISServerSettings = {
	LocaleSyntaxMigrated = true, CustomSpecs = {}, CustomList = { [oldId] = preservedList },
	CustomGuideSets = {}, ItemCache = preservedCache,
}
LBIS:CreateSettings()
assert(LBISSettings.SelectedSpec == "Magier: Fire" and LBISSettings.SelectedSlot == "Head"
	and LBISSettings.Tooltip[oldId] == false and LBISServerSettings.CustomList[oldId] == preservedList
	and preservedList.Head[1] == oldItem and LBISServerSettings.ItemCache == preservedCache,
	"already-migrated settings and cached data must remain unchanged")

LBISSettings = { SelectedSpec = "Magier: Fire", SelectedSlot = "Head" }
LBISServerSettings = {
	LocaleSyntaxMigrated = true, CustomSpecs = {}, CustomList = {}, CustomGuideSets = {},
	ItemCache = preservedCache,
}
LBIS:CreateSettings()
assert(LBISSettings.LocaleSyntaxMigrated and LBISSettings.SelectedSpec == "Magier: "..LBIS.L.Fire
	and LBISSettings.SelectedSlot == LBIS.L.Head and LBISServerSettings.ItemCache == preservedCache,
	"a new character must migrate its settings without remigrating the account")

LBISSettings = {
	SelectedSpec = "Magier: Fire", SelectedSlot = "Head", SelectedGearSet = "Raid",
	SelectedRank = "All", SelectedSourceType = "Drop", SelectedZone = "Blackrock Depths",
	Tooltip = { [oldId] = false },
}
LBISServerSettings = {
	CustomSpecs = {},
	CustomList = { [oldId] = { Head = { oldItem } } },
	CustomGuideSets = { [oldId] = { Raid = { Head = { oldItem }, [LBIS.L.Head] = { existingItem } } } },
	ItemCache = { [101] = { Slot = "Head" } },
}
LBIS:CreateSettings()
assert(LBISSettings.SelectedSpec == "Magier: "..LBIS.L.Fire and LBISSettings.Tooltip[newId] == false)
assert(LBISSettings.SelectedSlot == LBIS.L.Head and LBISSettings.SelectedSourceType == LBIS.L.Drop
	and LBISSettings.SelectedZone == LBIS.L["Blackrock Depths"] and LBISSettings.SelectedRank == LBIS.L.All)
assert(LBISSettings.SelectedGearSet == "Raid", "custom gear-set names must not be translated")
assert(LBISServerSettings.CustomSpecs[1].Spec == LBIS.L.Fire)
assert(LBISServerSettings.CustomList[newId][LBIS.L.Head][1] == oldItem
	and LBISServerSettings.CustomList[oldId] == nil)
local migrated = LBISServerSettings.CustomGuideSets[newId].Raid
assert(migrated[LBIS.L.Head][1] == existingItem and migrated[LBIS.L.Head][2] == oldItem
	and migrated.Head == nil, "both lists must survive a slot-name collision")
assert(next(LBISServerSettings.ItemCache) == nil, "cached English slots must be refreshed")

table.insert(LBISServerSettings.CustomSpecs, { Class = "Magier", Spec = "Fire" })
LBIS:CreateSettings()
assert(LBISServerSettings.CustomSpecs[2].Spec == "Fire", "migration must only run once")

local customSets = { All = { Head = { oldItem } } }
LBISSettings = { SelectedSpec = "Magier: Fire", SelectedGearSet = "All", Tooltip = { [oldId] = false } }
LBISServerSettings = {
	CustomSpecs = { { Class = "Magier", Spec = "Fire" } },
	CustomList = {},
	CustomGuideSets = { [oldId] = customSets },
}
LBIS:CreateSettings()
assert(LBISServerSettings.CustomSpecs[1].Spec == "Fire" and LBISServerSettings.CustomGuideSets[oldId] == customSets
	and LBISSettings.SelectedSpec == "Magier: Fire" and LBISSettings.SelectedGearSet == "All",
	"ambiguous custom spec and gear-set names must remain unchanged")

local oldSets = { Raid = { Head = { oldItem } } }
local newSets = { Raid = { [LBIS.L.Head] = { existingItem } } }
LBISSettings = { SelectedSpec = "Magier: Fire", Tooltip = { [oldId] = false } }
LBISServerSettings = {
	CustomSpecs = { { Class = "Magier", Spec = LBIS.L.Fire } },
	CustomList = {},
	CustomGuideSets = { [oldId] = oldSets, [newId] = newSets },
}
LBIS:CreateSettings()
assert(LBISServerSettings.CustomGuideSets[oldId] == oldSets
	and LBISServerSettings.CustomGuideSets[newId] == newSets,
	"conflicting custom guides must remain separate")
assert(LBISServerSettings.CustomSpecs[2].Spec == "Fire"
	and LBISSettings.SelectedSpec == "Magier: Fire", "conflicting old guides must remain selectable")
LBIS.ItemSources, LBIS.EnchantSources, LBIS.ItemSlotOrder = {}, {}, { [LBIS.L.Head] = 1 }
dofile("LoonBestInSlot/Data/Model.lua")
LBIS:RegisterSpec("Magier", LBIS.L.Fire, "Raid")
LBIS:LoadCustomSpecs()
assert(LBIS:GetSpecId("Magier: Fire") == oldId and LBIS.ClassSpec[oldId].Custom
	and LBIS.ClassSpec[newId].Custom, "both conflicting guides must load")
LBISSettings = { SelectedSpec = "Magier: Fire", Tooltip = { [oldId] = false } }
LBIS:CreateSettings()
assert(LBISSettings.SelectedSpec == "Magier: Fire", "other characters must preserve account-level conflicts")

LBISSettings = { SelectedSpec = "Magier: Fire", SelectedGearSet = "Raid", SelectedEditGearSet = "Raid" }
LBISServerSettings = { CustomSpecs = {}, CustomList = {}, CustomGuideSets = {} }
LBIS:CreateSettings()
assert(LBISSettings.SelectedGearSet == LBIS.L.Raid and LBISSettings.SelectedEditGearSet == LBIS.L.Raid,
	"default gear-set selections must follow the restored translation")

for _, locale in ipairs({ "deDE", "esES", "esMX", "frFR", "koKR", "ruRU", "zhCN", "zhTW" }) do
	GetLocale = function() return locale end
	LBIS.L = setmetatable({ Mage = "Class" }, { __index = function(_, key) return key end })
	LBIS.ProfessionLabels = {}
	dofile("LoonBestInSlot/Localization/localization."..locale..".lua")
	dofile("LoonBestInSlot/Settings/Settings.lua")
	LBISSettings = { SelectedSpec = "Class: Fire", SelectedSlot = "Head", Tooltip = { FireClass = false } }
	LBISServerSettings = { CustomList = { FireClass = { Head = { oldItem } } } }
	LBIS:CreateSettings()
	assert(LBISSettings.SelectedSpec == "Class: "..LBIS.L.Fire and LBISSettings.SelectedSlot == LBIS.L.Head
		and LBISSettings.Tooltip[LBIS.L.Fire.."Class"] == false
		and LBISServerSettings.CustomList[LBIS.L.Fire.."Class"][LBIS.L.Head][1] == oldItem,
		locale.." must migrate saved English fallback values")
end
print("Locale migration checks passed")
