LBIS.SearchFrame = {}
LBIS.SearchFrame.Slot = "";
LBIS.SearchFrame.ItemList = {};

local function matchesSlot(item, selectedSlot)
    local itemSlot = item.Slot;
    if not itemSlot then return false end

    for slot in (selectedSlot.."~"):gmatch("(.-)~") do
        if itemSlot:find(slot, 1, true) then return true end
    end
    if itemSlot:find("/", 1, true) then
        for slot in (itemSlot.."/"):gmatch("(.-)/") do
            if selectedSlot:find(slot, 1, true) then return true end
        end
    end

    local mainHandSlot = LBIS.L and LBIS.L["Main Hand"] or "Main Hand";
    if selectedSlot == mainHandSlot then
        local subtype = item.SubType or item.Subtype or item.Type;
        if subtype then
            local normalizedSubtype = subtype:lower();
            if normalizedSubtype:find("2h", 1, true)
                or normalizedSubtype:find("two-hand", 1, true)
                or normalizedSubtype:find("two hand", 1, true)
                or normalizedSubtype:find("two-handed", 1, true) then
                return true;
            end
        end

        if itemSlot:lower():find("2h", 1, true)
            or itemSlot:lower():find("two-hand", 1, true)
            or itemSlot:lower():find("two hand", 1, true)
            or itemSlot:lower():find("two-handed", 1, true) then
            return true;
        end
    end

    return false;
end

local function conductSearch(text)
    local foundItems = {};
    for _, item in pairs(LBISServerSettings.ItemCache) do
        if item.Name and matchesSlot(item, LBIS.SearchFrame.Slot) then
            local name, position, matched = item.Name:lower(), 1, true;
            for word in text:lower():gmatch("%S+") do
                local _, finish = name:find(word, position, true);
                if not finish then matched = false; break end
                position = finish + 1;
            end
            if matched then table.insert(foundItems, item) end
        end
    end
    table.sort(foundItems, function(a, b)
        if a.Name ~= b.Name then return a.Name < b.Name end
        return tostring(a.Id) < tostring(b.Id);
    end);
    return foundItems;
end

local debounceTimer = nil;
local searchOpen = false;
local function cancelSearch()
    if debounceTimer then debounceTimer:Cancel(); debounceTimer = nil end
end

local function HandleTextChanged(editBox, isUserInput)
    if not isUserInput or not searchOpen then return end
    cancelSearch();
    local text = strtrim(editBox:GetText());
    if #text < 4 then
        LBIS.AutoComplete:Clear();
        return;
    end
    LBIS.AutoComplete:ShowSearching();
    debounceTimer = C_Timer.NewTimer(0.5, function()
        debounceTimer = nil;
        for _, item in ipairs(conductSearch(text)) do LBIS.AutoComplete:Add(item) end
        LBIS.AutoComplete:FinishSearch();
    end);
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
    f.PageText:SetText(page.." / "..totalPages);
    if totalItems == 0 then f.EmptyText:Show() else f.EmptyText:Hide() end
    if page > 1 then f.PreviousPage:Enable() else f.PreviousPage:Disable() end
    if page < totalPages then f.NextPage:Enable() else f.NextPage:Disable() end

    for buttonIndex = 1, pageSize do
        local index = (page - 1) * pageSize + buttonIndex;
        local sItem = items[index];
        local buttons = f.CustomButtons[buttonIndex];
        if sItem then
            buttons.NumberText:SetText(index..": ");
            buttons.ItemId = sItem.Id;
            LBIS:GetItemInfo(sItem.Id, function(item)
                if buttons.ItemId ~= sItem.Id then return end
                buttons.ItemButton:SetNormalTexture(item.Texture);
                LBIS:SetTooltipOnButton(buttons.ItemButton, item);
                buttons.ItemLink:SetText((item.Link or item.Name):gsub("[%[%]]", ""));
                local itemType = item.Type;
                if item.Subtype and item.Type ~= item.Subtype then
                    itemType = item.Type .. ", " .. item.Subtype;
                end
                buttons.ItemType:SetText(itemType..", "..LBIS.SearchFrame.Slot);
            end);

            buttons.RankText:SetText(sItem.Rank);
            buttons.RankText:SetScript("OnTextChanged", function(editBox, isUserInput)
                if isUserInput then
                    sItem.Rank = editBox:GetText();
                    onChangeFunc();
                end
            end);
            buttons.RankText:SetScript("OnEscapePressed", function(self) self:ClearFocus() end);
            buttons.RankText:SetScript("OnTabPressed", function(self) self:ClearFocus() end);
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
    itemf:SetPoint("TOPLEFT", f, "TOPLEFT", 300, -92);
    itemf:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -15, 15);
    itemf.CustomButtons = {};
    itemf.EmptyText = itemf:CreateFontString(nil, nil, "GameFontHighlightSmall");
    itemf.EmptyText:SetPoint("TOPLEFT", itemf, "TOPLEFT", 15, -15);
    itemf.EmptyText:SetText(LBIS.UIText.NoItems);

    for i=1,6 do

        local b = CreateFrame("Button", nil, itemf);
        b:SetSize(32, 32);
        b:SetPoint("TOPLEFT", itemf, 30, -8 - (i - 1) * 58);
        b:Hide();

        local il = itemf:CreateFontString(nil, nil, "GameFontNormal");
        il:SetPoint("TOPLEFT", b, "TOPRIGHT", 2, -2);
        il:SetPoint("TOPRIGHT", itemf, "TOPRIGHT", -90, -10 - (i - 1) * 58);
        il:SetJustifyH("LEFT");
        il:SetWordWrap(false);
        il:Hide();

        local it = itemf:CreateFontString(nil, nil,"GameFontNormalSmall");
        it:SetTextColor(.8, .8, .8);
        it:SetPoint("BOTTOMLEFT", b, "BOTTOMRIGHT", 2, 2);
        it:SetPoint("BOTTOMRIGHT", itemf, "TOPRIGHT", -90, -38 - (i - 1) * 58);
        it:SetJustifyH("LEFT");
        it:SetWordWrap(false);
        it:Hide();

        local tl = itemf:CreateFontString(nil, nil, "GameFontNormalSmall");
        tl:SetText(LBIS.UIText.RankLabel);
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
        bDelete:SetPoint("TOPRIGHT", itemf, "TOPRIGHT", -10, -13 - (i - 1) * 58);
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

        for _, action in ipairs({
            { bUp, LBIS.UIText.MoveUp }, { bDown, LBIS.UIText.MoveDown }, { bDelete, LBIS.UIText.RemoveItem }
        }) do
            local tooltipText = action[2];
            action[1]:SetScript("OnEnter", function(self)
                GameTooltip:SetOwner(self, "ANCHOR_LEFT");
                GameTooltip:SetText(tooltipText);
                GameTooltip:Show();
            end);
            action[1]:SetScript("OnLeave", function() GameTooltip:Hide() end);
        end
        
        local t2 = itemf:CreateFontString(nil, nil, "GameFontNormal");
        t2:SetPoint("RIGHT", b, "LEFT", -5, 0);
        t2:Hide();

        itemf.CustomButtons[i] = { 
            ItemButton = b, ItemLink = il, ItemType = it, 
            UpButton = bUp, DownButton = bDown, DeleteButton = bDelete,
            RankText = tt, NumberText = t2,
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
    itemf.PreviousPage:SetText(LBIS.UIText.Previous);
    itemf.PreviousPage:SetScript("OnClick", function() page = page - 1; showCustomList() end);
    itemf.NextPage = CreateFrame("Button", nil, itemf, "UIPanelButtonTemplate");
    itemf.NextPage:SetSize(80, 20);
    itemf.NextPage:SetPoint("LEFT", itemf.PageText, "RIGHT", 10, 0);
    itemf.NextPage:SetText(LBIS.UIText.Next);
    itemf.NextPage:SetScript("OnClick", function() page = page + 1; showCustomList() end);
    return itemf;
end

local function addNewItem(itemId)
    
    local listSize = getn(LBIS.SearchFrame.ItemList);
    listSize = listSize+1;
    table.insert(LBIS.SearchFrame.ItemList, { Id = itemId, Rank = listSize == 1 and "BIS" or "Alt" })
    onChangeFunc();
    page = math.ceil(listSize / pageSize);
    showCustomList();
end

local onCloseFunc = function() end
function LBIS.SearchFrame:HideSearchFrame()
    if not searchOpen then return end
    searchOpen = false;
    cancelSearch();
    local window = LBIS.BrowserWindow.Window;
    if self.ScrollBarWasEnabled then window.ScrollBar:Enable() else window.ScrollBar:Disable() end
    window.Container:Show();
    window.ColumnHeaders:Show();
    LBIS.AutoComplete:Clear();
    self.Frame.SearchBox:ClearFocus();
    onCloseFunc();
    LBIS.SearchFrame.Frame:Hide();
    self.ItemList = nil;
    onCloseFunc = function() end;
    onChangeFunc = function() end;
end

function LBIS.SearchFrame:ShowSearchFrame(slot, itemList, onClose, onChange)
    if searchOpen then self:HideSearchFrame() end
    local window = LBIS.BrowserWindow.Window;
    self.ScrollBarWasEnabled = window.ScrollBar:IsEnabled();
    window.ScrollBar:Disable();
    window.Container:Hide();
    window.ColumnHeaders:Hide();
    searchOpen = true;
    LBIS.SearchFrame.ItemList = itemList;
    LBIS.SearchFrame.Slot = slot;
    onChangeFunc = onChange;
    page = 1;
    LBIS.SearchFrame.Frame.SearchBox:SetText("");
    LBIS.SearchFrame.Frame.Title:SetText(LBIS.UIText.EditingSlotSet:format(slot, LBISSettings.SelectedEditGearSet));
    LBIS.AutoComplete:Clear();
    showCustomList();
    onCloseFunc = onClose;
    LBIS.SearchFrame.Frame:Show();
end

function LBIS.SearchFrame:CreateSearch()

    local scrollframe = LBIS.BrowserWindow.Window.ScrollFrame;

    local f = CreateFrame("Frame", nil, scrollframe, "InsetFrameTemplate");
    f:ClearAllPoints();
    f:SetPoint("TOPLEFT", scrollframe, 0, 0);
    f:SetPoint("BOTTOMRIGHT", scrollframe, 0, 0);
    f:SetFrameStrata("DIALOG");
    f:Hide();

    local title = f:CreateFontString(nil, nil, "GameFontNormal");
    title:SetPoint("TOPLEFT", f, "TOPLEFT", 15, -12);
    title:SetPoint("TOPRIGHT", f, "TOPRIGHT", -210, -12);
    title:SetJustifyH("LEFT");
    title:SetWordWrap(false);

    local saved = f:CreateFontString(nil, nil, "GameFontHighlightSmall");
    saved:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -5);
    saved:SetText(LBIS.UIText.ChangesApplied);

    local fl = f:CreateFontString(nil, nil, "GameFontNormal");
    fl:SetPoint("TOPLEFT", f, "TOPLEFT", 15, -68);
    fl:SetText(LBIS.UIText.AddAnItem);

    local current = f:CreateFontString(nil, nil, "GameFontNormal");
    current:SetPoint("TOPLEFT", f, "TOPLEFT", 300, -68);
    current:SetText(LBIS.UIText.CurrentItems);

    local eb = CreateFrame("EditBox", nil, f, "InputBoxTemplate");
    eb:SetPoint("TOPLEFT", f, "TOPLEFT", 20, -98);
    eb:SetWidth(250);
    eb:SetHeight(25);
    eb:SetMovable(false);
    eb:SetAutoFocus(true);
    eb:SetScript("OnKeyDown", LBIS.AutoComplete.HandleKeyDown)
    eb:SetScript("OnTextChanged", HandleTextChanged)

    local cb = CreateFrame("Button", nil, f, "UIPanelButtonTemplate");
    cb:SetSize(190, 24);
    cb:SetText(LBIS.UIText.GearOverview);
    cb:SetPoint("TOPRIGHT", f, "TOPRIGHT", -10, -8);
    cb:SetScript("OnClick", 
        function(self, button)
            if button == "LeftButton" then
                LBIS.SearchFrame:HideSearchFrame()
            end
        end
    );

    LBIS.AutoComplete:Create(f, eb, addNewItem);
    
    local cf = createCustomList(f);
    
    LBIS.SearchFrame.Frame = f;
    LBIS.SearchFrame.Frame.ItemListFrame = cf;
    LBIS.SearchFrame.Frame.SearchLabel = fl;
    LBIS.SearchFrame.Frame.SearchBox = eb;
    LBIS.SearchFrame.Frame.Title = title;
    LBIS.SearchFrame.Frame.SaveStatus = saved;
    LBIS.SearchFrame.Frame.CurrentLabel = current;
    LBIS.SearchFrame.Frame.BackButton = cb;

end