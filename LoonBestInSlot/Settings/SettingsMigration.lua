function LBIS:MigrateLocaleFallback(Specs)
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
		for _, field in ipairs({ "SelectedSlot", "SelectedRank", "SelectedSourceType", "SelectedGuideSource", "SelectedZone", "SelectedZoneNumber" }) do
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
