local iconpath = "Interface\\GLUES\\CHARACTERCREATE\\UI-CharacterCreate-Classes"
local iconCutoff = 6

local function iconOffset(col, row)
	local offsetString = (col * 64 + iconCutoff) .. ":" .. ((col + 1) * 64 - iconCutoff)
	return offsetString .. ":" .. (row * 64 + iconCutoff) .. ":" .. ((row + 1) * 64 - iconCutoff)
end

local function currentPlayerSpec()
	if not UnitClass or not C_SpecializationInfo
		or not C_SpecializationInfo.GetSpecialization or not C_SpecializationInfo.GetSpecializationInfo then
		return;
	end
	local index = C_SpecializationInfo.GetSpecialization();
	if (issecretvalue and issecretvalue(index)) or not index or index == 0 then return end
	local _, spec = C_SpecializationInfo.GetSpecializationInfo(index);
	local class = UnitClass("player");
	if (issecretvalue and (issecretvalue(class) or issecretvalue(spec))) or not class or not spec then return end
	return class, spec;
end

local function buildCombinedTooltip(entry, combinedTooltip)

	local combinedSpecs = {};
	local playerClass, playerSpec = currentPlayerSpec();

	for k, v in pairs(entry) do
		local classSpec = LBIS.ClassSpec[k];
		if classSpec and (LBISSettings.Tooltip[k] or v.UserCreated) then
			local class = classSpec.Class;
			local status = v.Bis;
			if v.GearSetStatuses then
				local statuses = {};
				for gearSet, gearSetStatus in pairs(v.GearSetStatuses) do
					if not LBISSettings.HiddenTooltipGearSets[gearSet] then
						table.insert(statuses, gearSetStatus);
					end
				end
				if #statuses == 0 then
					status = nil;
				else
					table.sort(statuses);
					status = table.concat(statuses, "; ");
				end
			elseif LBISSettings.HiddenTooltipGearSets[v.GearSet] then
				status = nil;
			end
			if status then
				combinedSpecs[class] = combinedSpecs[class] or {};
				local group = combinedSpecs[class][status];
				if not group then
					group = { Class = class, Specs = {}, Bis = status };
					combinedSpecs[class][status] = group;
				end
				table.insert(group.Specs, classSpec.Spec);
				if class == playerClass and classSpec.Spec == playerSpec then group.Current = true end
			end
		end
	end

	for _, groups in pairs(combinedSpecs) do
		for _, v in pairs(groups) do
			table.sort(v.Specs, function(a, b)
				if v.Current and (a == playerSpec) ~= (b == playerSpec) then return a == playerSpec end
				return a < b;
			end);
			table.insert(combinedTooltip, {
				Class = v.Class, Spec = table.concat(v.Specs, ", "), Bis = v.Bis, Current = v.Current
			});
		end
	end
	table.sort(combinedTooltip, function(a, b)
		if not not a.Current ~= not not b.Current then return not not a.Current end
		if a.Class ~= b.Class then return a.Class < b.Class end
		if a.Spec ~= b.Spec then return a.Spec < b.Spec end
		return a.Bis < b.Bis;
	end);
end

local function hideTooltipBox(tooltip)
	if tooltip.LBISBox then
		for _, texture in ipairs(tooltip.LBISBox) do texture:Hide() end
	end
end

local function showTooltipBox(tooltip, firstLine, lastLine)
	local first = assert(tooltip:GetLeftLine(firstLine), "LBIS: missing tooltip header line");
	local last = assert(tooltip:GetLeftLine(lastLine), "LBIS: missing tooltip last line");
	if not tooltip.LBISBox then
		local background = tooltip:CreateTexture(nil, "BACKGROUND", nil, 7);
		background:SetColorTexture(.025, .02, .015, .94);
		tooltip.LBISBox = { background };
		for _, edge in ipairs({ "TOP", "BOTTOM", "LEFT", "RIGHT" }) do
			local line = tooltip:CreateTexture(nil, "BORDER");
			line:SetColorTexture(.65, .48, .22, .65);
			if edge == "TOP" or edge == "BOTTOM" then
				line:SetPoint(edge.."LEFT", background, edge.."LEFT");
				line:SetPoint(edge.."RIGHT", background, edge.."RIGHT");
				line:SetHeight(1);
			else
				line:SetPoint("TOP"..edge, background, "TOP"..edge);
				line:SetPoint("BOTTOM"..edge, background, "BOTTOM"..edge);
				line:SetWidth(1);
			end
			table.insert(tooltip.LBISBox, line);
		end
		hooksecurefunc(tooltip, "ClearLines", hideTooltipBox);
		hooksecurefunc(tooltip, "SetText", hideTooltipBox);
		tooltip:HookScript("OnHide", hideTooltipBox);
	end
	local background = tooltip.LBISBox[1];
	background:ClearAllPoints();
	background:SetPoint("TOP", first, "TOP", 0, 2);
	background:SetPoint("BOTTOM", last, "BOTTOM", 0, -2);
	background:SetPoint("LEFT", tooltip, "LEFT", 4, 0);
	background:SetPoint("RIGHT", tooltip, "RIGHT", -4, 0);
	for _, texture in ipairs(tooltip.LBISBox) do texture:Show() end
end

local function buildTooltip(tooltip, combinedTooltip)

	if #combinedTooltip == 0 then return end
	local r,g,b = 1,.82,0
	tooltip:AddLine(" ",r,g,b,true)
	tooltip:AddLine(LBIS.UIText.BestFor,r,g,b,true)
	local firstLine = tooltip:NumLines();

	for _, v in ipairs(combinedTooltip) do
		local class = LBIS.ENGLISH_CLASS[v.Class]:upper()
		local color = RAID_CLASS_COLORS[class]
		local coords = CLASS_ICON_TCOORDS[class]
		local classfontstring = "|T" .. iconpath .. ":14:14:::256:256:" .. iconOffset(coords[1] * 4, coords[3] * 4) .. "|t"

		local label = classfontstring .. " " .. v.Class .. (v.Spec ~= "" and " " .. v.Spec or "");
		tooltip:AddDoubleLine(label, v.Bis, color.r, color.g, color.b, 1, 1, 1)
	end
	showTooltipBox(tooltip, firstLine, tooltip:NumLines());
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