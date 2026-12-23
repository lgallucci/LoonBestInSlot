local clientTerms = {
    Cancel = "CANCEL",
    Create = "CALENDAR_CREATE",
    Delete = "DELETE",
    Dungeons = "DUNGEONS",
    Edit = "EDIT",
    Items = "ITEMS",
    Next = "NEXT",
    Previous = "PREVIOUS",
    Settings = "SETTINGS",
};

for key, globalName in pairs(clientTerms) do
    local text = _G[globalName];
    if type(text) == "string" and text ~= "" and
        (GetLocale() == "enUS" or text ~= key or LBIS.UIText[key] == key) then
        LBIS.UIText[key] = text;
    end
end
