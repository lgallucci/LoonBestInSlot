
LBIS.SettingsCategoryId = nil;

LBISSettingsDefault =
{
	SelectedSpec = "",
	SelectedSlot = LBIS.L["All"],
	SelectedGearSet = LBIS.L["All"],
	SelectedEditGearSet = "",
	SelectedRank = LBIS.L["All"],
	SelectedSourceType = LBIS.L["All"],
	SelectedZone = LBIS.L["All"],
	SelectedZoneNumber = LBIS.L["All"],
	HideObsolete = false,
	WindowScale = 1,
	OpenTab = "ItemList",
	minimap = {
		hide = false,
		minimapPos = 180
	},
	Tooltip = {},
	BankItems = {}
};

-- Every default spec with a tooltip toggle.
local Specs = {
	{ Class = "Druid", Spec = "Balance" },
	{ Class = "Druid", Spec = "Bear" },
	{ Class = "Druid", Spec = "Cat" },
	{ Class = "Druid", Spec = "Restoration" },
	{ Class = "Hunter", Spec = "Beast Mastery" },
	{ Class = "Hunter", Spec = "Marksmanship" },
	{ Class = "Hunter", Spec = "Survival" },
	{ Class = "Mage", Spec = "Arcane" },
	{ Class = "Mage", Spec = "Fire" },
	{ Class = "Mage", Spec = "Frost" },
	{ Class = "Paladin", Spec = "Holy" },
	{ Class = "Paladin", Spec = "Protection" },
	{ Class = "Paladin", Spec = "Retribution" },
	{ Class = "Priest", Spec = "Discipline" },
	{ Class = "Priest", Spec = "Holy" },
	{ Class = "Priest", Spec = "Shadow" },
	{ Class = "Rogue", Spec = "Assassination" },
	{ Class = "Rogue", Spec = "Combat" },
	{ Class = "Rogue", Spec = "Subtlety" },
	{ Class = "Shaman", Spec = "Elemental" },
	{ Class = "Shaman", Spec = "Enhancement" },
	{ Class = "Shaman", Spec = "Restoration" },
	{ Class = "Warlock", Spec = "Affliction" },
	{ Class = "Warlock", Spec = "Demonology" },
	{ Class = "Warlock", Spec = "Destruction" },
	{ Class = "Warrior", Spec = "Arms" },
	{ Class = "Warrior", Spec = "Fury" },
	{ Class = "Warrior", Spec = "Protection" },
};

local function TooltipKey(spec)
	return LBIS.L[spec.Spec]..LBIS.L[spec.Class];
end

local function SetAllTooltips(value)
	for _, spec in ipairs(Specs) do
		LBISSettings.Tooltip[TooltipKey(spec)] = value;
	end
end

for _, spec in ipairs(Specs) do
	LBISSettingsDefault.Tooltip[TooltipKey(spec)] = spec.Default ~= false;
end

LBISServerSettingsDefault =
{
	ItemCache = {},
	CustomList = {},
	CustomGuideSets = {},
	CustomSpecs = {},
	LastCacheDate = nil,
}

local function CreateAdditionalOptions(lbis_options)
	lbis_options.args["hideObsolete"] = {
		type = "toggle",
		name = LBIS.UIText.HideObsoleteItems,
		desc = LBIS.UIText.HideObsoleteItems,
		get = function(info) return LBISSettings.HideObsolete end,
		set = function(info, val) LBISSettings.HideObsolete = val end,
		width = 1.1,
		order = 1002,
	};
	lbis_options.args["windowScale"] = {
        type = "select",
            values = {
                [1] = LBIS.UIText.ScaleSmall,
                [1.2] = LBIS.UIText.ScaleMedium,
                [1.4] = LBIS.UIText.ScaleLarge,
            },
		name = LBIS.UIText.WindowScale,
		desc = LBIS.UIText.WindowScale,
		get = function(info) return LBISSettings.WindowScale end,
		set = function(info, val) LBISSettings.WindowScale = val end,
		width = 1.1,
		order = 1003,
	};
end

local function CreateClassOptions(lbis_options)
	for index, spec in ipairs(Specs) do
		local key = TooltipKey(spec);
		local label = LBIS.L[spec.Class]..": "..LBIS.L[spec.Spec];
		lbis_options.args["show"..spec.Spec..spec.Class] = {
			type = "toggle",
			name = label,
			desc = label,
			get = function(info) return LBISSettings.Tooltip[key] end,
			set = function(info, val) LBISSettings.Tooltip[key] = val end,
			width = 1.1,
			order = 10 + index,
		};
	end
	lbis_options.args["selectAll"] = {
		type = "execute",
		name = LBIS.UIText.SelectAll,
		desc = LBIS.UIText.SelectAll,
		confirm = false,
		func = function(info, val) SetAllTooltips(true); end,
		width = 1.6,
		order = 1000,
	};
	lbis_options.args["deSelectAll"] = {
		type = "execute",
		name = LBIS.UIText.DeselectAll,
		desc = LBIS.UIText.DeselectAll,
		confirm = false,
		func = function(info, val) SetAllTooltips(false); end,
		width = 1.6,
		order = 1000.5,
	};
end

local function CreateOptions()
	local lbis_options = {
		name = "Loon Best In Slot",
		handler = LBIS,
		type = "group",
		args = {
			spacer0 = {
				type = "header",
				name = LBIS.UIText.Settings,
				width = "full",
				order = 1,
			},
			showMinimapButton = {
				type = "toggle",
				name = LBIS.UIText.ShowMinimapButton,
				desc = LBIS.UIText.ShowMinimapButton,
				get = function(info) return not LBISSettings.minimap.hide end,
				set = function(info, val)
						LBIS:ShowHideMiniMap(not val)
					end,
				width = 2.5,
				order = 2,
			},
			spacer1 = {
				type = "header",
				name = LBIS.UIText.ShowTooltip,
				width = "full",
				order = 3,
			},
		}
	};

	CreateClassOptions(lbis_options);
	CreateAdditionalOptions(lbis_options);

	return lbis_options;
end

function LBIS:CreateSettings()

	LBISSettings = LBISSettings or {};
	LBISServerSettings = LBISServerSettings or {};
	LBIS:MigrateLocaleFallback(Specs);
	LBISSettings = LBIS:DeepCopy(LBISSettingsDefault, LBISSettings);
	LBISServerSettings = LBIS:DeepCopy(LBISServerSettingsDefault, LBISServerSettings);

	if strfind(LBISSettings.SelectedSpec, ":") == nil then
		LBISSettings.SelectedSpec = "";
	end

	LibStub("AceConfig-3.0"):RegisterOptionsTable("Loon Best In Slot", CreateOptions(), nil)
	local _, settingsCategoryId = LibStub("AceConfigDialog-3.0"):AddToBlizOptions("Loon Best In Slot")
	LBIS.SettingsCategoryId = settingsCategoryId
end