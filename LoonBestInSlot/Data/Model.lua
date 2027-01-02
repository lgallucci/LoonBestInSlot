-- Registries
--   ClassSpec[specId]                  -> spec definition
--   ItemsByIdAndSpec[itemId][specId]   -> entry (items and non-spell enchant items)
--   SpellsByIdAndSpec[spellId][specId] -> entry (spell enchants)
--   ItemsBySpecAndId[specId][key]      -> entry (keys distinguish repeated items)
--   EnchantsBySpecAndId[specId][id]    -> entry
--   Aliases[otherId][targetId] = true  -> other ids (profession recipes, enchant formulas) whose tooltips show targetId's entries
-- Entry: { Id, Slot, Slots, GearSet, Rank, Bis, SortOrder }
LBIS.ClassSpec = {};
LBIS.NameToSpecId = {};
LBIS.ItemsByIdAndSpec = {};
LBIS.SpellsByIdAndSpec = {};
LBIS.ItemsBySpecAndId = {};
LBIS.EnchantsBySpecAndId = {};
LBIS.Aliases = {};

local nextSortOrder = {};
local defaultGuideItems = {};

function LBIS:ClearGuideData()
	LBIS.ClassSpec = {};
	LBIS.NameToSpecId = {};
	LBIS.ItemsByIdAndSpec = {};
	LBIS.SpellsByIdAndSpec = {};
	LBIS.ItemsBySpecAndId = {};
	LBIS.EnchantsBySpecAndId = {};
	LBIS.Aliases = {};
	nextSortOrder = {};
	defaultGuideItems = {};
end

function LBIS:RegisterSpec(class, spec, gearSet)

	if not spec then spec = "" end

	local classSpec = {
		Class = class,
		Spec = spec,
		GearSet = gearSet
	}

	classSpec.Id = spec..class
	classSpec.Name = strlen(spec) > 0 and (class..": "..spec) or class

	if not LBIS.ClassSpec[classSpec.Id] then
		LBIS.ClassSpec[classSpec.Id] = classSpec
	end
	LBIS.NameToSpecId[classSpec.Name] = classSpec.Id

	return classSpec
end

function LBIS:GetSpecId(name)
	return LBIS.NameToSpecId[name];
end

function LBIS:IsValidGearSetName(name)
	return type(name) == "string" and strtrim(name) ~= ""
		and strtrim(name):lower() ~= LBIS.L["All"]:lower();
end

function LBIS:RegisterCustomSpec(class, spec, gearSet)
	spec = strtrim(spec);
	if strlen(spec) == 0 then
		LBIS:Error(LBIS.UIText.ChooseSpecName);
		return nil;
	end

	local name = class..": "..spec;
	if LBIS.NameToSpecId[name] then
		return LBIS.NameToSpecId[name];
	end

	if not LBIS:IsValidGearSetName(gearSet) then
		LBIS:Error(LBIS.UIText.ChooseGearSetName);
		return nil;
	end
	gearSet = strtrim(gearSet);
	local customSpec = LBIS:RegisterSpec(class, spec);
	customSpec.Custom = true;
	customSpec.CustomOnly = true;
	LBISServerSettings.CustomSpecs = LBISServerSettings.CustomSpecs or {};
	table.insert(LBISServerSettings.CustomSpecs, { Class = class, Spec = spec });
	LBISServerSettings.CustomList = LBISServerSettings.CustomList or {};
	LBISServerSettings.CustomGuideSets = LBISServerSettings.CustomGuideSets or {};
	LBISServerSettings.CustomGuideSets[customSpec.Id] = { [gearSet] = {} };
	if LBISSettings then
		LBISSettings.Tooltip = LBISSettings.Tooltip or {};
		LBISSettings.Tooltip[customSpec.Id] = true;
	end
	LBIS:ApplyUserGuide(customSpec.Id);

	return customSpec.Id;
end

function LBIS:LoadCustomSpecs()
	LBISServerSettings.CustomSpecs = LBISServerSettings.CustomSpecs or {};
	LBISServerSettings.CustomList = LBISServerSettings.CustomList or {};
	LBISServerSettings.CustomGuideSets = LBISServerSettings.CustomGuideSets or {};
	for _, customSpec in ipairs(LBISServerSettings.CustomSpecs) do
		if customSpec.Class and customSpec.Spec then
			local specId = customSpec.Spec..customSpec.Class;
			local spec = LBIS.ClassSpec[specId];
			if not spec then
				spec = LBIS:RegisterSpec(customSpec.Class, customSpec.Spec);
				spec.CustomOnly = true;
			end
			spec.Custom = true;
			local sets = LBISServerSettings.CustomGuideSets[specId];
			local legacy = LBISServerSettings.CustomList[specId];
			local customName = LBIS.L["Custom"];
			if not sets then
				sets = { [customName] = legacy or {} };
				LBISServerSettings.CustomGuideSets[specId] = sets;
			elseif legacy and next(legacy) and sets[customName] ~= legacy then
				local name, suffix = customName, 1;
				local function nameExists(candidate)
					for existing in pairs(sets) do
						if existing:lower() == candidate:lower() then return true end
					end
					return false;
				end
				while nameExists(name) do
					name = customName.." ("..LBIS.L["Imported"]..(suffix > 1 and " "..suffix or "")..")";
					suffix = suffix + 1;
				end
				sets[name] = legacy;
			end
			LBISServerSettings.CustomList[specId] = nil;
			LBIS:ApplyUserGuide(specId);
		end
	end
	for specId, slots in pairs(LBISServerSettings.CustomList) do
		local spec = LBIS.ClassSpec[specId];
		if spec and not spec.Custom then
			for _, items in pairs(slots) do
				if next(items) then
					LBIS:SaveCustomOverride(specId, { [LBIS.L["Custom"]] = slots });
					break;
				end
			end
		end
	end
end

function LBIS:CreateDefaultGearSets(specId)
	local entries, sets = {}, {};
	local spec = LBIS.ClassSpec[specId];
	if spec and spec.GearSet then sets[spec.GearSet] = {} end
	for _, entry in pairs(LBIS.ItemsBySpecAndId[specId] or {}) do
		table.insert(entries, entry);
	end
	table.sort(entries, function(a, b) return a.SortOrder < b.SortOrder end);
	for _, entry in ipairs(entries) do
		local list = sets[entry.GearSet] or {};
		sets[entry.GearSet] = list;
		for _, slot in ipairs(LBIS:GetSlots(entry)) do
			list[slot] = list[slot] or {};
			table.insert(list[slot], { Id = entry.Id, Rank = entry.Rank });
		end
	end
	return sets;
end

function LBIS:GetGuideGearSets(specId)
	local spec = LBIS.ClassSpec[specId];
	if not spec then return {} end
	if spec.Custom then return LBISServerSettings.CustomGuideSets[specId] end
	return LBIS:CreateDefaultGearSets(specId);
end

function LBIS:GetImportedGuideGearSets(specId)
	local spec = LBIS.ClassSpec[specId];
	if not spec then return {} end
	local entries = defaultGuideItems[specId];
	if not entries then return LBIS:CreateDefaultGearSets(specId) end

	local sets = {};
	local ordered = {};
	for _, entry in pairs(entries) do table.insert(ordered, entry) end
	table.sort(ordered, function(a, b) return a.SortOrder < b.SortOrder end);
	for _, entry in ipairs(ordered) do
		local list = sets[entry.GearSet] or {};
		sets[entry.GearSet] = list;
		for _, slot in ipairs(LBIS:GetSlots(entry)) do
			list[slot] = list[slot] or {};
			table.insert(list[slot], { Id = entry.Id, Rank = entry.Rank });
		end
	end
	return sets;
end

function LBIS:SaveCustomOverride(specId, sets)
	local spec = LBIS.ClassSpec[specId];
	if not spec.Custom then
		table.insert(LBISServerSettings.CustomSpecs, { Class = spec.Class, Spec = spec.Spec });
		spec.Custom = true;
	end
	LBISServerSettings.CustomGuideSets = LBISServerSettings.CustomGuideSets or {};
	LBISServerSettings.CustomGuideSets[specId] = sets;
	LBISServerSettings.CustomList[specId] = nil;
	LBIS:ApplyUserGuide(specId);
end

function LBIS:DeleteCustomSpec(specId)
	local spec = LBIS.ClassSpec[specId];
	if not spec or not spec.Custom then
		return;
	end
	for i = #LBISServerSettings.CustomSpecs, 1, -1 do
		local saved = LBISServerSettings.CustomSpecs[i];
		if saved.Class == spec.Class and saved.Spec == spec.Spec then
			table.remove(LBISServerSettings.CustomSpecs, i);
		end
	end
	LBISServerSettings.CustomList[specId] = nil;
	LBISServerSettings.CustomGuideSets[specId] = nil;
	LBIS:RestoreDefaultGuide(specId);
	if spec.CustomOnly then
		LBIS.ClassSpec[specId] = nil;
		LBIS.NameToSpecId[spec.Name] = nil;
		LBISSettings.Tooltip[specId] = nil;
	else
		spec.Custom = nil;
	end
end

function LBIS:RenameOrCopySpec(specId, name)
	local spec = LBIS.ClassSpec[specId];
	if not spec then
		LBIS:Error(LBIS.UIText.SelectedSpecChanged);
		return nil;
	end
	name = strtrim(name);
	if name == "" then
		LBIS:Error(LBIS.UIText.ChooseSpecName);
		return nil;
	end
	if name == spec.Spec then return specId end
	local newId = name..spec.Class;
	for id, existing in pairs(LBIS.ClassSpec) do
		if id ~= specId and (id == newId or
			(existing.Class == spec.Class and existing.Spec:lower() == name:lower())) then
			LBIS:Error(LBIS.UIText.DuplicateSpec);
			return nil;
		end
	end

	local sets = LBIS:DeepCopy(LBIS.GearSets:GetGearSets(specId));
	local tooltip = LBISSettings.Tooltip[specId];
	local class, oldName = spec.Class, spec.Name;
	if spec.CustomOnly then
		LBIS:DeleteCustomSpec(specId);
		LBIS.GearSets:ClearDraft(specId);
	end
	local renamed = LBIS:RegisterSpec(class, name);
	renamed.CustomOnly = true;
	LBIS:SaveCustomOverride(renamed.Id, sets);
	LBISSettings.Tooltip[renamed.Id] = tooltip;
	if LBISSettings.SelectedSpec == oldName then LBISSettings.SelectedSpec = renamed.Name end
	return renamed.Id;
end

-- Splits a "Head~Legs" style slot string into a list; custom list entries only carry the string.
function LBIS:GetSlots(entry)
	if not entry.Slots then
		entry.Slots = { strsplit("~", entry.Slot) };
	end
	return entry.Slots;
end

local function setEntryRank(entry, gearSet, rank)
	entry.GearSet, entry.Rank = gearSet, rank;
	entry.Bis = rank and (rank ~= "" and gearSet.." "..rank or gearSet) or "";
end

local function newEntry(id, slot, gearSet, rank)
	local entry = { Id = id, Slot = slot, Slots = { strsplit("~", slot) } };
	setEntryRank(entry, gearSet, rank);
	return entry;
end

local function store(registry, key, specId, entry)
	if not registry[key] then
		registry[key] = {};
	end
	registry[key][specId] = entry;
end

local function indexGuideItem(specId, itemId)
	local memberships = {};
	for _, item in pairs(LBIS.ItemsBySpecAndId[specId]) do
		if item.Id == itemId then table.insert(memberships, item) end
	end
	table.sort(memberships, function(a, b) return a.SortOrder < b.SortOrder end);
	local indexed = memberships[#memberships];
	local statuses = {};
	for _, item in ipairs(memberships) do
		statuses[item.GearSet] = item.Bis;
	end
	if #memberships > 1 then
		local labels = {};
		for _, item in ipairs(memberships) do table.insert(labels, item.Bis) end
		indexed = {};
		for field, value in pairs(memberships[#memberships]) do indexed[field] = value end
		indexed.Bis = table.concat(labels, "; ");
	end
	indexed.GearSetStatuses = statuses;
	store(LBIS.ItemsByIdAndSpec, itemId, specId, indexed);
end

local function addAlias(aliasId, targetId)
	if aliasId and aliasId > 0 and aliasId ~= targetId then
		if not LBIS.Aliases[aliasId] then
			LBIS.Aliases[aliasId] = {};
		end
		LBIS.Aliases[aliasId][targetId] = true;
	end
end

local function clearGuideItems(specId)
	for _, entry in pairs(LBIS.ItemsBySpecAndId[specId] or {}) do
		local indexed = LBIS.ItemsByIdAndSpec[entry.Id];
		if indexed and indexed[specId] then
			local enchant = LBIS.EnchantsBySpecAndId[specId] and LBIS.EnchantsBySpecAndId[specId][entry.Id];
			local source = LBIS.EnchantSources[entry.Id];
			indexed[specId] = source and source.IsSpell == "False" and enchant or nil;
			if not next(indexed) then LBIS.ItemsByIdAndSpec[entry.Id] = nil end
		end
	end
	LBIS.ItemsBySpecAndId[specId] = nil;
end

function LBIS:ApplyUserGuide(specId)
	local spec = LBIS.ClassSpec[specId];
	if not spec.CustomOnly and defaultGuideItems[specId] == nil then
		defaultGuideItems[specId] = LBIS.ItemsBySpecAndId[specId] or {};
	end
	clearGuideItems(specId);

	local sets = LBISServerSettings.CustomGuideSets[specId];
	local setNames = {};
	for name in pairs(sets) do table.insert(setNames, name) end
	table.sort(setNames);
	local entries, sortOrder, itemSets = {}, 0, {};
	LBIS.ItemsBySpecAndId[specId] = entries;
	for _, setName in ipairs(setNames) do
		local slots = {};
		for slot in pairs(sets[setName]) do table.insert(slots, slot) end
		table.sort(slots, function(a, b)
			local first, second = LBIS.ItemSlotOrder[a] or 100, LBIS.ItemSlotOrder[b] or 100;
			if first == second then return a < b end
			return first < second;
		end);
		for _, slot in ipairs(slots) do
			LBIS:ConvertCustomList(sets[setName][slot]);
			for index, item in ipairs(sets[setName][slot]) do
				if item.Id and item.Id > 0 then
					sortOrder = sortOrder + 1;
					local entry = newEntry(item.Id, slot, setName, item.Rank);
					entry.SortOrder, entry.UserCreated = sortOrder, true;
					entry.GearSetStatuses = { [setName] = entry.Bis };
					local key = item.Id;
					if entries[key] then key = setName..":"..slot..":"..index..":"..item.Id end
					entries[key] = entry;
					store(LBIS.ItemsByIdAndSpec, item.Id, specId, entry);
					itemSets[item.Id] = itemSets[item.Id] or {};
					itemSets[item.Id][setName] = entry;
					local source = LBIS.ItemSources[item.Id];
					if source and source.SourceType == LBIS.L["Profession"] then
						addAlias(tonumber(source.SourceNumber), item.Id);
					end
				end
			end
		end
	end
	for itemId, memberships in pairs(itemSets) do
		local labels = {};
		for _, setName in ipairs(setNames) do
			local entry = memberships[setName];
			if entry then table.insert(labels, entry.Bis) end
		end
		if #labels > 1 then
			local indexed = LBIS.ItemsByIdAndSpec[itemId][specId];
			local combined = {};
			for key, value in pairs(indexed) do combined[key] = value end
			combined.Bis = table.concat(labels, "; ");
			combined.GearSetStatuses = itemSets[itemId];
			for gearSet, entry in pairs(combined.GearSetStatuses) do
				combined.GearSetStatuses[gearSet] = entry.Bis;
			end
			LBIS.ItemsByIdAndSpec[itemId][specId] = combined;
		end
	end
end

function LBIS:RestoreDefaultGuide(specId)
	clearGuideItems(specId);
	local entries = defaultGuideItems[specId];
	if entries then
		LBIS.ItemsBySpecAndId[specId] = entries;
		for _, entry in pairs(entries) do
			indexGuideItem(specId, entry.Id);
		end
		defaultGuideItems[specId] = nil;
	end
end

-- All entries shown on the tooltip of an item id, including its aliases.
function LBIS:GetEntriesForId(id)
	local entries = {};

	local function collect(sourceId)
		for _, registry in ipairs({ LBIS.ItemsByIdAndSpec, LBIS.SpellsByIdAndSpec }) do
			if registry[sourceId] then
				for specId, entry in pairs(registry[sourceId]) do
					entries[specId] = entry;
				end
			end
		end
	end

	if LBIS.ItemsByIdAndSpec[id] then
		for specId, entry in pairs(LBIS.ItemsByIdAndSpec[id]) do
			entries[specId] = entry;
		end
	end

	if LBIS.Aliases[id] then
		for targetId in pairs(LBIS.Aliases[id]) do
			collect(targetId);
		end
	end

	return entries;
end

function LBIS:AddItem(bisEntry, id, slot, bis)

	if strlen(id) <= 0 then
		return
	end

	local itemId = tonumber(id);
	local itemSource = LBIS.ItemSources[itemId];

	if itemSource == nil then
		LBIS:Error(LBIS.UIText.ItemSourceNotFound, id);
		return
	end

	local specId = bisEntry.Id;
	local items = LBIS.ItemsBySpecAndId[specId];
	local key = itemId;
	local entry = items and items[key];
	if entry and entry.GearSet ~= bisEntry.GearSet then
		key = bisEntry.GearSet..":"..itemId;
		entry = items[key];
	end

	if entry == nil then
		entry = newEntry(itemId, slot, bisEntry.GearSet, bis);
		entry.SortOrder = nextSortOrder[specId] or 0;
		nextSortOrder[specId] = entry.SortOrder + 1;
	else
		setEntryRank(entry, bisEntry.GearSet, bis);
	end

	store(LBIS.ItemsBySpecAndId, specId, key, entry);
	indexGuideItem(specId, itemId);

	if itemSource.SourceType == LBIS.L["Profession"] then
		addAlias(tonumber(itemSource.SourceNumber), itemId);
	end
end

function LBIS:AddEnchant(bisEntry, id, slot)

	if strlen(id) <= 0 then
		return
	end

	local enchantId = tonumber(id);
	local enchantSource = LBIS.EnchantSources[enchantId];

	if enchantSource == nil then
		LBIS:Error(LBIS.UIText.EnchantSourceNotFound, id);
		return
	end

	local specId = bisEntry.Id;
	local entry = LBIS.EnchantsBySpecAndId[specId] and LBIS.EnchantsBySpecAndId[specId][enchantId];
	if entry then
		local seen = {};
		for _, existingSlot in ipairs(LBIS:GetSlots(entry)) do seen[existingSlot] = true end
		for _, newSlot in ipairs({ strsplit("~", slot) }) do
			if not seen[newSlot] then
				table.insert(entry.Slots, newSlot);
				seen[newSlot] = true;
			end
		end
		entry.Slot = table.concat(entry.Slots, "~");
	else
		entry = newEntry(enchantId, slot, bisEntry.GearSet, nil);
	end

	if enchantSource.IsSpell == "False" then
		local guideItems = LBIS.ItemsBySpecAndId[specId];
		if not guideItems or not guideItems[enchantId] then
			store(LBIS.ItemsByIdAndSpec, enchantId, specId, entry);
		end
	else
		store(LBIS.SpellsByIdAndSpec, enchantId, specId, entry);
	end

	store(LBIS.EnchantsBySpecAndId, specId, enchantId, entry);
	addAlias(tonumber(enchantSource.DesignId), enchantId);
end
