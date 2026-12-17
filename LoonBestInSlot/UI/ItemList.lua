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

    local item1 = table[k1];
    local item2 = table[k2];

    local item1Score = 0;
    local item2Score = 0;

    if LBIS.ItemSlotOrder[item1.Slot] > LBIS.ItemSlotOrder[item2.Slot] then
        item1Score = item1Score * -10000;
    end
    if LBIS.ItemSlotOrder[item1.Slot] < LBIS.ItemSlotOrder[item2.Slot] then
        item2Score = item2Score * -10000;
    end

    -- local _, lastNumber1 = LBIS:GetPhaseNumbers(item1.Phase)
    -- local _, lastNumber2 = LBIS:GetPhaseNumbers(item2.Phase)

    -- item1Score = item1Score + (lastNumber1 * -1000);
    -- item2Score = item2Score + (lastNumber2 * -1000);

    item1Score = item1Score + item1.SortOrder;
    item2Score = item2Score + item2.SortOrder;

    return item1Score < item2Score;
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

local function IsInGearSet(specItem, specItemSource)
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

function LBIS.ItemList:UpdateItems()

    LBIS.BrowserWindow.Window.SlotDropDown:Show();
    LBIS.BrowserWindow.Window.GearSetDropDown:Show();
    LBIS.BrowserWindow.Window.RankDropDown:Hide();
    LBIS.BrowserWindow.Window.SourceDropDown:Show();
    LBIS.BrowserWindow.Window.RaidDropDown:Show();

    LBIS.BrowserWindow:UpdateItemsForSpec(function(point)

        local specId = LBIS:GetSpecId(LBISSettings.SelectedSpec);
        local specItems = LBIS.ItemsBySpecAndId[specId];
        local spec = LBIS.ClassSpec[specId];
        LBIS.WowheadClassGuideLink = spec and spec.Uri or "";

        if spec and spec.Custom then
            local customList = LBISServerSettings.CustomList[specId];
            if customList == nil then
                LBIS.BrowserWindow.Window.ShowUnavailable("Custom Spec not available");
            else
                local hasItems = false;
                for slot, slotList in LBIS:spairs(customList, function(table, k1, k2)
                    local item1Score = LBIS.ItemSlotOrder[k1] or 100;
                    local item2Score = LBIS.ItemSlotOrder[k2] or 100;
                    return item1Score < item2Score;
                end) do
                    local customRank = 0;
                    for _, item in ipairs(slotList) do
                        if item.ItemId and item.ItemId > 0 then
                            hasItems = true;
                            customRank = customRank + 1;
                            local specItem = {
                                Id = item.ItemId,
                                Slot = slot,
                                Bis = item.TooltipText,
                                Rank = customRank,
                                SortOrder = customRank
                            };
                            local specItemSource = LBIS.ItemSources[item.ItemId];
                            if specItemSource == nil then
                                specItemSource = { Name = "Not Available", SourceType = "Not Available", Zone = "Not Available", Source = "Not Available", SourceLocation = "Not Available", SourceNumber = "0", SourceFaction = "B" };
                            end
                            if IsInFaction(specItemSource) and LBIS:IsInSlot(specItem) and LBIS:IsInSource(specItemSource) and LBIS:IsInZone(specItemSource) then
                                point = LBIS.BrowserWindow:CreateItemRow(specItem, specItemSource,
                                    "C_"..LBISSettings.SelectedSpec.."_"..slot.."_"..specItemSource.Name.."_"..specItem.Id,
                                    point, LBIS.CreateItemRow, function(f, updatedItem)
                                        f.SpecItem = updatedItem;
                                        if f.BisText then f.BisText:SetText("("..updatedItem.Bis..")") end
                                    end);
                            end
                        end
                    end
                end
                if not hasItems then
                    LBIS.BrowserWindow.Window.ShowUnavailable("Custom Spec not available");
                end
            end
            return;
        end

        if specItems == nil then
            LBIS.BrowserWindow.Window.ShowUnavailable();
        end

        for itemId, specItem in LBIS:spairs(specItems, itemSortFunction) do
            local specItemSource = LBIS.ItemSources[specItem.Id];
            
			-- if itemId == 71289 then
                -- PrintDebugData(71289, specItem, specItemSource)
			-- end

            if specItemSource == nil then
                LBIS:Error("Missing item source: ", specItem);
            else
                if IsInFaction(specItemSource) and LBIS:IsInSlot(specItem) and IsInGearSet(specItem, specItemSource) and LBIS:IsInSource(specItemSource) and LBIS:IsInZone(specItemSource) and IsNotInClassic(specItemSource) then
                    point = LBIS.BrowserWindow:CreateItemRow(specItem, specItemSource, LBISSettings.SelectedSpec.."_"..specItemSource.Name.."_"..specItem.Id, point, LBIS.CreateItemRow);
                end
            end
        end
    end);
end