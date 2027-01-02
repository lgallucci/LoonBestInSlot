LBIS.EnchantList = {};

local function itemSortFunction(table, k1, k2)

    local item1 = table[k1];
    local item2 = table[k2];

    local item1Score = 0;
    local item2Score = 0;

    local item1Slot = LBIS:GetSlots(item1)[1];
    local item2lot = LBIS:GetSlots(item2)[1];

    if LBIS.ItemSlotOrder[item1Slot] < LBIS.ItemSlotOrder[item2lot] then
        item1Score = item1Score + 1000;
    end
    if LBIS.ItemSlotOrder[item1Slot] > LBIS.ItemSlotOrder[item2lot] then
        item2Score = item2Score +  1000;
    end

    -- local _, lastNumber1 = LBIS:GetPhaseNumbers(item1.Phase)
    -- local _, lastNumber2 = LBIS:GetPhaseNumbers(item2.Phase)

    -- item1Score = item1Score + (lastNumber1 * 100);
    -- item2Score = item2Score + (lastNumber2 * 100);

    if item1Score == item2Score then
        return item1.Id > item2.Id;
    else
        return item1Score > item2Score
    end
end

local function createItemRow(f, specEnchant, specEnchantSource)

    LBIS:GetSpellInfo(specEnchant.Id, function(item)
        local window = LBIS.BrowserWindow.Window;
        local sourceX = window.ScrollFrame:GetWidth() * .6;

        local b = CreateFrame("Button", nil, f);
        b:SetSize(32, 32);
        local bt = b:CreateTexture();
        bt:SetAllPoints();
        
        if specEnchantSource.TextureId ~= nil and specEnchantSource.TextureId ~= "" and tonumber(specEnchantSource.TextureId) > 0 and tonumber(specEnchantSource.TextureId) < 99999 then
            LBIS:GetItemInfo(tonumber(specEnchantSource.TextureId), function(textureItem)
                bt:SetTexture(textureItem.Texture);
            end);
        else
            bt:SetTexture(item.Texture);
        end

        b:SetPoint("TOPLEFT", f, 100, -5);

        LBIS:SetTooltipOnButton(b, item, true);
        LBIS.BrowserWindow:BindRowHover(f, b);

        local t = f:CreateFontString(nil, nil, "GameFontNormal");
        t:SetTextColor(.98, .94, .87);
        t:SetText((item.Link or item.Name):gsub("[%[%]]", ""));
        t:SetWidth(sourceX - 150);
        t:SetJustifyH("LEFT");
        t:SetWordWrap(true);
        t:SetNonSpaceWrap(true);
        t:SetPoint("LEFT", b, "RIGHT", 6, 0);

        local st = f:CreateFontString(nil, nil,"GameFontNormalSmall");
        st:SetTextColor(1, .73, .4);
        st:SetText(specEnchant.Slot:gsub("~", "/"));
        f.SlotText = st;
        if type(f.SpecEnchant) == "table" then st:SetText(f.SpecEnchant.Slot:gsub("~", "/")) end
        st:SetWidth(86);
        st:SetJustifyH("LEFT");
        st:SetWordWrap(true);
        st:SetNonSpaceWrap(true);
        st:SetPoint("LEFT", f, "LEFT", 6, 0);
        
        if tonumber(specEnchantSource.DesignId) > 0 and tonumber(specEnchantSource.DesignId) < 99999 then
            LBIS:GetItemInfo(tonumber(specEnchantSource.DesignId), function(designItem)

                if designItem.Name == nil then
                    return;
                end

                local b2 = CreateFrame("Button", nil, f);
                b2:SetSize(32, 32);
                local bt2 = b2:CreateTexture();
                bt2:SetAllPoints();
                bt2:SetTexture(designItem.Texture);
                b2:SetPoint("TOPLEFT", sourceX, -5);

                LBIS:SetTooltipOnButton(b2, designItem);
                LBIS.BrowserWindow:BindRowHover(f, b2);

                local d = f:CreateFontString(nil, nil, "GameFontNormal");
                d:SetTextColor(.96, .76, .53);
                d:SetText(specEnchantSource.Source);
                d:SetJustifyH("LEFT");
                d:SetWidth(window.ScrollFrame:GetWidth() - sourceX - 39);
                d:SetPoint("TOPLEFT", b2, "TOPRIGHT", 2, -2);

                local dl = f:CreateFontString(nil, nil, "GameFontNormalSmall");
                dl:SetTextColor(.9, .88, .85);
                dl:SetText(specEnchantSource.SourceLocation);
                dl:SetWidth(window.ScrollFrame:GetWidth() - sourceX - 39);
                dl:SetJustifyH("LEFT");
                dl:SetPoint("TOPLEFT", d, "BOTTOMLEFT", 0, -5);
            end);
        else
            local d = f:CreateFontString(nil, nil, "GameFontNormal");
            d:SetTextColor(.96, .76, .53);
            d:SetText(specEnchantSource.Source);
            d:SetJustifyH("LEFT");
            d:SetWidth(window.ScrollFrame:GetWidth() - sourceX - 5);
            d:SetPoint("TOPLEFT", sourceX, -5);

            local dl = f:CreateFontString(nil, nil, "GameFontNormalSmall");
            dl:SetTextColor(.9, .88, .85);
            dl:SetText(specEnchantSource.SourceLocation);
            dl:SetWidth(window.ScrollFrame:GetWidth() - sourceX - 5);
            dl:SetJustifyH("LEFT");
            dl:SetPoint("TOPLEFT", d, "BOTTOMLEFT", 0, -5);
        end
    end);

    -- even if we are reusing, it may not be in the same order
    local _, count = string.gsub(specEnchantSource.Source, "/", "")
    if count > 1 then
        count = count - 1;
    else 
        count = 0;
    end
    return (46 + (count * 10));
end

function LBIS.EnchantList:UpdateItems()

    LBIS.BrowserWindow.Window.SlotDropDown:Show();
    LBIS.BrowserWindow.Window.GearSetDropDown:Hide();
    LBIS.BrowserWindow.Window.RankFilter:Hide();
    LBIS.BrowserWindow.Window.SourceDropDown:Hide();
    LBIS.BrowserWindow.Window.RaidDropDown:Hide();

    LBIS.BrowserWindow:UpdateItemsForSpec(function(point)

        local specId = LBIS:GetSpecId(LBISSettings.SelectedSpec);
        local specEnchants = LBIS.EnchantsBySpecAndId[specId];

        if specEnchants == nil then
            LBIS.BrowserWindow.Window.ShowUnavailable();
        end

        for enchantId, specEnchant in LBIS:spairs(specEnchants, itemSortFunction) do

            local specEnchantSource = LBIS.EnchantSources[specEnchant.Id];

            if specEnchantSource == nil then
                LBIS:Error(LBIS.UIText.MissingEnchantSource, specEnchant);
            else
                if LBIS:IsInSlot(specEnchant) then
                    point = LBIS.BrowserWindow:CreateItemRow(specEnchant, specEnchantSource, LBISSettings.SelectedSpec.."_"..specEnchantSource.Name.."_"..specEnchant.Id, point, createItemRow, function(f, updatedEnchant)
                        f.SpecEnchant = updatedEnchant;
                        if f.SlotText then f.SlotText:SetText(updatedEnchant.Slot:gsub("~", "/")) end
                    end)
                end
            end
        end
    end);
end