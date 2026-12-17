LBIS.NewFeaturesWindow = {
};

local function showNewFeature(window)
    local headerText = window:CreateFontString(nil, nil, "GameFontNormalLarge");
    headerText:SetText(LBIS.L["Edit Your Guides"]);
    headerText:SetPoint("TOP", window, 0, -38);

    local sections = {
        {
            LBIS.L["Edit any guide"],
            LBIS.L["Select a spec and open the Edit tab. Choose a gear set, then click a slot's edit button to add, remove, reorder, and rank items."],
        },
        {
            LBIS.L["Manage gear sets"],
            LBIS.L["Use the Gear Set menu on the Edit tab to create or delete sets. Deleting a set also removes its items."],
        },
        {
            LBIS.L["Create custom specs"],
            LBIS.L["Choose Create Custom Spec in the Spec menu, select a class, and name your spec and first gear set."],
        },
        {
            LBIS.L["Restore a default guide"],
            LBIS.L["On the Edit tab, use Delete Custom Spec to remove your changes and restore the original guide."],
        },
    };

    for index, section in ipairs(sections) do
        local title = window:CreateFontString(nil, nil, "GameFontNormal");
        title:SetPoint("TOPLEFT", window, 25, -68 - (index - 1) * 75);
        title:SetText(section[1]);

        local body = window:CreateFontString(nil, nil, "GameFontHighlightSmall");
        body:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -4);
        body:SetWidth(350);
        body:SetJustifyH("LEFT");
        body:SetText(section[2]);
    end
end

function LBIS.NewFeaturesWindow:CreateAndShowWindow()

    if LBIS.NewFeaturesWindow.Window == nil then
        
        local window = CreateFrame("Frame", "NewFeaturesWindow", UIParent, "InsetFrameTemplate");

        local windowCloseButton = CreateFrame("Button", "NewFeaturesWindowCloseButton", window)
        windowCloseButton:SetPoint("TOPRIGHT", window, "TOPRIGHT", 0, 0)
        windowCloseButton:SetSize(32, 32);
        windowCloseButton:SetNormalTexture("Interface\\Buttons\\UI-Panel-MinimizeButton-Up");
        windowCloseButton:SetPushedTexture("Interface\\Buttons\\UI-Panel-MinimizeButton-Down")
        windowCloseButton:SetScript("OnClick", function(self)
            window:Hide();
        end);

        --parent frame 
        window:SetSize(400, 400);
        window:SetPoint("CENTER", 0, 0);
        window:SetToplevel(true);
        window:SetMovable(true);
        window:EnableMouse(true);
        window:EnableMouseWheel(true);
        window:SetFrameStrata("DIALOG");

        window:RegisterForDrag("LeftButton");

        local header = window:CreateFontString(nil, nil, "GameFontHighlightMed2");
        header:SetText(LBIS.L["New Features"]);
        header:SetPoint("TOP", window, 0, -10);

        local topLine = window:CreateLine();
        topLine:SetColorTexture(1,1,1,0.5);
        topLine:SetThickness(2);
        topLine:SetStartPoint("TOPLEFT", 10, -29);
        topLine:SetEndPoint("TOPRIGHT", -10, -29);

        window:SetScript("OnDragStart", function(self) self:StartMoving() end);
        window:SetScript("OnDragStop", function(self) self:StopMovingOrSizing() end);

        showNewFeature(window);

        LBIS.NewFeaturesWindow.Window = window;
    end

    LBIS.NewFeaturesWindow.Window:Show();
end