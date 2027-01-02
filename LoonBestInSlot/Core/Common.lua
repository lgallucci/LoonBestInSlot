function LBIS:LoadLoonGuides()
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

LBIS.GuideSourceLoaders = {
    Loon = function() LBIS:LoadLoonGuides() end,
};

local loadedImportSource;

local function getGuideSourceLoader(source)
    local loader = LBIS.GuideSourceLoaders[source];
    if not loader then error("Unknown guide import source: "..tostring(source)) end
    return loader;
end

function LBIS:LoadGuides(source)
    source = source or (LBISSettings and LBISSettings.SelectedImportSource) or "Loon";
    local loader = getGuideSourceLoader(source);
    loader();
    loadedImportSource = source;
end

function LBIS:SetImportSource(source)
    local loader = getGuideSourceLoader(source);
    if source == loadedImportSource then
        LBISSettings.SelectedImportSource = source;
        return;
    end
    if LBIS.BrowserWindow and LBIS.BrowserWindow.InvalidateGuideRows then
        LBIS.BrowserWindow:InvalidateGuideRows();
    end
    loadedImportSource = nil;
    LBIS:ClearGuideData();
    LBIS.GearSets:ClearDrafts();
    loader();
    LBIS:LoadCustomSpecs();
    loadedImportSource = source;
    LBISSettings.SelectedImportSource = source;
    LBIS:RefreshSettings();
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

function LBIS:TableLength(T)
  local count = 0
  for _ in pairs(T) do count = count + 1 end
  return count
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
function LBIS:SetTooltipOnButton(b, item, isSpell, description)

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
            if description then
                GameTooltip:AddLine(" ");
                GameTooltip:AddLine(description, 1, 1, 1, true);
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


function LBIS:MeasureCode(codeName, func)

    --local startTime = time();

    func();

    --print(codeName.." took "..time() - startTime);

end