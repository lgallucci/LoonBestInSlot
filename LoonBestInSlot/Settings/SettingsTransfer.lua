LBIS.SettingsTransfer = {};

local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
local slots = {
	"Head", "Neck", "Shoulder", "Back", "Chest", "Wrist", "Hands", "Waist",
	"Legs", "Feet", "Ring", "Trinket", "Main Hand", "Off Hand", "Ranged"
};
local exportText = "";
local importText = "";
local statusText = "";

local function encode(text)
	local result = {};
	for i = 1, #text, 3 do
		local a, b, c = text:byte(i, i + 2);
		local value = a * 65536 + (b or 0) * 256 + (c or 0);
		local x = math.floor(value / 262144) % 64;
		local y = math.floor(value / 4096) % 64;
		local z = math.floor(value / 64) % 64;
		local w = value % 64;
		result[#result + 1] = alphabet:sub(x + 1, x + 1)..alphabet:sub(y + 1, y + 1)
			..(b and alphabet:sub(z + 1, z + 1) or "=")
			..(c and alphabet:sub(w + 1, w + 1) or "=");
	end
	return table.concat(result);
end

local function decode(text)
	if #text % 4 ~= 0 or text:find("[^A-Za-z0-9+/=]") then return nil end
	local result = {};
	for i = 1, #text, 4 do
		local a, b, c, d = text:sub(i, i), text:sub(i + 1, i + 1), text:sub(i + 2, i + 2), text:sub(i + 3, i + 3);
		local x, y = alphabet:find(a, 1, true), alphabet:find(b, 1, true);
		local z = c ~= "=" and alphabet:find(c, 1, true) or nil;
		local w = d ~= "=" and alphabet:find(d, 1, true) or nil;
		if not x or not y or (c ~= "=" and not z) or (d ~= "=" and not w)
			or (c == "=" and d ~= "=") or ((c == "=" or d == "=") and i + 3 ~= #text)
			or (c == "=" and (y - 1) % 16 ~= 0) or (d == "=" and z and (z - 1) % 4 ~= 0) then
			return nil;
		end
		local value = (x - 1) * 262144 + (y - 1) * 4096 + ((z or 1) - 1) * 64 + ((w or 1) - 1);
		result[#result + 1] = string.char(math.floor(value / 65536) % 256);
		if z then result[#result + 1] = string.char(math.floor(value / 256) % 256) end
		if w then result[#result + 1] = string.char(value % 256) end
	end
	return table.concat(result);
end

local function sortedKeys(values)
	local keys = {};
	for key in pairs(values) do keys[#keys + 1] = key end
	table.sort(keys);
	return keys;
end

local function canonicalName(value, names)
	for _, name in ipairs(names) do
		if LBIS.L[name] == value then return name end
	end
end

local function classNames(specs)
	local names, seen = {}, {};
	for _, spec in ipairs(specs) do
		if not seen[spec.Class] then
			seen[spec.Class] = true;
			names[#names + 1] = spec.Class;
		end
	end
	return names;
end

function LBIS.SettingsTransfer:Export(specs)
	local parts = {};
	local function write(value)
		value = tostring(value);
		parts[#parts + 1] = #value..":"..value;
	end
	local savedSpecs = LBISServerSettings.CustomSpecs or {};
	write(#savedSpecs);
	for _, saved in ipairs(savedSpecs) do
		local specId = saved.Spec..saved.Class;
		local spec = LBIS.ClassSpec[specId];
		local sets = LBISServerSettings.CustomGuideSets[specId];
		local class = canonicalName(saved.Class, classNames(specs));
		if not spec or not sets or not class then return nil, LBIS.UIText.TransferExportFailed end
		local specName, kind = saved.Spec, "custom";
		if not spec.CustomOnly then
			for _, default in ipairs(specs) do
				if default.Class == class and LBIS.L[default.Spec] == saved.Spec then
					specName, kind = default.Spec, "default";
					break;
				end
			end
			if kind ~= "default" then return nil, LBIS.UIText.TransferExportFailed end
		end
		write(class); write(kind); write(specName);
		local names = sortedKeys(sets);
		write(#names);
		for _, name in ipairs(names) do
			write(name);
			local set = sets[name];
			local slotNames = sortedKeys(set);
			write(#slotNames);
			for _, slot in ipairs(slotNames) do
				local canonical = canonicalName(slot, slots);
				if not canonical then return nil, LBIS.UIText.TransferExportFailed end
				write(canonical);
				local items = set[slot];
				write(#items);
				for _, item in ipairs(items) do
					if type(item) ~= "table" or type(item.Id) ~= "number" or item.Id <= 0
						or item.Id > 9007199254740991
						or item.Id % 1 ~= 0 or (item.Rank ~= nil and type(item.Rank) ~= "string") then
						return nil, LBIS.UIText.TransferExportFailed;
					end
					write(string.format("%.0f", item.Id));
					write(item.Rank == nil and "0" or "1");
					if item.Rank ~= nil then write(item.Rank) end
				end
			end
		end
	end
	local text = "LBIS1:"..encode(table.concat(parts));
	if #text > 4000000 then return nil, LBIS.UIText.TransferExportFailed end
	return text;
end

local function readTransfer(text, specs)
	if type(text) ~= "string" then return nil end
	text = text:gsub("%s", "");
	if text:sub(1, 6) ~= "LBIS1:" or #text > 4000000 then return nil end
	local data = decode(text:sub(7));
	if not data then return nil end
	local pos = 1;
	local function read()
		local first, last, length = data:find("(%d+):", pos);
		if first ~= pos then return nil end
		length = tonumber(length);
		if not length or length > #data - last then return nil end
		pos = last + 1 + length;
		return data:sub(last + 1, pos - 1);
	end
	local function count()
		local value = read();
		if not value or not value:match("^%d+$") then return nil end
		local number = tonumber(value);
		if not number or number > #data then return nil end
		return number;
	end
	local classes = {};
	for _, class in ipairs(classNames(specs)) do classes[class] = true end
	local knownSlots = {};
	for _, slot in ipairs(slots) do knownSlots[slot] = true end
	local total = count();
	if not total then return nil end
	local result, seenSpecs = {}, {};
	for _ = 1, total do
		local class, kind, name = read(), read(), read();
		if not class or not classes[class] or (kind ~= "default" and kind ~= "custom")
			or not name or name == "" or strtrim(name) ~= name then return nil end
		if kind == "default" then
			local found = false;
			for _, default in ipairs(specs) do
				if default.Class == class and default.Spec == name then found = true; break end
			end
			if not found then return nil end
			name = LBIS.L[name];
		end
		class = LBIS.L[class];
		local id = name..class;
		if seenSpecs[id] then return nil end
		seenSpecs[id] = true;
		local setCount = count();
		if not setCount then return nil end
		local entry = { Class = class, Spec = name, Sets = {} };
		local setNames = {};
		for _ = 1, setCount do
			local setName = read();
			if not setName or setName == "" or strtrim(setName) ~= setName
				or setNames[setName:lower()] then return nil end
			setNames[setName:lower()] = true;
			local slotCount = count();
			if not slotCount then return nil end
			local set = {};
			for _ = 1, slotCount do
				local slot = read();
				if not slot or not knownSlots[slot] or set[LBIS.L[slot]] then return nil end
				local itemCount = count();
				if not itemCount then return nil end
				local items = {};
				set[LBIS.L[slot]] = items;
				for _ = 1, itemCount do
					local idText, rankFlag = read(), read();
					local itemId = idText and idText:match("^%d+$") and tonumber(idText);
					if not itemId or itemId <= 0 or itemId > 9007199254740991
						or (rankFlag ~= "0" and rankFlag ~= "1") then return nil end
					local rank;
					if rankFlag == "1" then
						rank = read();
						if rank == nil then return nil end
					end
					items[#items + 1] = { Id = itemId, Rank = rank };
				end
			end
			entry.Sets[setName] = set;
		end
		result[#result + 1] = entry;
	end
	if pos ~= #data + 1 then return nil end
	return result;
end

function LBIS.SettingsTransfer:Import(text, specs)
	local imported = readTransfer(text, specs);
	if not imported then return false, LBIS.UIText.TransferInvalidData end
	local plans = {};
	for _, entry in ipairs(imported) do
		local specId = entry.Spec..entry.Class;
		local existing = LBIS.ClassSpec[specId];
		if existing and (existing.Class ~= entry.Class or existing.Spec ~= entry.Spec) then
			return false, LBIS.UIText.TransferInvalidData;
		end
		local sets, used = {}, {};
		if existing then
			for name, set in pairs(LBIS.GearSets:GetGearSets(specId)) do
				sets[name] = set;
				used[name:lower()] = true;
			end
		end
		for _, name in ipairs(sortedKeys(entry.Sets)) do
			local candidate, suffix = name, 1;
			while used[candidate:lower()] or not LBIS:IsValidGearSetName(candidate) do
				candidate = name.." ("..LBIS.L["Imported"]..(suffix > 1 and " "..suffix or "")..")";
				suffix = suffix + 1;
			end
			sets[candidate] = entry.Sets[name];
			used[candidate:lower()] = true;
		end
		plans[#plans + 1] = { Entry = entry, Id = specId, Existing = existing, Sets = sets };
	end
	for _, plan in ipairs(plans) do
		local spec = plan.Existing;
		if not spec then
			spec = LBIS:RegisterSpec(plan.Entry.Class, plan.Entry.Spec);
			spec.CustomOnly = true;
			LBISSettings.Tooltip[plan.Id] = true;
		end
		LBIS:SaveCustomOverride(plan.Id, plan.Sets);
		LBIS.GearSets:ClearDraft(plan.Id);
		LBIS.BrowserWindow:EnsureSpecCache(spec.Name);
	end
	if LBIS.BrowserWindow.Window then
		LBIS.BrowserWindow:RefreshSpecList();
		LBIS.BrowserWindow:RefreshItems();
	end
	LBIS:RefreshSettings();
	return true, LBIS.UIText.TransferImported;
end

function LBIS.SettingsTransfer:AddOptions(options, specs)
	local gui = LibStub("AceGUI-3.0");
	if not gui:GetWidgetVersion("LBISExportText") then
		gui:RegisterWidgetType("LBISExportText", function()
			local widget = gui:Create("MultiLineEditBox");
			local acquire = widget.OnAcquire;
			widget.OnAcquire = function(self)
				acquire(self);
				self:DisableButton(true);
			end;
			widget.type = "LBISExportText";
			return widget;
		end, 1);
	end
	options.args.transferHeader = {
		type = "header", name = LBIS.UIText.TransferHeader, width = "full", order = 1010,
	};
	options.args.export = {
		type = "execute", name = LBIS.UIText.TransferExport, width = "full", order = 1011,
		func = function()
			local text, err = self:Export(specs);
			if text then exportText, statusText = text, "" else exportText, statusText = "", err end
		end,
	};
	options.args.exportText = {
		type = "input", name = LBIS.UIText.TransferCopy, multiline = 4,
		dialogControl = "LBISExportText", width = "full", order = 1012,
		get = function() return exportText end,
		set = function() end,
	};
	options.args.transferHelp = {
		type = "description", name = LBIS.UIText.TransferHelp, width = "full", order = 1013,
	};
	options.args.importText = {
		type = "input", name = LBIS.UIText.TransferPaste, multiline = 4, width = "full", order = 1014,
		get = function() return importText end,
		set = function(_, text)
			importText = text;
			local success, message = self:Import(text, specs);
			statusText = message;
			if success then importText = "" end
		end,
	};
	options.args.transferStatus = {
		type = "description", name = function() return statusText end, width = "full", order = 1015,
	};
end
