-- Run from the repository root with: lua tests/ownership_cache.lua
time = os.time
strlen = string.len
gsub = string.gsub
tinsert = table.insert
table.wipe = function(t) for key in pairs(t) do t[key] = nil end end

LBIS = { L = setmetatable({}, { __index = function(_, key) return key end }) }
dofile("LoonBestInSlot/Localization/localization.ui.lua")
LBISSettings = { SelectedSpec = "Test", BankItems = {} }
StaticPopupDialogs = {}
NUM_BAG_SLOTS, NUM_BANKBAGSLOTS = 4, 7

local containers, equipped = {}, {}
C_Container = {
    GetContainerNumSlots = function(bag) return containers[bag] and 1 or 0 end,
    GetContainerItemLink = function(bag, slot) return containers[bag] and containers[bag][slot] end,
}
GetInventorySlotInfo = function(slot) return slot end
GetInventoryItemLink = function(_, slot) return equipped[slot] end

local function link(id)
    return "|cnIQ3:|Hitem:"..id.."::::::::60:::::|h[Test]|h|r"
end

local eventFrame, row
CreateFrame = function(_, name, parent)
    local frame = { name = name, shown = true, scripts = {} }
    function frame:RegisterEvent() end
    function frame:SetScript(script, handler) self.scripts[script] = handler; if script == "OnEvent" then self.handler = handler end end
    function frame:HookScript(script, callback)
        local previous = self.scripts[script]
        self.scripts[script] = function(...)
            if previous then previous(...) end
            callback(...)
        end
    end
    function frame:EnableMouse() end
    function frame:GetName() return self.name end
    function frame:IsShown() return self.shown end
    function frame:Show() self.shown = true end
    function frame:Hide() self.shown = false end
    function frame:SetSize(_, height) self.height = height end
    function frame:GetHeight() return self.height end
    function frame:SetPoint() end
    function frame:ClearAllPoints() end
    function frame:CreateTexture()
        local texture = {}
        function texture:SetSize() end
        function texture:SetPoint() end
        function texture:SetTexture(value) self.texture = value end
        function texture:SetAllPoints() end
        function texture:SetColorTexture() end
        function texture:Show() self.shown = true end
        function texture:Hide() self.shown = false end
        self.texture = texture
        return texture
    end
    function frame:CreateLine()
        return {
            SetColorTexture = function() end,
            SetThickness = function() end,
            SetStartPoint = function() end,
            SetEndPoint = function() end,
        }
    end
    if not name and not parent then eventFrame = frame elseif name then row = frame end
    return frame
end

dofile("LoonBestInSlot/Localization/localization.zones.lua")
dofile("LoonBestInSlot/Core/Common.lua")
dofile("LoonBestInSlot/UI/BrowserFilters.lua")
dofile("LoonBestInSlot/UI/ItemRow.lua")
dofile("LoonBestInSlot/Data/UserItemCache.lua")
dofile("LoonBestInSlot/UI/LootBrowser.lua")

assert(LBIS:GetItemIdFromLink(link(227017)) == "227017", "quality color must not be mistaken for an item ID")
assert(LBIS:GetItemIdFromLink("|cff0070dd|Hitem:227017::::::::60|h[Test]|h|r") == "227017", "legacy item links must still work")
assert(LBIS:GetItemIdFromLink("|Hspell:123|h[Test]|h") == nil, "non-item links must not produce an item ID")

local function fire(event, ...)
    eventFrame.handler(eventFrame, event, ...)
end

local pending
function LBIS:GetItemInfo(_, callback) pending = callback end
LBIS.ClassSpec = { test = { Spec = "Test", Name = "Test" } }
LBIS:InitializeUI()
local window = {
    shown = true,
    Container = {},
    ScrollFrame = { GetWidth = function() return 500 end },
}
function window:IsShown() return self.shown end
LBIS.BrowserWindow.Window = window

local item = { Id = 227017, Slot = "Wrist", Bis = "BIS", SortOrder = 1 }
local source = { Source = "Test", SourceType = "Drop", SourceLocation = "Test", SourceFaction = "B" }
GameTooltip = {
    SetOwner = function(self, owner) self.owner = owner end,
    SetText = function(self, text) self.text = text end,
    Show = function(self) self.shown = true end,
    Hide = function(self) self.shown = false end,
    IsShown = function(self) return self.shown end,
    IsOwned = function(self, owner) return self.owner == owner end,
}
LBIS.BrowserWindow:CreateItemRow(item, source, "Item_Test_Wrist_227017_1", 0, LBIS.CreateItemRow)
assert(pending and not row.texture.shown and not row.OwnershipButton.shown,
    "unowned item should not show an icon or hover target")

local function assertOwnershipTooltip(expected)
    local button = row.OwnershipButton
    button.scripts.OnEnter(button)
    assert(button.shown and GameTooltip.shown and GameTooltip.owner == button and GameTooltip.text == expected
        and row.RowHighlight.shown,
        "ownership icon must explain its current state and highlight its row")
    button.scripts.OnLeave(button)
    assert(not GameTooltip.shown and not row.RowHighlight.shown,
        "ownership tooltip and row highlight must close on mouse leave")
end

equipped.WRISTSLOT = link(227017)
fire("UNIT_INVENTORY_CHANGED", "player")
assert(LBIS.UserItems[227017] == "player", "equipped item was not detected")
assert(row.texture.shown and row.texture.texture:match("checkmark%.tga$"), "equipping must update an existing row")
assertOwnershipTooltip(LBIS.UIText.OwnershipEquipped)
row.OwnershipButton.scripts.OnEnter(row.OwnershipButton)

equipped.WRISTSLOT = nil
containers[0] = { link(227017) }
fire("BAG_UPDATE", 0)
assert(row.texture.shown and row.texture.texture:match("bag%.tga$"), "moving an item to bags must update its icon")
assert(GameTooltip.shown and GameTooltip.text == LBIS.UIText.OwnershipBags,
    "an open ownership tooltip must follow changes to the item location")
assertOwnershipTooltip(LBIS.UIText.OwnershipBags)
row.OwnershipButton.scripts.OnEnter(row.OwnershipButton)

containers[0] = nil
fire("BAG_UPDATE", 0)
assert(not row.texture.shown and not row.OwnershipButton.shown, "removing an item must hide its icon and hover target")
assert(not GameTooltip.shown, "removing an item must close its ownership tooltip")

equipped.RANGEDSLOT = link(227017)
fire("UNIT_INVENTORY_CHANGED", "player")
assert(row.texture.shown and row.texture.texture:match("checkmark%.tga$"), "equipped ranged items must be detected")

containers[-1] = { link(227017) }
fire("BANKFRAME_OPENED")
assert(LBIS.UserItems[227017] == "player", "equipped item must take precedence over a bank copy")
equipped.RANGEDSLOT = nil
fire("UNIT_INVENTORY_CHANGED", "player")
assert(row.texture.texture:match("bank%.tga$"), "bank copy must appear when the equipped item is removed")
assertOwnershipTooltip(LBIS.UIText.OwnershipBank)
containers[-1] = nil
fire("BANKFRAME_CLOSED")
fire("BAG_UPDATE", 0)
assert(row.texture.texture:match("bank%.tga$"), "bank items must remain cached after closing the bank")

window.shown = false
containers[-1] = {}
fire("BANKFRAME_OPENED")
assert(row.texture.shown, "hidden rows should not be refreshed until reused")

dofile("LoonBestInSlot/UI/ItemList.lua")
local dropdown = { Show = function() end }
window.SlotDropDown, window.GearSetDropDown, window.RankDropDown = dropdown, dropdown, dropdown
window.SourceDropDown, window.RaidDropDown = dropdown, dropdown
LBISSettings.SelectedGearSet, LBISSettings.SelectedRank = "All", "All"
LBISSettings.SelectedSlot, LBISSettings.SelectedSourceType, LBISSettings.SelectedZone = "All", "All", "All"
LBIS.ItemsBySpecAndId = { test = { item } }
LBIS.ItemSources = { [227017] = source }
function LBIS:GetSpecId() return "test" end
function LBIS.BrowserWindow:UpdateItemsForSpec(callback) callback(0) end
UnitFactionGroup = function() return "Alliance" end
LBIS.ItemList:UpdateItems()
assert(not row.texture.shown, "reusing a row after reopening must refresh its icon")

for _, name in ipairs({ "checkmark", "bag", "bank" }) do
    local file = assert(io.open("LoonBestInSlot/Icons/"..name..".tga", "rb"))
    local header = assert(file:read(18))
    file:close()
    local imageType, depth = header:byte(3), header:byte(17)
    assert(imageType == 2 and (depth == 24 or depth == 32), name.." must be an uncompressed TGA")
end

print("Ownership cache and row tests passed")
