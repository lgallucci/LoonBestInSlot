local iconpath = "Interface\\GLUES\\CHARACTERCREATE\\UI-CharacterCreate-Classes"
local iconCutoff = 6

local function iconOffset(col, row)
	local offsetString = (col * 64 + iconCutoff) .. ":" .. ((col + 1) * 64 - iconCutoff)
	return offsetString .. ":" .. (row * 64 + iconCutoff) .. ":" .. ((row + 1) * 64 - iconCutoff)
end

local function countEnabledSpecs()
	local enabled = {};
	for specId, classSpec in pairs(LBIS.ClassSpec) do
		if LBISSettings.Tooltip[specId] or classSpec.Custom then
			enabled[classSpec.Class] = (enabled[classSpec.Class] or 0) + 1;
		end
	end
	return enabled;
end

local function buildCombinedTooltip(entry, combinedTooltip)

	local classCount = {};
	local combinedSpecs = {};
	local enabledSpecs = countEnabledSpecs();

	for k, v in pairs(entry) do
		local classSpec = LBIS.ClassSpec[k];
		if classSpec and (LBISSettings.Tooltip[k] or v.UserCreated) then

			classCount[classSpec.Class..v.Bis] = (classCount[classSpec.Class..v.Bis] or 0) + 1;
			if (combinedSpecs[classSpec.Class..v.Bis] == nil) then
				combinedSpecs[classSpec.Class..v.Bis] = { Class = classSpec.Class, Spec = classSpec.Spec, Bis = v.Bis }
			else
				combinedSpecs[classSpec.Class..v.Bis].Spec = combinedSpecs[classSpec.Class..v.Bis].Spec..", "..classSpec.Spec;
			end
		end
	end

	for _, v in pairs(combinedSpecs) do
		local count = classCount[v.Class..v.Bis];
		if count > 1 and count == enabledSpecs[v.Class] then
			v.Spec = "";
		end
		table.insert(combinedTooltip, { Class = v.Class, Spec = v.Spec, Bis = v.Bis })
	end
end

local function buildTooltip(tooltip, combinedTooltip)

	if #combinedTooltip > 0 then
		local r,g,b = .9,.8,.5
		tooltip:AddLine(" ",r,g,b,true)
		tooltip:AddLine(LBIS.L["# Best for:"],r,g,b,true)
	end

	for k, v in pairs(combinedTooltip) do
		local class = LBIS.ENGLISH_CLASS[v.Class]:upper()
		local color = RAID_CLASS_COLORS[class]
		local coords = CLASS_ICON_TCOORDS[class]
		local classfontstring = "|T" .. iconpath .. ":14:14:::256:256:" .. iconOffset(coords[1] * 4, coords[3] * 4) .. "|t"

        tooltip:AddDoubleLine(classfontstring .. " " .. v.Class .. " " .. v.Spec, v.Bis, color.r, color.g, color.b, color.r, color.g, color.b, true)
	end
end

local function onTooltipSetItem(tooltip)
	if tooltip:IsForbidden() or not tooltip.GetItem then return end
	local _, itemLink = tooltip:GetItem()
    if not itemLink then return end
	local itemId = tonumber(itemLink:match("item:(%d+)"))
	if not itemId then return end

	local combinedTooltip = {};
	local itemEntries = LBIS:GetEntriesForId(itemId);

	if LBIS.TierSources[itemId] then
		for k, v in pairs(LBIS.TierSources[itemId]) do
			for key, entry in pairs(LBIS:GetEntriesForId(v)) do
				itemEntries[key] = entry;
			end
		end
	end

	buildCombinedTooltip(itemEntries, combinedTooltip);
	buildTooltip(tooltip, combinedTooltip);
end

local function onTooltipSetSpell(tooltip)
	if tooltip:IsForbidden() or not tooltip.GetSpell then return end
	local _, spellId = tooltip:GetSpell()
	if (issecretvalue and issecretvalue(spellId)) or not spellId then return end

	local combinedTooltip = {};

	if LBIS.SpellsByIdAndSpec[spellId] then
		buildCombinedTooltip(LBIS.SpellsByIdAndSpec[spellId], combinedTooltip)
	end

	buildTooltip(tooltip, combinedTooltip);
end

LBIS:RegisterEvent("PLAYER_ENTERING_WORLD" , function ()
	LBIS.EventFrame:UnregisterEvent("PLAYER_ENTERING_WORLD")

    LBIS:Startup();
	TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, onTooltipSetItem);
	TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Spell, onTooltipSetSpell);
end);