-- SoloRaidFrame Config

local addonName, addon = ...
SoloRaidFrame = addon

local InterfaceOptionsFramePanelContainer = InterfaceOptionsFramePanelContainer
local InterfaceOptions_AddCategory = InterfaceOptions_AddCategory

-- Panel
local panel = CreateFrame("Frame", addonName .. "Config", InterfaceOptionsFramePanelContainer)
panel.name = addonName

-- Title
local title = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
title:SetPoint("TOPLEFT", 16, -16)
title:SetText("Solo Raid Frame")

-- Description
local desc = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
desc:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -8)
desc:SetJustifyH("LEFT")
desc:SetWidth(500)
desc:SetText("Show Player Raid Frame when soloing.\n" .. "Useful outside of a group.")

-- Checkbox
local check = CreateFrame("CheckButton", nil, panel, "InterfaceOptionsCheckButtonTemplate")
check:SetPoint("TOPLEFT", desc, "BOTTOMLEFT", 0, -16)
local label = check:CreateFontString(nil, "ARTWORK", "GameFontNormal")
label:SetPoint("LEFT", check, "RIGHT", 4, 0)
label:SetText("Enable Player RaidFrame")
check:SetScript("OnClick", function(self)
	SoloRaidFrame:Toggle(self:GetChecked() == 1)
end)

-- Panel refresh to get DB state
panel:SetScript("OnShow", function()
	if addon.DB then
		check:SetChecked(addon.DB.enabled and true or false)
	end
end)

InterfaceOptions_AddCategory(panel)
