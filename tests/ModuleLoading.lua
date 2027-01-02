-- Run from the repository root with: lua tests/ModuleLoading.lua
time = function() return 1 end
LBIS = {
	L = setmetatable({}, { __index = function(_, key) return key end }),
	Z = setmetatable({}, { __index = function(_, key) return key end }),
	UIText = {},
}
StaticPopupDialogs = {}

local modules = {
	["Settings/SettingsMigration.lua"] = true,
	["Settings/SettingsTransfer.lua"] = true,
	["Settings/Settings.lua"] = true,
	["Core/Common.lua"] = true,
	["Data/ItemData.lua"] = true,
	["Data/GearSets.lua"] = true,
	["UI/BrowserFilters.lua"] = true,
	["UI/ItemRow.lua"] = true,
	["UI/LootBrowser.lua"] = true,
	["UI/BrowserControls.lua"] = true,
	["UI/CustomEditList.lua"] = true,
}
local expectedOrder = {
	"Settings/SettingsMigration.lua",
	"Settings/SettingsTransfer.lua",
	"Settings/Settings.lua",
	"LoonBestInSlot.lua",
	"Core/Events.lua",
	"Data/Model.lua",
	"Data/GearSets.lua",
	"Core/Common.lua",
	"Data/ItemData.lua",
	"UI/BrowserFilters.lua",
	"UI/ItemRow.lua",
	"Guides/Guides.xml",
	"UI/UpdateTooltips.lua",
	"Data/UserItemCache.lua",
	"UI/MinimapButton.lua",
}
local orderIndex = {}
for index, path in ipairs(expectedOrder) do orderIndex[path] = index end
local manifest = assert(io.open("LoonBestInSlot/LoonBestInSlot.toc"))
local loaded = {}
local nextExpected = 1
for line in manifest:lines() do
	local path = line:gsub("\\", "/"):gsub("\r$", "")
	if orderIndex[path] then
		assert(orderIndex[path] == nextExpected, path.." must retain its manifest load order")
		local file = assert(io.open("LoonBestInSlot/"..path), path.." must exist")
		file:close()
		nextExpected = nextExpected + 1
	end
	if modules[path] then
		assert(not loaded[path], path.." must only be loaded once")
		if path == "Settings/Settings.lua" then
			assert(loaded["Settings/SettingsMigration.lua"], "settings migration must load before settings")
		end
		dofile("LoonBestInSlot/"..path)
		loaded[path] = true
	end
end
manifest:close()
assert(nextExpected == #expectedOrder + 1, "all reorganized modules must be registered in the addon manifest")
for path in pairs(modules) do
	assert(loaded[path], path.." must be registered in the addon manifest")
end
assert(type(LBIS.MigrateLocaleFallback) == "function" and type(LBIS.CreateSettings) == "function",
	"settings and their migration must be registered in the addon manifest")
assert(type(LBIS.BrowserWindow.CreateControls) == "function",
	"browser controls must be registered after the browser window")
for _, name in ipairs({ "ClearDraft", "GetGearSets", "CreateGearSet", "DeleteGearSet", "EnsureSlots" }) do
	assert(type(LBIS.GearSets[name]) == "function", name.." must be available from the gear-set module")
end
for _, name in ipairs({ "ClearDraft", "GetGearSets", "CreateGearSet", "DeleteGearSet" }) do
	assert(LBIS.CustomEditList[name] == LBIS.GearSets[name], name.." must remain available through the editor")
end

for _, name in ipairs({
	"LoadGuides", "ConvertCustomList", "PreCacheItems", "CacheItem", "ReCacheItem",
	"GetItemInfo", "GetSpellInfo", "GetSourceTypeDisplay", "CreateItemRow",
	"UpdateItemOwnership", "IsInZone", "IsInSlot", "IsInSource",
	"IsInGuideSource",
}) do
	assert(type(LBIS[name]) == "function", name.." must remain available after loading the modules")
end

local cachedItem = { Id = 42, Name = "Cached" }
LBISServerSettings = { ItemCache = { [42] = cachedItem } }
LBIS.ItemSources = { [43] = {} }
local loadedItem
LBIS:GetItemInfo(42, function(item) loadedItem = item end)
assert(loadedItem == cachedItem, "item cache must remain available after extraction")

local itemCallback
Item = {
	CreateFromItemID = function(_, id)
		assert(id == 43)
		return {
			ContinueOnItemLoad = function(_, callback) itemCallback = callback end,
			GetItemName = function() return "Loaded" end,
			GetItemLink = function() return "[Loaded]" end,
			GetItemQuality = function() return 3 end,
			GetItemIcon = function() return "icon" end,
		}
	end,
}
C_Item = { GetItemInfoInstant = function() return 43, "Armor", "Cloth", "INVTYPE_HEAD", nil, 4 end }
loadedItem = nil
LBIS:GetItemInfo(43, function(item) loadedItem = item end)
assert(not loadedItem and itemCallback, "uncached items must wait for the client")
itemCallback()
assert(loadedItem and loadedItem.Name == "Loaded" and loadedItem.Slot == "Head"
	and LBISServerSettings.ItemCache[43] == loadedItem, "loaded items must be mapped and cached")

local cachedSpell = { Id = 44, Name = "Cached Spell" }
LBIS.SpellCache[44] = cachedSpell
local loadedSpell
LBIS:GetSpellInfo(44, function(spell) loadedSpell = spell end)
assert(loadedSpell == cachedSpell, "spell cache must remain available after extraction")

print("Addon module loading checks passed")
