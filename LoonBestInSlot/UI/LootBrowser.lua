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
    self:RefreshSpecList();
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

local function ensureSpecCache(name)
    if window_cache[name] == nil then
        window_cache[name] = {};
    end
end

function LBIS.BrowserWindow:EnsureSpecCache(name)
    ensureSpecCache(name);
end

function LBIS.BrowserWindow:InvalidateGuideRows()
    if self.Window then LBIS.SearchFrame:HideSearchFrame() end
    for _, rows in pairs(window_cache) do
        for _, row in ipairs(rows) do
            row:Hide();
            row.SpecItem = nil;
            row.SpecEnchant = nil;
            row.ItemList = nil;
            row.OnChange = nil;
        end
    end
end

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

function LBIS:InitializeUI()
    for specId, spec in pairs(LBIS.ClassSpec) do
        if strlen(spec.Spec) > 0 then
            window_cache[spec.Name] = {};
        end
    end
end

function LBIS.BrowserWindow:BindRowHover(row, child)
    if not row.RowHighlight then return end
    child:HookScript("OnEnter", function() row.RowHighlight:Show() end);
    child:HookScript("OnLeave", function() row.RowHighlight:Hide() end);
end

function LBIS.BrowserWindow:CreateItemRow(specItem, specItemSource, frameName, point, rowFunc, updateFunc)
    local window = LBIS.BrowserWindow.Window;
    local spacing = 1;
    local reusing = false;

    ensureSpecCache(LBISSettings.SelectedSpec);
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
        f.RowHighlight = f:CreateTexture(nil, "BACKGROUND", nil, -1);
        f.RowHighlight:SetAllPoints(f);
        f.RowHighlight:SetColorTexture(1, 1, 1, 0.06);
        f.RowHighlight:Hide();
        f:EnableMouse(true);
        f:SetScript("OnEnter", function() f.RowHighlight:Show() end);
        f:SetScript("OnLeave", function() f.RowHighlight:Hide() end);
        f:SetScript("OnHide", function() f.RowHighlight:Hide() end);

        local rowHeight = rowFunc(f, specItem, specItemSource);
        
        local l = f:CreateLine();
        if LBISSettings.OpenTab == "EnchantList" or LBISSettings.OpenTab == "CustomEditList"
            or LBISSettings.OpenTab == "ItemList" then
            l:SetColorTexture(1, .9, .75, .25);
        else
            l:SetColorTexture(1,1,1,0.5);
        end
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

    if LBISSettings.SelectedSpec == "" then
        LBIS.BrowserWindow.MaxHeight = 0;
        window.ScrollBar:SetMinMaxValues(0, 0);
        window.ScrollBar:Disable();
        window.GuideDivider:Hide();
        window.ShowUnavailable();
        return;
    end
    
    LBIS.BrowserWindow.MaxHeight = 0;
    window.GuideDivider:Show();
    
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

    window.GuideDivider = content:CreateLine();
    window.GuideDivider:SetColorTexture(1,1,1,0.5);
    window.GuideDivider:SetThickness(1);
    window.GuideDivider:SetStartPoint("TOPLEFT",5, 0);
    window.GuideDivider:SetEndPoint("TOPRIGHT",-5, 0);
    window.GuideDivider:Hide();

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

    self:CreateControls(window, scrollframe, topLine, ensureSpecCache);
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
