LBIS.L["Alcaz Prison"] = "Saved Alcaz"
LBIS.L["Stormwind City"] = "Saved Stormwind"
LBIS.L["Badlands"] = "Saved Badlands"
LBIS.L["Scholomance"] = "Saved Scholomance"
LBIS.L["Blackrock Spire"] = "Saved Spire"
LBIS.L["Lower Blackrock Spire"] = "Saved Lower Spire"
dofile("LoonBestInSlot/Localization/localization.ui.lua")
GetLocale = function() return os.getenv("LBIS_TEST_LOCALE") or "enUS" end
dofile("LoonBestInSlot/Localization/localization.ui.deDE.lua")
dofile("LoonBestInSlot/Localization/localization.ui.es.lua")
dofile("LoonBestInSlot/Localization/localization.ui.frFR.lua")
dofile("LoonBestInSlot/Localization/localization.ui.koKR.lua")
dofile("LoonBestInSlot/Localization/localization.ui.ruRU.lua")
dofile("LoonBestInSlot/Localization/localization.ui.zhCN.lua")
dofile("LoonBestInSlot/Localization/localization.ui.zhTW.lua")
CALENDAR_CREATE = "Client Create"
CANCEL = "Client Cancel"
dofile("LoonBestInSlot/Localization/localization.ui.client.lua")
local clientAreas = {
	[16620] = "Client Alcaz", [1519] = "Client Stormwind",
	[3] = "Client Badlands", [2057] = "Client Scholomance", [1583] = "Client Spire",
}
C_Map = { GetAreaInfo = function(id) return clientAreas[id] or "Area "..id end }
dofile("LoonBestInSlot/Localization/localization.zones.lua")
return clientAreas
