
LBIS.SettingsCategoryId = nil;

LBISSettingsDefault =
{
	SelectedSpec = "",
	SelectedSlot = LBIS.L["All"],
	SelectedGearSet = LBIS.L["All"],
	SelectedRank = LBIS.L["All"],
	SelectedSourceType = LBIS.L["All"],
	SelectedZone = LBIS.L["All"],
	SelectedZoneNumber = LBIS.L["All"],
	ShowCustom = false,
	HideObsolete = false,
	WindowScale = 1,
	OpenTab = "ItemList",
	minimap = {
		hide = false,
		minimapPos = 180
	},
	Tooltip = {}
};

-- Every spec with a tooltip toggle. Tooltips default to on unless Default = false (niche variants).
local Specs = {
	{ Class = "Druid", Spec = "Balance" },
	{ Class = "Druid", Spec = "Bear" },
	{ Class = "Druid", Spec = "Cat" },
	{ Class = "Druid", Spec = "Restoration" },
	{ Class = "Hunter", Spec = "Beast Mastery" },
	{ Class = "Hunter", Spec = "Beast Mastery Turret", Default = false },
	{ Class = "Hunter", Spec = "Marksmanship" },
	{ Class = "Hunter", Spec = "Marksmanship Turret", Default = false },
	{ Class = "Hunter", Spec = "Survival" },
	{ Class = "Hunter", Spec = "Survival Melee", Default = false },
	{ Class = "Mage", Spec = "Arcane" },
	{ Class = "Mage", Spec = "Fire" },
	{ Class = "Mage", Spec = "Frost" },
	{ Class = "Mage", Spec = "Frostfire", Default = false },
	{ Class = "Paladin", Spec = "Holy" },
	{ Class = "Paladin", Spec = "Holy Protection", Default = false },
	{ Class = "Paladin", Spec = "Protection" },
	{ Class = "Paladin", Spec = "Ret Protection", Default = false },
	{ Class = "Paladin", Spec = "Retribution" },
	{ Class = "Paladin", Spec = "Shockadin", Default = false },
	{ Class = "Priest", Spec = "Discipline" },
	{ Class = "Priest", Spec = "Holy" },
	{ Class = "Priest", Spec = "Shadow" },
	{ Class = "Priest", Spec = "Smite", Default = false },
	{ Class = "Rogue", Spec = "Assassination" },
	{ Class = "Rogue", Spec = "Combat" },
	{ Class = "Rogue", Spec = "Subtlety" },
	{ Class = "Shaman", Spec = "Elemental" },
	{ Class = "Shaman", Spec = "Elehance", Default = false },
	{ Class = "Shaman", Spec = "Enhancement" },
	{ Class = "Shaman", Spec = "Restoration" },
	{ Class = "Warlock", Spec = "Affliction" },
	{ Class = "Warlock", Spec = "Demonology" },
	{ Class = "Warlock", Spec = "Demonology Fire", Default = false },
	{ Class = "Warlock", Spec = "Destruction" },
	{ Class = "Warlock", Spec = "Destruction Fire", Default = false },
	{ Class = "Warrior", Spec = "Arms" },
	{ Class = "Warrior", Spec = "Fury" },
	{ Class = "Warrior", Spec = "Fury Protection", Default = false },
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
	LastCacheDate = nil,
}

local function CreateAdditionalOptions(lbis_options)
	lbis_options.args["showCustom"] = {
		type = "toggle",
		name = LBIS.L["Show Custom"],
		desc = LBIS.L["Show Custom"],
		get = function(info) return LBISSettings.ShowCustom end,
		set = function(info, val) LBISSettings.ShowCustom = val end,
		width = 1.1,
		order = 1001,
	};
	lbis_options.args["hideObsolete"] = {
		type = "toggle",
		name = LBIS.L["Hide Obsolete Items"],
		desc = LBIS.L["Hide Obsolete Items"],
		get = function(info) return LBISSettings.HideObsolete end,
		set = function(info, val) LBISSettings.HideObsolete = val end,
		width = 1.1,
		order = 1002,
	};
	lbis_options.args["windowScale"] = {
        type = "select",
            values = {
                [1] = "Small",
                [1.2] = "Medium",
                [1.4] = "Large",
            },
		name = LBIS.L["Window Scale"],
		desc = LBIS.L["Window Scale"],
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
		name = LBIS.L["Select"].." "..LBIS.L["All"],
		desc = LBIS.L["Select"].." "..LBIS.L["All"],
		confirm = false,
		func = function(info, val) SetAllTooltips(true); end,
		width = 1.6,
		order = 1000,
	};
	lbis_options.args["deSelectAll"] = {
		type = "execute",
		name = LBIS.L["Deselect"].." "..LBIS.L["All"],
		desc = LBIS.L["Deselect"].." "..LBIS.L["All"],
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
				name = LBIS.L["Settings"],
				width = "full",
				order = 1,
			},
			showMinimapButton = {
				type = "toggle",
				name = LBIS.L["Show Minimap Button"],
				desc = LBIS.L["Show Minimap Button"],
				get = function(info) return not LBISSettings.minimap.hide end,
				set = function(info, val)
						LBIS:ShowHideMiniMap(not val)
					end,
				width = 2.5,
				order = 2,
			},
			spacer1 = {
				type = "header",
				name = LBIS.L["Show Tooltip"],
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

	LBISSettings = LBIS:DeepCopy(LBISSettingsDefault, LBISSettings);
	LBISServerSettings = LBIS:DeepCopy(LBISServerSettingsDefault, LBISServerSettings);

	if strfind(LBISSettings.SelectedSpec, ":") == nil then
		LBISSettings.SelectedSpec = "";
	end

	LibStub("AceConfig-3.0"):RegisterOptionsTable("Loon Best In Slot", CreateOptions(), nil)
	local _, settingsCategoryId = LibStub("AceConfigDialog-3.0"):AddToBlizOptions("Loon Best In Slot")
	LBIS.SettingsCategoryId = settingsCategoryId
end