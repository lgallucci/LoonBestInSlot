LBIS.BrowserWindow = {
    MaxHeight = 0,
    CompareTooltip = {},
    LastFeaturesOpenTime = time({year=2026, month=12, day=17, hour=0})
}

function LBIS.BrowserWindow:OpenWindow(tabName)
    LBIS:BuildItemCache()
    if not LBIS.BrowserWindow.Window then
        LBIS.BrowserWindow:CreateBrowserWindow();
    end
    if tabName ~= nil then
        LBISSettings.OpenTab = tabName;
    end
    LBIS.BrowserWindow:RefreshItems();
    LBIS.BrowserWindow.Window:SetScale(LBISSettings.WindowScale);
    LBIS.BrowserWindow.Window:Show();

    -- Show the current feature announcement once per saved settings.
    if (not LBISServerSettings.LastFeaturesWindowDate or LBISServerSettings.LastFeaturesWindowDate < LBIS.BrowserWindow.LastFeaturesOpenTime) then
        LBIS.NewFeaturesWindow:CreateAndShowWindow();
        LBISServerSettings.LastFeaturesWindowDate = time();
    end
    
end

function LBIS.BrowserWindow:ToggleWindow()
    if LBIS.BrowserWindow.Window and LBIS.BrowserWindow.Window:IsShown() then
        LBIS.BrowserWindow.Window:Hide();
    else
        LBIS.BrowserWindow:OpenWindow();
    end
end

function LBIS.BrowserWindow:RefreshItems()    
    self:LayoutFilters();
    self:RefreshGearSetDropdown();
    self:RefreshCustomSpecButton();
    if LBISSettings.OpenTab == "ItemList" then
        PanelTemplates_SetTab(LBIS.BrowserWindow.Window.Container, 1);
        --LBIS:MeasureCode("RefreshItems", function()
            LBIS.ItemList:UpdateItems();
        --end);
    elseif LBISSettings.OpenTab == "EnchantList" then
        PanelTemplates_SetTab(LBIS.BrowserWindow.Window.Container, 2);
        LBIS.EnchantList:UpdateItems();        
    elseif LBISSettings.OpenTab == "CustomEditList" then
        PanelTemplates_SetTab(LBIS.BrowserWindow.Window.Container, 3);
        LBIS.CustomEditList:UpdateItems();
    end
end

local failedLoad = false;
local window_cache = {};

function LBIS.BrowserWindow:RefreshItemOwnership()
    if not self.Window or not self.Window:IsShown() then return end
    local rows = window_cache[LBISSettings.SelectedSpec];
    if not rows then return end
    for _, row in ipairs(rows) do
        if row.OwnershipTexture and row:IsShown() then
            LBIS:UpdateItemOwnership(row);
        end
    end
end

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

function LBIS:InitializeUI()
    for specId, spec in pairs(LBIS.ClassSpec) do
        if strlen(spec.Spec) > 0 then
            window_cache[spec.Name] = {};
        end
    end
end

function LBIS.BrowserWindow:CreateItemRow(specItem, specItemSource, frameName, point, rowFunc, updateFunc)
    local window = LBIS.BrowserWindow.Window;
    local spacing = 1;
    local reusing = false;

    local f = nil;
    if(next(window_cache[LBISSettings.SelectedSpec]) ~= nil) then
		for i=1, #window_cache[LBISSettings.SelectedSpec] do			
            if(frameName == window_cache[LBISSettings.SelectedSpec][i]:GetName()) then
                f = window_cache[LBISSettings.SelectedSpec][i];
                reusing = true;
				break;
            end
        end
    end

    if not reusing then        
        f = CreateFrame("Frame", frameName, window.Container);

        local rowHeight = rowFunc(f, specItem, specItemSource);
        
        local l = f:CreateLine();
        l:SetColorTexture(1,1,1,0.5);
        l:SetThickness(1);
        l:SetStartPoint("BOTTOMLEFT",5, 0);
        l:SetEndPoint("BOTTOMRIGHT",-5, 0);
        f:SetSize(window.ScrollFrame:GetWidth(), rowHeight);

        tinsert(window_cache[LBISSettings.SelectedSpec], f);
    elseif updateFunc then
        updateFunc(f, specItem, specItemSource);
    end

    f:ClearAllPoints();
    f:SetPoint("TOPLEFT", window.Container, 0, point);
    
    point = point - (f:GetHeight()+spacing);
    
    LBIS.BrowserWindow.MaxHeight = LBIS.BrowserWindow.MaxHeight + (f:GetHeight()+spacing);

    f:Show(); -- forcing a show since if we are reusing, the old child was previously hidden

    return point;
end

function LBIS.BrowserWindow:UpdateItemsForSpec(rowFunc)
            
    if LBISSettings.SelectedSpec == "" then
        return;
    end
    
    LBIS.SearchFrame:HideSearchFrame();
    LBIS.BrowserWindow.Window.HideUnavailable();

    local window = LBIS.BrowserWindow.Window;
    local point = -2;
    local function clear_content(self)
        for i=1, self:GetNumChildren() do
        
            local child = select(i, self:GetChildren());
                        
            child:Hide();
        end
    end
    clear_content(window.Container);
    
    LBIS.BrowserWindow.MaxHeight = 0;
    
    local topl = window.Container:CreateLine();
    topl:SetColorTexture(1,1,1,0.5);
    topl:SetThickness(1);
    topl:SetStartPoint("TOPLEFT",5, 0);
    topl:SetEndPoint("TOPRIGHT",-5, 0);
    
    failedLoad = false;

    --LBIS:MeasureCode("UpdateItemsForSpec", function ()
        rowFunc(point);
    --end);


    if failedLoad then
        LBIS:Error(LBIS.UIText.LoadBrowserFailed, "");
    end

    window.Container:SetSize(window.ScrollFrame:GetWidth(), window.ScrollFrame:GetHeight());

    if LBIS.BrowserWindow.MaxHeight-window.ScrollFrame:GetHeight() > 0 then
        window.ScrollBar:SetMinMaxValues(0, (LBIS.BrowserWindow.MaxHeight-window.ScrollFrame:GetHeight()));
        window.ScrollBar:Enable();
    else
        window.ScrollBar:SetMinMaxValues(0, 0);
        window.ScrollBar:Disable();
    end
    window.ScrollFrame:SetScrollChild(window.Container);
end

local function createTabs(window, content)

    local itemListTabButton = CreateFrame("Button", "ContainerTab1", window, "PanelTabButtonTemplate")
    itemListTabButton:SetText(LBIS.UIText.Items);
    PanelTemplates_TabResize(itemListTabButton);
    itemListTabButton:SetPoint("CENTER", window, "BOTTOMLEFT", 60, -13);
    itemListTabButton:SetScript("OnClick", function(self)
        PanelTemplates_SetTab(content, 1);
        LBISSettings.OpenTab = "ItemList";

        LBIS.BrowserWindow:RefreshItems();
    end);

    local enchantListTabButton = CreateFrame("Button", "ContainerTab2", window, "PanelTabButtonTemplate")
    enchantListTabButton:SetText(LBIS.UIText.Enchants);
    PanelTemplates_TabResize(enchantListTabButton);
    enchantListTabButton:SetScript("OnClick", function(self)
        PanelTemplates_SetTab(content, 2);
        LBISSettings.OpenTab = "EnchantList";

        LBIS.BrowserWindow:RefreshItems();
    end);

    local customEditTabButton = CreateFrame("Button", "ContainerTab3", window, "PanelTabButtonTemplate")
    customEditTabButton:SetText(LBIS.UIText.Edit);
    PanelTemplates_TabResize(customEditTabButton);
    customEditTabButton:SetScript("OnClick", function(self)
        PanelTemplates_SetTab(content, 3);
        LBISSettings.OpenTab = "CustomEditList";

        LBIS.BrowserWindow:RefreshItems();
    end);

    content.Tabs = { itemListTabButton, enchantListTabButton, customEditTabButton };
    PanelTemplates_SetNumTabs(content, 3);
    PanelTemplates_SetTab(content, 1);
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
        elseif LBIS.CustomEditList:CreateGearSet(specId, self.EditBox:GetText()) then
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
            or LBIS.CustomEditList:GetGearSets(data.specId) ~= data.sets then
            LBIS:Error(LBIS.UIText.SelectedSpecChanged);
        elseif LBIS.CustomEditList:DeleteGearSet(data.specId, data.name) then
            LBIS.BrowserWindow:RefreshItems();
        end
    end,
};

local function createDropDowns(window, scrollframe, topLine)
    local function selectSpec(name)
        if LBISSettings.SelectedSpec ~= name then
            LBISSettings.SelectedGearSet = LBIS.L["All"];
        end
        LBISSettings.SelectedSpec = name;
    end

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
        if window_cache[spec.Name] == nil then
            window_cache[spec.Name] = {};
        end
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
        LBIS.CustomEditList:ClearDraft(specId);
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
                        specId = specId, name = name, sets = LBIS.CustomEditList:GetGearSets(specId)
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
        local sets = editing and LBIS.CustomEditList:GetGearSets(specId) or LBIS:GetGuideGearSets(specId);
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
        scrollframe:ClearAllPoints();
        scrollframe:SetPoint("TOPLEFT", 10, lineTop - 1);
        scrollframe:SetPoint("BOTTOMRIGHT", -25, 10);
    end
    LBIS.BrowserWindow:LayoutFilters();
end

function LBIS.BrowserWindow:CreateBrowserWindow()
    local step = 25;
    local windowName = "LootBrowserWindow";
    local window = CreateFrame("Frame", windowName, UIParent, "DefaultPanelTemplate");
    window:SetTitle(LBIS.UIText.BrowserTitle);
    window.Bg:SetVertexColor(0.35, 0.35, 0.35);
    window.TopTileStreaks:SetVertexColor(0.35, 0.35, 0.35);

    local windowCloseButton = CreateFrame("Button", windowName.."CloseButton", window, "UIPanelCloseButtonNoScripts")
    windowCloseButton:SetPoint("TOPRIGHT", window, "TOPRIGHT", -5, 0)
    windowCloseButton:SetScript("OnClick", function(self)
        window:Hide();
    end);
    local windowFeatureButton = CreateFrame("Button", windowName.."FeatureButton", window)
    windowFeatureButton:SetPoint("TOPLEFT", window, "TOPLEFT", 5, 5)
    windowFeatureButton:SetSize(32, 32);
    windowFeatureButton:SetFrameLevel(window.TitleContainer:GetFrameLevel() + 1);
    windowFeatureButton:SetNormalTexture("Interface\\Buttons\\UI-LinkProfession-Up");
    windowFeatureButton:SetPushedTexture("Interface\\Buttons\\UI-LinkProfession-Down")
    windowFeatureButton:SetScript("OnClick", function(self)
        LBIS.NewFeaturesWindow:CreateAndShowWindow();
    end);
    
    local scrollframe = CreateFrame("ScrollFrame", "ScrollFrame", window);
    local scrollbar = CreateFrame("Slider", "ScrollBar", scrollframe, "UIPanelScrollBarTemplate");
    local content = CreateFrame("Frame", "Container", scrollframe);
    
	tinsert(UISpecialFrames, windowName)	-- allow ESC close

    local function UpdateScrollValue(self, delta)
        if not scrollbar:IsEnabled() then
            return;
        end
        if(delta == 1 and scrollbar:GetValue() >= 0) then
            if(scrollbar:GetValue()-step < 0) then
                scrollbar:SetValue(0);
            else scrollbar:SetValue(scrollbar:GetValue() - step) end
        elseif(delta == -1 and scrollbar:GetValue() < LBIS.BrowserWindow.MaxHeight) then
            if(scrollbar:GetValue()+step > LBIS.BrowserWindow.MaxHeight) then
                scrollbar:SetValue(LBIS.BrowserWindow.MaxHeight);
            else scrollbar:SetValue(scrollbar:GetValue() + step) end
        end
    end

    --parent frame 
    window:SetSize(800, 600);
    window:SetPoint("CENTER", 0, 0);
    window:SetToplevel(true);
    window:SetMovable(true);
    window:EnableMouse(true);
    window:EnableMouseWheel(true);
    window:SetFrameStrata("HIGH");

    window:RegisterForDrag("LeftButton");

    local topLine = window:CreateLine();
    topLine:SetColorTexture(1,1,1,0.5);
    topLine:SetThickness(2);
    topLine:SetStartPoint("TOPLEFT",10, -75);
    topLine:SetEndPoint("TOPRIGHT",-25, -75);

    scrollframe:SetPoint("TOPLEFT", 10, -76);
    scrollframe:SetPoint("BOTTOMRIGHT", -25, 10);
    
    scrollframe:EnableMouse(true);
    scrollframe:EnableMouseWheel(true);
    scrollframe:SetScript("OnMouseWheel", UpdateScrollValue);

    scrollbar:SetPoint("TOPLEFT", scrollframe, "TOPRIGHT", 4, -12);
    scrollbar:SetPoint("BOTTOMLEFT", scrollframe, "BOTTOMRIGHT", 4, 10);
    scrollbar:SetMinMaxValues(0,0);
    scrollbar:SetWidth(16);
    scrollbar:SetValue(0);
    scrollbar:SetValueStep(step);

    scrollbar:SetScript("OnValueChanged",
        function (self, value) 
            self:GetParent():SetVerticalScroll(value);
        end
    );

    window:SetScript("OnDragStart", function(self) self:StartMoving() end);
    window:SetScript("OnDragStop", function(self) self:StopMovingOrSizing() end);

    createDropDowns(window, scrollframe, topLine);
    createTabs(window, content);

    local f = CreateFrame("Frame", nil, content);				
	f.t = f:CreateFontString(nil, nil, "GameFontNormal");
	f.t:SetText(LBIS.UIText.GuideUnavailable);
	f.t:SetPoint("CENTER");				
	f:SetSize(scrollframe:GetWidth(), scrollframe:GetHeight());
	f:ClearAllPoints();
	f:SetPoint("TOPLEFT", content, 0, 0);
    f:Hide();

    local function showUnavailable(text)
        if text == nil then
            text = LBIS.UIText.GuideUnavailable;
        end
        f.t:SetText(text);
        f:Show();
    end

    LBIS.BrowserWindow.Window = window;
    LBIS.BrowserWindow.Window.ScrollFrame = scrollframe;
    LBIS.BrowserWindow.Window.ScrollBar = scrollbar;
    LBIS.BrowserWindow.Window.Container = content;
    LBIS.BrowserWindow.Window.ShowUnavailable = showUnavailable;
    LBIS.BrowserWindow.Window.HideUnavailable = function () f:Hide() end;

    LBIS.SearchFrame:CreateSearch();

    LBIS:RegisterTooltip();

end
