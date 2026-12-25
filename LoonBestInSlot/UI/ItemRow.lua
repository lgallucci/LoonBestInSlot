local clientSourceTypes = {
    { key = "Drop", global = "BATTLE_PET_SOURCE_1" },
    { key = "Quest", global = "BATTLE_PET_SOURCE_2" },
    { key = "Vendor", global = "BATTLE_PET_SOURCE_3" },
    { key = "Profession", global = "BATTLE_PET_SOURCE_4" },
    { key = "Reputation", global = "REPUTATION" },
};

function LBIS:GetSourceTypeDisplay(sourceType)
    for _, entry in ipairs(clientSourceTypes) do
        if sourceType == LBIS.L[entry.key] then
            local text = _G[entry.global];
            if type(text) == "string" and text ~= "" and
                (GetLocale() == "enUS" or text ~= entry.key or sourceType == entry.key) then
                return text;
            end
            break;
        end
    end
    return sourceType;
end

local function printItemSource(specItemSource, dl, printNumber, hiddenLocations)

    local text = "";

    local sourceText = specItemSource.Source;
    local sourceNumberText = specItemSource.SourceNumber;
    local sourceLocationText = specItemSource.SourceLocation;

    local sourceText1, sourceText2, sourceText3 = strsplit("~", sourceText);
    local sourceNumberText1, sourceNumberText2, sourceNumberText3 = strsplit("~", sourceNumberText);
    local sourceLocationText1, sourceLocationText2, sourceLocationText3 = strsplit("~", sourceLocationText);

    local function printSourceText(sourceText, sourceNumberText, sourceLocationText, row)
        if row > 1 then
            text = text.."\n"
        end

        local sourceSplit = { strsplit("&", sourceText) };
        local sourceNumberSplit = { strsplit("&", sourceNumberText) };

		local first = false;
        for index, source in pairs(sourceSplit) do		
			if first then
				text = text.." & ";
			else
				first = true;
			end
            text = text..strtrim(source);
			if sourceNumberSplit[index] ~= nil and printNumber then
				local trimNumber = strtrim(sourceNumberSplit[index]);
				if trimNumber ~= "" and trimNumber ~= "0" and trimNumber ~= "1" then
					text = text.." ("..trimNumber..")";
				end
			end
        end

        if sourceLocationText ~= nil and sourceLocationText ~= "" and not hiddenLocations[row] then
            text = text.." - "..sourceLocationText;
        end
    end

    if sourceText1 ~= nil and sourceText1 ~= "" then
        printSourceText(sourceText1, sourceNumberText1, sourceLocationText1, 1);
    end

    if sourceText2 ~= nil and sourceText2 ~= "" then
        printSourceText(sourceText2, sourceNumberText2, sourceLocationText2, 2);
    end

    if sourceText3 ~= nil and sourceText3 ~= "" then
		printSourceText(sourceText3, sourceNumberText3, sourceLocationText3, 3);
    end

    dl:SetText(text);
end

local function createSourceTypeText(specItemSource)

    local function getSourceColor(sourceType)
        if sourceType == LBIS.L["Profession"] then
            return "|cFF33ADFF";
        elseif sourceType == LBIS.L["Reputation"] then
            return "|cFF23E4C4";
        elseif sourceType == LBIS.L["Quest"] then
            return "|cFFFFB38A";
        elseif sourceType == LBIS.L["Dungeon Token"] then
            return "|cFFFF276D";
        elseif sourceType == LBIS.L["Tier Token"] then
            return "|cFFFC6A03";
        elseif sourceType == LBIS.L["Vendor"] then
            return "|cFF43DC00";
        elseif sourceType == LBIS.L["PvP"] then
            return "|cFFE52AED";
        elseif sourceType == LBIS.L["Drop"] then
            return "|cFF7727FF";
        elseif sourceType == LBIS.L["Transmute"] then
            return "|cFFFC6A03";
        else
            return "|cFFFFFFFF";
        end
    end

    local sourceType1, sourceType2 = strsplit("~", specItemSource.SourceType)    

    --Create Drop Text
    local dtColor = getSourceColor(sourceType1);
    local text = dtColor..LBIS:GetSourceTypeDisplay(sourceType1);

    if sourceType2 ~= nil then
        dtColor = getSourceColor(sourceType2);
        text = text.."|cFFCCCCCC/"..dtColor..LBIS:GetSourceTypeDisplay(sourceType2);
    end
	return text;
end

local ownershipTextures = {
    player = "Interface/AddOns/LoonBestInSlot/Icons/checkmark.tga",
    bag = "Interface/AddOns/LoonBestInSlot/Icons/bag.tga",
    bank = "Interface/AddOns/LoonBestInSlot/Icons/bank.tga",
};
local ownershipText = {
    player = "OwnershipEquipped",
    bag = "OwnershipBags",
    bank = "OwnershipBank",
};
local professionNames = { "Alchemy", "Blacksmithing", "Enchanting", "Engineering", "Leatherworking", "Tailoring" };

function LBIS:UpdateItemOwnership(f)
    local ownership = LBIS.UserItems[f.SpecItem.Id];
    local texture = ownershipTextures[ownership];
    local tooltipOpen = GameTooltip:IsShown() and GameTooltip:IsOwned(f.OwnershipButton);
    if texture then
        f.OwnershipTexture:SetTexture(texture);
        f.OwnershipTexture:Show();
        f.OwnershipButton:Show();
        if tooltipOpen then GameTooltip:SetText(LBIS.UIText[ownershipText[ownership]]) end
    else
        f.OwnershipTexture:Hide();
        f.OwnershipButton:Hide();
        if tooltipOpen then GameTooltip:Hide() end
    end
end

function LBIS.CreateItemRow(f, specItem, specItemSource)
    f.SpecItem = specItem;
    f.OwnershipTexture = f:CreateTexture(nil, "BACKGROUND");
    f.OwnershipTexture:SetSize(24, 24);
    f.OwnershipTexture:SetPoint("TOPRIGHT", -2, -6);
    f.OwnershipButton = CreateFrame("Frame", nil, f);
    f.OwnershipButton:SetSize(24, 24);
    f.OwnershipButton:SetPoint("TOPRIGHT", f, -2, -6);
    f.OwnershipButton:EnableMouse(true);
    f.OwnershipButton:SetScript("OnEnter", function(self)
        local text = ownershipText[LBIS.UserItems[f.SpecItem.Id]];
        if text then
            GameTooltip:SetOwner(self, "ANCHOR_LEFT");
            GameTooltip:SetText(LBIS.UIText[text]);
            GameTooltip:Show();
        end
    end);
    f.OwnershipButton:SetScript("OnLeave", function() GameTooltip:Hide() end);
    LBIS.BrowserWindow:BindRowHover(f, f.OwnershipButton);
    LBIS:UpdateItemOwnership(f);

    LBIS:GetItemInfo(specItem.Id, function(item)
        local window = LBIS.BrowserWindow.Window;

        if item == nil or item.Id == nil or item.Link == nil or item.Type == nil then
            LBIS:Error(LBIS.UIText.LoadItemFailed:format(specItem.Id));
        end
        --Create Item Button and Text

        local b = CreateFrame("Button", nil, f);
        b:SetSize(32, 32);
        local bt = b:CreateTexture();
        bt:SetAllPoints();
        bt:SetTexture(item.Texture);
        b:SetPoint("TOPLEFT", f, 2, -5);

        LBIS:SetTooltipOnButton(b, item);
        LBIS.BrowserWindow:BindRowHover(f, b);

        local t = f:CreateFontString(nil, nil, "GameFontNormal");
        t:SetText((item.Link or item.Name):gsub("[%[%]]", ""));
        t:SetPoint("TOPLEFT", b, "TOPRIGHT", 2, -2);

        local itemType = item.Type;
        if item.Subtype and item.Type ~= item.Subtype then
            itemType = item.Type .. ", " .. item.Subtype;
        end
        itemType = itemType.. ", "..specItem.Slot;
        local st = f:CreateFontString(nil, nil,"GameFontNormalSmall");
        st:SetTextColor(.6, .6, .6);
        st:SetText(itemType:gsub("~", "/"));
        st:SetPoint("BOTTOMLEFT", b, "BOTTOMRIGHT", 2, 2);

        local pt = f:CreateFontString(nil, nil, "GameFontNormal");
        pt:SetText("("..f.SpecItem.Bis..")");
        pt:SetPoint("TOPLEFT", t, "TOPRIGHT", 4, 0);
        f.BisText = pt;

		local d = f:CreateFontString(nil, nil, "GameFontNormal");
		d:SetText(createSourceTypeText(specItemSource));
		d:SetJustifyH("LEFT");
		d:SetWidth(window.ScrollFrame:GetWidth() / 2);
		d:SetPoint("TOPLEFT", (window.ScrollFrame:GetWidth() / 2), -5);

        local dl = f:CreateFontString(nil, nil, "GameFontNormalSmall");
        dl:SetTextColor(.9, .9, .9);

        local function showSourceButtons(items, text, isSpell)
            local itemSize = #items > 1 and 22 or 28;
            local previous;
            for _, sourceItem in ipairs(items) do
                local button = CreateFrame("Button", nil, f);
                button:SetSize(itemSize, itemSize);
                local texture = button:CreateTexture();
                texture:SetAllPoints();
                texture:SetTexture(sourceItem.Texture);
                if previous then
                    local plus = f:CreateFontString(nil, nil, "GameFontNormalSmall");
                    plus:SetTextColor(.9, .9, .9);
                    plus:SetText("+");
                    plus:SetPoint("RIGHT", previous, "LEFT", -1, 0);
                    button:SetPoint("RIGHT", plus, "LEFT", -1, 0);
                else
                    button:SetPoint("TOPRIGHT", -40, -16);
                end
                LBIS:SetTooltipOnButton(button, sourceItem, isSpell,
                    isSpell and LBIS.UIText.ProfessionSourceHelp or LBIS.UIText.ItemSourceHelp);
                LBIS.BrowserWindow:BindRowHover(f, button);
                previous = button;
            end
            local label = f:CreateFontString(nil, nil, "GameFontNormalSmall");
            label:SetText(text);
            label:SetPoint("BOTTOMLEFT", previous, "TOPLEFT", 0, 3);
        end

        local sourceTypes = { strsplit("~", specItemSource.SourceType) };
        local sourceNames = { strsplit("~", specItemSource.Source) };
        local locations = { strsplit("~", specItemSource.SourceLocation) };
        local professionSpells, hiddenLocations, seenSpells = {}, {}, {};
        local hasProfession = false;
        for _, sourceType in ipairs(sourceTypes) do
            if sourceType == LBIS.L["Profession"] then hasProfession = true end
        end
        for index, location in ipairs(locations) do
            local sourceType = #sourceTypes == 1 and sourceTypes[1] or
                (#sourceTypes == #locations and sourceTypes[index]);
            if not sourceType and hasProfession and sourceNames[index] then
                -- SourceType lists distinct types, so repeated sources need their profession label.
                local level = sourceNames[index]:match(" %((%d+)%)$");
                if level then
                    for _, profession in ipairs(professionNames) do
                        if sourceNames[index] == LBIS.L[profession.." ("..level..")"] then
                            sourceType = LBIS.L["Profession"];
                            break;
                        end
                    end
                end
            end
            local spellId = tonumber(location);
            if sourceType == LBIS.L["Profession"] and spellId and spellId > 0 then
                hiddenLocations[index] = true;
                if not seenSpells[spellId] then
                    seenSpells[spellId] = true;
                    table.insert(professionSpells, spellId);
                end
            end
        end
        local printNumber = specItemSource.SourceType ~= LBIS.L["Tier Token"] and
            specItemSource.SourceType ~= LBIS.L["Transmute"] and
            not (specItemSource.SourceType == LBIS.L["Profession"] and #professionSpells > 0);
        local function renderSource()
            printItemSource(specItemSource, dl, printNumber, hiddenLocations);
        end

        if specItemSource.SourceType == LBIS.L["Tier Token"] then
            local tokenNumber, tokenNumber2 = strsplit('~', specItemSource.SourceNumber);
            LBIS:GetItemInfo(tonumber(tokenNumber), function(tierToken)
                if tokenNumber2 ~= nil and tokenNumber2 ~= tokenNumber then
                    LBIS:GetItemInfo(tonumber(tokenNumber2), function(tierToken2)
                        showSourceButtons({ tierToken, tierToken2 }, LBIS.L["Token"]..":", false);
                    end);
                else 
                    showSourceButtons({ tierToken }, LBIS.L["Token"]..":", false);
                end
            end);
        elseif specItemSource.SourceType == LBIS.L["Transmute"] then
            LBIS:GetItemInfo(tonumber(specItemSource.SourceNumber), function(dungeonToken)
                showSourceButtons({ dungeonToken }, LBIS.UIText.SourceLabel, false);
            end);
        elseif #professionSpells > 0 then
            local spells, remaining = {}, #professionSpells;
            for index, spellId in ipairs(professionSpells) do
                LBIS:GetSpellInfo(spellId, function(professionSpell)
                    spells[index] = professionSpell;
                    remaining = remaining - 1;
                    if remaining == 0 then
                        local skillName = type(SKILL) == "string" and SKILL ~= "" and SKILL or "Skill";
                        showSourceButtons(spells, skillName..":", true);
                    end
                end);
            end
        end
        renderSource();
        dl:SetPoint("TOPLEFT", d, "BOTTOMLEFT", 0, -5);
        f.WatchQuestSource = function()
            LBIS:WatchQuestSource(specItemSource, f, function()
                if f.SpecItem.Id == specItem.Id then
                    renderSource();
                end
            end);
        end;
        f.WatchQuestSource();
        dl:SetJustifyH("LEFT");
    end);

    -- even if we are reusing, it may not be in the same order
    local _, count = string.gsub(specItemSource.Source, "~", "")
    if count > 1 then
        count = count - 1;
    else 
        count = 0;
    end
    return (46 + (count * 10));
end

