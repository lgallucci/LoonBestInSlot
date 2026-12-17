-- Registries
--   ClassSpec[specId]                  -> spec definition
--   ItemsByIdAndSpec[itemId][specId]   -> entry (items and non-spell enchant items)
--   SpellsByIdAndSpec[spellId][specId] -> entry (spell enchants)
--   ItemsBySpecAndId[specId][itemId]   -> entry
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

function LBIS:RegisterSpec(class, spec, gearSet, uri)

	if not spec then spec = "" end

	local classSpec = {
		Class = class,
		Spec = spec,
		GearSet = gearSet,
		Uri = uri
	}

	classSpec.Id = spec..class
	classSpec.Name = strlen(spec) > 0 and (class..": "..spec) or class

	LBIS.ClassSpec[classSpec.Id] = classSpec
	LBIS.NameToSpecId[classSpec.Name] = classSpec.Id

	return classSpec
end

function LBIS:GetSpecId(name)
	return LBIS.NameToSpecId[name];
end

function LBIS:RegisterCustomSpec(class, spec)
	spec = strtrim(spec);
	if strlen(spec) == 0 then
		return nil;
	end

	local name = class..": "..spec;
	if LBIS.NameToSpecId[name] then
		return LBIS.NameToSpecId[name];
	end

	local customSpec = LBIS:RegisterSpec(class, spec, "Custom", "");
	customSpec.Custom = true;
	customSpec.CustomOnly = true;
	LBISServerSettings.CustomSpecs = LBISServerSettings.CustomSpecs or {};
	table.insert(LBISServerSettings.CustomSpecs, { Class = class, Spec = spec });
	LBISServerSettings.CustomList = LBISServerSettings.CustomList or {};
	LBISServerSettings.CustomList[customSpec.Id] = LBISServerSettings.CustomList[customSpec.Id] or {};
	if LBISSettings then
		LBISSettings.Tooltip = LBISSettings.Tooltip or {};
		LBISSettings.Tooltip[customSpec.Id] = true;
	end

	return customSpec.Id;
end

function LBIS:LoadCustomSpecs()
	LBISServerSettings.CustomSpecs = LBISServerSettings.CustomSpecs or {};
	for _, customSpec in ipairs(LBISServerSettings.CustomSpecs) do
		if customSpec.Class and customSpec.Spec then
			local specId = customSpec.Spec..customSpec.Class;
			local spec = LBIS.ClassSpec[specId];
			if not spec then
				spec = LBIS:RegisterSpec(customSpec.Class, customSpec.Spec, "Custom", "");
				spec.CustomOnly = true;
			end
			spec.Custom = true;
			LBISServerSettings.CustomList = LBISServerSettings.CustomList or {};
			LBISServerSettings.CustomList[specId] = LBISServerSettings.CustomList[specId] or {};
		end
	end
end

function LBIS:CreateDefaultItemList(specId)
	local entries, list = {}, {};
	for _, entry in pairs(LBIS.ItemsBySpecAndId[specId] or {}) do
		table.insert(entries, entry);
	end
	table.sort(entries, function(a, b) return a.SortOrder < b.SortOrder end);
	for _, entry in ipairs(entries) do
		for _, slot in ipairs(LBIS:GetSlots(entry)) do
			list[slot] = list[slot] or {};
			table.insert(list[slot], { ItemId = entry.Id, TooltipText = entry.Bis });
		end
	end
	return list;
end

function LBIS:RebuildCustomItemIndex(specId)
	for itemId, specs in pairs(LBIS.CustomEditList.Items) do
		specs[specId] = nil;
		if not next(specs) then
			LBIS.CustomEditList.Items[itemId] = nil;
		end
	end
	for _, items in pairs(LBISServerSettings.CustomList[specId] or {}) do
		for _, item in ipairs(items) do
			LBIS.CustomEditList.Items[item.ItemId] = LBIS.CustomEditList.Items[item.ItemId] or {};
			LBIS.CustomEditList.Items[item.ItemId][specId] = item;
		end
	end
end

function LBIS:SaveCustomOverride(specId, list)
	local spec = LBIS.ClassSpec[specId];
	if not spec.Custom then
		table.insert(LBISServerSettings.CustomSpecs, { Class = spec.Class, Spec = spec.Spec });
		spec.Custom = true;
	end
	LBISServerSettings.CustomList[specId] = list;
	LBIS:RebuildCustomItemIndex(specId);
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
	LBIS:RebuildCustomItemIndex(specId);
	if spec.CustomOnly then
		LBIS.ClassSpec[specId] = nil;
		LBIS.NameToSpecId[spec.Name] = nil;
		LBISSettings.Tooltip[specId] = nil;
	else
		spec.Custom = nil;
	end
end

-- Splits a "Head~Legs" style slot string into a list; custom list entries only carry the string.
function LBIS:GetSlots(entry)
	if not entry.Slots then
		entry.Slots = { strsplit("~", entry.Slot) };
	end
	return entry.Slots;
end

local function newEntry(id, slot, gearSet, rank)
	local entry = { Id = id, Slot = slot, GearSet = gearSet, Rank = rank };
	entry.Slots = { strsplit("~", slot) };
	entry.Bis = rank and (gearSet.." "..rank) or "";
	return entry;
end

local function store(registry, key, specId, entry)
	if not registry[key] then
		registry[key] = {};
	end
	registry[key][specId] = entry;
end

local function addAlias(aliasId, targetId)
	if aliasId and aliasId > 0 and aliasId ~= targetId then
		if not LBIS.Aliases[aliasId] then
			LBIS.Aliases[aliasId] = {};
		end
		LBIS.Aliases[aliasId][targetId] = true;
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
		LBIS:Error("Couldn't find item source for: ", id);
		return
	end

	local specId = bisEntry.Id;
	local entry = LBIS.ItemsByIdAndSpec[itemId] and LBIS.ItemsByIdAndSpec[itemId][specId];

	if entry == nil then
		entry = newEntry(itemId, slot, bisEntry.GearSet, bis);
		entry.SortOrder = nextSortOrder[specId] or 0;
		nextSortOrder[specId] = entry.SortOrder + 1;
	else
		entry.GearSet = bisEntry.GearSet;
		entry.Rank = bis;
		entry.Bis = bisEntry.GearSet.." "..bis;
	end

	store(LBIS.ItemsByIdAndSpec, itemId, specId, entry);
	store(LBIS.ItemsBySpecAndId, specId, itemId, entry);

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
		LBIS:Error("Couldn't find enchant source for: ", id);
		return
	end

	local specId = bisEntry.Id;
	local entry = newEntry(enchantId, slot, bisEntry.GearSet, nil);

	if enchantSource.IsSpell == "False" then
		store(LBIS.ItemsByIdAndSpec, enchantId, specId, entry);
	else
		store(LBIS.SpellsByIdAndSpec, enchantId, specId, entry);
	end

	store(LBIS.EnchantsBySpecAndId, specId, enchantId, entry);
	addAlias(tonumber(enchantSource.DesignId), enchantId);
end
