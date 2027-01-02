LBIS.GearSets = {};

local defaultCustomList = {
	[LBIS.L["Head"]] = {},
	[LBIS.L["Shoulder"]] = {},
	[LBIS.L["Back"]] = {},
	[LBIS.L["Chest"]] = {},
	[LBIS.L["Wrist"]] = {},
	[LBIS.L["Hands"]] = {},
	[LBIS.L["Waist"]] = {},
	[LBIS.L["Legs"]] = {},
	[LBIS.L["Feet"]] = {},
	[LBIS.L["Neck"]] = {},
	[LBIS.L["Ring"]] = {},
	[LBIS.L["Trinket"]] = {},
	[LBIS.L["Main Hand"]] = {},
	[LBIS.L["Off Hand"]] = {},
	[LBIS.L["Ranged"]] = {}
};
local drafts = {};

function LBIS.GearSets:ClearDraft(specId)
    drafts[specId] = nil;
end

function LBIS.GearSets:ClearDrafts()
    drafts = {};
end

function LBIS.GearSets:GetGearSets(specId)
    local spec = LBIS.ClassSpec[specId];
    if not spec then return {} end
    if spec.Custom then return LBIS:GetGuideGearSets(specId) end
    drafts[specId] = drafts[specId] or LBIS:CreateDefaultGearSets(specId);
    return drafts[specId];
end

function LBIS.GearSets:CreateGearSet(specId, name)
    name = strtrim(name);
    local sets = self:GetGearSets(specId);
    if not LBIS.ClassSpec[specId] or not LBIS:IsValidGearSetName(name) then
        LBIS:Error(LBIS.UIText.ChooseGearSetName);
        return false;
    end
    for existing in pairs(sets) do
        if existing:lower() == name:lower() then
            LBIS:Error(LBIS.UIText.DuplicateGearSet);
            return false;
        end
    end
    sets[name] = {};
    LBIS:SaveCustomOverride(specId, sets);
    LBISSettings.SelectedEditGearSet = name;
    return true;
end

function LBIS.GearSets:DeleteGearSet(specId, name)
    local sets = self:GetGearSets(specId);
    if not LBIS.ClassSpec[specId] or not name or not sets[name] then
        LBIS:Error(LBIS.UIText.MissingGearSet);
        return false;
    end
    sets[name] = nil;
    LBIS:SaveCustomOverride(specId, sets);
    if LBISSettings.SelectedEditGearSet == name then LBISSettings.SelectedEditGearSet = nil end
    return true;
end

function LBIS.GearSets:RenameGearSet(specId, oldName, newName)
    local sets = self:GetGearSets(specId);
    if not LBIS.ClassSpec[specId] or not oldName or not sets[oldName] then
        LBIS:Error(LBIS.UIText.MissingGearSet);
        return false;
    end
    newName = strtrim(newName);
    if not LBIS:IsValidGearSetName(newName) then
        LBIS:Error(LBIS.UIText.ChooseGearSetName);
        return false;
    end
    if oldName == newName then return true end
    for existing in pairs(sets) do
        if existing ~= oldName and existing:lower() == newName:lower() then
            LBIS:Error(LBIS.UIText.DuplicateGearSet);
            return false;
        end
    end
    sets[newName], sets[oldName] = sets[oldName], nil;
    LBIS:SaveCustomOverride(specId, sets);
    if LBIS:GetSpecId(LBISSettings.SelectedSpec) == specId then
        if LBISSettings.SelectedEditGearSet == oldName then LBISSettings.SelectedEditGearSet = newName end
        if LBISSettings.SelectedGearSet == oldName then LBISSettings.SelectedGearSet = newName end
    end
    return true;
end

function LBIS.GearSets:EnsureSlots(savedCustomList)
    for slot in pairs(defaultCustomList) do
        if savedCustomList[slot] == nil then
            savedCustomList[slot] = {};
        end
    end
end
