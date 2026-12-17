-- Run from the repository root with: lua tests/BrowserLayout.lua
time = function() return 0 end
strlen = string.len
tinsert = table.insert
UIParent = {}
UISpecialFrames = {}
StaticPopupDialogs = {}
PanelTemplates_TabResize = function() end
PanelTemplates_SetNumTabs = function() end
PanelTemplates_SetTab = function() end

local frames, lines, dropdowns = {}, {}, {}
local function widget()
	local frame = { points = {}, scripts = {} }
	function frame:SetPoint(point, ...) self.points[point] = { ... } end
	function frame:SetScript(name, callback) self.scripts[name] = callback end
	function frame:SetText(text) self.text = text end
	function frame:SetSize(width, height) self.width, self.height = width, height end
	function frame:GetWidth() return self.width or 775 end
	function frame:GetHeight() return self.height or 500 end
	function frame:GetFrameLevel() return 1 end
	function frame:CreateFontString() return widget() end
	function frame:CreateLine()
		local line = widget()
		function line:SetStartPoint(...) self.start = { ... } end
		function line:SetEndPoint(...) self.finish = { ... } end
		table.insert(lines, line)
		return line
	end
	return setmetatable(frame, { __index = function() return function() end end })
end
CreateFrame = function(_, name)
	local frame = widget()
	frame.Bg, frame.TopTileStreaks, frame.TitleContainer = widget(), widget(), widget()
	if name then frames[name] = frame end
	return frame
end

LBISSettings = {
	SelectedSpec = "Mage: Fire", SelectedSlot = "All", SelectedGearSet = "All",
	SelectedRank = "All", SelectedSourceType = "All", SelectedZone = "All",
}
LBIS = {
	L = setmetatable({}, { __index = function(_, key) return key end }),
	ClassSpec = { FireMage = { Class = "Mage", Spec = "Fire", Name = "Mage: Fire" } },
	SearchFrame = { CreateSearch = function() end },
}
function LBIS:CreateDropdown(options)
	local dropdown = widget()
	dropdown.options = options
	table.insert(dropdowns, dropdown)
	return dropdown
end
function LBIS:RegisterTooltip() end
function LBIS:GetSpecId(name) return name == "Mage: Fire" and "FireMage" end

dofile("LoonBestInSlot/UI/LootBrowser.lua")
local refreshes = 0
LBIS.BrowserWindow.RefreshItems = function() refreshes = refreshes + 1 end
LBIS.BrowserWindow:CreateBrowserWindow()

local dropdownTop = dropdowns[1].points.TOPLEFT[3]
local scrollTop = frames.ScrollFrame.points.TOPLEFT[2]
assert(scrollTop <= dropdownTop - 24 and scrollTop >= dropdownTop - 35,
	"scroll viewer must begin just below the dropdowns")
assert(lines[1].start[3] == scrollTop + 1 and lines[1].finish[3] == scrollTop + 1,
	"the separator must follow the scroll viewer")
dropdowns[1].options.changeFunc(dropdowns[1], "Mage: Fire")
assert(refreshes == 1, "changing specs must still refresh the browser")
LBIS.BrowserWindow.Window.ShowUnavailable()
assert(StaticPopupDialogs.MY_ADDON_COPY_LINK == nil, "the unused link popup must not be registered")
print("Browser layout regression checks passed")
