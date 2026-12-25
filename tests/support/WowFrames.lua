return function()
	local frames, lines, fontStrings = {}, {}, {}
	local function widget()
		local frame = { points = {}, scripts = {}, showCount = 0, visible = true, RowHighlight = false }
		function frame:SetPoint(point, ...) self.points[point] = { ... } end
		function frame:ClearAllPoints() self.points = {} end
		function frame:SetScript(name, callback) self.scripts[name] = callback end
		function frame:HookScript(name, callback)
			local previous = self.scripts[name]
			self.scripts[name] = function(...)
				if previous then previous(...) end
				callback(...)
			end
		end
		function frame:SetText(text)
			self.text = text
			local fontString = rawget(self, "fontString")
			if fontString then fontString.text = text end
		end
		function frame:GetText() return self.text end
		function frame:SetFontString(value) self.fontString = value end
		function frame:GetFontString() return rawget(self, "fontString") or self end
		function frame:SetButtonState(state, locked) self.buttonState, self.locked = state, locked end
		function frame:SetBackdrop(value) self.backdrop = value end
		function frame:SetBackdropColor(...) self.backdropColor = { ... } end
		function frame:SetBackdropBorderColor(...) self.backdropBorderColor = { ... } end
		function frame:SetTextColor(...) self.textColor = { ... } end
		function frame:SetWordWrap(value) self.wordWrap = value end
		function frame:SetNonSpaceWrap(value) self.nonSpaceWrap = value end
		function frame:SetJustifyV(value) self.justifyV = value end
		function frame:SetJustifyH(value) self.justifyH = value end
		function frame:SetColorTexture(...) self.color = { ... } end
		function frame:GetStringWidth() return (utf8.len(self.text or "") or 0) * 7 end
		function frame:SetDefaultText(text) self.defaultText = text end
		function frame:SetSelectionTranslator(translator) self.translator = translator end
		function frame:SetupMenu(callback) self.setupMenu = callback end
		function frame:SetSize(width, height) self.width, self.height = width, height end
		function frame:SetWidth(width) self.width = width end
		function frame:SetHeight(height) self.height = height end
		function frame:SetAllPoints(region) self.allPoints = region end
		function frame:Show() self.visible = true; self.showCount = (self.showCount or 0) + 1 end
		function frame:Hide() self.visible = false end
		function frame:GetName() return self.name end
		function frame:GetWidth() return rawget(self, "width") or 775 end
		function frame:GetHeight() return rawget(self, "height") or 500 end
		function frame:GetFrameLevel() return 1 end
		function frame:CreateFontString()
			local fontString = widget()
			table.insert(fontStrings, fontString)
			return fontString
		end
		function frame:CreateTexture()
			local texture = widget()
			local textures = rawget(self, "textures") or {}
			self.textures = textures
			table.insert(textures, texture)
			return texture
		end
		function frame:CreateLine()
			local line = widget()
			function line:SetStartPoint(...) self.start = { ... } end
			function line:SetEndPoint(...) self.finish = { ... } end
			table.insert(lines, line)
			return line
		end
		return setmetatable(frame, { __index = function() return function() end end })
	end
	local function createFrame(_, name)
		local frame = widget()
		frame.name = name
		frame.Bg, frame.TopTileStreaks, frame.TitleContainer = widget(), widget(), widget()
		if name then frames[name] = frame end
		return frame
	end
	return {
		widget = widget, CreateFrame = createFrame,
		frames = frames, lines = lines, fontStrings = fontStrings,
	}
end
