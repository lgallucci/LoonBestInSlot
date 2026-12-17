LBIS.BrowserWindow = {
    MaxHeight = 0,
    CompareTooltip = {},
    LastFeaturesOpenTime = time({year=2022, month=12, day=10, hour=22})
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

    --If cache date is updated (because of cache changing) reset the cache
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
        LBIS:Error("Failed to load one or more items into browser. Type /reload to attempt to fix", "");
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
    itemListTabButton:SetText(LBIS.L["Items"]);
    PanelTemplates_TabResize(itemListTabButton);
    itemListTabButton:SetPoint("CENTER", window, "BOTTOMLEFT", 60, -13);
    itemListTabButton:SetScript("OnClick", function(self)
        PanelTemplates_SetTab(content, 1);
        LBISSettings.OpenTab = "ItemList";

        LBIS.BrowserWindow:RefreshItems();
    end);

    local enchantListTabButton = CreateFrame("Button", "ContainerTab2", window, "PanelTabButtonTemplate")
    enchantListTabButton:SetText(LBIS.L["Enchants"]);
    PanelTemplates_TabResize(enchantListTabButton);
    enchantListTabButton:SetScript("OnClick", function(self)
        PanelTemplates_SetTab(content, 2);
        LBISSettings.OpenTab = "EnchantList";

        LBIS.BrowserWindow:RefreshItems();
    end);

    local customEditTabButton = CreateFrame("Button", "ContainerTab3", window, "PanelTabButtonTemplate")
    customEditTabButton:SetText(LBIS.L["Edit"]);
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
    text = "Create a custom spec name for %s:",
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
        if specName ~= "" then
            if LBIS.BrowserWindow.CreateCustomSpecCallback then
                LBIS.BrowserWindow.CreateCustomSpecCallback(class, specName);
            end
        end
    end,
};

StaticPopupDialogs["LBIS_DELETE_CUSTOM_SPEC"] = {
    text = LBIS.L["Delete custom spec %s? If a default guide exists, it will be restored."],
    button1 = LBIS.L["Delete"],
    button2 = LBIS.L["Cancel"],
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    OnAccept = function(self, specId)
        LBIS.BrowserWindow:DeleteCustomSpec(specId);
    end,
};

StaticPopupDialogs["MY_ADDON_COPY_LINK"] = {
    text = "Press Ctrl+C to copy the link:",
    button1 = "Close",
    hasEditBox = true,
    maxLetters = 255,
    OnShow = function(self, data)    
        self:SetWidth(640)        
        self.EditBox:SetWidth(600) 
        self.EditBox:ClearAllPoints()
        self.EditBox:SetPoint("BOTTOM", self, "BOTTOM", 0, 45)
    
        self.EditBox:SetText(data)
        self.EditBox:HighlightText()
    end,
    EditBoxOnEnterPressed = function(self)
        self:GetParent():Hide()
    end,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    preferredIndex = 3,
}

local function ShowCopyWindow(url)
    StaticPopup_Show("MY_ADDON_COPY_LINK", nil, nil, url)
end

local function SetLinkButtonText(text)
    local wowheadLinkButton = LBIS.BrowserWindow.WowheadFrame.GuideLinkButton;
    local buttonText = LBIS.BrowserWindow.WowheadFrame.GuideLinkButton.ButtonText;

    buttonText:SetText("|cff007fff"..text.."|r") -- Cyan/blue colored text
    wowheadLinkButton:SetScript("OnEnter", function()
    buttonText:SetText("|Hlink:fake|h|cff339fff" .. text .. "|r|h")
    end)
    wowheadLinkButton:SetScript("OnLeave", function()
        buttonText:SetText("|cff007fff"..text.."|r")
    end)
    wowheadLinkButton:SetScript("OnClick", function(self, button)
        ShowCopyWindow(LBIS.WowheadClassGuideLink);
    end)
end

local function createWowheadFrame(window)
    local wowheadFrame = CreateFrame("Frame", "WowheadFrame", window);
    wowheadFrame:SetPoint("TOPLEFT", window, "TOPLEFT", 10, -78);
    wowheadFrame:SetPoint("BOTTOMRIGHT", window, "TOPRIGHT", -10, -94);

    local wowheadImage = CreateFrame("Button", "WowheadLinkButton", wowheadFrame)
    wowheadImage:SetPoint("TOPRIGHT", wowheadFrame, "TOPRIGHT", 0, 0)
    wowheadImage:SetNormalTexture("Interface\\AddOns\\LoonBestInSlot\\Icons\\wowhead.tga");
    wowheadImage:SetPushedTexture("Interface\\AddOns\\LoonBestInSlot\\Icons\\wowhead.tga");
    wowheadImage:SetSize(90, 16);
    wowheadImage:SetScript("OnClick", function(self)
        ShowCopyWindow(LBIS.WowheadLink)
    end);
    local wowheadHeader = wowheadFrame:CreateFontString(nil, nil, "GameFontHighlightSmall2");
    wowheadHeader:SetText(LBIS.L["Guides sourced from:"]);
    wowheadHeader:SetPoint("TOPRIGHT", wowheadImage, "TOPLEFT", 0, -2);
 
    local wowheadLinkButton = CreateFrame("Button", "WowheadGuideLinkButton", wowheadFrame)
    wowheadLinkButton:SetPoint("LEFT", wowheadFrame, 0, 0)
    wowheadLinkButton:SetSize(250, 20)

    local buttonText = wowheadLinkButton:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    buttonText:SetAllPoints(wowheadLinkButton)
    
    wowheadLinkButton.ButtonText = buttonText;
    wowheadFrame.GuideLinkButton = wowheadLinkButton;
    
    wowheadLinkButton.ButtonText = buttonText;
    wowheadFrame.GuideLinkButton = wowheadLinkButton;

    LBIS.BrowserWindow.WowheadFrame = wowheadFrame;
    
end

local function createDropDowns(window)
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
        ['title']='Spec:',
        ['items']= specList,
        ['actionItems']= {
            {
                text = "Create Custom Spec",
                items = createSpecClasses
            }
        },
        ['defaultVal']=LBISSettings.SelectedSpec,
        ['changeFunc']=function(dropdown_frame, dropdown_val)
            LBISSettings.SelectedSpec = dropdown_val;
    	    SetLinkButtonText("View "..dropdown_val.." Guide on Wowhead");
            LBIS.BrowserWindow:RefreshItems();
        end
    }
    window.SpecDropDown = LBIS:CreateDropdown(spec_opts, 180);
    window.SpecDropDown:SetPoint("TOPLEFT", window, 20, -45);

    LBIS.BrowserWindow.CreateCustomSpecCallback = function(class, specName)
        local specId = LBIS:RegisterCustomSpec(class, specName);
        if specId == nil then
            return;
        end
        local spec = LBIS.ClassSpec[specId];
        if window_cache[spec.Name] == nil then
            window_cache[spec.Name] = {};
        end
        LBISSettings.SelectedSpec = spec.Name;
        spec_opts.items = getSpecList();
        window.SpecDropDown:SetSelectedValue(spec.Name);
        LBIS.BrowserWindow:RefreshItems();
    end

    local deleteButton = CreateFrame("Button", nil, window, "UIPanelButtonTemplate");
    deleteButton:SetSize(150, 20);
    deleteButton:SetPoint("TOPLEFT", window, 220, -45);
    deleteButton:SetText(LBIS.L["Delete Custom Spec"]);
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
            LBISSettings.SelectedSpec = replacement or "";
            window.SpecDropDown:SetSelectedValue(LBISSettings.SelectedSpec);
        end
        SetLinkButtonText("View "..LBISSettings.SelectedSpec.." Guide on Wowhead");
        self:RefreshItems();
    end
    SetLinkButtonText("View "..LBISSettings.SelectedSpec.." Guide on Wowhead");

    local slot_opts = {
        ['name']='slot',
        ['parent']=window,
        ['title']='Slot:',
        ['items']= { LBIS.L["All"], LBIS.L["Head"], LBIS.L["Shoulder"], LBIS.L["Back"], LBIS.L["Chest"], LBIS.L["Wrist"], 
            LBIS.L["Hands"], LBIS.L["Waist"], LBIS.L["Legs"], LBIS.L["Feet"], LBIS.L["Neck"], LBIS.L["Ring"], LBIS.L["Trinket"], 
            LBIS.L["Main Hand"], LBIS.L["Off Hand"], LBIS.L["Ranged"] },        
        ['defaultVal']=LBISSettings.SelectedSlot,
        ['changeFunc']=function(dropdown_frame, dropdown_val)
            LBISSettings.SelectedSlot = dropdown_val;
            LBIS.BrowserWindow:RefreshItems()
        end
    }
    window.SlotDropDown = LBIS:CreateDropdown(slot_opts, 100);
    window.SlotDropDown:SetPoint("TOPLEFT", window, 220, -45);

    local function getGearSets()
        local gearSets = { LBIS.L["All"], LBIS.L["PreRaid"] };
        
        return gearSets;
    end

    local gearset_opts = {
        ['name']='gearset',
        ['parent']=window,
        ['title']='Gear Set:',
        ['items']= getGearSets(),
        ['defaultVal']=LBISSettings.SelectedGearSet,
        ['changeFunc']=function(dropdown_frame, dropdown_val)
            LBISSettings.SelectedGearSet = dropdown_val;
            LBIS.BrowserWindow:RefreshItems();
        end
    }
    window.GearSetDropDown = LBIS:CreateDropdown(gearset_opts, 90);
    window.GearSetDropDown:SetPoint("TOPLEFT", window, 340, -45);

    local rank_opts = {
        ['name']='rank',
        ['parent']=window,
        ['title']='Rank:',
        ['items']= { LBIS.L["All"], "BIS" },
        ['defaultVal']=LBISSettings.SelectedRank,
        ['changeFunc']=function(dropdown_frame, dropdown_val)
            LBISSettings.SelectedRank = dropdown_val;
            LBIS.BrowserWindow:RefreshItems();
        end
    }
    window.RankDropDown = LBIS:CreateDropdown(rank_opts, 90);
    window.RankDropDown:SetPoint("TOPLEFT", window, 340, -45);

    local source_opts = {
        ['name']='source',
        ['parent']=window,
        ['title']='Source:',
        ['items']= { LBIS.L["All"], LBIS.L["Drop"], LBIS.L["Profession"], LBIS.L["Reputation"], LBIS.L["Token"], 
            LBIS.L["Vendor"], LBIS.L["Transmute"],  LBIS.L["Quest"], LBIS.L["PvP"] },
        ['defaultVal']= LBISSettings.SelectedSourceType,
        ['changeFunc']=function(dropdown_frame, dropdown_val)
            LBISSettings.SelectedSourceType = dropdown_val;
            LBIS.BrowserWindow:RefreshItems();
        end
    }
    window.SourceDropDown = LBIS:CreateDropdown(source_opts, 120);
    window.SourceDropDown:SetPoint("TOPLEFT", window, 450, -45);

    local function getZoneItems()
        -- Ordered by dungeon level, highest first.
        local dungeons = {
            LBIS.L["The Shaper's Terrace"],
            LBIS.L["Scholomance"],
            LBIS.L["Stratholme"],
            LBIS.L["Blackmaw Hold"],
            LBIS.L["Dire Maul"],
            LBIS.L["Blackrock Spire"],
            LBIS.L["Blackrock Depths"],
            LBIS.L["Alcaz Prison"],
            LBIS.L["The Temple of Atal'Hakkar"],
            LBIS.L["Maraudon"],
            LBIS.L["Zul'Farrak"],
            LBIS.L["Krol'dok Stronghold"],
            LBIS.L["Uldaman"],
            LBIS.L["Razorfen Downs"],
            LBIS.L["The Drowned City"],
            LBIS.L["Scarlet Monastery"],
            LBIS.L["City of Dalaran"],
            LBIS.L["Excavation Site: Wetlands"],
            LBIS.L["Razorfen Kraul"],
            LBIS.L["Gnomeregan"],
            LBIS.L["The Stockade"],
            LBIS.L["Blackfathom Deeps"],
            LBIS.L["Shadowfang Keep"],
            LBIS.L["Wailing Caverns"],
            LBIS.L["The Deadmines"],
            LBIS.L["Ruins of Lordaeron"],
            LBIS.L["The Hall of Thanes"],
            LBIS.L["Ragefire Chasm"],
        };

        return {
            LBIS.L["All"],
            LBIS.L["Hyjal Summit"],
            LBIS.L["Barrow Deeps"],
            LBIS.L["Onyxia's Lair"],
            { name = LBIS.L["Dungeons"], items = dungeons },
        };
    end

    local zone_opts = {
        ['name']='zone',
        ['parent']=window,
        ['title']='Zone:',
        ['items']= getZoneItems(),
        ['defaultVal']= LBISSettings.SelectedZone,
        ['changeFunc']=function(dropdown_frame, dropdown_val)
            LBISSettings.SelectedZone = dropdown_val;
            LBIS.BrowserWindow:RefreshItems();
        end
    }
    window.RaidDropDown = LBIS:CreateDropdown(zone_opts, 190);
    window.RaidDropDown:SetPoint("TOPLEFT", window, 590, -45);

end

function LBIS.BrowserWindow:CreateBrowserWindow()
    local step = 25;
    local windowName = "LootBrowserWindow";
    local window = CreateFrame("Frame", windowName, UIParent, "DefaultPanelTemplate");
    window:SetTitle(LBIS.L["Loon Best In Slot Browser"]);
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
    topLine:SetStartPoint("TOPLEFT",10, -100);
    topLine:SetEndPoint("TOPRIGHT",-25, -100);

    scrollframe:SetPoint("TOPLEFT", 10, -101);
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

    createWowheadFrame(window);
    createDropDowns(window);
    createTabs(window, content);

    local f = CreateFrame("Frame", nil, content);				
	f.t = f:CreateFontString(nil, nil, "GameFontNormal");
	f.t:SetText("Wowhead Guide not available");
	f.t:SetPoint("CENTER");				
	f:SetSize(scrollframe:GetWidth(), scrollframe:GetHeight());
	f:ClearAllPoints();
	f:SetPoint("TOPLEFT", content, 0, 0);
    f:Hide();

    local function showUnavailable(text)
        if text == nil then
            text = "Wowhead Guide not available";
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
