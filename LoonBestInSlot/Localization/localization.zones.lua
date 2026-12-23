-- AreaTable IDs from the WoWSims Forever database, not UI map IDs.
local clientAreas = {
    { "Alcaz Prison", 16620 },
    { "Alterac Mountains", 36 },
    { "Alterac Valley", 2597 },
    { "Arathi Basin", 3358 },
    { "Azshara", 16 },
    { "Badlands", 3 },
    { "Barrow Deeps", 16871 },
    { "Blackfathom Deeps", 719 },
    { "Blackmaw Hold", 16554 },
    { "Blackrock Depths", 1584 },
    { "Blackrock Spire", 1583 },
    { "Blasted Lands", 4 },
    { "Booty Bay", 35 },
    { "Burning Steppes", 46 },
    { "City of Dalaran", 16544 },
    { "Darnassus", 1657 },
    { "Deadwind Pass", 41 },
    { "Dire Maul", 2557 },
    { "Dustwallow Marsh", 15 },
    { "Eastern Plaguelands", 139 },
    { "Excavation Site: Wetlands", 16732 },
    { "Felwood", 361 },
    { "Feralas", 357 },
    { "Gnomeregan", 721 },
    { "Hyjal Summit", 16597 },
    { "Ironforge", 1537 },
    { "Krol'dok Stronghold", 16842 },
    { "Maraudon", 2100 },
    { "Moonglade", 493 },
    { "Mount Hyjal", 616 },
    { "Onyxia's Lair", 2159 },
    { "Orgrimmar", 1637 },
    { "Ragefire Chasm", 2437 },
    { "Razorfen Downs", 722 },
    { "Razorfen Kraul", 491 },
    { "Riverglades", 16591 },
    { "Ruins of Lordaeron", 16611 },
    { "Scarlet Monastery", 796 },
    { "Scholomance", 2057 },
    { "Searing Gorge", 51 },
    { "Shadowfang Keep", 209 },
    { "Silithus", 1377 },
    { "Stormwind City", 1519 },
    { "Stranglethorn Vale", 33 },
    { "Stratholme", 2017 },
    { "Sunken Temple", 1417 },
    { "Tanaris", 440 },
    { "The Deadmines", 1581 },
    { "The Drowned City", 16550 },
    { "The Hall of Thanes", 16919 },
    { "The Hinterlands", 47 },
    { "The Shaper's Terrace", 16667 },
    { "The Stockade", 717 },
    { "The Temple of Atal'Hakkar", 1477 },
    { "Thousand Needles", 400 },
    { "Uldaman", 1337 },
    { "Un'Goro Crater", 490 },
    { "Undercity", 1497 },
    { "Wailing Caverns", 718 },
    { "Warsong Gulch", 3277 },
    { "Western Plaguelands", 28 },
    { "Winterspring", 618 },
    { "Zul'Farrak", 1176 },
    { "Zul'Gurub", 1977 },
};

local areasByStoredName = {};
local function addAreaName(name, area)
    local existing = areasByStoredName[name];
    if existing == nil then
        areasByStoredName[name] = area;
    elseif existing and existing[2] ~= area[2] then
        areasByStoredName[name] = false;
    end
end
for _, area in ipairs(clientAreas) do
    addAreaName(area[1], area);
    addAreaName(LBIS.L[area[1]], area);
end

function LBIS:GetZoneDisplay(text)
    if not text or not C_Map or not C_Map.GetAreaInfo then return text end

    local function translatePart(part)
        local leading, name, trailing = part:match("^(%s*)(.-)(%s*)$");
        local area = areasByStoredName[name];
        if area then
            local clientName = C_Map.GetAreaInfo(area[2]);
            local englishName = area[3] or area[1];
            local locale = GetLocale();
            if type(clientName) == "string" and clientName ~= "" and
                (locale == "enUS" or locale == "enGB" or clientName ~= englishName or name == area[1]) then
                return leading..clientName..trailing, true;
            end
            return part, true;
        end
        return part, false;
    end

    return (text:gsub("[^~&]+", function(part)
        local translated, found = translatePart(part);
        if found then return translated end
        return (part:gsub("[^,]+", function(segment)
            local value, matched = translatePart(segment);
            if matched then return value end
            return (segment:gsub("[^%-]+", translatePart));
        end));
    end));
end

LBIS.Z = setmetatable({}, {
    __index = function(_, key)
        return LBIS:GetZoneDisplay(LBIS.L[key]);
    end,
});
