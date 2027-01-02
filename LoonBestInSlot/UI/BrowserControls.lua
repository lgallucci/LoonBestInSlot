function LBIS.BrowserWindow:RefreshCustomSpecButton()
    if self.RefreshSpecActions then self:RefreshSpecActions() end
    local button = self.Window and self.Window.DeleteCustomSpecButton;
    if not button then return end
    local spec = LBIS.ClassSpec[LBIS:GetSpecId(LBISSettings.SelectedSpec)];
    if LBISSettings.OpenTab == "CustomEditList" and spec and spec.Custom then
        button:Show();
    else
        button:Hide();
    end
end

StaticPopupDialogs["LBIS_CREATE_CUSTOM_SPEC"] = {
    text = LBIS.UIText.CreateCustomSpecPrompt,
    button1 = "Create",
    button2 = "Cancel",
    hasEditBox = true,
    maxLetters = 40,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    OnShow = function(self)
        self.EditBox:SetText("");
        self.EditBox:SetFocus();
    end,
    OnAccept = function(self, class)
        local specName = strtrim(self.EditBox:GetText());
        if specName == "" then
            LBIS:Error(LBIS.UIText.ChooseSpecName);
        elseif LBIS:GetSpecId(class..": "..specName) then
            LBIS.BrowserWindow.CreateCustomSpecCallback(class, specName);
        else
            StaticPopup_Show("LBIS_CREATE_CUSTOM_SPEC_GEAR_SET", class..": "..specName, nil, {
                class = class, spec = specName
            });
        end
    end,
};

StaticPopupDialogs["LBIS_RENAME_SPEC"] = {
    text = LBIS.UIText.RenameSpecPrompt,
    button1 = LBIS.UIText.Rename,
    button2 = LBIS.UIText.Cancel,
    hasEditBox = true,
    maxLetters = 40,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    OnShow = function(self, data)
        self.EditBox:SetText(data.spec.Spec);
        self.EditBox:SetFocus();
        self.EditBox:HighlightText();
    end,
    OnAccept = function(self, data)
        if LBISSettings.OpenTab ~= "CustomEditList" or LBIS:GetSpecId(LBISSettings.SelectedSpec) ~= data.specId
            or LBIS.ClassSpec[data.specId] ~= data.spec then
            LBIS:Error(LBIS.UIText.SelectedSpecChanged);
        else
            LBIS.BrowserWindow:RenameSpec(data.specId, self.EditBox:GetText());
        end
    end,
};

StaticPopupDialogs["LBIS_CREATE_CUSTOM_SPEC_GEAR_SET"] = {
    text = LBIS.UIText.CreateSpecGearSetPrompt,
    button1 = LBIS.UIText.Create,
    button2 = LBIS.UIText.Cancel,
    hasEditBox = true,
    maxLetters = 40,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    OnShow = function(self)
        self.EditBox:SetText("");
        self.EditBox:SetFocus();
    end,
    OnAccept = function(self, data)
        LBIS.BrowserWindow.CreateCustomSpecCallback(data.class, data.spec, self.EditBox:GetText());
    end,
};

StaticPopupDialogs["LBIS_DELETE_CUSTOM_SPEC"] = {
    text = LBIS.UIText.DeleteCustomSpecPrompt,
    button1 = LBIS.UIText.Delete,
    button2 = LBIS.UIText.Cancel,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    OnAccept = function(self, specId)
        LBIS.BrowserWindow:DeleteCustomSpec(specId);
    end,
};

StaticPopupDialogs["LBIS_CREATE_GEAR_SET"] = {
    text = LBIS.UIText.CreateGearSetPrompt,
    button1 = LBIS.UIText.Create,
    button2 = LBIS.UIText.Cancel,
    hasEditBox = true,
    maxLetters = 40,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    OnShow = function(self)
        self.EditBox:SetText("");
        self.EditBox:SetFocus();
    end,
    OnAccept = function(self, specId)
        if LBISSettings.OpenTab ~= "CustomEditList" or LBIS:GetSpecId(LBISSettings.SelectedSpec) ~= specId then
            LBIS:Error(LBIS.UIText.SelectedSpecChanged);
        elseif LBIS.GearSets:CreateGearSet(specId, self.EditBox:GetText()) then
            LBIS:RefreshSettings();
            LBIS.BrowserWindow:RefreshItems();
        end
    end,
};

StaticPopupDialogs["LBIS_RENAME_GEAR_SET"] = {
    text = LBIS.UIText.RenameGearSetPrompt,
    button1 = LBIS.UIText.Rename,
    button2 = LBIS.UIText.Cancel,
    hasEditBox = true,
    maxLetters = 40,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    OnShow = function(self, data)
        self.EditBox:SetText(data.name);
        self.EditBox:SetFocus();
        self.EditBox:HighlightText();
    end,
    OnAccept = function(self, data)
        if LBISSettings.OpenTab ~= "CustomEditList" or LBIS:GetSpecId(LBISSettings.SelectedSpec) ~= data.specId
            or LBISSettings.SelectedEditGearSet ~= data.name
            or LBIS.GearSets:GetGearSets(data.specId) ~= data.sets or data.sets[data.name] ~= data.set then
            LBIS:Error(LBIS.UIText.SelectedSpecChanged);
        elseif LBIS.GearSets:RenameGearSet(data.specId, data.name, self.EditBox:GetText()) then
            LBIS:RefreshSettings();
            LBIS.BrowserWindow:RefreshItems();
        end
    end,
};

StaticPopupDialogs["LBIS_DELETE_GEAR_SET"] = {
    text = LBIS.UIText.DeleteGearSetPrompt,
    button1 = LBIS.UIText.Delete,
    button2 = LBIS.UIText.Cancel,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    OnAccept = function(self, data)
        if LBISSettings.OpenTab ~= "CustomEditList" or LBIS:GetSpecId(LBISSettings.SelectedSpec) ~= data.specId
            or LBISSettings.SelectedEditGearSet ~= data.name
            or LBIS.GearSets:GetGearSets(data.specId) ~= data.sets then
            LBIS:Error(LBIS.UIText.SelectedSpecChanged);
        elseif LBIS.GearSets:DeleteGearSet(data.specId, data.name) then
            LBIS:RefreshSettings();
            LBIS.BrowserWindow:RefreshItems();
        end
    end,
};

local getSpecList = function()
    local classes = {};
    local classList = {};
    local selectedSource = LBISSettings.SelectedGuideSource or LBIS.L["All"];
    for specId, spec in pairs(LBIS.ClassSpec) do
        if selectedSource == LBIS.L["All"]
            or (selectedSource == LBIS.L["Imported"] and not spec.Custom)
            or (selectedSource == LBIS.L["Custom"] and spec.Custom) then

        if not classes[spec.Class] then
            classes[spec.Class] = { name = spec.Class, items = {} };
            table.insert(classList, classes[spec.Class]);
        end
        table.insert(classes[spec.Class].items, { text = strlen(spec.Spec) > 0 and spec.Spec or spec.Class, value = spec.Name });
        end
    end

    table.sort(classList, function(a, b) return a.name < b.name end);
    for _, class in ipairs(classList) do
        table.sort(class.items, function(a, b) return a.text < b.text end);
    end
    return classList;
end

local function getZoneItems()
    -- Ordered by dungeon level, highest first.
    local dungeons = {
        LBIS.Z["The Shaper's Terrace"],
        LBIS.Z["Scholomance"],
        LBIS.Z["Stratholme"],
        LBIS.Z["Blackmaw Hold"],
        LBIS.Z["Dire Maul"],
        LBIS.Z["Blackrock Spire"],
        LBIS.Z["Blackrock Depths"],
        LBIS.Z["Alcaz Prison"],
        LBIS.Z["The Temple of Atal'Hakkar"],
        LBIS.Z["Maraudon"],
        LBIS.Z["Zul'Farrak"],
        LBIS.Z["Krol'dok Stronghold"],
        LBIS.Z["Uldaman"],
        LBIS.Z["Razorfen Downs"],
        LBIS.Z["The Drowned City"],
        LBIS.Z["Scarlet Monastery"],
        LBIS.Z["City of Dalaran"],
        LBIS.Z["Excavation Site: Wetlands"],
        LBIS.Z["Razorfen Kraul"],
        LBIS.Z["Gnomeregan"],
        LBIS.Z["The Stockade"],
        LBIS.Z["Blackfathom Deeps"],
        LBIS.Z["Shadowfang Keep"],
        LBIS.Z["Wailing Caverns"],
        LBIS.Z["The Deadmines"],
        LBIS.Z["Ruins of Lordaeron"],
        LBIS.Z["The Hall of Thanes"],
        LBIS.Z["Ragefire Chasm"],
    };

    return {
        LBIS.L["All"],
        LBIS.Z["Hyjal Summit"],
        LBIS.Z["Barrow Deeps"],
        LBIS.Z["Onyxia's Lair"],
        { name = LBIS.UIText.Dungeons, items = dungeons },
    };
end

local filterColors = {
    normal = { background = { .13, .12, .10, .95 }, border = { .43, .37, .28, 1 } },
    hover = { background = { .22, .19, .15, .95 }, border = { .65, .53, .38, 1 } },
    selected = { background = { .30, .23, .14, .95 }, border = { .75, .58, .34, 1 } },
};

local function styleHeaderLabel(label)
    label:SetTextColor(.85, .78, .67);
end

local function createFilterButton(parent)
    local button = CreateFrame("Button", nil, parent, "BackdropTemplate");
    button:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8X8",
        edgeFile = "Interface\\Buttons\\WHITE8X8",
        edgeSize = 1,
    });
    local text = button:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall");
    text:SetPoint("CENTER");
    button:SetFontString(text);
    button.Hovered = false;
    local function updateAppearance(self)
        local colors = self.Selected and filterColors.selected or self.Hovered and filterColors.hover or filterColors.normal;
        local bg, edge = colors.background, colors.border;
        self:SetBackdropColor(bg[1], bg[2], bg[3], bg[4]);
        self:SetBackdropBorderColor(edge[1], edge[2], edge[3], edge[4]);
    end
    function button:SetSelected(selected)
        self.Selected = selected;
        updateAppearance(self);
    end
    button:SetScript("OnEnter", function(self) self.Hovered = true; updateAppearance(self) end);
    button:SetScript("OnLeave", function(self) self.Hovered = false; updateAppearance(self) end);
    button:SetSelected(false);
    return button;
end

local function styleFilterDropdown(dropdown)
    styleHeaderLabel(dropdown.Label);
    local function hideNativeArt(self)
        self.Background:Hide();
        self.Arrow:Hide();
    end
    hideNativeArt(dropdown);
    dropdown:HookScript("OnShow", hideNativeArt);
    dropdown:HookScript("OnSizeChanged", hideNativeArt);

    local border = dropdown:CreateTexture(nil, "BACKGROUND", nil, 0);
    border:SetPoint("TOPLEFT", dropdown, "TOPLEFT", 0, -2);
    border:SetPoint("BOTTOMRIGHT", dropdown, "BOTTOMRIGHT", 0, 2);
    local background = dropdown:CreateTexture(nil, "BACKGROUND", nil, 1);
    background:SetPoint("TOPLEFT", border, "TOPLEFT", 1, -1);
    background:SetPoint("BOTTOMRIGHT", border, "BOTTOMRIGHT", -1, 1);
    local function setAppearance(colors)
        local bg, edge = colors.background, colors.border;
        background:SetColorTexture(bg[1], bg[2], bg[3], bg[4]);
        border:SetColorTexture(edge[1], edge[2], edge[3], edge[4]);
    end
    setAppearance(filterColors.normal);
    dropdown:HookScript("OnEnter", function() setAppearance(filterColors.hover) end);
    dropdown:HookScript("OnLeave", function() setAppearance(filterColors.normal) end);

    dropdown.Text:ClearAllPoints();
    dropdown.Text:SetPoint("LEFT", dropdown, "LEFT", 8, 0);
    dropdown.Text:SetPoint("RIGHT", dropdown, "RIGHT", -20, 0);
    dropdown.Text:SetJustifyH("LEFT");
    for _, segment in ipairs({ { -14, 2, -10, -2 }, { -10, -2, -6, 2 } }) do
        local line = dropdown:CreateLine(nil, "OVERLAY");
        line:SetColorTexture(.85, .78, .67, 1);
        line:SetThickness(1);
        line:SetStartPoint("RIGHT", segment[1], segment[2]);
        line:SetEndPoint("RIGHT", segment[3], segment[4]);
    end
end

local function bindSelectionTooltip(dropdown, getSelection)
    dropdown:HookScript("OnEnter", function(self)
        local selected = getSelection();
        if selected and selected ~= "" then
            GameTooltip:SetOwner(self, "ANCHOR_TOP");
            GameTooltip:SetText(selected, 1, 1, 1, 1, true);
            GameTooltip:Show();
        end
    end);
    dropdown:HookScript("OnLeave", function(self)
        if GameTooltip:IsOwned(self) then GameTooltip:Hide() end
    end);
end

local function layoutFilters(window, scrollframe, topLine, deleteButton)
    local itemTab = LBISSettings.OpenTab == "ItemList";
    local editing = LBISSettings.OpenTab == "CustomEditList";
    local expanded = itemTab and window.AdvancedFiltersExpanded;
    local firstRow = expanded and -34 or -36;

    local all = LBIS.L["All"];
    local active = LBISSettings.SelectedRank == "BIS" and 1 or 0;
    if LBISSettings.SelectedSourceType and LBISSettings.SelectedSourceType ~= all then active = active + 1 end
    if LBISSettings.SelectedImportSource and LBISSettings.SelectedImportSource ~= "Loon" then active = active + 1 end
    if LBISSettings.SelectedZone and LBISSettings.SelectedZone ~= all then active = active + 1 end
    local count = active > 0 and (" ("..active..")") or "";
    window.FiltersButton:SetText(LBIS.UIText.Filters..count..(expanded and " -" or " +"));
    window.FiltersButton:SetSelected(expanded);
    local specLabelWidth = window.SpecDropDown.Label:GetStringWidth();
    local rankLabelWidth = window.RankFilter.Label:GetStringWidth();
    local alignFirstInputs = math.abs(specLabelWidth - rankLabelWidth) <= 24;
    local firstColumnLabelWidth = alignFirstInputs and math.max(specLabelWidth, rankLabelWidth) or specLabelWidth;
    if itemTab then
        window.FiltersButton:Show();
        window.GearSetDropDown:SetWidth(100);
        window.SlotDropDown:SetWidth(90);
        local labels = firstColumnLabelWidth + window.GearSetDropDown.Label:GetStringWidth()
            + window.SlotDropDown.Label:GetStringWidth();
        local available = scrollframe:GetWidth() - 15 - labels - 15 - 18
            - window.GearSetDropDown:GetWidth() - window.SlotDropDown:GetWidth()
            - window.FiltersButton:GetWidth() - 5;
        window.SpecDropDown:SetWidth(math.max(165, math.min(230, available)));
    else
        window.FiltersButton:Hide();
        window.SpecDropDown:SetWidth(230);
        window.GearSetDropDown:SetWidth(120);
        window.SlotDropDown:SetWidth(105);
    end

    local function place(dropdown, left, top, gap)
        local x = left + dropdown.Label:GetStringWidth() + 5;
        dropdown:ClearAllPoints();
        dropdown:SetPoint("TOPLEFT", window, x, top);
        return x + dropdown:GetWidth() + (gap or 12);
    end

    local specLeft = 15 + (itemTab and firstColumnLabelWidth - specLabelWidth or 0);
    local nextX = place(window.SpecDropDown, specLeft, firstRow, itemTab and 6 or 12);

    if editing then
        nextX = place(window.GearSetDropDown, nextX, firstRow);
        deleteButton:ClearAllPoints();
        deleteButton:SetPoint("TOPLEFT", window, nextX, firstRow - 2);
    elseif itemTab then
        nextX = place(window.GearSetDropDown, nextX, firstRow, 6);
        nextX = place(window.SlotDropDown, nextX, firstRow, 6);
        window.FiltersButton:ClearAllPoints();
        window.FiltersButton:SetPoint("TOPLEFT", window, scrollframe:GetWidth() - 5 - window.FiltersButton:GetWidth(),
            firstRow - 2);
    else
        nextX = place(window.SlotDropDown, nextX, firstRow);
        place(window.GearSetDropDown, nextX, firstRow);
    end

    local rankLeft = 15 + (alignFirstInputs and firstColumnLabelWidth - rankLabelWidth or 0);
    nextX = place(window.RankFilter, rankLeft, -64, 6);
    nextX = place(window.SourceDropDown, nextX, -62, 6);
    nextX = place(window.ImportSourceDropDown, nextX, -62, 6);
    local clearX = scrollframe:GetWidth() - 5 - window.ClearFiltersButton:GetWidth();
    local zoneWidth = clearX - nextX - window.RaidDropDown.Label:GetStringWidth() - 17;
    window.RaidDropDown:SetWidth(math.max(80, math.min(220, zoneWidth)));
    place(window.RaidDropDown, nextX, -62);
    window.ClearFiltersButton:ClearAllPoints();
    window.ClearFiltersButton:SetPoint("TOPLEFT", window, clearX, -64);
    for _, control in ipairs({ window.RankFilter, window.SourceDropDown, window.ImportSourceDropDown, window.RaidDropDown, window.ClearFiltersButton }) do
        if expanded then control:Show() else control:Hide() end
    end
    window.RankFilter:SetSelectedValue(LBISSettings.SelectedRank);
    window.ImportSourceDropDown:SetSelectedValue(LBISSettings.SelectedImportSource or "Loon");

    local lineTop = expanded and -92 or -75;
    topLine:SetStartPoint("TOPLEFT", 10, lineTop);
    topLine:SetEndPoint("TOPRIGHT", -25, lineTop);
    local headers = window.ColumnHeaders;
    headers:ClearAllPoints();
    headers:SetPoint("TOPLEFT", window, 10, lineTop - 1);
    headers:SetPoint("TOPRIGHT", window, -25, lineTop - 1);
    if editing then
        headers.Slot:Show();
        headers.Item:Hide();
        headers.Source:Hide();
        headers.Status:Hide();
    else
        headers.Item:Show();
        headers.Source:Show();
        headers.Item:SetText(itemTab and LBIS.UIText.Items or LBIS.UIText.Enchants);
        headers.Item:ClearAllPoints();
        headers.Source:ClearAllPoints();
        if itemTab then
            headers.Slot:Show();
            headers.Item:SetPoint("TOPLEFT", 100, -1);
            headers.Source:SetPoint("TOPLEFT", headers, scrollframe:GetWidth() * .5, -1);
            headers.Status:Show();
        else
            headers.Slot:Show();
            headers.Item:SetPoint("TOPLEFT", 100, -1);
            headers.Source:SetPoint("TOPLEFT", headers, scrollframe:GetWidth() * .6, -1);
            headers.Status:Hide();
        end
    end
    for _, position in ipairs(headers.EditPositions) do
        if editing then position:Show() else position:Hide() end
    end
    headers:Show();
    scrollframe:ClearAllPoints();
    scrollframe:SetPoint("TOPLEFT", 10, lineTop - 16);
    scrollframe:SetPoint("BOTTOMRIGHT", -25, 10);
end

function LBIS.BrowserWindow:CreateControls(window, scrollframe, topLine, ensureSpecCache)
    window.AdvancedFiltersExpanded = false;
    local headers = CreateFrame("Frame", nil, window);
    headers:SetHeight(15);
    headers.Slot = headers:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall");
    headers.Slot:SetPoint("TOPLEFT", 6, -1);
    headers.Slot:SetText(LBIS.UIText.SlotLabel);
    headers.Item = headers:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall");
    headers.Source = headers:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall");
    headers.Source:SetText(LBIS.UIText.SourceLabel);
    headers.Status = headers:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall");
    headers.Status:SetPoint("TOPRIGHT", -2, -1);
    headers.Status:SetText(LBIS.UIText.StatusHeader);
    for _, label in ipairs({ headers.Slot, headers.Item, headers.Source, headers.Status }) do
        styleHeaderLabel(label);
    end
    headers.EditPositions = {};
    for index = 1, 6 do
        local position = headers:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall");
        styleHeaderLabel(position);
        position:SetText(tostring(index));
        position:SetPoint("TOP", headers, "TOPLEFT", LBIS.CustomEditList:GetItemColumnX(index) + 16, -1);
        position:Hide();
        headers.EditPositions[index] = position;
    end
    window.ColumnHeaders = headers;

    local function selectSpec(name)
        if LBISSettings.SelectedSpec ~= name then
            LBISSettings.SelectedGearSet = LBIS.L["All"];
        end
        LBISSettings.SelectedSpec = name;
    end

    local specList = getSpecList();
    local getCreateSpecClasses = function()
        local classes = {};
        local seen = {};
        for _, spec in pairs(LBIS.ClassSpec) do
            if spec.Class and not seen[spec.Class] then
                seen[spec.Class] = true;
                table.insert(classes, {
                    text = spec.Class,
                    func = function()
                        StaticPopup_Show("LBIS_CREATE_CUSTOM_SPEC", spec.Class, nil, spec.Class);
                    end
                });
            end
        end
        table.sort(classes, function(a, b) return a.text < b.text end);
        return classes;
    end
    local createSpecClasses = {};
    for _, class in ipairs(getCreateSpecClasses()) do
        local className = class.text;
        table.insert(createSpecClasses, {
            text = className,
            func = function()
                StaticPopup_Show("LBIS_CREATE_CUSTOM_SPEC", className, nil, className);
            end
        });
    end

    local createSpecAction = { text = LBIS.UIText.CreateCustomSpec, items = createSpecClasses };
    local renameSpecAction = {
        text = LBIS.UIText.RenameSpec,
        func = function()
            local specId = LBIS:GetSpecId(LBISSettings.SelectedSpec);
            local spec = specId and LBIS.ClassSpec[specId];
            if spec then
                StaticPopup_Show("LBIS_RENAME_SPEC", spec.Name, nil, { specId = specId, spec = spec });
            else
                LBIS:Error(LBIS.UIText.SelectSpecFirst);
            end
        end,
    };
    local spec_opts = {
        ['name']='spec',
        ['parent']=window,
        ['title']=LBIS.UIText.SpecLabel,
        ['items']= specList,
        ['actionItems']= { createSpecAction },
        ['defaultVal']=LBISSettings.SelectedSpec,
        ['changeFunc']=function(dropdown_frame, dropdown_val)
            selectSpec(dropdown_val);
            LBIS.BrowserWindow:RefreshItems();
        end
    }
    window.SpecDropDown = LBIS:CreateDropdown(spec_opts, 230);
    styleFilterDropdown(window.SpecDropDown);
    bindSelectionTooltip(window.SpecDropDown, function() return LBISSettings.SelectedSpec end);

    function LBIS.BrowserWindow:RefreshSpecList()
        spec_opts.items = getSpecList();
        spec_opts.actionItems = {
            { text = LBIS.UIText.CreateCustomSpec, items = getCreateSpecClasses() }
        };
        local selected = LBISSettings.SelectedSpec;
        local found = false;
        for _, class in ipairs(spec_opts.items) do
            for _, item in ipairs(class.items) do
                if item.value == selected then found = true end
            end
        end
        if not found then
            selected = spec_opts.items[1] and spec_opts.items[1].items[1]
                and spec_opts.items[1].items[1].value or "";
            selectSpec(selected);
        end
        window.SpecDropDown:SetSelectedValue(selected);
    end

    function LBIS.BrowserWindow:RefreshSpecActions()
        local specId = LBIS:GetSpecId(LBISSettings.SelectedSpec);
        spec_opts.actionItems = {
            { text = LBIS.UIText.CreateCustomSpec, items = getCreateSpecClasses() }
        };
        if LBISSettings.OpenTab == "CustomEditList" and specId and LBIS.ClassSpec[specId] then
            table.insert(spec_opts.actionItems, renameSpecAction);
        end
    end

    function LBIS.BrowserWindow:RenameSpec(specId, name)
        local renamedId = LBIS:RenameOrCopySpec(specId, name);
        if not renamedId then return end
        local spec = LBIS.ClassSpec[renamedId];
        ensureSpecCache(spec.Name);
        self:RefreshSpecList();
        window.SpecDropDown:SetSelectedValue(spec.Name);
        self:RefreshItems();
    end

    LBIS.BrowserWindow.CreateCustomSpecCallback = function(class, specName, gearSetName)
        local existing = LBIS:GetSpecId(class..": "..specName);
        local specId = LBIS:RegisterCustomSpec(class, specName, gearSetName);
        if specId == nil then
            return;
        end
        if not existing then
            LBISSettings.SelectedEditGearSet = strtrim(gearSetName);
            LBIS:RefreshSettings();
        end
        local spec = LBIS.ClassSpec[specId];
        ensureSpecCache(spec.Name);
        selectSpec(spec.Name);
        spec_opts.items = getSpecList();
        window.SpecDropDown:SetSelectedValue(spec.Name);
        LBIS.BrowserWindow:RefreshItems();
    end

    local deleteButton = createFilterButton(window);
    deleteButton:SetSize(150, 20);
    deleteButton:SetText(LBIS.UIText.DeleteCustomSpec);
    deleteButton:SetScript("OnClick", function()
        local specId = LBIS:GetSpecId(LBISSettings.SelectedSpec);
        local spec = LBIS.ClassSpec[specId];
        if spec and spec.Custom then
            StaticPopup_Show("LBIS_DELETE_CUSTOM_SPEC", spec.Name, nil, specId);
        end
    end);
    deleteButton:Hide();
    window.DeleteCustomSpecButton = deleteButton;

    function LBIS.BrowserWindow:DeleteCustomSpec(specId)
        local spec = LBIS.ClassSpec[specId];
        if not spec or not spec.Custom then return end
        local specName, class = spec.Name, spec.Class;
        LBIS:DeleteCustomSpec(specId);
        LBIS.GearSets:ClearDraft(specId);
        LBIS:RefreshSettings();
        spec_opts.items = getSpecList();
        if LBISSettings.SelectedSpec == specName and not LBIS.ClassSpec[specId] then
            local replacement;
            for _, group in ipairs(spec_opts.items) do
                if group.name == class and #group.items > 0 then
                    replacement = group.items[1].value;
                    break;
                end
            end
            selectSpec(replacement or "");
            window.SpecDropDown:SetSelectedValue(LBISSettings.SelectedSpec);
        end
        self:RefreshItems();
    end

    local slot_opts = {
        ['name']='slot',
        ['parent']=window,
        ['title']=LBIS.UIText.SlotLabel,
        ['items']= { LBIS.L["All"], LBIS.L["Head"], LBIS.L["Shoulder"], LBIS.L["Back"], LBIS.L["Chest"], LBIS.L["Wrist"], 
            LBIS.L["Hands"], LBIS.L["Waist"], LBIS.L["Legs"], LBIS.L["Feet"], LBIS.L["Neck"], LBIS.L["Ring"], LBIS.L["Trinket"], 
            LBIS.L["Main Hand"], LBIS.L["Off Hand"], LBIS.L["Ranged"] },        
        ['defaultVal']=LBISSettings.SelectedSlot,
        ['changeFunc']=function(dropdown_frame, dropdown_val)
            LBISSettings.SelectedSlot = dropdown_val;
            LBIS.BrowserWindow:RefreshItems()
        end
    }
    window.SlotDropDown = LBIS:CreateDropdown(slot_opts, 95);
    styleFilterDropdown(window.SlotDropDown);
    bindSelectionTooltip(window.SlotDropDown, function() return LBISSettings.SelectedSlot end);

    local gearset_opts = {
        ['name']='gearset',
        ['parent']=window,
        ['title']=LBIS.UIText.GearSetLabel,
        ['items']= { LBIS.L["All"] },
        ['defaultVal']=LBISSettings.SelectedGearSet,
        ['changeFunc']=function(dropdown_frame, dropdown_val)
            if LBISSettings.OpenTab == "CustomEditList" then
                LBISSettings.SelectedEditGearSet = dropdown_val;
            else
                LBISSettings.SelectedGearSet = dropdown_val;
            end
            LBIS.BrowserWindow:RefreshItems();
        end
    }
    window.GearSetDropDown = LBIS:CreateDropdown(gearset_opts, 105);
    styleFilterDropdown(window.GearSetDropDown);
    bindSelectionTooltip(window.GearSetDropDown, function()
        local selected = LBISSettings.SelectedGearSet;
        if LBISSettings.OpenTab == "CustomEditList" then selected = LBISSettings.SelectedEditGearSet end
        return selected;
    end);

    local gearSetActions = {
        {
            text = LBIS.UIText.CreateGearSet,
            func = function()
                local specId = LBIS:GetSpecId(LBISSettings.SelectedSpec);
                if specId then
                    StaticPopup_Show("LBIS_CREATE_GEAR_SET", nil, nil, specId);
                else
                    LBIS:Error(LBIS.UIText.SelectSpecFirst);
                end
            end
        },
        {
            text = LBIS.UIText.RenameGearSet,
            func = function()
                local specId, name = LBIS:GetSpecId(LBISSettings.SelectedSpec), LBISSettings.SelectedEditGearSet;
                local sets = specId and LBIS.GearSets:GetGearSets(specId);
                if sets and name and sets[name] then
                    StaticPopup_Show("LBIS_RENAME_GEAR_SET", name, nil, {
                        specId = specId, name = name, sets = sets, set = sets[name]
                    });
                else
                    LBIS:Error(LBIS.UIText.SelectGearSetFirst);
                end
            end
        },
        {
            text = LBIS.UIText.DeleteGearSet,
            func = function()
                local specId, name = LBIS:GetSpecId(LBISSettings.SelectedSpec), LBISSettings.SelectedEditGearSet;
                if specId and name then
                    StaticPopup_Show("LBIS_DELETE_GEAR_SET", name, nil, {
                        specId = specId, name = name, sets = LBIS.GearSets:GetGearSets(specId)
                    });
                else
                    LBIS:Error(LBIS.UIText.SelectGearSetFirst);
                end
            end
        }
    };

    function LBIS.BrowserWindow:RefreshGearSetDropdown()
        local specId = LBIS:GetSpecId(LBISSettings.SelectedSpec);
        local editing = LBISSettings.OpenTab == "CustomEditList";
        local source = LBISSettings.SelectedGuideSource or LBIS.L["All"];
        local spec = specId and LBIS.ClassSpec[specId];
        local sets;
        if editing then
            sets = LBIS.GearSets:GetGearSets(specId);
        elseif source == LBIS.L["Imported"] then
            sets = LBIS:GetImportedGuideGearSets(specId);
        elseif source == LBIS.L["Custom"] then
            sets = spec and spec.Custom and LBIS.GearSets:GetGearSets(specId) or {};
        else
            sets = editing and LBIS.GearSets:GetGearSets(specId) or LBIS:GetGuideGearSets(specId);
        end
        local names = {};
        for name in pairs(sets) do table.insert(names, name) end
        table.sort(names);
        gearset_opts.items = names;
        gearset_opts.actionItems = editing and gearSetActions or nil;
        local selected;
        if editing then
            selected = LBISSettings.SelectedEditGearSet;
            if not sets[selected] then selected = names[1] end
            LBISSettings.SelectedEditGearSet = selected;
        else
            table.insert(names, 1, LBIS.L["All"]);
            selected = LBISSettings.SelectedGearSet;
            if selected ~= LBIS.L["All"] and not sets[selected] then selected = LBIS.L["All"] end
            LBISSettings.SelectedGearSet = selected;
        end
        window.GearSetDropDown:SetSelectedValue(selected or "");
    end

    local rankFilter = CreateFrame("Frame", nil, window);
    rankFilter:SetHeight(20);
    rankFilter.Label = rankFilter:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall");
    styleHeaderLabel(rankFilter.Label);
    rankFilter.Label:SetText(LBIS.UIText.RankLabel);
    rankFilter.Label:SetPoint("RIGHT", rankFilter, "LEFT", -5, 0);
    rankFilter.Buttons = {};
    local rankWidth = 0;
    for _, value in ipairs({ LBIS.L["All"], "BIS" }) do
        local rank = value;
        local button = createFilterButton(rankFilter);
        button:SetSize(120, 20);
        button:SetText(rank);
        button:SetWidth(math.max(38, button:GetFontString():GetStringWidth() + 16));
        button:SetPoint("TOPLEFT", rankFilter, "TOPLEFT", rankWidth, 0);
        button:SetScript("OnClick", function()
            LBISSettings.SelectedRank = rank;
            rankFilter:SetSelectedValue(rank);
            LBIS.BrowserWindow:RefreshItems();
        end);
        rankFilter.Buttons[rank] = button;
        rankWidth = rankWidth + button:GetWidth();
    end
    rankFilter:SetWidth(rankWidth);
    function rankFilter:SetSelectedValue(value)
        for rank, button in pairs(self.Buttons) do
            local selected = rank == (value == "BIS" and "BIS" or LBIS.L["All"]);
            button:SetSelected(selected);
        end
    end
    window.RankFilter = rankFilter;

    local source_opts = {
        ['name']='source',
        ['parent']=window,
        ['title']=LBIS.UIText.SourceLabel,
        ['items']= { LBIS.L["All"], LBIS.L["Drop"], LBIS.L["Profession"], LBIS.L["Reputation"], LBIS.L["Token"], 
            LBIS.L["Vendor"], LBIS.L["Transmute"],  LBIS.L["Quest"], LBIS.L["PvP"] },
        ['defaultVal']= LBISSettings.SelectedSourceType,
        ['displayFunc']= function(value) return LBIS:GetSourceTypeDisplay(value) end,
        ['changeFunc']=function(dropdown_frame, dropdown_val)
            LBISSettings.SelectedSourceType = dropdown_val;
            LBIS.BrowserWindow:RefreshItems();
        end
    }
    window.SourceDropDown = LBIS:CreateDropdown(source_opts, 100);
    styleFilterDropdown(window.SourceDropDown);
    bindSelectionTooltip(window.SourceDropDown, function()
        return LBIS:GetSourceTypeDisplay(LBISSettings.SelectedSourceType);
    end);

    local import_source_opts = {
        ['name']='importSource',
        ['parent']=window,
        ['title']=LBIS.UIText.ImportSourceLabel,
        ['items']= { "Loon" },
        ['defaultVal']= LBISSettings.SelectedImportSource or "Loon",
        ['changeFunc']=function(dropdown_frame, dropdown_val)
            LBIS:SetImportSource(dropdown_val);
            LBIS.BrowserWindow:RefreshItems();
        end
    }
    window.ImportSourceDropDown = LBIS:CreateDropdown(import_source_opts, 100);
    styleFilterDropdown(window.ImportSourceDropDown);
    bindSelectionTooltip(window.ImportSourceDropDown, function() return LBISSettings.SelectedImportSource or "Loon" end);

    local zone_opts = {
        ['name']='zone',
        ['parent']=window,
        ['title']=LBIS.UIText.ZoneLabel,
        ['items']= getZoneItems(),
        ['defaultVal']= LBISSettings.SelectedZone,
        ['changeFunc']=function(dropdown_frame, dropdown_val)
            LBISSettings.SelectedZone = dropdown_val;
            LBIS.BrowserWindow:RefreshItems();
        end
    }
    window.RaidDropDown = LBIS:CreateDropdown(zone_opts, 220);
    styleFilterDropdown(window.RaidDropDown);
    bindSelectionTooltip(window.RaidDropDown, function() return LBISSettings.SelectedZone end);

    local clearFilters = createFilterButton(window);
    clearFilters:SetSize(200, 20);
    clearFilters:SetText(LBIS.UIText.ClearFilters);
    clearFilters:SetWidth(clearFilters:GetFontString():GetStringWidth() + 20);
    clearFilters:SetScript("OnClick", function()
        local all = LBIS.L["All"];
        LBISSettings.SelectedSlot, LBISSettings.SelectedRank = all, all;
        LBISSettings.SelectedSourceType, LBISSettings.SelectedGuideSource = all, all;
        LBIS:SetImportSource("Loon");
        LBISSettings.SelectedZone = all;
        window.SlotDropDown:SetSelectedValue(all);
        window.SourceDropDown:SetSelectedValue(all);
        window.ImportSourceDropDown:SetSelectedValue("Loon");
        window.RaidDropDown:SetSelectedValue(all);
        rankFilter:SetSelectedValue(all);
        LBIS.BrowserWindow:RefreshItems();
    end);
    window.ClearFiltersButton = clearFilters;

    local filtersButton = createFilterButton(window);
    filtersButton:SetSize(200, 20);
    filtersButton:SetText(LBIS.UIText.Filters.." (3) +");
    filtersButton:SetWidth(filtersButton:GetFontString():GetStringWidth() + 20);
    filtersButton:SetScript("OnClick", function()
        window.AdvancedFiltersExpanded = not window.AdvancedFiltersExpanded;
        LBIS.BrowserWindow:RefreshItems();
    end);
    filtersButton:HookScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_TOP");
        GameTooltip:SetText(LBIS.UIText.Filters);
        GameTooltip:AddLine(LBIS.UIText.RankLabel.." "..LBISSettings.SelectedRank, 1, 1, 1, true);
        GameTooltip:AddLine(LBIS.UIText.SourceLabel.." "..LBIS:GetSourceTypeDisplay(LBISSettings.SelectedSourceType),
            1, 1, 1, true);
        GameTooltip:AddLine(LBIS.UIText.ZoneLabel.." "..LBISSettings.SelectedZone, 1, 1, 1, true);
        GameTooltip:Show();
    end);
    filtersButton:HookScript("OnLeave", function(self)
        if GameTooltip:IsOwned(self) then GameTooltip:Hide() end
    end);
    window.FiltersButton = filtersButton;

    function LBIS.BrowserWindow:LayoutFilters()
        layoutFilters(window, scrollframe, topLine, deleteButton);
    end
    LBIS.BrowserWindow:LayoutFilters();
end

