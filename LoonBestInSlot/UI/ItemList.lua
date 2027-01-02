LBIS.ItemList = {};

LBIS.ItemSlotOrder = {}
LBIS.ItemSlotOrder[LBIS.L["Head"]] = 0;
LBIS.ItemSlotOrder[LBIS.L["Shoulder"]] = 1;
LBIS.ItemSlotOrder[LBIS.L["Back"]] = 2;
LBIS.ItemSlotOrder[LBIS.L["Chest"]] = 3;
LBIS.ItemSlotOrder[LBIS.L["Wrist"]] = 4;
LBIS.ItemSlotOrder[LBIS.L["Hands"]] = 5;
LBIS.ItemSlotOrder[LBIS.L["Waist"]] = 6;
LBIS.ItemSlotOrder[LBIS.L["Legs"]] = 7;
LBIS.ItemSlotOrder[LBIS.L["Feet"]] = 8;
LBIS.ItemSlotOrder[LBIS.L["Neck"]] = 9;
LBIS.ItemSlotOrder[LBIS.L["Ring"]] = 10;
LBIS.ItemSlotOrder[LBIS.L["Trinket"]] = 11;
LBIS.ItemSlotOrder[LBIS.L["Main Hand"]] = 12;
LBIS.ItemSlotOrder[LBIS.L["Off Hand"]] = 13;
LBIS.ItemSlotOrder[LBIS.L["Main Hand~Off Hand"]] = 15;
LBIS.ItemSlotOrder[LBIS.L["Ranged"]] = 16;

local function itemSortFunction(table, k1, k2)
    return table[k1].SortOrder < table[k2].SortOrder;
end

local function IsInFaction(specItemSource)

    local englishFaction, _ = UnitFactionGroup("PLAYER");

    if specItemSource.SourceFaction == "B" then
        return true;
    elseif englishFaction == "Alliance" and specItemSource.SourceFaction == "A" then
        return true;
    elseif englishFaction == "Horde" and specItemSource.SourceFaction == "H" then
        return true;
    end
    return false;
end

local function IsNotInClassic(specItem)
    if specItem.SourceType == LBIS.L["Legacy"] then
        return false
    end
    return true;
end

local function IsInGearSet(specItem)
    return LBISSettings.SelectedGearSet == LBIS.L["All"] or specItem.GearSet == LBISSettings.SelectedGearSet;
end

local function IsInRank(specItem)
    if LBISSettings.SelectedRank ~= "BIS" then return true end
    return type(specItem.Rank) == "string" and specItem.Rank:upper():match("%f[%w]BIS%f[%W]") ~= nil;
end

local function IsInGuideSource(specItem)
    local selected = LBISSettings.SelectedGuideSource;
    if LBIS.IsInGuideSource then return LBIS:IsInGuideSource(specItem) end
    if not selected or selected == LBIS.L["All"] then
        return true;
    elseif selected == LBIS.L["Imported"] then
        return not specItem.UserCreated;
    elseif selected == LBIS.L["Custom"] then
        return specItem.UserCreated == true;
    end
    return true;
end

local slotToWowCodes = {}
slotToWowCodes[LBIS.L["Head"]] = "HEADSLOT";
slotToWowCodes[LBIS.L["Shoulder"]] = "SHOULDERSLOT";
slotToWowCodes[LBIS.L["Back"]] = "BACKSLOT";
slotToWowCodes[LBIS.L["Chest"]] = "CHESTSLOT";
slotToWowCodes[LBIS.L["Wrist"]] = "WRISTSLOT";
slotToWowCodes[LBIS.L["Hands"]] = "HANDSSLOT";
slotToWowCodes[LBIS.L["Waist"]] = "WAISTSLOT";
slotToWowCodes[LBIS.L["Legs"]] = "LEGSSLOT";
slotToWowCodes[LBIS.L["Feet"]] = "FEETSLOT";
slotToWowCodes[LBIS.L["Neck"]] = "NECKSLOT";
slotToWowCodes[LBIS.L["Ring"]] = "FINGER0SLOT,FINGER1SLOT";
slotToWowCodes[LBIS.L["Trinket"]] = "TRINKET0SLOT,TRINKET1SLOT";
slotToWowCodes[LBIS.L["Main Hand"]] = "MAINHANDSLOT";
slotToWowCodes[LBIS.L["Off Hand"]] = "SECONDARYHANDSLOT";
slotToWowCodes[LBIS.L["Ranged"]] = "RANGEDSLOT";

function ToPrintableBoolean(boolValue)
    if boolValue then
        return "true";
    else
        return "false";
    end
end

function PrintDebugData(itemId, specItem, specItemSource)
    print("item("..itemId..")");
    print("-- IsInFaction("..ToPrintableBoolean(IsInFaction(specItemSource))..")");
    print("-- IsInSlot("..ToPrintableBoolean(LBIS:IsInSlot(specItem))..")");
    print("-- IsInSource("..ToPrintableBoolean(LBIS:IsInSource(specItemSource))..")"); 
    print("-- IsInZone("..ToPrintableBoolean(LBIS:IsInZone(specItemSource))..")");
    print("-- IsNotInClassic("..ToPrintableBoolean(IsNotInClassic(specItemSource))..")");
    print("-- IsNotObsolete("..ToPrintableBoolean(IsNotObsolete(specItem))..")");
end

local missingSources = {};

function LBIS.ItemList:UpdateItems()

    LBIS.BrowserWindow.Window.SlotDropDown:Show();
    LBIS.BrowserWindow.Window.GearSetDropDown:Show();

    LBIS.BrowserWindow:UpdateItemsForSpec(function(point)

        local specId = LBIS:GetSpecId(LBISSettings.SelectedSpec);
        local specItems = LBIS.ItemsBySpecAndId[specId];

        if specItems == nil or not next(specItems) then
            LBIS.BrowserWindow.Window.ShowUnavailable();
        end

        for itemKey, specItem in LBIS:spairs(specItems, itemSortFunction) do
            local specItemSource = LBIS.ItemSources[specItem.Id];
            if specItemSource == nil then
                if not missingSources[specItem.Id] then
                    LBIS:Error(LBIS.UIText.MissingItemSource, specItem);
                    missingSources[specItem.Id] = true;
                end
                specItemSource = { Name = "Not Available", SourceType = "Not Available", Source = "Not Available", SourceLocation = "Not Available", SourceNumber = "0", SourceFaction = "B" };
            end
            if IsInFaction(specItemSource) and LBIS:IsInSlot(specItem) and IsInGearSet(specItem) and IsInRank(specItem) and LBIS:IsInSource(specItemSource) and IsInGuideSource(specItem) and LBIS:IsInZone(specItemSource) and (specItem.UserCreated or IsNotInClassic(specItemSource)) then
                point = LBIS.BrowserWindow:CreateItemRow(specItem, specItemSource,
                    "Item_"..LBISSettings.SelectedSpec.."_"..specItem.Slot.."_"..specItem.Id.."_"..tostring(itemKey),
                    point, LBIS.CreateItemRow, function(f, updatedItem)
                        f.SpecItem = updatedItem;
                        if f.BisText then f.BisText:SetText("("..updatedItem.Bis..")") end
                        if f.WatchQuestSource then f.WatchQuestSource() end
                        LBIS:UpdateItemOwnership(f);
                    end);
            end
        end
    end);
end