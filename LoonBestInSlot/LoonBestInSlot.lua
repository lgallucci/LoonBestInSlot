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
    LBIS:PreCacheItems();
	LBIS:LoadGuides();
	LBIS:LoadCustomSpecs();
    LBIS:RefreshSettings();
	LBIS:InitializeUI();

	print("|cffffff00"..LBIS.UIText.Startup.."|r");
end
