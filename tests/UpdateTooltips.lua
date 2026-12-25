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
dofile("LoonBestInSlot/Localization/localization.ui.lua")
LBISSettings = { Tooltip = { test = true } }
RAID_CLASS_COLORS = { MAGE = { r = 1, g = 1, b = 1 } }
CLASS_ICON_TCOORDS = { MAGE = { 0, 1, 0, 1 } }

dofile("LoonBestInSlot/UI/UpdateTooltips.lua")
startup()

local function checkTooltip(spellId, expectedLines)
	local lines = 0
	local tooltip = {
		IsForbidden = function() return false end,
		GetSpell = function() return nil, spellId end,
		AddLine = function() lines = lines + 1 end,
		AddDoubleLine = function() lines = lines + 1 end,
	}
	spellCallback(tooltip)
	assert(lines == expectedLines, "unexpected tooltip lines")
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
	local shown = {}
	local tooltip = {
		IsForbidden = function() return false end,
		GetItem = function() return nil, "item:42" end,
		AddLine = function() end,
		AddDoubleLine = function(_, _, text) table.insert(shown, text) end,
	}
	itemCallback(tooltip)
	assert(#shown == #expected)
	for index, text in ipairs(expected) do assert(shown[index] == text) end
end

checkItemTooltip({ "Default" })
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
issecretvalue = nil
checkTooltip(nil, 0)
checkTooltip(123, 3)
