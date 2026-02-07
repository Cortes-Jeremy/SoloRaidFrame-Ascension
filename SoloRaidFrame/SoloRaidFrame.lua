-- SoloRaidFrame

local addonName, addon = ...

local GroupUtil = GroupUtil
local GroupUtil_IsInRaid = GroupUtil.IsInRaid
local GroupUtil_IsInGroup = GroupUtil.IsInGroup
local InterfaceOptionsFrame_OpenToCategory = InterfaceOptionsFrame_OpenToCategory

SoloRaidFrame = addon
SoloRaidFrame.pendingRefresh = false

--- Show Raid Frame
function SoloRaidFrame:ShowRaidFrames()
	if GroupUtil_IsInGroup() or GroupUtil_IsInRaid() then return end

    if self.DB.enabled then
        CompactRaidFrameManager:Show()
        CompactRaidFrameContainer:Show()
		CompactRaidFrameContainer:TryUpdate()
		CompactRaidFrameContainer:ApplyToFrames("normal", function(f)
			if f.UpdateAll then f:UpdateAll() end
		end)
    else
        CompactRaidFrameContainer:Hide()
        CompactRaidFrameManager:Hide()
		CompactRaidFrameManager:UpdateShown()
    end
end

-- for Ref
--[[ CompactRaidFrameManager:UpdateShown()
CompactRaidFrameContainer:UpdateDisplayedUnits()
CompactRaidFrameContainer:TryUpdate()
CompactRaidFrameContainer:ApplyToFrames("normal", function(f)
	if f.UpdateAll then f:UpdateAll() end
end) ]]

-- Combat Taint
function SoloRaidFrame:SafeRefresh()
	if InCombatLockdown() then
		self.pendingRefresh = true
	else
		self:ShowRaidFrames()
	end
end

-- Events
SoloRaidFrame.event = CreateFrame("Frame")
SoloRaidFrame.event:RegisterEvent("ADDON_LOADED")
SoloRaidFrame.event:RegisterEvent("PLAYER_ENTERING_WORLD")
SoloRaidFrame.event:RegisterEvent("PLAYER_REGEN_ENABLED")
SoloRaidFrame.event:SetScript("OnEvent", function(self, event)
	if event == "ADDON_LOADED" then
		SoloRaidFrame.DB = SoloRaidFrameDB or {}
		if SoloRaidFrame.DB.enabled == nil then
			SoloRaidFrame.DB.enabled = true
		end
	end
	if event == "PLAYER_ENTERING_WORLD" then
		SoloRaidFrame:SafeRefresh()
	end
	if event == "PLAYER_REGEN_ENABLED" then
		if SoloRaidFrame.pendingRefresh then
			SoloRaidFrame.pendingRefresh = false
			SoloRaidFrame:ShowRaidFrames()
		end
	end
end)

-- Config
function SoloRaidFrame:Toggle(state)
	self.DB.enabled = state
	self:SafeRefresh()
end

-- Command
SLASH_SOLORAIDFRAME1 = "/SRF"
SlashCmdList["SOLORAIDFRAME"] = function(msg)
	InterfaceOptionsFrame_OpenToCategory(addonName)
	InterfaceOptionsFrame_OpenToCategory(addonName)
end
