LBIS.UserItems = {}
LBIS.UserSlotCache = {}
LBIS.UserItemCacheBuilt = false

-- Complete list of equipment slots
local wowSlotCodes = {
    "HEADSLOT", "NECKSLOT", "SHOULDERSLOT", "CHESTSLOT", "WAISTSLOT", "LEGSSLOT", 
    "FEETSLOT", "WRISTSLOT", "HANDSSLOT", "FINGER0SLOT", "FINGER1SLOT", 
    "TRINKET0SLOT", "TRINKET1SLOT", "BACKSLOT", "MAINHANDSLOT", "SECONDARYHANDSLOT", "RANGEDSLOT"
}

local bankOpen = false

--- ====================================================================
--- CLASSIC API WRAPPER LAYER
--- ====================================================================
local GetContainerSlots, GetContainerLink

if C_Container and C_Container.GetContainerNumSlots then
    -- Modern API (Dragonflight/The War Within engine, modern Classic clients)
    GetContainerSlots = C_Container.GetContainerNumSlots
    GetContainerLink = C_Container.GetContainerItemLink
else
    -- Legacy API (Older Classic Era client baselines)
    GetContainerSlots = _G["GetContainerNumSlots"]
    GetContainerLink = _G["GetContainerItemLink"]
end

local function GetBagContainerIds()
    local containerIds = { 0 }
    local numBagSlots = NUM_BAG_SLOTS or 4

    for bag = 1, numBagSlots do
        containerIds[#containerIds + 1] = bag
    end

    return containerIds
end

local function GetBankContainerIds()
    local containerIds = { -1 }
    local firstBankBag = (NUM_BAG_SLOTS or 4) + 1
    local numBankBagSlots = NUM_BANKBAGSLOTS or 7

    for bag = firstBankBag, firstBankBag + numBankBagSlots - 1 do
        containerIds[#containerIds + 1] = bag
    end

    return containerIds
end

local function ReadContainerItems(containerIds, location, items)
    for _, bag in ipairs(containerIds) do
        local numSlots = GetContainerSlots(bag)
        if numSlots and numSlots > 0 then
            for slot = 1, numSlots do
                local itemLink = GetContainerLink(bag, slot)
                if itemLink then
                    local itemId = LBIS:GetItemIdFromLink(itemLink)
                    if itemId then
                        items[tonumber(itemId)] = location
                    end
                end
            end
        end
    end
end

function LBIS:BuildItemCache()
    table.wipe(LBIS.UserItems)
    table.wipe(LBIS.UserSlotCache)

    if type(LBISSettings) ~= "table" then
        LBISSettings = {}
    end
    if type(LBISSettings.BankItems) ~= "table" then
        LBISSettings.BankItems = {}
    end

    local bankItems = LBISSettings.BankItems
    local bankSlots = GetContainerSlots(-1)
    if bankOpen and bankSlots and bankSlots > 0 then
        table.wipe(bankItems)
        local scannedBankItems = {}
        ReadContainerItems(GetBankContainerIds(), "bank", scannedBankItems)
        for itemId in pairs(scannedBankItems) do
            bankItems[itemId] = true
        end
    end

    for itemId in pairs(bankItems) do
        LBIS.UserItems[tonumber(itemId)] = "bank"
    end

    local bagItems = {}
    ReadContainerItems(GetBagContainerIds(), "bag", bagItems)
    for itemId in pairs(bagItems) do
        LBIS.UserItems[itemId] = "bag"
    end

    for i, slotCode in ipairs(wowSlotCodes) do
        local slotId = GetInventorySlotInfo(slotCode)
        if slotId then
            local itemLink = GetInventoryItemLink("player", slotId)
            if itemLink then
                local itemId = LBIS:GetItemIdFromLink(itemLink)
                if itemId then
                    LBIS.UserItems[tonumber(itemId)] = "player"
                    LBIS.UserSlotCache[slotCode] = tonumber(itemId)
                end
            end
        end
    end

    LBIS.UserItemCacheBuilt = true
    if LBIS.BrowserWindow and LBIS.BrowserWindow.RefreshItemOwnership then
        LBIS.BrowserWindow:RefreshItemOwnership()
    end
end

--- ====================================================================
--- EVENT HANDLING (Handles responsive updates across all versions)
--- ====================================================================

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("PLAYER_LOGIN")
eventFrame:RegisterEvent("BAG_UPDATE")

-- 'PLAYER_EQUIPMENT_CHANGED' doesn't exist in early Classic codebases.
-- We fall back to 'UNIT_INVENTORY_CHANGED' to ensure compatibility with all Classic clients.
eventFrame:RegisterEvent("UNIT_INVENTORY_CHANGED")
eventFrame:RegisterEvent("BANKFRAME_OPENED")
eventFrame:RegisterEvent("BANKFRAME_CLOSED")

eventFrame:SetScript("OnEvent", function(self, event, ...)
    if event == "PLAYER_LOGIN" then
        LBIS:BuildItemCache()
    elseif event == "BAG_UPDATE" then
        LBIS:BuildItemCache()
    elseif event == "UNIT_INVENTORY_CHANGED" then
        local unit = ...
        if unit == "player" then
            LBIS:BuildItemCache()
        end
    elseif event == "BANKFRAME_OPENED" then
        bankOpen = true
        LBIS:BuildItemCache()
    elseif event == "BANKFRAME_CLOSED" then
        bankOpen = false
    end
end)