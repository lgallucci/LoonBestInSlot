LBIS.ReCacheDate = time({year=2025, month=11, day=20, hour=00})
LBIS.SpellCache = {};
LBIS.ItemCacheRetryCount = {};

function LBIS:LoadGuides()
    LBIS:LoadDruidBalance()
    LBIS:LoadDruidCat()
    LBIS:LoadDruidBear()
    LBIS:LoadDruidRestoration()
    LBIS:LoadHunterBeastMastery()
    LBIS:LoadHunterMarksmanship()
    LBIS:LoadHunterSurvival()
    LBIS:LoadMageArcane()
    LBIS:LoadMageFire()
    LBIS:LoadMageFrost()
    LBIS:LoadPaladinHoly()
    LBIS:LoadPaladinProtection()
    LBIS:LoadPaladinRetribution()
    LBIS:LoadPriestHoly()
    LBIS:LoadPriestShadow()
    LBIS:LoadShamanElemental()
    LBIS:LoadShamanEnhancement()
    LBIS:LoadShamanRestoration()
    LBIS:LoadWarlockAffliction()
    LBIS:LoadWarlockDemonology()
    LBIS:LoadWarlockDestruction()
    LBIS:LoadWarriorArms()
    LBIS:LoadWarriorFury()
    LBIS:LoadWarriorProtection()
    LBIS:LoadPriestDiscipline()
    LBIS:LoadRogueAssassination()
    LBIS:LoadRogueCombat()
    LBIS:LoadRogueSubtlety()
end

function LBIS:PreCacheItems()
    if LBIS.AllItemsCached then return LBIS.AllItemsCached; end

    LBIS.AllItemsCached = true;
    --If cache date is updated (because of cache changing) reset the cache
    if (not LBISServerSettings.LastCacheDate or LBISServerSettings.LastCacheDate < LBIS.ReCacheDate) then
        print(LBIS.UIText.CacheCleared);
        LBISServerSettings.ItemCache = {};
        LBISServerSettings.LastCacheDate = time();
    end

    --If language is switched between logins, reset cache
    if (GetLocale() ~= LBISServerSettings.CurrentLocale) then
        print(LBIS.UIText.CacheLocaleChanged);
        LBISServerSettings.CurrentLocale = GetLocale();
        LBISServerSettings.ItemCache = {};
        LBISServerSettings.LastCacheDate = time();
    end

    for prioSpec in pairs(LBISServerSettings.CustomList) do
        for prioSlot in pairs(LBISServerSettings.CustomList[prioSpec]) do
            LBIS:ConvertCustomList(LBISServerSettings.CustomList[prioSpec][prioSlot]);
        end
    end

    for itemId, _ in pairs(LBIS.ItemSources) do
        if itemId and itemId ~= 0 then
            LBIS:CacheItem(itemId);
        end
    end
    return LBIS.AllItemsCached;
end

function LBIS:ConvertCustomList(list)
    for index, item in pairs(list) do
        if type(item) == "number" then
            list[index] = { Id = item, Rank = "#"..index };
        elseif type(item) == "table" then
            if item.Id == nil and item.ItemId ~= nil then
                item.Id = item.ItemId;
            end
            if item.Rank == nil and item.TooltipText ~= nil then
                local text = item.TooltipText;
                item.Rank = type(text) == "string" and (text:match("^Custom (#%d+)$") or text) or text;
            end
        end
    end
end

function LBIS:CacheItem(itemId)
    LBIS:GetItemInfo(itemId, function(cacheItem)
        if cacheItem and cacheItem.Name ~= nil then
            LBIS.ItemCacheRetryCount[itemId] = nil;
        else
            LBIS:ReCacheItem(itemId)
        end
    end);
end

function LBIS:ReCacheItem(itemId)

    LBIS.ItemCacheRetryCount[itemId] = (LBIS.ItemCacheRetryCount[itemId] or 0) + 1;

    if LBIS.ItemCacheRetryCount[itemId] <= 5 and C_Timer and C_Timer.After then
        C_Timer.After(1, function()
            LBIS:CacheItem(itemId)
        end);
        return;
    end

    LBIS:GetItemInfo(itemId, function(cacheItem)
        if not cacheItem or cacheItem.Name == nil then
            LBIS:Error(LBIS.UIText.CacheItemFailed:format(itemId), cacheItem);
        end
    end);
end

function LBIS:TableLength(T)
  local count = 0
  for _ in pairs(T) do count = count + 1 end
  return count
end

local itemSlots = {};
itemSlots["INVTYPE_NON_EQUIP"] = LBIS.L["None"];
itemSlots["INVTYPE_HEAD"] = LBIS.L["Head"];
itemSlots["INVTYPE_NECK"] = LBIS.L["Neck"];
itemSlots["INVTYPE_SHOULDER"] = LBIS.L["Shoulder"];
itemSlots["INVTYPE_BODY"] = LBIS.L["Shirt"];
itemSlots["INVTYPE_CHEST"] = LBIS.L["Chest"];
itemSlots["INVTYPE_WAIST"] = LBIS.L["Waist"];
itemSlots["INVTYPE_LEGS"] = LBIS.L["Legs"];
itemSlots["INVTYPE_FEET"] = LBIS.L["Feet"];
itemSlots["INVTYPE_WRIST"] = LBIS.L["Wrist"];
itemSlots["INVTYPE_HAND"] = LBIS.L["Hands"];
itemSlots["INVTYPE_FINGER"] = LBIS.L["Ring"];
itemSlots["INVTYPE_TRINKET"] = LBIS.L["Trinket"];
itemSlots["INVTYPE_WEAPON"] = LBIS.L["Main Hand"].."/"..LBIS.L["Off Hand"];
itemSlots["INVTYPE_SHIELD"] = LBIS.L["Off Hand"];
itemSlots["INVTYPE_RANGED"] = LBIS.L["Ranged"];
itemSlots["INVTYPE_CLOAK"] = LBIS.L["Back"];
itemSlots["INVTYPE_BAG"] = LBIS.L["Bag"];
itemSlots["INVTYPE_TABARD"] = LBIS.L["Tabard"];
itemSlots["INVTYPE_ROBE"] = LBIS.L["Chest"];
itemSlots["INVTYPE_WEAPONMAINHAND"] = LBIS.L["Main Hand"];
itemSlots["INVTYPE_2HWEAPON"] = LBIS.L["Main Hand"];
itemSlots["INVTYPE_WEAPONOFFHAND"] = LBIS.L["Off Hand"];
itemSlots["INVTYPE_HOLDABLE"] = LBIS.L["Off Hand"];
itemSlots["INVTYPE_AMMO"] = LBIS.L["Ammo"];
itemSlots["INVTYPE_THROWN"] = LBIS.L["Ranged"];
itemSlots["INVTYPE_RANGEDRIGHT"] = LBIS.L["Ranged"];
itemSlots["INVTYPE_QUIVER"] = LBIS.L["Quiver"];
itemSlots["INVTYPE_RELIC"] = LBIS.L["Ranged"];
function LBIS:GetItemInfo(itemId, returnFunc)

    if itemId == nil or not itemId or itemId <= 0 then
        returnFunc({ Name = nil, Link = nil, Quality = nil, Type = nil, SubType = nil, Texture = nil, Class = nil, Slot = nil });
        return;
    end

    local cachedItem = LBISServerSettings.ItemCache[itemId];

    if cachedItem then
        returnFunc(cachedItem);
    else
        local itemCache = Item:CreateFromItemID(itemId)

        itemCache:ContinueOnItemLoad(function()
            local itemId, itemType, subType, itemSlot, _, classId = C_Item.GetItemInfoInstant(itemId);
            local name = itemCache:GetItemName();

            local newItem = {
                Id = itemId,
                Name = name,
                Link = itemCache:GetItemLink(),
                Quality = itemCache:GetItemQuality(),
                Type = itemType,
                SubType = subType,                
                Texture = itemCache:GetItemIcon(),
                Class = classId,
                Slot = itemSlots[itemSlot]
            };

            if name and LBIS.ItemSources[itemId] ~= nil then
                LBISServerSettings.ItemCache[itemId] = newItem;
            end

            returnFunc(newItem);
        end);
    end
end

function LBIS:GetSpellInfo(spellId, returnFunc)

    if not spellId or spellId <= 0 then
        returnFunc({ Name = nil, Link = nil, Quality = nil, Type = nil, SubType = nil, Texture = nil });
    end

    local cachedSpell = LBIS.SpellCache[spellId];

    if cachedSpell then
        returnFunc(cachedSpell);
    else
        local spellCache = Spell:CreateFromSpellID(spellId)

        spellCache:ContinueOnSpellLoad(function()
            local name = spellCache:GetSpellName();

            local newSpell = {
                Id = spellId,
                Name = name,
                SubText = spellCache:GetSpellSubtext(),
                Texture = C_Spell.GetSpellTexture(spellId)
            };

            if name then
                LBIS.SpellCache[spellId] = newSpell;
            end

            returnFunc(newSpell);
        end);
    end
end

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

--- Opts:
---     name (string): Name of the dropdown (lowercase)
---     parent (Frame): Parent frame of the dropdown.
---     items (Table): Strings or tables with name and items for a submenu.
---     actionItems (Table): Optional buttons, with items for a submenu.
---     defaultVal (String): String value for the dropdown to default to (empty otherwise).
---     displayFunc (Function): Optional display text for a stored option value.
---     changeFunc (Function): A custom function to be called, after selecting a dropdown option.
function LBIS:CreateDropdown(opts, width)
    local dropdown = CreateFrame("DropdownButton", nil, opts.parent, "WowStyle1DropdownTemplate")
    local selected = opts.defaultVal or ""

    local function display(value)
        return opts.displayFunc and opts.displayFunc(value) or value
    end

    dropdown:SetWidth(width)
    dropdown:SetDefaultText(display(selected))
    function dropdown:SetSelectedValue(value)
        selected = value;
        self:SetDefaultText(display(value));
    end
    -- Nested radios would otherwise display only their own text (the spec), so show the full value.
    dropdown:SetSelectionTranslator(function(selection)
        return display(selection.data)
    end)
    dropdown:SetupMenu(function(_, root)
        local function addRadio(menu, value)
            local text, data = value, value
            if type(value) == "table" then
                text, data = value.text, value.value
            end
            text = display(text)
            menu:CreateRadio(text, function(option)
                return option == selected
            end, function(option)
                selected = option
                opts.changeFunc(dropdown, option)
            end, data)
        end

        for _, value in ipairs(opts.items) do
            if type(value) == "table" then
                local submenu = root:CreateButton(value.name)
                submenu:SetScrollMode(400)
                for _, option in ipairs(value.items) do
                    addRadio(submenu, option)
                end
            else
                addRadio(root, value)
            end
        end

        if opts.actionItems and #opts.actionItems > 0 then
            root:CreateDivider();
            for _, action in ipairs(opts.actionItems) do
                if action.items then
                    local submenu = root:CreateButton(action.text);
                    for _, item in ipairs(action.items) do
                        submenu:CreateButton(item.text, item.func);
                    end
                else
                    root:CreateButton(action.text, action.func);
                end
            end
        end
    end)

    local dd_title = dropdown:CreateFontString(nil, 'OVERLAY', 'GameFontNormalSmall')
    dd_title:SetText(opts.title)
    dd_title:SetPoint("RIGHT", dropdown, "LEFT", -5, 0)
    dropdown.Label = dd_title

    return dropdown
end

local itemIsOnEnter = nil;
function LBIS:SetTooltipOnButton(b, item, isSpell)

    b.ItemId = item.Id;
    b.ItemLink = item.Link;

    b.ShowTooltip = function ()
        GameTooltip:SetOwner(b, "ANCHOR_RIGHT");
        GameTooltip:SetItemByID(b.ItemId);
        GameTooltip:Show();
    end

    b.HideTooltip = function ()
        GameTooltip:Hide();
    end

    b:SetScript("OnClick", 
        function(self, button)
            if button == "LeftButton" then
                if isSpell then
                    HandleModifiedItemClick(GetSpellLink(b.ItemId));
                else
                    HandleModifiedItemClick(b.ItemLink);
                end
            end
        end
    );

    b:SetScript("OnEnter",
        function(self)
            GameTooltip:SetOwner(self, "ANCHOR_LEFT");
            if isSpell == nil or isSpell == false then
                GameTooltip:SetItemByID(b.ItemId);
            else
                GameTooltip:SetSpellByID(b.ItemId);
            end
            GameTooltip:Show();
            itemIsOnEnter = GameTooltip;

            if IsShiftKeyDown() and itemIsOnEnter then
                GameTooltip_ShowCompareItem(GameTooltip)
            end
        end
    );

    b:SetScript("OnLeave", 
        function(self)
            itemIsOnEnter = nil;
            GameTooltip:SetOwner(UIParent, "ANCHOR_NONE");
            GameTooltip:Hide();
        end
    );
end

function LBIS:RegisterTooltip()
    LBIS:RegisterEvent("MODIFIER_STATE_CHANGED", function(key, down)
        if itemIsOnEnter then
            if IsShiftKeyDown() then
                GameTooltip_ShowCompareItem(itemIsOnEnter)
            else
                ShoppingTooltip1:Hide()
                ShoppingTooltip2:Hide()
            end
        end
    end);
end

function LBIS:spairs(t, order)

    -- collect the keys
    local keys = {}

    if t ~= nil then
        for k in pairs(t) do keys[#keys+1] = k end

        -- if order function given, sort by it by passing the table and keys a, b,
        -- otherwise just sort the keys 
        if order then
            table.sort(keys, function(a,b) return order(t, a, b) end)
        else
            table.sort(keys)
        end
    end
    -- return the iterator function
    local i = 0
    return function()
        i = i + 1
        if keys[i] then
            return keys[i], t[keys[i]]
        end
    end
end

function LBIS:Dump(o)
    if type(o) == 'table' then
       local s = '{ '
       for k,v in pairs(o) do
          if type(k) ~= 'number' then k = '"'..k..'"' end
          s = s .. '['..k..'] = ' .. LBIS:Dump(v) .. ','
       end
       return s .. '} '
    else
       return tostring(o)
    end
end

local function stringify(object)
    local objectType = type(object);
    local debugString = "";

    if objectType == "table" then
        debugString = LBIS:Dump(object);
    elseif objectType == "number" or objectType == "boolean" then
        debugString = tostring(object);
    elseif objectType == "nil" then
        debugString = "nil";
    elseif objectType == "string" then
        debugString = object;
    else
        debugString = "Tried to debug an unknown type: "..objectType;
    end
    return debugString
end

function LBIS:Debug(startString, object)
    if LBIS.Debugging then
        print("LBIS:"..startString..stringify(object));
    end
end

function LBIS:Error(startString, object)
    if object == nil then
        print("LoonBestInSlot ERROR:"..startString);
    else
        print("LoonBestInSlot ERROR:"..startString..stringify(object));
    end
end

function LBIS:GetItemIdFromLink(itemLink)
    return itemLink:match("item:(%d+)");
end

function LBIS:DeepCopy(src, dst)
	if type(src) ~= "table" then return {} end
	if type(dst) ~= "table" then dst = {} end
	for k, v in pairs(src) do
		if type(v) == "table" then
			dst[k] = LBIS:DeepCopy(v, dst[k])
		elseif type(v) ~= type(dst[k]) then
			dst[k] = v
		end
	end
	return dst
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
            return "|cFFFFEF27";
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
        text = text.."|cFFFFD100/"..dtColor..LBIS:GetSourceTypeDisplay(sourceType2);
    end
	return text;
end

local ownershipTextures = {
    player = "Interface/AddOns/LoonBestInSlot/Icons/checkmark.tga",
    bag = "Interface/AddOns/LoonBestInSlot/Icons/bag.tga",
    bank = "Interface/AddOns/LoonBestInSlot/Icons/bank.tga",
};
local professionNames = { "Alchemy", "Blacksmithing", "Enchanting", "Engineering", "Leatherworking", "Tailoring" };

function LBIS:UpdateItemOwnership(f)
    local texture = ownershipTextures[LBIS.UserItems[f.SpecItem.Id]];
    if texture then
        f.OwnershipTexture:SetTexture(texture);
        f.OwnershipTexture:Show();
    else
        f.OwnershipTexture:Hide();
    end
end

function LBIS.CreateItemRow(f, specItem, specItemSource)
    f.SpecItem = specItem;
    f.OwnershipTexture = f:CreateTexture(nil, "BACKGROUND");
    f.OwnershipTexture:SetSize(24, 24);
    f.OwnershipTexture:SetPoint("TOPRIGHT", -2, -6);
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
                    plus:SetText("+");
                    plus:SetPoint("RIGHT", previous, "LEFT", -1, 0);
                    button:SetPoint("RIGHT", plus, "LEFT", -1, 0);
                else
                    button:SetPoint("TOPRIGHT", -40, -16);
                end
                LBIS:SetTooltipOnButton(button, sourceItem, isSpell);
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

local zoneAliases = {
    [LBIS.Z["Blackrock Spire"]] = { LBIS.Z["Lower Blackrock Spire"], LBIS.Z["Upper Blackrock Spire"] },
    [LBIS.Z["Scholomance"]] = { LBIS.Z["Darkmaster Gandling - Scholomance"] },
    [LBIS.Z["Stratholme"]] = { LBIS.Z["Stratholme Live"] },
};

function LBIS:IsInZone(specItem)
    local zone, _ = gsub(gsub(specItem.SourceLocation, "%(25H%)", "(25)"), "%(10H%)", "(10)")
    local selectedZone = LBISSettings.SelectedZone;

    if selectedZone == LBIS.L["All"] then
        return true;
    elseif strfind(zone, selectedZone, 1, true) ~= nil then
        return true;
    end

    local aliases = zoneAliases[selectedZone];
    if aliases then
        for _, alias in ipairs(aliases) do
            if zone == alias then
                return true;
            end
        end
    end
    return false;
end

function LBIS:IsInSlot(specItem)
    if LBISSettings.SelectedSlot == LBIS.L["All"] then
        return true;
    end
    for _, slot in ipairs(LBIS:GetSlots(specItem)) do
        if slot == LBISSettings.SelectedSlot then
            return true;
        end
    end
    return false;
end

function LBIS:IsInSource(specItem)
    if LBISSettings.SelectedSourceType == LBIS.L["All"] then
        return true;
    elseif strfind(specItem.SourceType, LBISSettings.SelectedSourceType) ~= nil then
        return true;
    end
    return false;
end

function LBIS:MeasureCode(codeName, func)

    --local startTime = time();

    func();

    --print(codeName.." took "..time() - startTime);

end