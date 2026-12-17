LBIS.CustomEditList = {};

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

local function assignItemsToFrame(f, itemList)
    for index = 1, 6 do
        local item = itemList[index];
        local buttons = f.CustomButtons[index];
        if item then
            buttons.ItemId = item.ItemId;
            LBIS:GetItemInfo(item.ItemId, function(info)
                if buttons.ItemId ~= item.ItemId then return end
                buttons.ItemButton:SetNormalTexture(info.Texture);
                LBIS:SetTooltipOnButton(buttons.ItemButton, info);
            end);
            buttons.TooltipText:SetText(item.TooltipText);
            buttons:ShowButtons();
        else
            buttons.ItemId = nil;
            buttons:HideButtons();
        end
    end
    f.MoreText:SetText(#itemList > 6 and ("+"..(#itemList - 6)) or "");
end

local function createCustomRow(f, slot, itemList, onChange)
    f.Slot, f.ItemList, f.OnChange = slot, itemList, onChange;
            
    local t = f:CreateFontString(nil, nil, "GameFontNormal");
    t:SetText(slot..":");
    t:SetPoint("LEFT", f, "LEFT", 10, 0);
        
    f.CustomButtons = {};

    for i=1,6 do

        local b = CreateFrame("Button", nil, f);
        b:SetSize(32, 32);
        b:SetPoint("TOPLEFT", f, 50 + (i * 85), -2);
        b:Hide();
        
        local t2 = f:CreateFontString(nil, nil, "GameFontNormal");
        t2:SetText(i..": ");
        t2:SetPoint("RIGHT", b, "LEFT", -5, 0);
        t2:Hide();

        local t3 = f:CreateFontString(nil, nil, "GameFontHighlightSmall")
        t3:SetText("");
        t3:SetPoint("TOP", b, "BOTTOM", -5, -1);
        t3:Hide();

        f.CustomButtons[i] = { 
            ItemButton = b, 
            TooltipText = t3,
            ShowButtons = function() 
                b:Show();t2:Show();t3:Show();
            end,
            HideButtons = function()
                b:Hide();t2:Hide();t3:Hide();
            end
        }
    end

    f.MoreText = f:CreateFontString(nil, nil, "GameFontNormalSmall");
    f.MoreText:SetPoint("RIGHT", f, "RIGHT", -48, 0);

    local eb = CreateFrame("Button", nil, f);
    eb:SetPoint("RIGHT", f, "RIGHT", -10, 0)
    eb:SetSize(32, 32);
    eb:SetNormalTexture("Interface\\AddOns\\LoonBestInSlot\\Icons\\edit.tga");
    eb:SetPushedTexture("Interface\\AddOns\\LoonBestInSlot\\Icons\\edit_down.tga")
    eb:SetScript("OnClick", 
        function(self, button)
            if button == "LeftButton" then                
                LBIS.SearchFrame:ShowSearchFrame(f.Slot, f.ItemList, function()
                    assignItemsToFrame(f, f.ItemList);
                end, f.OnChange);
            end
        end
    );

    assignItemsToFrame(f, itemList);

    return 46;
end

local defaultCustomList = {
	[LBIS.L["Head"]] = {},
	[LBIS.L["Shoulder"]] = {},
	[LBIS.L["Back"]] = {},
	[LBIS.L["Chest"]] = {},
	[LBIS.L["Wrist"]] = {},
	[LBIS.L["Hands"]] = {},
	[LBIS.L["Waist"]] = {},
	[LBIS.L["Legs"]] = {},
	[LBIS.L["Feet"]] = {},
	[LBIS.L["Neck"]] = {},
	[LBIS.L["Ring"]] = {},
	[LBIS.L["Trinket"]] = {},
	[LBIS.L["Main Hand"]] = {},
	[LBIS.L["Off Hand"]] = {},
	[LBIS.L["Ranged"]] = {}
};
local drafts = {};

function LBIS.CustomEditList:ClearDraft(specId)
    drafts[specId] = nil;
end

function LBIS.CustomEditList:GetGearSets(specId)
    local spec = LBIS.ClassSpec[specId];
    if not spec then return {} end
    if spec.Custom then return LBIS:GetGuideGearSets(specId) end
    drafts[specId] = drafts[specId] or LBIS:CreateDefaultGearSets(specId);
    return drafts[specId];
end

function LBIS.CustomEditList:CreateGearSet(specId, name)
    name = strtrim(name);
    local sets = self:GetGearSets(specId);
    if not LBIS.ClassSpec[specId] or not LBIS:IsValidGearSetName(name) then
        LBIS:Error(LBIS.L["Choose a valid gear set name."]);
        return false;
    end
    for existing in pairs(sets) do
        if existing:lower() == name:lower() then
            LBIS:Error(LBIS.L["A gear set with that name already exists."]);
            return false;
        end
    end
    sets[name] = {};
    LBIS:SaveCustomOverride(specId, sets);
    LBISSettings.SelectedEditGearSet = name;
    return true;
end

function LBIS.CustomEditList:DeleteGearSet(specId, name)
    local sets = self:GetGearSets(specId);
    if not LBIS.ClassSpec[specId] or not name or not sets[name] then
        LBIS:Error(LBIS.L["The gear set no longer exists."]);
        return false;
    end
    sets[name] = nil;
    LBIS:SaveCustomOverride(specId, sets);
    if LBISSettings.SelectedEditGearSet == name then LBISSettings.SelectedEditGearSet = nil end
    return true;
end

function LBIS.CustomEditList:UpdateItems()

    LBIS.BrowserWindow.Window.SlotDropDown:Hide();
    LBIS.BrowserWindow.Window.GearSetDropDown:Show();
    LBIS.BrowserWindow.Window.RankDropDown:Hide();
    LBIS.BrowserWindow.Window.SourceDropDown:Hide();
    LBIS.BrowserWindow.Window.RaidDropDown:Hide();

    LBIS.BrowserWindow:UpdateItemsForSpec(function(point)
    
        local selectedSpec = LBIS:GetSpecId(LBISSettings.SelectedSpec);

        if selectedSpec == nil then
            return;
        end
        local sets = self:GetGearSets(selectedSpec);
        local savedCustomList = sets[LBISSettings.SelectedEditGearSet];
        if not savedCustomList then return end

        for slot in pairs(defaultCustomList) do
            if savedCustomList[slot] == nil then
                savedCustomList[slot] = {};
            end
        end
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