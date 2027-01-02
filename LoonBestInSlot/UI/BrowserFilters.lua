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

function LBIS:IsInGuideSource(specItem)
    local selected = LBISSettings.SelectedGuideSource;
    if not selected or selected == LBIS.L["All"] then
        return true;
    elseif selected == LBIS.L["Imported"] then
        return not specItem.UserCreated;
    elseif selected == LBIS.L["Custom"] then
        return specItem.UserCreated == true;
    end
    return true;
end

