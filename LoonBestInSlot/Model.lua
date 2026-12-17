LBIS.ClassSpec = {};
LBIS.NameToSpecId = {};
LBIS.ItemsByIdAndSpec = {};
LBIS.SpellsByIdAndSpec = {};

LBIS.ItemsBySpecAndId = {};
LBIS.EnchantsBySpecAndId = {};

function LBIS:RegisterSpec(class, spec, gearSet, uri)

	if not spec then spec = "" end

    local classSpec = {
		Class = class,
		Spec = spec,
		GearSet = gearSet,
		Uri = uri
	}

	classSpec.Id = spec..class

    LBIS.ClassSpec[classSpec.Id] = classSpec

    return classSpec
end

local addOrder = 0;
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

	if not LBIS.ItemsByIdAndSpec[itemId] then
		LBIS.ItemsByIdAndSpec[itemId] = {}
	end
	
	local text = bisEntry.GearSet.." "..bis;

	local searchedItem = LBIS.ItemsByIdAndSpec[itemId][bisEntry.Id];	

	if searchedItem == nil then

		searchedItem = { Id = itemId, Bis = text, Slot = slot, SortOrder = addOrder }

		if not LBIS.ItemsBySpecAndId[bisEntry.Id] then
			LBIS.ItemsBySpecAndId[bisEntry.Id] = {}
		end
	
	else
		searchedItem.Bis = text;

		searchedItem.SortOrder = addOrder;
	end

	LBIS.ItemsBySpecAndId[bisEntry.Id][itemId] = searchedItem;
	LBIS.ItemsByIdAndSpec[itemId][bisEntry.Id] = searchedItem;

	if itemSource.SourceType == LBIS.L["Profession"] and tonumber(itemSource.SourceNumber) ~= nil and tonumber(itemSource.SourceNumber) > 0 then	
		if not LBIS.ItemsByIdAndSpec[tonumber(itemSource.SourceNumber)] then
			LBIS.ItemsByIdAndSpec[tonumber(itemSource.SourceNumber)] = {}
		end			
		LBIS.ItemsByIdAndSpec[tonumber(itemSource.SourceNumber)][bisEntry.Id] = searchedItem
	end
	addOrder = addOrder + 1;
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

	if not LBIS.EnchantsBySpecAndId[bisEntry.Id] then
		LBIS.EnchantsBySpecAndId[bisEntry.Id] = {}
	end

	local designId = tonumber(enchantSource.DesignId);

	local item = { Id = enchantId, Slot = slot, GearSet = bisEntry.GearSet, Bis = "" };

	if enchantSource.IsSpell == "False" then

		if not LBIS.ItemsByIdAndSpec[enchantId] then
			LBIS.ItemsByIdAndSpec[enchantId] = {}
		end

		LBIS.ItemsByIdAndSpec[enchantId][bisEntry.Id] = { Id = enchantId, Slot = slot, GearSet = "", Bis = "" }		
	else
		if not LBIS.SpellsByIdAndSpec[enchantId] then
			LBIS.SpellsByIdAndSpec[enchantId] = {}
		end

		LBIS.SpellsByIdAndSpec[enchantId][bisEntry.Id] = item;
	end

	if designId > 0 then
		if not LBIS.ItemsByIdAndSpec[designId] then
			LBIS.ItemsByIdAndSpec[designId] = {}
		end

		LBIS.ItemsByIdAndSpec[designId][bisEntry.Id] = item;
	end

	LBIS.EnchantsBySpecAndId[bisEntry.Id][enchantId] = item;
end
