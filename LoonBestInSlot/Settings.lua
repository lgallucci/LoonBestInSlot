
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

local function MigrateLocaleFallback()
	if LBIS.L["All"] == "All" then return end

	local slots = {
		"Head", "Shoulder", "Back", "Chest", "Wrist", "Hands", "Waist", "Legs",
		"Feet", "Neck", "Ring", "Trinket", "Main Hand", "Off Hand", "Ranged"
	};
	local blocked = {};
	if LBISServerSettings.LocaleSyntaxMigrated then
		for _, spec in ipairs(Specs) do
			local class = LBIS.L[spec.Class];
			if spec.Spec ~= LBIS.L[spec.Spec] then
				for _, saved in ipairs(LBISServerSettings.CustomSpecs or {}) do
					if saved.Class == class and saved.Spec == spec.Spec then
						blocked[spec.Spec..class] = true;
					end
				end
			end
		end
	end
	if not LBISServerSettings.LocaleSyntaxMigrated then
		local lists = LBISServerSettings.CustomList or {};
		local guideSets = LBISServerSettings.CustomGuideSets or {};
		local customSpecs = LBISServerSettings.CustomSpecs or {};

		local function hasCustomSpec(class, spec)
			for _, saved in ipairs(customSpecs) do
				if saved.Class == class and saved.Spec == spec then return true end
			end
			return false;
		end

		for _, spec in ipairs(Specs) do
			local class = LBIS.L[spec.Class];
			local oldId, newId = spec.Spec..class, LBIS.L[spec.Spec]..class;
			if oldId ~= newId then
				local oldExists = lists[oldId] or guideSets[oldId] or hasCustomSpec(class, spec.Spec);
				local newExists = lists[newId] or guideSets[newId] or hasCustomSpec(class, LBIS.L[spec.Spec]);
				if hasCustomSpec(class, spec.Spec) or (oldExists and newExists) then
					blocked[oldId] = true;
					if not hasCustomSpec(class, spec.Spec) then
						table.insert(customSpecs, { Class = class, Spec = spec.Spec });
					end
				else
					if lists[oldId] then lists[newId], lists[oldId] = lists[oldId], nil end
					if guideSets[oldId] then
						guideSets[newId], guideSets[oldId] = guideSets[oldId], nil;
						if not hasCustomSpec(class, LBIS.L[spec.Spec]) then
							table.insert(customSpecs, { Class = class, Spec = LBIS.L[spec.Spec] });
						end
					end
				end
			end
		end

		local function migrateSlots(savedSlots)
			for _, slot in ipairs(slots) do
				local translated = LBIS.L[slot];
				if translated ~= slot and savedSlots[slot] then
					if savedSlots[translated] then
						for _, item in ipairs(savedSlots[slot]) do
							table.insert(savedSlots[translated], item);
						end
					else
						savedSlots[translated] = savedSlots[slot];
					end
					savedSlots[slot] = nil;
				end
			end
		end
		for _, savedSlots in pairs(lists) do migrateSlots(savedSlots) end
		for _, sets in pairs(guideSets) do
			for _, savedSlots in pairs(sets) do migrateSlots(savedSlots) end
		end
		LBISServerSettings.CustomSpecs = customSpecs;
		LBISServerSettings.ItemCache = {};
		LBISServerSettings.LocaleSyntaxMigrated = true;
	end

	if not LBISSettings.LocaleSyntaxMigrated then
		local selectedId;
		for _, spec in ipairs(Specs) do
			local class = LBIS.L[spec.Class];
			local oldId, newId = spec.Spec..class, LBIS.L[spec.Spec]..class;
			local oldName = class..": "..spec.Spec;
			if not blocked[oldId] and LBISSettings.SelectedSpec == oldName then
				LBISSettings.SelectedSpec = class..": "..LBIS.L[spec.Spec];
			end
			if LBISSettings.SelectedSpec == class..": "..LBIS.L[spec.Spec] then selectedId = newId end
			if blocked[oldId] and LBISSettings.SelectedSpec == oldName then selectedId = oldId end
			if not blocked[oldId] and LBISSettings.Tooltip and LBISSettings.Tooltip[oldId] ~= nil
				and LBISSettings.Tooltip[newId] == nil then
				LBISSettings.Tooltip[newId] = LBISSettings.Tooltip[oldId];
			end
		end
		for _, field in ipairs({ "SelectedSlot", "SelectedRank", "SelectedSourceType", "SelectedZone", "SelectedZoneNumber" }) do
			if LBISSettings[field] then LBISSettings[field] = LBIS.L[LBISSettings[field]] end
		end
		local selectedSets = selectedId and (LBISServerSettings.CustomGuideSets or {})[selectedId];
		if LBISSettings.SelectedGearSet == "All" and not (selectedSets and selectedSets.All) then
			LBISSettings.SelectedGearSet = LBIS.L["All"];
		end
		if selectedId and not (LBISServerSettings.CustomGuideSets or {})[selectedId]
			and not (LBISServerSettings.CustomList or {})[selectedId] then
			for _, name in ipairs({ "Raid", "PreRaid" }) do
				if LBISSettings.SelectedGearSet == name then LBISSettings.SelectedGearSet = LBIS.L[name] end
				if LBISSettings.SelectedEditGearSet == name then LBISSettings.SelectedEditGearSet = LBIS.L[name] end
			end
		end
		LBISSettings.LocaleSyntaxMigrated = true;
	end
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
	MigrateLocaleFallback();
	LBISSettings = LBIS:DeepCopy(LBISSettingsDefault, LBISSettings);
	LBISServerSettings = LBIS:DeepCopy(LBISServerSettingsDefault, LBISServerSettings);

	if strfind(LBISSettings.SelectedSpec, ":") == nil then
		LBISSettings.SelectedSpec = "";
	end

	LibStub("AceConfig-3.0"):RegisterOptionsTable("Loon Best In Slot", CreateOptions(), nil)
	local _, settingsCategoryId = LibStub("AceConfigDialog-3.0"):AddToBlizOptions("Loon Best In Slot")
	LBIS.SettingsCategoryId = settingsCategoryId
end