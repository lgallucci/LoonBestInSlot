-- Run from the repository root with: lua tests/UiLocalization.lua
local files = {
    "localization.ui.deDE.lua",
    "localization.ui.es.lua",
    "localization.ui.frFR.lua",
    "localization.ui.koKR.lua",
    "localization.ui.ruRU.lua",
    "localization.ui.zhCN.lua",
    "localization.ui.zhTW.lua",
}

local function loadUi(locale, trackOverrides)
    LBIS = {}
    GetLocale = function() return locale end
    dofile("LoonBestInSlot/Localization/localization.ui.lua")
    if trackOverrides then
        LBIS.UIText = setmetatable({}, { __index = LBIS.UIText })
    end
    for _, file in ipairs(files) do
        dofile("LoonBestInSlot/Localization/"..file)
    end
    return LBIS.UIText
end

local english = loadUi("enUS")
local unsupported = loadUi("itIT")
local manifestFile = assert(io.open("LoonBestInSlot/Localization/Localization.xml"))
local manifest = manifestFile:read("*a")
manifestFile:close()
local previous = assert(manifest:find('file="localization.ui.lua"', 1, true))
for _, file in ipairs(files) do
    local position = assert(manifest:find('file="'..file..'"', 1, true), "Missing UI locale in manifest: "..file)
    assert(position > previous, "UI catalogs must load after the English defaults and in order")
    previous = position
end

for _, locale in ipairs({ "deDE", "esES", "esMX", "frFR", "koKR", "ruRU", "zhCN", "zhTW" }) do
    local translations = loadUi(locale, true)
    for key, text in pairs(english) do
        local translated = rawget(translations, key)
        assert(type(translated) == "string" and translated ~= "", "Missing "..locale.." UI text: "..key)
        assert(unsupported[key] == text, "Unsupported locales must fall back to English: "..key)
        local _, expected = text:gsub("%%s", "")
        local _, actual = translated:gsub("%%s", "")
        assert(expected == actual, locale.." UI text must preserve placeholders: "..key)
        if expected == 1 then
            assert(translated:format("EXAMPLE"):find("EXAMPLE", 1, true), locale.." format failed: "..key)
        end
    end
    for key in pairs(translations) do
        assert(english[key] ~= nil, "Unknown "..locale.." UI text key: "..key)
    end
end
print("UI localization checks passed")
