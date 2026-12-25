return function(state)
	if not state then
		local mock = dofile("tests/support/WowFrames.lua")()
		state = { widget = mock.widget, fontStrings = mock.fontStrings }
		CreateFrame = mock.CreateFrame
		strtrim = function(value) return value:match("^%s*(.-)%s*$") end
		LBIS = {
			L = setmetatable({}, { __index = function(_, key) return key end }),
			BrowserWindow = { Window = {} },
		}
		state.clientAreas = dofile("tests/support/LocalizationFixture.lua")
	end
	local widget, fontStrings = state.widget, state.fontStrings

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
	dofile("LoonBestInSlot/Core/Common.lua")
	dofile("LoonBestInSlot/UI/BrowserFilters.lua")
	dofile("LoonBestInSlot/UI/ItemRow.lua")
	if not LBIS.BrowserWindow.BindRowHover then
		function LBIS.BrowserWindow:BindRowHover() end
	end
	GameTooltip = { IsShown = function() return false end }
	LBIS.UserItems = {}
	LBIS.BrowserWindow.Window.ScrollFrame = widget()
	LBIS.BrowserWindow.Window.ScrollFrame:SetWidth(500)
	function LBIS:GetItemInfo(id, callback)
		callback({ Id = id, Link = "[Item]", Name = "Item", Type = "Armor", Texture = "icon" })
	end
	function LBIS:GetSpellInfo(id, callback)
		callback({ Id = id, Name = "Spell", Texture = "icon" })
	end
	state.setTooltipOnButton = LBIS.SetTooltipOnButton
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
	state.assertSourceCaption = assertSourceCaption
	return state
end
