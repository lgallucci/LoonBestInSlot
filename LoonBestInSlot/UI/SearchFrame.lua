LBIS.SearchFrame = {}
LBIS.SearchFrame.Slot = "";
LBIS.SearchFrame.ItemList = {};

local function conductSearch(text, foundFunc)

    local foundItems = {};
    for itemId, entry in pairs(LBISServerSettings.ItemCache) do
        if entry.Name:lower():match(string.gsub(text, " ", '.*'):lower()) then
            LBIS:GetItemInfo(itemId, function (item)
                if item and item.Slot and strfind(item.Slot, LBIS.SearchFrame.Slot) ~= nil then
                    table.insert(foundItems, item)
                end
            end);
        end
    end
    foundFunc(foundItems);
end

local debounceTimer = nil;
local function HandleTextChanged(editBox, isUserInput)

    if not isUserInput then
        return
    end

    if debounceTimer ~= nil then
        debounceTimer:Cancel();
    end
    debounceTimer = C_Timer.NewTimer(0.5, function() 
        LBIS.AutoComplete:Clear();
        local text = strtrim(editBox:GetText());
        if (#text > 3) then
            conductSearch(text, function (searchedItems)
                for _, item in pairs(searchedItems) do
                    LBIS.AutoComplete:Add(item);
                end
            end)
        end
    end)
      
end

local pageSize = 6;
local page = 1;
local onChangeFunc = function() end;

local function showCustomList()
    local items = LBIS.SearchFrame.ItemList;
    local totalItems = #items;
    local totalPages = math.max(1, math.ceil(totalItems / pageSize));
    page = math.min(page, totalPages);
    local f = LBIS.SearchFrame.Frame.ItemListFrame;
    LBIS.SearchFrame.Frame.SearchLabel:SetText("Search for items to add to "..LBIS.SearchFrame.Slot.." list:");
    f.PageText:SetText(page.." / "..totalPages);
    if page > 1 then f.PreviousPage:Enable() else f.PreviousPage:Disable() end
    if page < totalPages then f.NextPage:Enable() else f.NextPage:Disable() end

    for buttonIndex = 1, pageSize do
        local index = (page - 1) * pageSize + buttonIndex;
        local sItem = items[index];
        local buttons = f.CustomButtons[buttonIndex];
        if sItem then
            buttons.ItemId = sItem.ItemId;
            LBIS:GetItemInfo(sItem.ItemId, function(item)
                if buttons.ItemId ~= sItem.ItemId then return end
                buttons.ItemButton:SetNormalTexture(item.Texture);
                LBIS:SetTooltipOnButton(buttons.ItemButton, item);
                buttons.ItemLink:SetText((item.Link or item.Name):gsub("[%[%]]", ""));
                local itemType = item.Type;
                if item.Subtype and item.Type ~= item.Subtype then
                    itemType = item.Type .. ", " .. item.Subtype;
                end
                buttons.ItemType:SetText(itemType..", "..LBIS.SearchFrame.Slot);
            end);

            buttons.TooltipText:SetText(sItem.TooltipText);
            buttons.TooltipText:SetScript("OnTextChanged", function(editBox, isUserInput)
                if isUserInput then
                    sItem.TooltipText = editBox:GetText();
                    onChangeFunc();
                end
            end);
            buttons.TooltipText:SetScript("OnEscapePressed", function(self) self:ClearFocus() end);
            buttons.TooltipText:SetScript("OnTabPressed", function(self) self:ClearFocus() end);
            buttons.UpButton:SetScript("OnClick", function(_, button)
                if button == "LeftButton" and index > 1 then
                    items[index], items[index-1] = items[index-1], items[index];
                    onChangeFunc();
                    page = math.ceil((index - 1) / pageSize);
                    showCustomList();
                end
            end);
            buttons.DownButton:SetScript("OnClick", function(_, button)
                if button == "LeftButton" and index < #items then
                    items[index], items[index+1] = items[index+1], items[index];
                    onChangeFunc();
                    page = math.ceil((index + 1) / pageSize);
                    showCustomList();
                end
            end);
            buttons.DeleteButton:SetScript("OnClick", function(_, button)
                if button == "LeftButton" then
                    table.remove(items, index);
                    onChangeFunc();
                    showCustomList();
                end
            end);
            if index == 1 then buttons.UpButton:Disable() else buttons.UpButton:Enable() end
            if index == totalItems then buttons.DownButton:Disable() else buttons.DownButton:Enable() end
            buttons:ShowButtons();
        else
            buttons.ItemId = nil;
            buttons:HideButtons();
        end
    end
end

local function createCustomList(f)

    local itemf = CreateFrame('Frame', nil, f, 'InsetFrameTemplate')
    itemf:SetPoint('TOP', f, 'CENTER', 0, 75);
    itemf:SetSize(700, 300);
    itemf.CustomButtons = {};

    for i=1,6 do

        local b = CreateFrame("Button", nil, itemf);
        b:SetSize(32, 32);
        b:SetPoint("TOPLEFT", itemf, (math.floor((i-1) / 3) * 350) + 25, (math.fmod(i-1, 3) * -75) - 10);
        b:Hide();

        local il = itemf:CreateFontString(nil, nil, "GameFontNormal");
        il:SetPoint("TOPLEFT", b, "TOPRIGHT", 2, -2);
        il:Hide();

        local it = itemf:CreateFontString(nil, nil,"GameFontNormalSmall");
        it:SetTextColor(.6, .6, .6);
        it:SetPoint("BOTTOMLEFT", b, "BOTTOMRIGHT", 2, 2);
        it:Hide();

        local tl = itemf:CreateFontString(nil, nil, "GameFontNormalSmall");
        tl:SetText("Tooltip:");
        tl:SetPoint("TOPLEFT", b, "BOTTOMLEFT", 0, -5);
        tl:Hide();

        local tt = CreateFrame("EditBox", nil, itemf, "InputBoxTemplate");
        tt:SetPoint("LEFT", tl, "RIGHT", 5, 0);
        tt:SetFontObject(GameFontHighlightSmall)
        tt:SetSize(100, 20);
        tt:SetMovable(false);
        tt:SetAutoFocus(false);
        tt:SetMaxLetters(80);
        tt:Hide();

        local bDelete = CreateFrame("Button", nil, itemf);
        bDelete:SetSize(24, 24);
        bDelete:SetNormalTexture("Interface\\AddOns\\LoonBestInSlot\\Icons\\delete.tga");
        bDelete:SetPushedTexture("Interface\\AddOns\\LoonBestInSlot\\Icons\\delete_down.tga")
        bDelete:SetPoint("TOPLEFT", (math.floor((i+2) / 3) * 350) - 30, (math.fmod(i-1, 3) * -75) - 15);
        bDelete:Hide();

        local bDown = CreateFrame("Button", nil, itemf);
        bDown:SetSize(24, 24);
        bDown:SetNormalTexture("Interface\\AddOns\\LoonBestInSlot\\Icons\\arrowdown.tga");
        bDown:SetPushedTexture("Interface\\AddOns\\LoonBestInSlot\\Icons\\arrowdown_down.tga")
        bDown:SetDisabledTexture("Interface\\AddOns\\LoonBestInSlot\\Icons\\arrowdown_dis.tga");
        bDown:SetPoint("TOPRIGHT", bDelete, "TOPLEFT", -2, 0);
        bDown:Hide();

        local bUp = CreateFrame("Button", nil, itemf);
        bUp:SetSize(24, 24);
        bUp:SetNormalTexture("Interface\\AddOns\\LoonBestInSlot\\Icons\\arrowup.tga");
        bUp:SetPushedTexture("Interface\\AddOns\\LoonBestInSlot\\Icons\\arrowup_down.tga");
        bUp:SetDisabledTexture("Interface\\AddOns\\LoonBestInSlot\\Icons\\arrowup_dis.tga");
        bUp:SetPoint("TOPRIGHT", bDown, "TOPLEFT", -2, 0);
        bUp:Hide();
        
        local t2 = itemf:CreateFontString(nil, nil, "GameFontNormal");
        t2:SetText(i..": ");
        t2:SetPoint("RIGHT", b, "LEFT", -5, 0);
        t2:Hide();

        itemf.CustomButtons[i] = { 
            ItemButton = b, ItemLink = il, ItemType = it, 
            UpButton = bUp, DownButton = bDown, DeleteButton = bDelete,
            TooltipText = tt,
            ShowButtons = function() 
                b:Show();il:Show();it:Show();bUp:Show();bDown:Show();bDelete:Show();t2:Show();tt:Show();tl:Show();
            end,
            HideButtons = function()
                b:Hide();il:Hide();it:Hide();bUp:Hide();bDown:Hide();bDelete:Hide();t2:Hide();tt:Hide();tl:Hide();
            end
        }
    end

    itemf.PageText = itemf:CreateFontString(nil, nil, "GameFontNormalSmall");
    itemf.PageText:SetPoint("BOTTOM", itemf, "BOTTOM", 0, 8);
    itemf.PreviousPage = CreateFrame("Button", nil, itemf, "UIPanelButtonTemplate");
    itemf.PreviousPage:SetSize(80, 20);
    itemf.PreviousPage:SetPoint("RIGHT", itemf.PageText, "LEFT", -10, 0);
    itemf.PreviousPage:SetText(LBIS.L["Previous"]);
    itemf.PreviousPage:SetScript("OnClick", function() page = page - 1; showCustomList() end);
    itemf.NextPage = CreateFrame("Button", nil, itemf, "UIPanelButtonTemplate");
    itemf.NextPage:SetSize(80, 20);
    itemf.NextPage:SetPoint("LEFT", itemf.PageText, "RIGHT", 10, 0);
    itemf.NextPage:SetText(LBIS.L["Next"]);
    itemf.NextPage:SetScript("OnClick", function() page = page + 1; showCustomList() end);
    return itemf;
end

local function addNewItem(itemId)
    
    local listSize = getn(LBIS.SearchFrame.ItemList);
    listSize = listSize+1;
    table.insert(LBIS.SearchFrame.ItemList, { ItemId = itemId, TooltipText = LBISSettings.SelectedEditGearSet.." #"..listSize })
    onChangeFunc();
    page = math.ceil(listSize / pageSize);
    showCustomList();
end

local onCloseFunc = function() end
function LBIS.SearchFrame:HideSearchFrame()
    LBIS.BrowserWindow.Window.ScrollBar:Enable();
    LBIS.BrowserWindow.Window.Container:Show();
    LBIS.AutoComplete:Clear();
    onCloseFunc();
    LBIS.SearchFrame.Frame:Hide();
end

function LBIS.SearchFrame:ShowSearchFrame(slot, itemList, onClose, onChange)
    LBIS.BrowserWindow.Window.ScrollBar:Disable();
    LBIS.BrowserWindow.Window.Container:Hide();
    LBIS.SearchFrame.ItemList = itemList;
    LBIS.SearchFrame.Slot = slot;
    onChangeFunc = onChange;
    page = 1;
    LBIS.SearchFrame.Frame.SearchBox:SetText("");
    LBIS.AutoComplete:Clear();
    showCustomList();
    onCloseFunc = onClose;
    LBIS.SearchFrame.Frame:Show();
end

function LBIS.SearchFrame:CreateSearch()

    local scrollframe = LBIS.BrowserWindow.Window.ScrollFrame;

    local f = CreateFrame("Frame", nil, scrollframe, "InsetFrameTemplate");
    f:SetSize(scrollframe:GetWidth(), scrollframe:GetHeight());
    f:ClearAllPoints();
    f:SetPoint("TOPLEFT", scrollframe, 0, 0);
    f:SetFrameStrata("DIALOG");
    f:Hide();

    local eb = CreateFrame("EditBox", nil, f, "InputBoxTemplate");
    eb:SetPoint("TOP", f, "TOP", 0, -20);
    eb:SetWidth(600);
    eb:SetHeight(25);
    eb:SetMovable(false);
    eb:SetAutoFocus(true);
    eb:SetScript("OnKeyDown", LBIS.AutoComplete.HandleKeyDown)
    eb:SetScript("OnTextChanged", HandleTextChanged)

    local fl = f:CreateFontString(nil, nil, "GameFontNormal");
    fl:SetPoint("BOTTOMLEFT", eb, "TOPLEFT", 0, 0);

    local cb = CreateFrame("Button", nil, f);
    cb:SetSize(25, 25);
    cb:SetNormalTexture("Interface\\AddOns\\LoonBestInSlot\\Icons\\close.tga");
    cb:SetPushedTexture("Interface\\AddOns\\LoonBestInSlot\\Icons\\close_down.tga")
    cb:SetPoint("TOPRIGHT", f, "TOPRIGHT", -5, -5);
    cb:SetScript("OnClick", 
        function(self, button)
            if button == "LeftButton" then
                LBIS.SearchFrame:HideSearchFrame()
            end
        end
    );

    LBIS.AutoComplete:Create(eb, addNewItem);
    
    local cf = createCustomList(f);
    
    LBIS.SearchFrame.Frame = f;
    LBIS.SearchFrame.Frame.ItemListFrame = cf;
    LBIS.SearchFrame.Frame.SearchLabel = fl;
    LBIS.SearchFrame.Frame.SearchBox = eb;

end