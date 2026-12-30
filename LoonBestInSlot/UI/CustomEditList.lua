LBIS.CustomEditList = {
    ClearDraft = LBIS.GearSets.ClearDraft,
    GetGearSets = LBIS.GearSets.GetGearSets,
    CreateGearSet = LBIS.GearSets.CreateGearSet,
    DeleteGearSet = LBIS.GearSets.DeleteGearSet,
    RenameGearSet = LBIS.GearSets.RenameGearSet,
};

function LBIS.CustomEditList:GetItemColumnX(index)
    return 50 + index * 85;
end

local function itemSortFunction(table, k1, k2)

    local item1Score = 0;
    local item2Score = 0;
    
    if (LBIS.ItemSlotOrder[k1] or 100) < (LBIS.ItemSlotOrder[k2] or 100) then
        item1Score = item1Score + 1000;
    end
    if (LBIS.ItemSlotOrder[k1] or 100) > (LBIS.ItemSlotOrder[k2] or 100) then
        item2Score = item2Score +  1000;
    end

    return item1Score > item2Score
end

local function moreItemsText(count)
    local text = count == 1 and LBIS.UIText.MoreItem or LBIS.UIText.MoreItems;
    return text:format(count);
end

local function assignItemsToFrame(f, itemList)
    for index = 1, 6 do
        local item = itemList[index];
        local buttons = f.CustomButtons[index];
        if item then
            buttons.ItemId = item.Id;
            LBIS:GetItemInfo(item.Id, function(info)
                if buttons.ItemId ~= item.Id then return end
                buttons.ItemButton:SetNormalTexture(info.Texture);
                LBIS:SetTooltipOnButton(buttons.ItemButton, info);
                LBIS.BrowserWindow:BindRowHover(f, buttons.ItemButton);
            end);
            buttons.RankText:SetText(item.Rank);
            buttons:ShowButtons();
        else
            buttons.ItemId = nil;
            buttons:HideButtons();
        end
    end
    local remaining = #itemList - 6;
    local tooltipOpen = GameTooltip:IsShown() and GameTooltip:IsOwned(f.MoreButton);
    f.MoreText:SetText(remaining > 0 and ("+"..remaining) or "");
    if #itemList == 0 then f.EmptyText:Show() else f.EmptyText:Hide() end
    if remaining > 0 then
        f.MoreButton:Show();
        if tooltipOpen then GameTooltip:SetText(moreItemsText(remaining)) end
    else
        f.MoreButton:Hide();
        if tooltipOpen then GameTooltip:Hide() end
    end
end

local function createCustomRow(f, slot, itemList, onChange)
    f.Slot, f.ItemList, f.OnChange = slot, itemList, onChange;
            
    local t = f:CreateFontString(nil, nil, "GameFontNormalSmall");
    t:SetTextColor(1, .73, .4);
    t:SetText(slot);
    t:SetPoint("LEFT", f, "LEFT", 6, 0);

    f.EmptyText = f:CreateFontString(nil, nil, "GameFontHighlightSmall");
    f.EmptyText:SetText(LBIS.UIText.NoItems);
    f.EmptyText:SetTextColor(.8, .8, .8);
    f.EmptyText:SetPoint("LEFT", f, "LEFT", LBIS.CustomEditList:GetItemColumnX(1), 0);
        
    f.CustomButtons = {};

    for i=1,6 do

        local b = CreateFrame("Button", nil, f);
        b:SetSize(32, 32);
        b:SetPoint("TOPLEFT", f, LBIS.CustomEditList:GetItemColumnX(i), -2);
        b:Hide();

        local t3 = f:CreateFontString(nil, nil, "GameFontHighlightSmall")
        t3:SetText("");
        t3:SetPoint("TOP", b, "BOTTOM", -5, -1);
        t3:Hide();

        f.CustomButtons[i] = { 
            ItemButton = b,
            RankText = t3,
            ShowButtons = function() 
                b:Show();t3:Show();
            end,
            HideButtons = function()
                b:Hide();t3:Hide();
            end
        }
    end

    f.MoreButton = CreateFrame("Frame", nil, f);
    f.MoreButton:SetSize(35, 32);
    f.MoreButton:SetPoint("LEFT", f.CustomButtons[6].ItemButton, "RIGHT", 6, 0);
    f.MoreButton:EnableMouse(true);
    f.MoreText = f.MoreButton:CreateFontString(nil, nil, "GameFontNormalSmall");
    f.MoreText:SetPoint("LEFT", f.MoreButton, "LEFT", 0, 0);
    f.MoreButton:SetScript("OnEnter", function(self)
        local remaining = #f.ItemList - 6;
        if remaining > 0 then
            GameTooltip:SetOwner(self, "ANCHOR_LEFT");
            GameTooltip:SetText(moreItemsText(remaining));
            GameTooltip:Show();
        end
    end);
    f.MoreButton:SetScript("OnLeave", function() GameTooltip:Hide() end);
    LBIS.BrowserWindow:BindRowHover(f, f.MoreButton);

    local eb = CreateFrame("Button", nil, f);
    f.EditButton = eb;
    eb:SetPoint("RIGHT", f, "RIGHT", -10, 0)
    eb:SetSize(32, 32);
    eb:SetNormalTexture("Interface\\AddOns\\LoonBestInSlot\\Icons\\edit.tga");
    eb:SetPushedTexture("Interface\\AddOns\\LoonBestInSlot\\Icons\\edit_down.tga")
    eb:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT");
        GameTooltip:SetText(LBIS.UIText.EditSlotItems:format(f.Slot));
        GameTooltip:Show();
    end);
    eb:SetScript("OnLeave", function() GameTooltip:Hide() end);
    eb:SetScript("OnClick", 
        function(self, button)
            if button == "LeftButton" then                
                LBIS.SearchFrame:ShowSearchFrame(f.Slot, f.ItemList, function()
                    assignItemsToFrame(f, f.ItemList);
                end, f.OnChange);
            end
        end
    );
    LBIS.BrowserWindow:BindRowHover(f, eb);

    assignItemsToFrame(f, itemList);

    return 46;
end

function LBIS.CustomEditList:UpdateItems()

    LBIS.BrowserWindow.Window.SlotDropDown:Hide();
    LBIS.BrowserWindow.Window.GearSetDropDown:Show();
    LBIS.BrowserWindow.Window.RankFilter:Hide();
    LBIS.BrowserWindow.Window.SourceDropDown:Hide();
    LBIS.BrowserWindow.Window.RaidDropDown:Hide();

    LBIS.BrowserWindow:UpdateItemsForSpec(function(point)
    
        local selectedSpec = LBIS:GetSpecId(LBISSettings.SelectedSpec);

        if selectedSpec == nil then
            return;
        end
        local sets = LBIS.GearSets:GetGearSets(selectedSpec);
        local savedCustomList = sets[LBISSettings.SelectedEditGearSet];
        if not savedCustomList then return end

        LBIS.GearSets:EnsureSlots(savedCustomList);
        local function saveChanges()
            LBIS:SaveCustomOverride(selectedSpec, sets);
            LBIS.BrowserWindow:RefreshCustomSpecButton();
        end
        for slot, itemList in LBIS:spairs(savedCustomList, itemSortFunction) do            
            point = LBIS.BrowserWindow:CreateItemRow(slot, itemList,
                "Custom"..LBISSettings.SelectedSpec..slot,
                point, function(f, rowSlot, rowItems) return createCustomRow(f, rowSlot, rowItems, saveChanges) end,
                function(f, rowSlot, rowItems)
                    f.Slot, f.ItemList, f.OnChange = rowSlot, rowItems, saveChanges;
                    assignItemsToFrame(f, rowItems);
                end);
        end

    end);
end