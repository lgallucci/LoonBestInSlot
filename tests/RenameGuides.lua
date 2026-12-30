-- Run from the repository root with: lua tests/RenameGuides.lua
strlen = string.len
strtrim = function(value) return value:match("^%s*(.-)%s*$") end
strsplit = function(separator, value)
	local result = {}
	for part in (value..separator):gmatch("(.-)"..separator) do result[#result + 1] = part end
	return table.unpack(result)
end
LBIS = { L = setmetatable({}, { __index = function(_, key) return key end }) }
LBISSettings = { Tooltip = {}, SelectedSpec = "Mage: Fire", SelectedGearSet = "PreRaid",
	SelectedEditGearSet = "PreRaid", HiddenTooltipGearSets = {} }
LBISServerSettings = { CustomSpecs = {}, CustomGuideSets = {}, CustomList = {} }
dofile("LoonBestInSlot/Localization/localization.ui.lua")
dofile("LoonBestInSlot/Core/Common.lua")
dofile("LoonBestInSlot/Data/Model.lua")
dofile("LoonBestInSlot/Data/GearSets.lua")
local errors = {}
function LBIS:Error(message) errors[#errors + 1] = message end
LBIS.ItemSources = { [1] = {}, [2] = {}, [3] = {} }
LBIS.EnchantSources = { [20] = { IsSpell = "True" } }
LBIS.ItemSlotOrder = { Head = 1 }
local function loadDefaults()
	local fire = LBIS:RegisterSpec("Mage", "Fire", "PreRaid")
	local raid = LBIS:RegisterSpec("Mage", "Fire", "Raid")
	LBIS:AddItem(fire, "1", "Head", "BIS")
	LBIS:AddItem(fire, "2", "Head", "Alt")
	LBIS:AddItem(raid, "3", "Head", "BIS")
	LBIS:AddEnchant(fire, "20", "Head")
	LBIS:RegisterSpec("Mage", "Frost", "PreRaid")
	return fire
end
local fire = loadDefaults()
LBISSettings.Tooltip[fire.Id] = false
assert(not LBIS:RenameOrCopySpec(fire.Id, "  ") and errors[#errors] == LBIS.UIText.ChooseSpecName)
assert(not LBIS:RenameOrCopySpec(fire.Id, "frost") and errors[#errors] == LBIS.UIText.DuplicateSpec)
assert(not fire.Custom and #LBISServerSettings.CustomSpecs == 0, "invalid copies must not change the default guide")
assert(LBIS:RenameOrCopySpec(fire.Id, "Fire") == fire.Id and not fire.Custom,
	"an unchanged spec name must not create a copy")

local copyId = assert(LBIS:RenameOrCopySpec(fire.Id, " My Fire "))
local copied = LBISServerSettings.CustomGuideSets[copyId]
assert(copyId == "My FireMage" and LBIS.ClassSpec[fire.Id] == fire and not fire.Custom
	and LBIS.ClassSpec[copyId].CustomOnly and LBISSettings.SelectedSpec == "Mage: My Fire"
	and LBISSettings.Tooltip[copyId] == false,
	"copying a built-in spec must retain the original and select a custom copy")
assert(copied.PreRaid.Head[1].Id == 1 and copied.PreRaid.Head[2].Rank == "Alt"
	and copied.Raid.Head[1].Id == 3 and not LBIS.EnchantsBySpecAndId[copyId]
	and LBIS.EnchantsBySpecAndId[fire.Id][20],
	"the custom copy must include gear sets but not the original enchants")
copied.PreRaid.Head[1].Rank = "Custom"
LBIS:SaveCustomOverride(copyId, copied)
assert(LBIS.ItemsBySpecAndId[fire.Id][1].Rank == "BIS",
	"editing a copied gear set must not change the built-in guide")
assert(not LBIS:RenameOrCopySpec(copyId, "fIrE") and LBIS.ClassSpec[copyId],
	"spec names must not collide case-insensitively")
local renamedId = assert(LBIS:RenameOrCopySpec(copyId, "Personal"))
assert(not LBIS.ClassSpec[copyId] and not LBIS:GetEntriesForId(1)[copyId]
	and LBIS:GetEntriesForId(1)[renamedId].Bis == "PreRaid Custom"
	and LBISSettings.Tooltip[renamedId] == false and LBISSettings.Tooltip[copyId] == nil
	and LBISSettings.SelectedSpec == "Mage: Personal",
	"renaming a custom spec must move its items, indexes, tooltip setting and selection")
assert(not LBIS.GearSets:RenameGearSet(renamedId, "PreRaid", "raid")
	and not LBIS.GearSets:RenameGearSet(renamedId, "PreRaid", "All")
	and not LBIS.GearSets:RenameGearSet(renamedId, "Missing", "New"),
	"invalid, duplicate or missing gear sets must be rejected")
assert(LBIS.GearSets:RenameGearSet(renamedId, "PreRaid", " Starter "))
local renamedSets = LBISServerSettings.CustomGuideSets[renamedId]
assert(not renamedSets.PreRaid and renamedSets.Starter.Head[1].Rank == "Custom"
	and LBISSettings.SelectedEditGearSet == "Starter" and LBISSettings.SelectedGearSet == "Starter"
	and LBIS:GetEntriesForId(1)[renamedId].Bis == "Starter Custom",
	"renaming a set must preserve items and update selections and tooltip indexes")
assert(LBIS.GearSets:RenameGearSet(renamedId, "Starter", "starter")
	and renamedSets.starter and not renamedSets.Starter, "case-only set renames must work")
assert(LBIS:RenameOrCopySpec(renamedId, "personal") == "personalMage"
	and LBISSettings.SelectedSpec == "Mage: personal", "case-only spec renames must work")

dofile("LoonBestInSlot/Data/Model.lua")
fire = loadDefaults()
LBIS:LoadCustomSpecs()
assert(LBIS.ClassSpec.personalMage.CustomOnly
	and LBISServerSettings.CustomGuideSets.personalMage.starter.Head[1].Rank == "Custom"
	and LBIS:GetEntriesForId(1).personalMage.Bis == "starter Custom"
	and LBIS.EnchantsBySpecAndId[fire.Id][20], "renamed specs and sets must survive reload")
assert(LBIS.GearSets:RenameGearSet(fire.Id, "PreRaid", "Dungeon"))
assert(fire.Custom and LBISServerSettings.CustomGuideSets[fire.Id].Dungeon.Head[1].Id == 1
	and LBISSettings.SelectedGearSet == "starter", "renaming a default set must create an override without changing another spec's selection")
local defaultCopy = assert(LBIS:RenameOrCopySpec(fire.Id, "Edited Copy"))
assert(LBISServerSettings.CustomGuideSets[defaultCopy].Dungeon.Head[1].Id == 1
	and LBISServerSettings.CustomGuideSets[defaultCopy] ~= LBISServerSettings.CustomGuideSets[fire.Id],
	"copying an edited built-in spec must copy its current sets independently")
dofile("LoonBestInSlot/Settings/SettingsTransfer.lua")
assert(LBIS.SettingsTransfer:Export({ { Class = "Mage", Spec = "Fire" }, { Class = "Mage", Spec = "Frost" } }),
	"renamed and copied specs must remain exportable")
print("Guide rename checks passed")
