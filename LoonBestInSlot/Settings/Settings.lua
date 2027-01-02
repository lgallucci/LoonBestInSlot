
LBIS.SettingsCategoryId = nil;

LBISSettingsDefault =
{
	SelectedSpec = "",
	SelectedSlot = LBIS.L["All"],
	SelectedGearSet = LBIS.L["All"],
	SelectedEditGearSet = "",
	SelectedRank = LBIS.L["All"],
	SelectedSourceType = LBIS.L["All"],
	SelectedGuideSource = LBIS.L["All"],
	SelectedImportSource = "Loon",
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
	HiddenTooltipGearSets = {},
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
		order = 1004,
	};
	lbis_options.args["guideSource"] = {
		type = "select",
		name = LBIS.UIText.GuideSourceLabel,
		desc = LBIS.UIText.GuideSourceLabel,
		values = {
			[LBIS.L["All"]] = LBIS.L["All"],
			[LBIS.L["Imported"]] = LBIS.L["Imported"],
			[LBIS.L["Custom"]] = LBIS.L["Custom"],
		},
		get = function(info) return LBISSettings.SelectedGuideSource end,
		set = function(info, val)
			LBISSettings.SelectedGuideSource = val;
			if LBIS.BrowserWindow and LBIS.BrowserWindow.RefreshItems then LBIS.BrowserWindow:RefreshItems() end;
		end,
		width = 1.1,
		order = 1003,
	};
	lbis_options.args["importSource"] = {
		type = "select",
		name = LBIS.UIText.ImportSourceLabel,
		desc = LBIS.UIText.ImportSourceLabel,
		values = {
			["Loon"] = "Loon",
		},
		get = function(info) return LBISSettings.SelectedImportSource end,
		set = function(info, val)
			LBIS:SetImportSource(val);
			if LBIS.BrowserWindow and LBIS.BrowserWindow.Window then LBIS.BrowserWindow:RefreshItems() end;
		end,
		width = 1.1,
		order = 1004,
	};
end

local function GetTooltipGearSets()
	local names = {};
	local seen = {};

	local function add(name)
		if type(name) == "string" and name ~= "" and not seen[name] then
			seen[name] = true;
			table.insert(names, name);
		end
	end

	for _, spec in pairs(LBIS.ClassSpec or {}) do
		if spec.Custom then
			local sets = LBISServerSettings.CustomGuideSets or {};
			for name in pairs(sets[spec.Id] or {}) do add(name) end
		else
			add(spec.GearSet);
		end
		for _, entry in pairs(LBIS.ItemsBySpecAndId[spec.Id] or {}) do
			add(entry.GearSet);
		end
	end

	table.sort(names, function(a, b)
		return (LBIS.L[a] or a):lower() < (LBIS.L[b] or b):lower();
	end);
	return names;
end

local function CreateGearSetOptions(lbis_options)
	lbis_options.args["gearSetHeader"] = {
		type = "header",
		name = LBIS.UIText.HideGearSetHeader,
		width = "full",
		order = 202,
	};

	LBISSettings.HiddenTooltipGearSets = LBISSettings.HiddenTooltipGearSets or {};
	for index, gearSet in ipairs(GetTooltipGearSets()) do
		local label = LBIS.L[gearSet] or gearSet;
		if LBISSettings.HiddenTooltipGearSets[gearSet] == nil then
			LBISSettings.HiddenTooltipGearSets[gearSet] = false;
		end
		lbis_options.args["hideGearSet"..index] = {
			type = "toggle",
			name = label,
			desc = label,
			get = function(info)
				return LBISSettings.HiddenTooltipGearSets[gearSet] ~= true;
			end,
			set = function(info, val)
				LBISSettings.HiddenTooltipGearSets[gearSet] = not val or nil;
			end,
			width = 1.5,
			order = 202 + index,
		};
	end
end

local function CreateClassOptions(lbis_options)
	lbis_options.args["specHeader"] = {
		type = "header",
		name = LBIS.UIText.TooltipSpecsHeader,
		width = "full",
		order = 4,
	};
	lbis_options.args["specButtonsSpacer"] = {
		type = "description",
		name = "",
		width = "full",
		order = 199,
	};
	lbis_options.args["selectAllSpecs"] = {
		type = "execute",
		name = LBIS.UIText.SelectAll,
		desc = LBIS.UIText.SelectAll,
		confirm = false,
		func = function(info, val) SetAllTooltips(true); end,
		width = 1,
		order = 200,
	};
	lbis_options.args["deSelectAllSpecs"] = {
		type = "execute",
		name = LBIS.UIText.DeselectAll,
		desc = LBIS.UIText.DeselectAll,
		confirm = false,
		func = function(info, val) SetAllTooltips(false); end,
		width = 1,
		order = 200.5,
	};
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
end

local function CreateOptions()
	local lbis_options = {
		name = "Loon Best In Slot",
		handler = LBIS,
		type = "group",
		childGroups = "tab",
		args = {
			general = {
				type = "group",
				name = LBIS.UIText.General,
				order = 1,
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
				},
			},
			tooltip = {
				type = "group",
				name = LBIS.UIText.Tooltip,
				order = 2,
				args = {
					spacer1 = {
						type = "header",
						name = LBIS.UIText.ShowTooltip,
						width = "full",
						order = 3,
					},
				},
			},
		}
	};

	CreateClassOptions(lbis_options.args.tooltip);
	CreateAdditionalOptions(lbis_options.args.general);
	CreateGearSetOptions(lbis_options.args.tooltip);
	LBIS.SettingsTransfer:AddOptions(lbis_options.args.general, Specs);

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

function LBIS:RefreshSettings()
	LibStub("AceConfig-3.0"):RegisterOptionsTable("Loon Best In Slot", CreateOptions(), nil)
	LibStub("AceConfigRegistry-3.0"):NotifyChange("Loon Best In Slot")
end