LBIS.WowheadLink = "https://www.wowhead.com/forever";
LBIS.WowheadClassGuideLink = "https://www.wowhead.com/forever/guide/classes/druid/balance/dps-overview-pve";

LBIS.AllItemsCached = false;
LBIS.Debugging = false;

SLASH_LOONBESTINSLOT1 = '/bis'
SLASH_LOONBESTINSLOT2 = '/비스'
SlashCmdList["LOONBESTINSLOT"] = function(command)
	command = command:lower()

	if command == "" then
		LBIS.BrowserWindow:ToggleWindow()
	elseif command == "edit" then
		LBIS.BrowserWindow:OpenWindow("CustomEditList")
	elseif command == "custom" then
			LBIS.BrowserWindow:OpenWindow("ItemList")
	elseif command == "settings"	then		
		C_SettingsUtil.OpenSettingsPanel(LBIS.SettingsCategoryId)
	end
end

function LBIS:Startup()

	LBIS:CreateSettings();
	LBIS:RegisterMiniMap();
	LBIS:LoadCustomSpecs();
    LBIS:PreCacheItems();
	LBIS:LoadGuides();
	LBIS:InitializeUI();

	print("|cffffff00Loon Best In Slot loaded. Type /bis for options.|r");
end
