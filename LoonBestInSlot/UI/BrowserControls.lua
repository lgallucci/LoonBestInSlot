function LBIS.BrowserWindow:RefreshCustomSpecButton()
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
            LBIS.BrowserWindow:RefreshItems();
        end
    end,
};

local getSpecList = function()
    local classes = {};
    local classList = {};
    for specId, spec in pairs(LBIS.ClassSpec) do

        if not classes[spec.Class] then
            classes[spec.Class] = { name = spec.Class, items = {} };
            table.insert(classList, classes[spec.Class]);
        end
        table.insert(classes[spec.Class].items, { text = strlen(spec.Spec) > 0 and spec.Spec or spec.Class, value = spec.Name });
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

local function layoutFilters(window, scrollframe, topLine, deleteButton)
    local itemTab = LBISSettings.OpenTab == "ItemList";
    local editing = LBISSettings.OpenTab == "CustomEditList";
    local firstRow = itemTab and -34 or -40;

    local function place(dropdown, left, top)
        local x = left + dropdown.Label:GetStringWidth() + 5;
        dropdown:ClearAllPoints();
        dropdown:SetPoint("TOPLEFT", window, x, top);
        return x + dropdown:GetWidth() + 12;
    end

    local nextX = place(window.SpecDropDown, 15, firstRow);
    deleteButton:ClearAllPoints();
    deleteButton:SetPoint("TOPLEFT", window, nextX, firstRow);

    if editing then
        place(window.GearSetDropDown, nextX + deleteButton:GetWidth() + 12, firstRow);
    else
        nextX = place(window.SlotDropDown, nextX, firstRow);
        place(window.GearSetDropDown, nextX, firstRow);
    end

    nextX = place(window.RankDropDown, 15, -62);
    nextX = place(window.SourceDropDown, nextX, -62);
    place(window.RaidDropDown, nextX, -62);

    local lineTop = itemTab and -92 or -75;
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
    headers.EditPositions = {};
    for index = 1, 6 do
        local position = headers:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall");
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
    local createSpecClasses = {};
    for _, class in ipairs(specList) do
        local className = class.name;
        table.insert(createSpecClasses, {
            text = className,
            func = function()
                StaticPopup_Show("LBIS_CREATE_CUSTOM_SPEC", className, nil, className);
            end
        });
    end

    local spec_opts = {
        ['name']='spec',
        ['parent']=window,
        ['title']=LBIS.UIText.SpecLabel,
        ['items']= specList,
        ['actionItems']= {
            {
                text = LBIS.UIText.CreateCustomSpec,
                items = createSpecClasses
            }
        },
        ['defaultVal']=LBISSettings.SelectedSpec,
        ['changeFunc']=function(dropdown_frame, dropdown_val)
            selectSpec(dropdown_val);
            LBIS.BrowserWindow:RefreshItems();
        end
    }
    window.SpecDropDown = LBIS:CreateDropdown(spec_opts, 230);

    LBIS.BrowserWindow.CreateCustomSpecCallback = function(class, specName, gearSetName)
        local existing = LBIS:GetSpecId(class..": "..specName);
        local specId = LBIS:RegisterCustomSpec(class, specName, gearSetName);
        if specId == nil then
            return;
        end
        if not existing then
            LBISSettings.SelectedEditGearSet = strtrim(gearSetName);
        end
        local spec = LBIS.ClassSpec[specId];
        ensureSpecCache(spec.Name);
        selectSpec(spec.Name);
        spec_opts.items = getSpecList();
        window.SpecDropDown:SetSelectedValue(spec.Name);
        LBIS.BrowserWindow:RefreshItems();
    end

    local deleteButton = CreateFrame("Button", nil, window, "UIPanelButtonTemplate");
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
    window.SlotDropDown = LBIS:CreateDropdown(slot_opts, 115);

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
    window.GearSetDropDown = LBIS:CreateDropdown(gearset_opts, 140);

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
        local sets = editing and LBIS.GearSets:GetGearSets(specId) or LBIS:GetGuideGearSets(specId);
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

    local rank_opts = {
        ['name']='rank',
        ['parent']=window,
        ['title']=LBIS.UIText.RankLabel,
        ['items']= { LBIS.L["All"], "BIS" },
        ['defaultVal']=LBISSettings.SelectedRank,
        ['changeFunc']=function(dropdown_frame, dropdown_val)
            LBISSettings.SelectedRank = dropdown_val;
            LBIS.BrowserWindow:RefreshItems();
        end
    }
    window.RankDropDown = LBIS:CreateDropdown(rank_opts, 90);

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
    window.SourceDropDown = LBIS:CreateDropdown(source_opts, 145);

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

    function LBIS.BrowserWindow:LayoutFilters()
        layoutFilters(window, scrollframe, topLine, deleteButton);
    end
    LBIS.BrowserWindow:LayoutFilters();
end

