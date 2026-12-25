LBIS.AutoComplete = {}

local function selectButton(index)
    local ac = LBIS.AutoComplete;
    local previous = ac.buttons[ac.selectedButtonIndex];
    if previous then previous:UnlockHighlight() end
    ac.selectedButtonIndex = index;
    local selected = ac.buttons[index];
    if selected then
        selected:LockHighlight();
        ac.AddButton:Enable();
        local top = (index - 1) * ac.rowHeight;
        local scroll = ac.Scrollbar:GetValue();
        if top < scroll then
            ac.Scrollbar:SetValue(top);
        elseif top + ac.rowHeight > scroll + ac.Frame:GetHeight() then
            ac.Scrollbar:SetValue(top + ac.rowHeight - ac.Frame:GetHeight());
        end
    else
        ac.AddButton:Disable();
    end
end

local function addSelected()
    local ac = LBIS.AutoComplete;
    local selected = ac.buttons[ac.selectedButtonIndex];
    if not selected then return end
    ac.SelectFunc(selected.ItemId);
    ac.SearchBox:SetText("");
    ac:Clear();
end

local function createButton(index)
    local ac = LBIS.AutoComplete;
    local button = CreateFrame("Button", nil, ac.Content);
    button:SetHeight(ac.rowHeight);
    button:SetPoint("TOPLEFT", ac.Content, "TOPLEFT", 5, -(index - 1) * ac.rowHeight);
    button:SetPoint("TOPRIGHT", ac.Content, "TOPRIGHT", -5, -(index - 1) * ac.rowHeight);
    button:SetNormalFontObject("GameFontNormal");
    button:SetHighlightFontObject("GameFontHighlight");
    button:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestLogTitleHighlight");
    local label = button:CreateFontString(nil, "OVERLAY", "GameFontNormal");
    label:SetPoint("LEFT", button, "LEFT", 0, 0);
    label:SetPoint("RIGHT", button, "RIGHT", 0, 0);
    label:SetJustifyH("LEFT");
    label:SetWordWrap(false);
    button:SetFontString(label);
    button:SetScript("OnClick", function() selectButton(index) end);
    button:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT");
        GameTooltip:SetItemByID(self.ItemId);
        GameTooltip:Show();
    end);
    button:SetScript("OnLeave", function() GameTooltip:Hide() end);
    return button;
end

function LBIS.AutoComplete:Clear()
    for index = 1, self.buttonCount do
        local button = self.buttons[index];
        if GameTooltip:IsOwned(button) then GameTooltip:Hide() end
        button:Hide();
    end
    self.buttonCount = 0;
    selectButton(0);
    self.Scrollbar:SetMinMaxValues(0, 0);
    self.Scrollbar:SetValue(0);
    self.Scrollbar:Disable();
    self.Content:SetHeight(1);
    self.Status:SetText(LBIS.UIText.SearchHint);
    self.Status:Show();
end

function LBIS.AutoComplete:ShowSearching()
    self:Clear();
    self.Status:SetText(LBIS.UIText.Searching);
end

function LBIS.AutoComplete:Add(item)
    self.buttonCount = self.buttonCount + 1;
    local index = self.buttonCount;
    if not self.buttons[index] then self.buttons[index] = createButton(index) end
    local button = self.buttons[index];
    button.ItemId = item.Id;
    button:SetText(item.Link or item.Name);
    button:Show();
end

function LBIS.AutoComplete:FinishSearch()
    local height = self.buttonCount * self.rowHeight;
    local maxScroll = math.max(0, height - self.Frame:GetHeight());
    self.Content:SetHeight(math.max(1, height));
    self.Scrollbar:SetMinMaxValues(0, maxScroll);
    self.Scrollbar:SetValue(0);
    if maxScroll > 0 then self.Scrollbar:Enable() else self.Scrollbar:Disable() end
    if self.buttonCount == 0 then
        self.Status:SetText(LBIS.UIText.NoSearchResults);
        self.Status:Show();
    else
        self.Status:Hide();
        selectButton(1);
    end
end

function LBIS.AutoComplete:HandleKeyDown(key)
    local ac = LBIS.AutoComplete;
    if key == "ENTER" then
        addSelected();
    elseif key == "ESCAPE" then
        self:ClearFocus();
    elseif (key == "TAB" or key == "UP" or key == "DOWN") and ac.buttonCount > 0 then
        local backwards = key == "UP" or (key == "TAB" and IsShiftKeyDown());
        local index = ac.selectedButtonIndex + (backwards and -1 or 1);
        if index < 1 then index = ac.buttonCount end
        if index > ac.buttonCount then index = 1 end
        selectButton(index);
    end
end

function LBIS.AutoComplete:Create(parent, searchBox, selectFunc)
    local scrollframe = CreateFrame("ScrollFrame", nil, parent, "InsetFrameTemplate");
    scrollframe:SetPoint("TOPLEFT", parent, "TOPLEFT", 15, -135);
    scrollframe:SetPoint("BOTTOMLEFT", parent, "BOTTOMLEFT", 15, 55);
    scrollframe:SetWidth(260);
    scrollframe:EnableMouse(true);
    scrollframe:EnableMouseWheel(true);

    local scrollbar = CreateFrame("Slider", nil, scrollframe, "UIPanelScrollBarTemplate");
    scrollbar:SetPoint("TOPRIGHT", scrollframe, "TOPRIGHT", -4, -18);
    scrollbar:SetPoint("BOTTOMRIGHT", scrollframe, "BOTTOMRIGHT", -4, 18);
    scrollbar:SetWidth(12);
    scrollbar:SetMinMaxValues(0, 0);
    scrollbar:SetValueStep(25);
    scrollbar:SetScript("OnValueChanged", function(self, value)
        self:GetParent():SetVerticalScroll(value);
    end);
    scrollframe:SetScript("OnMouseWheel", function(_, delta)
        if not scrollbar:IsEnabled() then return end
        local minimum, maximum = scrollbar:GetMinMaxValues();
        scrollbar:SetValue(math.max(minimum, math.min(maximum, scrollbar:GetValue() - delta * 25)));
    end);

    local content = CreateFrame("Frame", nil, scrollframe);
    content:SetSize(230, 1);
    scrollframe:SetScrollChild(content);
    local status = scrollframe:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall");
    status:SetPoint("TOPLEFT", scrollframe, "TOPLEFT", 10, -10);
    status:SetPoint("TOPRIGHT", scrollframe, "TOPRIGHT", -20, -10);
    status:SetJustifyH("LEFT");
    status:SetWordWrap(true);

    local addButton = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate");
    addButton:SetSize(100, 24);
    addButton:SetPoint("BOTTOMLEFT", parent, "BOTTOMLEFT", 15, 20);
    addButton:SetText(LBIS.UIText.Add);
    addButton:SetScript("OnClick", addSelected);

    self.Frame, self.Scrollbar, self.Content = scrollframe, scrollbar, content;
    self.Status, self.AddButton, self.SearchBox = status, addButton, searchBox;
    self.SelectFunc, self.buttons, self.buttonCount, self.selectedButtonIndex = selectFunc, {}, 0, 0;
    self.rowHeight = 24;
    self:Clear();
end
