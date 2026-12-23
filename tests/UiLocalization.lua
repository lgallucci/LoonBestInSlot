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

local legacyLocales = {
    deDE = 'Eric "Der Flinke"', esES = 'Eric "El Veloz"', esMX = 'Eric "el Veloz"',
    frFR = "Eric « l'Agile »", koKR = "날쌘돌이 에릭", ruRU = 'Эрик "Быстрый"',
    zhCN = "埃瑞克", zhTW = "『迅捷』艾利克",
}
for locale, expected in pairs(legacyLocales) do
    LBIS = { L = {}, ProfessionLabels = {} }
    GetLocale = function() return locale end
    for otherLocale in pairs(legacyLocales) do
        local path = "LoonBestInSlot/Localization/localization."..otherLocale..".lua"
        assert(loadfile(path))()
    end
    assert(LBIS.L['Eric "The Swift"'] == expected, locale.." must load the quoted name")
end

LBIS = { L = { ["Compendium of the Fallen"] = "Obsolete legacy translation" } }
dofile("LoonBestInSlot/Localization/localization.questnames.lua")
dofile("LoonBestInSlot/Localization/localization.quests.lua")
local questSource = { Source = LBIS.Q[1049] }
LBIS:PrepareQuestSources({ questSource })
C_QuestLog = nil
assert(questSource.Source == "Compendium of the Fallen", "uncached quests must use their English names")
C_QuestLog = { GetTitleForQuestID = function(id)
    if id == 1049 then return '"Компендиум павших"' end
end }
assert(questSource.Source == '"Компендиум павших"', "quest titles must use the client translation")
C_QuestLog = nil

local classes = { "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "DEATHKNIGHT", "SHAMAN", "MAGE", "WARLOCK", "MONK", "DRUID" }
C_CreatureInfo = {
    GetClassInfo = function(id)
        local class = classes[id]
        return class and { classFile = class, className = class }
    end,
}
dofile("LoonBestInSlot/Localization/localization.core.lua")
LBIS.ProfessionLabels.Engineering = "Ingenieurskunst"
assert(LBIS.L["Engineering (125)"] == "Ingenieurskunst (125)")
assert(LBIS.L["Engineering (0125)"] == "Ingenieurskunst (0125)")
assert(LBIS.L["Engineering (abc)"] == "Engineering (abc)" and LBIS.L["Unknown (125)"] == "Unknown (125)")
LBIS.L["Engineering (125)"] = "Special translation"
assert(LBIS.L["Engineering (125)"] == "Special translation", "explicit translations must take precedence")

for locale, engineering in pairs({
    deDE = "Ingenieurskunst", esES = "Ingeniería", esMX = "Ingeniería", frFR = "Ingénierie",
    koKR = "기계공학", ruRU = "Инженерное дело", zhCN = "工程学", zhTW = "工程學",
}) do
    GetLocale = function() return locale end
    dofile("LoonBestInSlot/Localization/localization.core.lua")
    dofile("LoonBestInSlot/Localization/localization."..locale..".lua")
    assert(LBIS.L["Engineering (125)"] == engineering.." (125)", locale.." must format profession levels")
    assert(LBIS.L["Engineering (999)"] == engineering.." (999)", locale.." must handle additional numeric levels")
end

C_Map = { GetAreaInfo = function(id) return "Client area "..id end }
for locale in pairs(legacyLocales) do
    GetLocale = function() return locale end
    dofile("LoonBestInSlot/Localization/localization.core.lua")
    dofile("LoonBestInSlot/Localization/localization."..locale..".lua")
    dofile("LoonBestInSlot/Localization/localization.zones.lua")
    for zone, id in pairs({ ["Alcaz Prison"] = 16620, ["The Deadmines"] = 1581, ["Hyjal Summit"] = 16597 }) do
        assert(LBIS.Z[zone] == "Client area "..id, locale.." source locations must use the client name")
    end
end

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
assert(assert(manifest:find('file="localization.ui.client.lua"', 1, true)) > previous,
    "Client UI terms must load after the locale catalogs")
assert(assert(manifest:find('file="localization.zones.lua"', 1, true)) >
    assert(manifest:find('file="localization.zhTW.lua"', 1, true)),
    "Zone lookup must load after the legacy locale catalogs")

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

local clientTerms = {
    CANCEL = "client cancel", CALENDAR_CREATE = "client create", DELETE = "client delete",
    DUNGEONS = "client dungeons", EDIT = "client edit", ITEMS = "client items",
    NEXT = "client next", PREVIOUS = "client previous", SETTINGS = "client settings",
}
for key, value in pairs(clientTerms) do _G[key] = value end
local clientUi = loadUi("deDE")
LBIS.L = { Token = "existing token" }
dofile("LoonBestInSlot/Localization/localization.ui.client.lua")
for key, globalName in pairs({
    Cancel = "CANCEL", Create = "CALENDAR_CREATE", Delete = "DELETE", Dungeons = "DUNGEONS",
    Edit = "EDIT", Items = "ITEMS", Next = "NEXT", Previous = "PREVIOUS", Settings = "SETTINGS",
}) do
    assert(clientUi[key] == clientTerms[globalName], "Client term not used: "..key)
end
assert(LBIS.L.Token == "existing token", "Client UI terms must not change legacy identifiers")

EDIT, CANCEL, ITEMS = "Edit", "", nil
local fallbackUi = loadUi("zhTW")
local edit, cancel, items = fallbackUi.Edit, fallbackUi.Cancel, fallbackUi.Items
dofile("LoonBestInSlot/Localization/localization.ui.client.lua")
assert(fallbackUi.Edit == edit and fallbackUi.Cancel == cancel and fallbackUi.Items == items,
    "Missing, empty, or untranslated client strings must retain the addon translation")
print("UI localization checks passed")
