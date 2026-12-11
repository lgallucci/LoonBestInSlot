-- Run from the repository root with: lua tests/UpdateTooltips.lua
local secretSpellId = {}
local spellCallback
local startup

issecretvalue = function(value) return value == secretSpellId end
Enum = { TooltipDataType = { Item = 1, Spell = 2 } }
TooltipDataProcessor = {
	AddTooltipPostCall = function(tooltipType, callback)
		if tooltipType == Enum.TooltipDataType.Spell then
			spellCallback = callback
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
LBISSettings = { Tooltip = { test = true } }
RAID_CLASS_COLORS = { MAGE = { r = 1, g = 1, b = 1 } }
CLASS_ICON_TCOORDS = { MAGE = { 0, 1, 0, 1 } }

dofile("LoonBestInSlot/UpdateTooltips.lua")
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
issecretvalue = nil
checkTooltip(nil, 0)
checkTooltip(123, 3)
