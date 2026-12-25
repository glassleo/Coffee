Coffee = LibStub("AceAddon-3.0"):NewAddon("Coffee", "AceConsole-3.0", "AceEvent-3.0", "AceBucket-3.0")


-----------------------------------------------------------
-- Global Variables
-----------------------------------------------------------

local RAID_CLASS_COLORS = RAID_CLASS_COLORS
local class = select(2, UnitClass("player"))


-- Sizes
local scale = 0.87
--local rescale = 1.149425287299 -- 0.87
local width = 340
local height = 20



-----------------------------------------------------------
-- Colors
-----------------------------------------------------------

-- Colors Gradients
local gradients = {
	[0] = "8e8981:c6c2b9", -- Unknown

	-- Primary Resource
	["Energy"] = "ffa800:ffe042",
	["Focus"] = "ef6824:ffb06a",
	["Mana"] = "684fff:4a9fff",
	["Rage"] = "ec4059:f10f30",
	["Runic Power"] = "6f94c8:cdbde9",

	-- Secondary Resource
	["Arcane Charges"] = "ca97ff:ffa9f4",
	["Astral Power"] = "d177ff:a4beff",
	["Chi"] = "bcebdc:fffff6",
	["Combo Points"] = "aa301b:f67e48",
	["Fury"] = "b82645:ff458a",
	["Holy Power"] = "ffa500:fff58a",
	["Insanity"] = "515cfd:bf6bff",
	["Maelstrom"] = "9d8eff:a6efff",
	["Soul Shards"] = "9b19cc:b670e9",
	["Runes"] = "615da1:876191",
	["Essence"] = "83ebff:ffabdf",
	["Void"] = "220649:243bff",

	-- Reputation/Reaction
	["Paragon"] = "3fbeff:9ff0ff",
	["Exalted"] = "3fbeff:9ff0ff",
	["Revered"] = "00d5aa:89ffe7",
	["Honored"] = "00a95a:5bffb2",
	["Friendly"] = "33991a:6ed854",
	["Neutral"] = "ecbd00:ffd632",
	["Unfriendly"] = "d0591e:f47c23",
	["Hostile"] = "b3331a:b3331a",
	["Hated"] = "770000:ae0000",
	["Tapped"] = "808080:9b9b9b",

	-- Class
	["DEATHKNIGHT"] = "a6172d:c62843",
	["DEMONHUNTER"] = "8325ab:a738cb",
	["DRUID"] = "e46008:ff8214",
	["EVOKER"] = "2f8875:43c3a8",
	["HUNTER"] = "8cb758:aed678",
	["MAGE"] = "31a9cf:47c9ec",
	["MONK"] = "00e475:0aff9a",
	["PALADIN"] = "da6b9b:f591bd",
	["PRIEST"] = "d4d4d4:ededed",
	["ROGUE"] = "e4da51:fff56f",
	["SHAMAN"] = "0056c1:0a76df",
	["WARLOCK"] = "6767d2:8c8cee",
	["WARRIOR"] = "a97c54:c9a074",
}


-- Power Types
local PowerType = {
	[-2] = "Hostile", -- HealthCost
	[-1] = 0, -- None
	[0]  = "Mana",
	[1]  = "Rage",
	[2]  = "Focus",
	[3]  = "Energy",
	[4]  = "Combo Points",
	[5]  = "Runes",
	[6]  = "Runic Power",
	[7]  = "Soul Shards",
	[8]  = "Astral Power",
	[9]  = "Holy Power",
	[10] = "Energy", -- Alternate, used by bosses
	[11] = "Maelstrom",
	[12] = "Chi",
	[13] = "Insanity",
	[14] = "Soul Shards", -- Burning Embers (obsolete)
	[15] = "Soul Shards", -- Demonic Fury (obsolete)
	[16] = "Arcane Charges",
	[17] = "Fury",
	[18] = "Fury", -- Pain (obsolete)
	[19] = "Essence",
	[20] = "Runes", -- Blood Runes
	[21] = "Runes", -- Frost Runes
	[22] = "Runes", -- Unholy Runes
	[23] = "Energy", -- Alternate Quest
	[24] = "Energy", -- Alternate Encounter
	[25] = "Exalted", -- Vigor (obsolete)
	[26] = "Focus", -- Balance
	[27] = "Honored", -- Happiness
	[28] = "Insanity", -- Shadow Orbs
	[29] = "Runes", -- Chromatic Runes
}


-- Create Colors from Gradient
local function CreateColorsFromGradient(gradient)
	local hexStart, hexEnd = strsplit(":", gradient)
	return CreateColorFromHexString("ff" .. hexStart), CreateColorFromHexString("ff" .. hexEnd)
end



-----------------------------------------------------------
-- Player and Pet Portraits
-----------------------------------------------------------

-- Player Portrait Frame
local PlayerPortrait = CreateFrame("Frame", nil, UIParent)
PlayerPortrait:SetScale(scale)
PlayerPortrait:SetPoint("TOPLEFT", 18, -12)
PlayerPortrait:SetSize(63, 63)


-- Player Portrait Texture
PlayerPortrait.Texture = PlayerPortrait:CreateTexture()
PlayerPortrait.Texture:SetAllPoints(PlayerPortrait)


-- Player Portrait Border
local PlayerPortraitBorder = CreateFrame("Frame", nil, PlayerPortrait)
PlayerPortraitBorder:SetPoint("CENTER")
PlayerPortraitBorder:SetSize(69, 69)

PlayerPortraitBorder.Texture = PlayerPortraitBorder:CreateTexture()
PlayerPortraitBorder.Texture:SetAllPoints(PlayerPortraitBorder)
PlayerPortraitBorder.Texture:SetTexture("Interface/AddOns/Coffee/Textures/Portrait.png")


-- Level Text
PlayerPortrait.LevelText = PlayerPortrait:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
PlayerPortrait.LevelText:SetPoint("TOPLEFT", PlayerPortrait, "TOPRIGHT", 4, -4)
PlayerPortrait.LevelText:SetFont("Interface/AddOns/Media_Leo/Fonts/SF-Pro-Rounded-Regular.otf", 16)


-- Experience Frame
local Experience = CreateFrame("Frame", nil, PlayerPortrait, "BackdropTemplate")
Experience:SetPoint("LEFT", PlayerPortrait.LevelText, "RIGHT", 12, 0)
Experience:SetSize(90, height)
Experience:SetBackdrop({
	bgFile = "Interface/AddOns/Coffee/Textures/Statusbar",
	edgeFile = "Interface/AddOns/Coffee/Textures/Border",
	tile = false,
	tileSize = 4,
	edgeSize = 4,
	insets = { left = 1, right = 1, top = 1, bottom = 1, },
})
Experience:SetBackdropColor(0.133, 0.133, 0.133, 1)
Experience:SetBackdropBorderColor(0, 0, 0, 1)
Experience:Hide()


-- Experience Bar
Experience.Bar = CreateFrame("StatusBar", nil, Experience)
Experience.Bar:SetPoint("CENTER")
Experience.Bar:SetSize(90-4, height-4)
Experience.Bar:SetStatusBarTexture("Interface/AddOns/Coffee/Textures/Statusbar")
Experience.Bar:SetMinMaxValues(0, 1)


-- Experience Text
Experience.Bar.ExperienceText = Experience.Bar:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
Experience.Bar.ExperienceText:SetPoint("CENTER")
Experience.Bar.ExperienceText:SetFont("Interface/AddOns/Media_Leo/Fonts/SF-Pro-Rounded-Medium.otf", 13)


-- Rested Experience Text
Experience.Bar.RestedText = Experience.Bar:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
Experience.Bar.RestedText:SetPoint("CENTER", Experience.Bar, "CENTER", 0, -22)
Experience.Bar.RestedText:SetFont("Interface/AddOns/Media_Leo/Fonts/SF-Pro-Rounded-Medium.otf", 13)
Experience.Bar.RestedText:SetTextColor(1, 1, 1, 0.5)
Experience.Bar.RestedText:Hide()


-- Player Name Text
PlayerPortrait.NameText = PlayerPortrait:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
PlayerPortrait.NameText:SetPoint("LEFT", PlayerPortrait.LevelText, "RIGHT", 12, 0)
PlayerPortrait.NameText:SetFont("Interface/AddOns/Media_Leo/Fonts/SF-Pro-Rounded-Semibold.otf", 16)


-- Guild Name Text
PlayerPortrait.GuildText = PlayerPortrait:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
PlayerPortrait.GuildText:SetPoint("LEFT", PlayerPortrait.NameText, "RIGHT", 12, 0)
PlayerPortrait.GuildText:SetFont("Interface/AddOns/Media_Leo/Fonts/SF-Pro-Rounded-Regular.otf", 16)
PlayerPortrait.GuildText:SetTextColor(1, 1, 1, 0.5)


-- Pet Portrait Frame
local PetPortrait = CreateFrame("Frame", nil, PlayerPortrait)
PetPortrait:SetPoint("BOTTOMLEFT", PlayerPortrait, "BOTTOMRIGHT", -8, 0)
PetPortrait:SetSize(40, 40)

PetPortrait:Hide()


-- Pet Portrait Texture
PetPortrait.Texture = PetPortrait:CreateTexture()
PetPortrait.Texture:SetAllPoints(PetPortrait)
PetPortrait.Texture:SetDrawLayer("OVERLAY")


-- Pet Portrait Border
local PetPortraitBorder = CreateFrame("Frame", nil, PetPortrait)
PetPortraitBorder:SetPoint("CENTER")
PetPortraitBorder:SetSize(46, 46)

PetPortraitBorder.Texture = PetPortraitBorder:CreateTexture()
PetPortraitBorder.Texture:SetDrawLayer("OVERLAY")
PetPortraitBorder.Texture:SetAllPoints(PetPortraitBorder)
PetPortraitBorder.Texture:SetTexture("Interface/AddOns/Coffee/Textures/PortraitPet.png")


-- Pet Name Text
PetPortrait.NameText = PetPortrait:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
PetPortrait.NameText:SetPoint("TOPLEFT", PlayerPortrait.NameText, "BOTTOMLEFT", 0, -6)
PetPortrait.NameText:SetFont("Interface/AddOns/Media_Leo/Fonts/SF-Pro-Rounded-Medium.otf", 15)



-----------------------------------------------------------
-- Player Frame
-----------------------------------------------------------

-- Sizes
local heightPlayerHealth = 48
local heightPlayerPower = 32


-- Health Frame
local PlayerHealth = CreateFrame("Button", nil, UIParent, "SecureUnitButtonTemplate, BackdropTemplate")
PlayerHealth:SetAttribute("unit", "player")
PlayerHealth:SetAttribute("toggleForVehicle", "true")
PlayerHealth:RegisterForClicks("AnyUp")
PlayerHealth:SetAttribute("*type1", "target")
PlayerHealth:SetAttribute("*type2", "togglemenu")
PlayerHealth:SetScale(scale)
PlayerHealth:SetPoint("BOTTOM", 0, 17.5)
PlayerHealth:SetSize(width, heightPlayerHealth)
PlayerHealth:SetBackdrop({
	bgFile = "Interface/AddOns/Coffee/Textures/StatusbarTall",
	edgeFile = "Interface/AddOns/Coffee/Textures/Border",
	tile = false,
	tileSize = 4,
	edgeSize = 4,
	insets = { left = 1, right = 1, top = 1, bottom = 1, },
})
PlayerHealth:SetBackdropColor(0.133, 0.133, 0.133, 1)
PlayerHealth:SetBackdropBorderColor(0, 0, 0, 1)
RegisterUnitWatch(PlayerHealth)


-- Health Bar
PlayerHealth.Bar = CreateFrame("StatusBar", nil, PlayerHealth)
PlayerHealth.Bar:SetPoint("CENTER")
PlayerHealth.Bar:SetSize(width-4, heightPlayerHealth-4)
PlayerHealth.Bar:SetStatusBarTexture("Interface/AddOns/Coffee/Textures/StatusbarTall")
PlayerHealth.Bar:SetMinMaxValues(0, 1)


-- Health/Status Text
PlayerHealth.Bar.HealthText = PlayerHealth.Bar:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
PlayerHealth.Bar.HealthText:SetPoint("LEFT", 8, 0)
PlayerHealth.Bar.HealthText:SetFont("Interface/AddOns/Media_Leo/Fonts/SF-Pro-Rounded-Medium.otf", 14)


-- Combat Indicator
PlayerHealth.Bar.CombatIndicator = PlayerHealth.Bar:CreateTexture()
PlayerHealth.Bar.CombatIndicator:SetDrawLayer("OVERLAY")
PlayerHealth.Bar.CombatIndicator:SetPoint("CENTER")
PlayerHealth.Bar.CombatIndicator:SetTexture("Interface/AddOns/Coffee/Textures/IndicatorCombat")
PlayerHealth.Bar.CombatIndicator:SetScale(scale)
PlayerHealth.Bar.CombatIndicator:Hide()


-- Resting Indicator
PlayerHealth.Bar.RestingIndicator = PlayerHealth.Bar:CreateTexture()
PlayerHealth.Bar.RestingIndicator:SetDrawLayer("OVERLAY")
PlayerHealth.Bar.RestingIndicator:SetPoint("CENTER")
PlayerHealth.Bar.RestingIndicator:SetTexture("Interface/AddOns/Coffee/Textures/IndicatorResting")
PlayerHealth.Bar.RestingIndicator:SetScale(scale)
PlayerHealth.Bar.RestingIndicator:Hide()


-- Update Health and Portrait
local function UpdatePlayerHealth(self, event, ...)
	local class = select(2, UnitClass("player"))
	local colors = RAID_CLASS_COLORS[class]
	local level = UnitLevel("player")

	-- Portrait
	SetPortraitTexture(PlayerPortrait.Texture, "player")

	-- Level
	PlayerPortrait.LevelText:SetText(UnitLevel("player"))

	-- Experience
	if level < GetMaxLevelForPlayerExpansion() then
		local xp = UnitXP("player") or 0
		local max = UnitXPMax("player") or 1
		local rested = GetXPExhaustion() or 0

		Experience.Bar:SetValue(xp / max)
		Experience.Bar.ExperienceText:SetText(AbbreviateNumbers(max - xp))
		Experience:Show()
		PlayerPortrait.NameText:SetPoint("LEFT", Experience, "RIGHT", 12, 0)

		if rested > 0 then
			Experience.Bar.RestedText:SetText(AbbreviateNumbers(rested))
			Experience.Bar.RestedText:Show()
		else
			Experience.Bar.RestedText:Hide()
		end
	else
		Experience:Hide()
		PlayerPortrait.NameText:ClearAllPoints()
		PlayerPortrait.NameText:SetPoint("LEFT", PlayerPortrait.LevelText, "RIGHT", 12, 0)
	end

	-- Name
	PlayerPortrait.NameText:SetText(UnitPVPName("player"))
	PlayerPortrait.NameText:SetTextColor(colors.r, colors.g, colors.b, 1)

	-- Bar Value
	PlayerHealth.Bar:SetValue(UnitHealthPercent("player"))

	-- Health/Status Text
	if UnitIsGhost("player") then
		PlayerHealth.Bar.HealthText:SetText("Ghost")
	elseif UnitIsDead("player") then
		PlayerHealth.Bar.HealthText:SetText("Dead")
	else
		PlayerHealth.Bar.HealthText:SetText((AbbreviateNumbers(UnitHealth("player"))))
	end

	-- Color
	PlayerHealth.Bar:SetStatusBarColor(colors.r, colors.g, colors.b, 1)
	Experience.Bar:SetStatusBarColor(colors.r, colors.g, colors.b, 1)

	-- Combat and Resting Indicators
	if InCombatLockdown() or UnitAffectingCombat("player") then
		PlayerHealth.Bar.CombatIndicator:Show()
		PlayerHealth.Bar.RestingIndicator:Hide()
	elseif IsResting() then
		PlayerHealth.Bar.CombatIndicator:Hide()
		PlayerHealth.Bar.RestingIndicator:Show()
	else
		PlayerHealth.Bar.CombatIndicator:Hide()
		PlayerHealth.Bar.RestingIndicator:Hide()
	end
end


-- Update Guild
local function UpdateGuild(self, event, ...)
	-- Guild Name
	if not IsInGuild() then
		PlayerPortrait.GuildText:SetText("")
		return
	end

	local guildName = GetGuildInfo("player")

	if guildName then
		PlayerPortrait.GuildText:SetText(guildName)
	end
end


-- Health and Portrait Events
PlayerHealth.Bar:RegisterUnitEvent("UNIT_HEALTH", "player", "vehicle")
PlayerHealth.Bar:RegisterUnitEvent("UNIT_MAXHEALTH", "player", "vehicle")
PlayerHealth.Bar:RegisterUnitEvent("UNIT_COMBAT", "player", "vehicle")
PlayerHealth.Bar:RegisterUnitEvent("UNIT_NAME_UPDATE", "player", "vehicle")
PlayerHealth.Bar:RegisterEvent("PLAYER_LEVEL_CHANGED")
PlayerHealth.Bar:RegisterEvent("PLAYER_ENTER_COMBAT")
PlayerHealth.Bar:RegisterEvent("PLAYER_LEAVE_COMBAT")
PlayerHealth.Bar:RegisterEvent("PLAYER_REGEN_DISABLED")
PlayerHealth.Bar:RegisterEvent("PLAYER_REGEN_ENABLED")
PlayerHealth.Bar:RegisterEvent("PLAYER_UPDATE_RESTING")
PlayerHealth.Bar:RegisterEvent("UNIT_ENTERED_VEHICLE")
PlayerHealth.Bar:RegisterEvent("UNIT_EXITING_VEHICLE")
PlayerHealth.Bar:RegisterEvent("UNIT_EXITED_VEHICLE")
PlayerHealth.Bar:RegisterEvent("PORTRAITS_UPDATED")
PlayerHealth.Bar:RegisterEvent("UPDATE_EXPANSION_LEVEL")
PlayerHealth.Bar:RegisterEvent("PLAYER_XP_UPDATE")
PlayerHealth.Bar:SetScript("OnEvent", UpdatePlayerHealth)


-- Guild Events
local GuildFrame = CreateFrame("Frame")
GuildFrame:RegisterUnitEvent("PLAYER_GUILD_UPDATE", "player")
GuildFrame:SetScript("OnEvent", UpdateGuild)


-- Power Frame
local PlayerPower = CreateFrame("Frame", nil, PlayerHealth, "BackdropTemplate")
PlayerPower:SetPoint("BOTTOM", PlayerHealth, "TOP", 0, -3)
PlayerPower:SetSize(width, heightPlayerPower)
PlayerPower:SetBackdrop({
	bgFile = "Interface/AddOns/Coffee/Textures/Statusbar",
	edgeFile = "Interface/AddOns/Coffee/Textures/Border",
	tile = false,
	tileSize = 4,
	edgeSize = 4,
	insets = { left = 1, right = 1, top = 1, bottom = 1, },
})
PlayerPower:SetBackdropColor(0.133, 0.133, 0.133, 1)
PlayerPower:SetBackdropBorderColor(0, 0, 0, 1)


-- Power Bar
PlayerPower.Bar = CreateFrame("StatusBar", nil, PlayerPower)
PlayerPower.Bar:SetPoint("CENTER")
PlayerPower.Bar:SetSize(width-4, heightPlayerPower-4)
PlayerPower.Bar:SetStatusBarTexture("Interface/AddOns/Coffee/Textures/Statusbar")
PlayerPower.Bar:SetMinMaxValues(0, 1)


-- Power Height
local function SetPowerHeight(newHeight)
	PlayerPower:SetSize(width, newHeight)
	PlayerPower.Bar:SetSize(width-4, newHeight-4)
end


-- Power Text
PlayerPower.Bar.PowerText = PlayerPower.Bar:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
PlayerPower.Bar.PowerText:SetPoint("LEFT", 8, 0)
PlayerPower.Bar.PowerText:SetFont("Interface/AddOns/Media_Leo/Fonts/SF-Pro-Rounded-Medium.otf", 14)


-- Secondary Power Frame
local PlayerSecondaryPower = CreateFrame("Frame", nil, PlayerPower, "BackdropTemplate")
PlayerSecondaryPower:SetPoint("BOTTOM", PlayerPower, "TOP", 0, -3)
PlayerSecondaryPower:SetSize(width, height)
PlayerSecondaryPower:SetBackdrop({
	bgFile = "Interface/AddOns/Coffee/Textures/Statusbar",
	edgeFile = "Interface/AddOns/Coffee/Textures/Border",
	tile = false,
	tileSize = 4,
	edgeSize = 4,
	insets = { left = 1, right = 1, top = 1, bottom = 1, },
})
PlayerSecondaryPower:SetBackdropColor(0.133, 0.133, 0.133, 1)
PlayerSecondaryPower:SetBackdropBorderColor(0, 0, 0, 1)


-- Secondary Power Bar
PlayerSecondaryPower.Bar = CreateFrame("StatusBar", nil, PlayerSecondaryPower)
PlayerSecondaryPower.Bar:SetPoint("CENTER")
PlayerSecondaryPower.Bar:SetSize(width-4, height-4)
PlayerSecondaryPower.Bar:SetStatusBarTexture("Interface/AddOns/Coffee/Textures/Statusbar")
PlayerSecondaryPower.Bar:SetMinMaxValues(0, 1)


-- Power Bar Position Swap
local function SwapPowerPositions(swap)
	if swap then
		PlayerSecondaryPower:SetParent(PlayerHealth)
		PlayerSecondaryPower:SetPoint("BOTTOM", PlayerHealth, "TOP", 0, -3)
		PlayerPower:SetParent(PlayerSecondaryPower)
		PlayerPower:SetPoint("BOTTOM", PlayerSecondaryPower, "TOP", 0, -3)
	else
		PlayerPower:SetParent(PlayerHealth)
		PlayerPower:SetPoint("BOTTOM", PlayerHealth, "TOP", 0, -3)
		PlayerSecondaryPower:SetParent(PlayerPower)
		PlayerSecondaryPower:SetPoint("BOTTOM", PlayerPower, "TOP", 0, -3)
	end
end


-- Secondary Power Bar Slices
PlayerSecondaryPower.Bar.Slice1 = PlayerSecondaryPower.Bar:CreateTexture()
PlayerSecondaryPower.Bar.Slice1:SetDrawLayer("OVERLAY")
PlayerSecondaryPower.Bar.Slice1:SetPoint("LEFT")
PlayerSecondaryPower.Bar.Slice1:SetSize(1, height-4)
PlayerSecondaryPower.Bar.Slice1:SetTexture("Interface/AddOns/Coffee/Textures/Statusbar")
PlayerSecondaryPower.Bar.Slice1:SetVertexColor(0.133, 0.133, 0.133, 0.7)
PlayerSecondaryPower.Bar.Slice1:Hide()

PlayerSecondaryPower.Bar.Slice2 = PlayerSecondaryPower.Bar:CreateTexture()
PlayerSecondaryPower.Bar.Slice2:SetDrawLayer("OVERLAY")
PlayerSecondaryPower.Bar.Slice2:SetPoint("LEFT")
PlayerSecondaryPower.Bar.Slice2:SetSize(1, height-4)
PlayerSecondaryPower.Bar.Slice2:SetTexture("Interface/AddOns/Coffee/Textures/Statusbar")
PlayerSecondaryPower.Bar.Slice2:SetVertexColor(0.133, 0.133, 0.133, 0.7)
PlayerSecondaryPower.Bar.Slice2:Hide()

PlayerSecondaryPower.Bar.Slice3 = PlayerSecondaryPower.Bar:CreateTexture()
PlayerSecondaryPower.Bar.Slice3:SetDrawLayer("OVERLAY")
PlayerSecondaryPower.Bar.Slice3:SetPoint("LEFT")
PlayerSecondaryPower.Bar.Slice3:SetSize(1, height-4)
PlayerSecondaryPower.Bar.Slice3:SetTexture("Interface/AddOns/Coffee/Textures/Statusbar")
PlayerSecondaryPower.Bar.Slice3:SetVertexColor(0.133, 0.133, 0.133, 0.7)
PlayerSecondaryPower.Bar.Slice3:Hide()

PlayerSecondaryPower.Bar.Slice4 = PlayerSecondaryPower.Bar:CreateTexture()
PlayerSecondaryPower.Bar.Slice4:SetDrawLayer("OVERLAY")
PlayerSecondaryPower.Bar.Slice4:SetPoint("LEFT")
PlayerSecondaryPower.Bar.Slice4:SetSize(1, height-4)
PlayerSecondaryPower.Bar.Slice4:SetTexture("Interface/AddOns/Coffee/Textures/Statusbar")
PlayerSecondaryPower.Bar.Slice4:SetVertexColor(0.133, 0.133, 0.133, 0.7)
PlayerSecondaryPower.Bar.Slice4:Hide()

PlayerSecondaryPower.Bar.Slice5 = PlayerSecondaryPower.Bar:CreateTexture()
PlayerSecondaryPower.Bar.Slice5:SetDrawLayer("OVERLAY")
PlayerSecondaryPower.Bar.Slice5:SetPoint("LEFT")
PlayerSecondaryPower.Bar.Slice5:SetSize(1, height-4)
PlayerSecondaryPower.Bar.Slice5:SetTexture("Interface/AddOns/Coffee/Textures/Statusbar")
PlayerSecondaryPower.Bar.Slice5:SetVertexColor(0.133, 0.133, 0.133, 0.7)
PlayerSecondaryPower.Bar.Slice5:Hide()

PlayerSecondaryPower.Bar.Slice6 = PlayerSecondaryPower.Bar:CreateTexture()
PlayerSecondaryPower.Bar.Slice6:SetDrawLayer("OVERLAY")
PlayerSecondaryPower.Bar.Slice6:SetPoint("LEFT")
PlayerSecondaryPower.Bar.Slice6:SetSize(1, height-4)
PlayerSecondaryPower.Bar.Slice6:SetTexture("Interface/AddOns/Coffee/Textures/Statusbar")
PlayerSecondaryPower.Bar.Slice6:SetVertexColor(0.133, 0.133, 0.133, 0.7)
PlayerSecondaryPower.Bar.Slice6:Hide()

local function SetSecondaryPowerSlices(slices, maxValue)
	-- Set Max Value
	PlayerSecondaryPower.Bar:SetMinMaxValues(0, maxValue or 1)


	-- Display Slices
	local size = PlayerSecondaryPower.Bar:GetWidth() / slices

	if slices >= 2 then
		PlayerSecondaryPower.Bar.Slice1:SetPoint("LEFT", math.ceil(size)-scale, 0)
		PlayerSecondaryPower.Bar.Slice1:Show()
	else
		PlayerSecondaryPower.Bar.Slice1:Hide()
	end
	if slices >= 3 then
		PlayerSecondaryPower.Bar.Slice2:SetPoint("LEFT", math.ceil(size*2)-scale, 0)
		PlayerSecondaryPower.Bar.Slice2:Show()
	else
		PlayerSecondaryPower.Bar.Slice2:Hide()
	end
	if slices >= 4 then
		PlayerSecondaryPower.Bar.Slice3:SetPoint("LEFT", math.ceil(size*3)-scale, 0)
		PlayerSecondaryPower.Bar.Slice3:Show()
	else
		PlayerSecondaryPower.Bar.Slice3:Hide()
	end
	if slices >= 5 then
		PlayerSecondaryPower.Bar.Slice4:SetPoint("LEFT", math.ceil(size*4)-scale, 0)
		PlayerSecondaryPower.Bar.Slice4:Show()
	else
		PlayerSecondaryPower.Bar.Slice4:Hide()
	end
	if slices >= 6 then
		PlayerSecondaryPower.Bar.Slice5:SetPoint("LEFT", math.ceil(size*5)-scale, 0)
		PlayerSecondaryPower.Bar.Slice5:Show()
	else
		PlayerSecondaryPower.Bar.Slice5:Hide()
	end
	if slices >= 7 then
		PlayerSecondaryPower.Bar.Slice6:SetPoint("LEFT", math.ceil(size*6)-scale, 0)
		PlayerSecondaryPower.Bar.Slice6:Show()
	else
		PlayerSecondaryPower.Bar.Slice6:Hide()
	end
end


-- Secondary Power Height
local function SetSecondaryPowerHeight(newHeight)
	PlayerSecondaryPower:SetSize(width, newHeight)
	PlayerSecondaryPower.Bar:SetSize(width-4, newHeight-4)

	PlayerSecondaryPower.Bar.Slice1:SetSize(1, newHeight-4)
	PlayerSecondaryPower.Bar.Slice2:SetSize(1, newHeight-4)
	PlayerSecondaryPower.Bar.Slice3:SetSize(1, newHeight-4)
	PlayerSecondaryPower.Bar.Slice4:SetSize(1, newHeight-4)
	PlayerSecondaryPower.Bar.Slice5:SetSize(1, newHeight-4)
	PlayerSecondaryPower.Bar.Slice6:SetSize(1, newHeight-4)
end


-- Secondary Power Text
PlayerSecondaryPower.Bar.PowerText = PlayerSecondaryPower.Bar:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
PlayerSecondaryPower.Bar.PowerText:SetPoint("LEFT", 8, 0)
PlayerSecondaryPower.Bar.PowerText:SetFont("Interface/AddOns/Media_Leo/Fonts/SF-Pro-Rounded-Medium.otf", 14)
PlayerSecondaryPower.Bar.PowerText:Hide()


-- Tertiary Power Frame
local PlayerTertiaryPower = CreateFrame("Frame", nil, PlayerSecondaryPower, "BackdropTemplate")
PlayerTertiaryPower:SetPoint("BOTTOM", PlayerSecondaryPower, "TOP", 0, -3)
PlayerTertiaryPower:SetSize(width, height/2)
PlayerTertiaryPower:SetBackdrop({
	bgFile = "Interface/AddOns/Coffee/Textures/Statusbar",
	edgeFile = "Interface/AddOns/Coffee/Textures/Border",
	tile = false,
	tileSize = 4,
	edgeSize = 4,
	insets = { left = 1, right = 1, top = 1, bottom = 1, },
})
PlayerTertiaryPower:SetBackdropColor(0.133, 0.133, 0.133, 1)
PlayerTertiaryPower:SetBackdropBorderColor(0, 0, 0, 1)


-- Tertiary Power Bar
PlayerTertiaryPower.Bar = CreateFrame("StatusBar", nil, PlayerTertiaryPower)
PlayerTertiaryPower.Bar:SetPoint("CENTER")
PlayerTertiaryPower.Bar:SetSize(width-4, (height/2)-4)
PlayerTertiaryPower.Bar:SetStatusBarTexture("Interface/AddOns/Coffee/Textures/Statusbar")
PlayerTertiaryPower.Bar:SetMinMaxValues(0, 1)


PlayerTertiaryPower:Hide()


-- Update Power
local function UpdatePlayerPower(self, event, ...)
	local type = UnitPowerType("player") or 3
	local class = select(2, UnitClass("player"))
	local spec = C_SpecializationInfo.GetSpecialization()

	if not class and not spec then return end


	-- Event Handling for UNIT_AURA
	-- Register UNIT_AURA for Enhancement Shaman and Devourer Demon Hunter
	if event == "PLAYER_SPECIALIZATION_CHANGED" or event == "TRAIT_CONFIG_UPDATED" or event == "ACTIVE_TALENT_GROUP_CHANGED" then
		if (class == "DEMONHUNTER" and spec == 3) or (class == "SHAMAN" and spec == 2) then
			PlayerPower.Bar:RegisterEvent("UNIT_AURA", "player")
		else
			PlayerPower.Bar:UnregisterEvent("UNIT_AURA")
		end
	end


	-- Power Size
	local mini = false

	if type == Enum.PowerType.Mana and not UnitInVehicle("player") then
		mini = true

		if (class == "DRUID" and spec == 4) or (class == "EVOKER" and spec == 2) or (class == "MAGE" and spec == 1) or (class == "MONK" and spec == 2) or (class == "PALADIN" and spec == 1) or (class == "PRIEST" and spec ~= 3) or (class == "SHAMAN" and spec == 3) then
			mini = false
		end
	elseif class == "DEMONHUNTER" and spec == 3 and not UnitInVehicle("player") then
		mini = true
	end

	if mini then
		SetPowerHeight(height/2)
	else
		SetPowerHeight(heightPlayerPower)
	end

	-- Power Bar Value
	PlayerPower.Bar:SetValue(UnitPowerPercent("player"))

	-- Power Health/Status Text
	if mini then
		PlayerPower.Bar.PowerText:Hide()
	else
		PlayerPower.Bar.PowerText:SetText((AbbreviateNumbers(UnitPower("player"))))
		PlayerPower.Bar.PowerText:Show()
	end

	-- Power Color
	local gradient = gradients[PowerType[type]] or gradients["Energy"]
	PlayerPower.Bar:GetStatusBarTexture():SetGradient("HORIZONTAL", CreateColorsFromGradient(gradient))

	-- Secondary Power
	if UnitInVehicle("player") then
		SwapPowerPositions(false)
		PlayerSecondaryPower:Hide() -- Always hide in vehicles
	elseif class == "DEATHKNIGHT" then
		-- Runes
		PlayerSecondaryPower:Show()
		PlayerSecondaryPower.Bar.PowerText:Hide()

		-- Size and Postion
		SetSecondaryPowerHeight(height)
		SetSecondaryPowerSlices(6)
		SwapPowerPositions(false)

		-- Bar Value
		local runes = 0
		for i = 1, 6 do
			local _, _, runeReady = GetRuneCooldown(i)
			if runeReady then
				runes = runes + 1
			end
		end
		PlayerSecondaryPower.Bar:SetValue(runes/6)

		-- Color
		PlayerSecondaryPower.Bar:GetStatusBarTexture():SetGradient("HORIZONTAL", CreateColorsFromGradient(gradients["Runes"]))
	elseif class == "DEMONHUNTER" and spec == 3 and C_SpellBook.IsSpellKnown(471306) then
		-- Calculations
		local bar_value, bar_max = 0, 0

		if C_UnitAuras.GetPlayerAuraBySpellID(1217607) then -- Void Metamorphosis
			-- Void Metamorphosis is active
			local aura = C_UnitAuras.GetPlayerAuraBySpellID(1227702) -- Collapsing Star
			bar_value = aura and aura.applications or 0
			bar_max = 30 -- Maximum Collapsing Star stacks

			-- Color
			PlayerSecondaryPower.Bar:GetStatusBarTexture():SetGradient("HORIZONTAL", CreateColorsFromGradient(gradients["Void"]))
		else
			-- Void Metamorphosis is not active
			local aura = C_UnitAuras.GetPlayerAuraBySpellID(1225789) -- Void Metamorphosis (resource aura)
			bar_value = aura and aura.applications or 0
			bar_max = 50
			if C_SpellBook.IsSpellKnown(1247534) then bar_max = 35 end -- Soul Glutton talent

			-- Color
			PlayerSecondaryPower.Bar:GetStatusBarTexture():SetGradient("HORIZONTAL", CreateColorsFromGradient(gradients["Insanity"]))
		end


		-- Void Metamorphosis / Collapsing Star
		PlayerSecondaryPower:Show()

		-- Size and Postion
		SetSecondaryPowerHeight(heightPlayerPower)
		SetSecondaryPowerSlices(1, bar_max or 1)
		SwapPowerPositions(true)

		-- Bar Value
		PlayerSecondaryPower.Bar:SetValue(bar_value > bar_max and bar_max or bar_value or 0)

		-- Status Text
		PlayerSecondaryPower.Bar.PowerText:SetText(bar_value or 0)
		PlayerSecondaryPower.Bar.PowerText:Show()
	elseif (class == "DRUID" and type == Enum.PowerType.Energy) or class == "ROGUE" then
		-- only show if primary power type is Energy for Druids (so only in Cat Form)
		-- Combo Points
		PlayerSecondaryPower:Show()
		PlayerSecondaryPower.Bar.PowerText:Hide()

		-- Size and Postion
		SetSecondaryPowerHeight(height)
		SetSecondaryPowerSlices(UnitPowerMax("player", Enum.PowerType.ComboPoints))
		SwapPowerPositions(false)

		-- Bar Value
		PlayerSecondaryPower.Bar:SetValue(UnitPowerPercent("player", Enum.PowerType.ComboPoints))

		-- Color
		PlayerSecondaryPower.Bar:GetStatusBarTexture():SetGradient("HORIZONTAL", CreateColorsFromGradient(gradients["Combo Points"]))
	elseif (class == "DRUID" and type == Enum.PowerType.LunarPower) or (class == "PRIEST" and type == Enum.PowerType.Insanity) or (class == "SHAMAN" and type == Enum.PowerType.Maelstrom) then
		-- Balance/Shadow/Elemental Mana
		PlayerSecondaryPower:Show()
		PlayerSecondaryPower.Bar.PowerText:Hide()

		-- Size and Postion
		SetSecondaryPowerHeight(height/2)
		SetSecondaryPowerSlices(1)
		SwapPowerPositions(true)

		-- Bar Value
		PlayerSecondaryPower.Bar:SetValue(UnitPowerPercent("player", Enum.PowerType.Mana))

		-- Color
		PlayerSecondaryPower.Bar:GetStatusBarTexture():SetGradient("HORIZONTAL", CreateColorsFromGradient(gradients["Mana"]))
	elseif class == "DRUID" and spec == 4 and type ~= Enum.PowerType.Mana then
		-- Restoration Druid Cat/Bear Form Mana
		PlayerSecondaryPower:Show()
		PlayerSecondaryPower.Bar.PowerText:Hide()

		-- Size and Postion
		SetSecondaryPowerHeight(height/2)
		SetSecondaryPowerSlices(1)
		SwapPowerPositions(false)

		-- Bar Value
		PlayerSecondaryPower.Bar:SetValue(UnitPowerPercent("player", Enum.PowerType.Mana))

		-- Color
		PlayerSecondaryPower.Bar:GetStatusBarTexture():SetGradient("HORIZONTAL", CreateColorsFromGradient(gradients["Mana"]))
	elseif class == "EVOKER" then
		-- Essence
		PlayerSecondaryPower:Show()
		PlayerSecondaryPower.Bar.PowerText:Hide()

		-- Size and Postion
		SetSecondaryPowerHeight(height)
		SetSecondaryPowerSlices(UnitPowerMax("player", Enum.PowerType.Essence))
		SwapPowerPositions(false)

		-- Bar Value
		PlayerSecondaryPower.Bar:SetValue(UnitPowerPercent("player", Enum.PowerType.Essence))

		-- Color
		PlayerSecondaryPower.Bar:GetStatusBarTexture():SetGradient("HORIZONTAL", CreateColorsFromGradient(gradients["Essence"]))
	elseif class == "MAGE" and spec == 1 then
		-- Arcane Charges
		PlayerSecondaryPower:Show()
		PlayerSecondaryPower.Bar.PowerText:Hide()

		-- Size and Postion
		SetSecondaryPowerHeight(height)
		SetSecondaryPowerSlices(UnitPowerMax("player", Enum.PowerType.ArcaneCharges))
		SwapPowerPositions(false)

		-- Bar Value
		PlayerSecondaryPower.Bar:SetValue(UnitPowerPercent("player", Enum.PowerType.ArcaneCharges))

		-- Color
		PlayerSecondaryPower.Bar:GetStatusBarTexture():SetGradient("HORIZONTAL", CreateColorsFromGradient(gradients["Arcane Charges"]))
	elseif class == "MONK" and spec == 3 then
		-- Chi
		PlayerSecondaryPower:Show()

		-- Size and Postion
		SetSecondaryPowerHeight(height)
		SetSecondaryPowerSlices(UnitPowerMax("player", Enum.PowerType.Chi))
		SwapPowerPositions(false)

		-- Bar Value
		PlayerSecondaryPower.Bar:SetValue(UnitPowerPercent("player", Enum.PowerType.Chi))

		-- Color
		PlayerSecondaryPower.Bar:GetStatusBarTexture():SetGradient("HORIZONTAL", CreateColorsFromGradient(gradients["Chi"]))
	elseif class == "PALADIN" then
		-- Holy Power
		PlayerSecondaryPower:Show()
		PlayerSecondaryPower.Bar.PowerText:Hide()

		-- Size and Postion
		SetSecondaryPowerHeight(height)
		SetSecondaryPowerSlices(UnitPowerMax("player", Enum.PowerType.HolyPower))
		SwapPowerPositions(false)

		-- Bar Value
		PlayerSecondaryPower.Bar:SetValue(UnitPowerPercent("player", Enum.PowerType.HolyPower))

		-- Color
		PlayerSecondaryPower.Bar:GetStatusBarTexture():SetGradient("HORIZONTAL", CreateColorsFromGradient(gradients["Holy Power"]))
	elseif class == "SHAMAN" and spec == 2 and C_SpellBook.IsSpellKnown(187880) then
		-- Maelstrom Weapon
		PlayerSecondaryPower:Show()

		-- Size and Postion
		SetSecondaryPowerHeight(heightPlayerPower)
		SetSecondaryPowerSlices(2, 10)
		SwapPowerPositions(false)

		-- Bar Value
		local aura = C_UnitAuras.GetPlayerAuraBySpellID(344179)
		PlayerSecondaryPower.Bar:SetValue(aura and aura.applications or 0)

		-- Status Text
		PlayerSecondaryPower.Bar.PowerText:SetText(aura and aura.applications or 0)
		PlayerSecondaryPower.Bar.PowerText:Show()

		-- Color
		PlayerSecondaryPower.Bar:GetStatusBarTexture():SetGradient("HORIZONTAL", CreateColorsFromGradient(gradients["Maelstrom"]))
	elseif class == "WARLOCK" then
		-- Holy Power
		PlayerSecondaryPower:Show()
		PlayerSecondaryPower.Bar.PowerText:Hide()

		-- Size and Postion
		SetSecondaryPowerHeight(height)
		SetSecondaryPowerSlices(UnitPowerMax("player", Enum.PowerType.SoulShards))
		SwapPowerPositions(false)

		-- Bar Value
		PlayerSecondaryPower.Bar:SetValue(UnitPowerPercent("player", Enum.PowerType.SoulShards))

		-- Color
		PlayerSecondaryPower.Bar:GetStatusBarTexture():SetGradient("HORIZONTAL", CreateColorsFromGradient(gradients["Soul Shards"]))
	else
		SwapPowerPositions(false)
		PlayerSecondaryPower:Hide()
	end


	-- Tertiary Power
	if UnitInVehicle("player") then
		PlayerTertiaryPower:Hide() -- Always hide in vehicles
	elseif class == "DRUID" and spec == 4 and type == Enum.PowerType.Energy then
		-- only show for Restoration Druids in Cat Form
		-- Cat Form Mana
		PlayerTertiaryPower:Show()

		-- Bar Value
		PlayerTertiaryPower.Bar:SetValue(UnitPowerPercent("player", Enum.PowerType.Mana))

		-- Color
		PlayerTertiaryPower.Bar:GetStatusBarTexture():SetGradient("HORIZONTAL", CreateColorsFromGradient(gradients["Mana"]))
	else
		PlayerTertiaryPower:Hide()
	end
end


-- Power Events
--PlayerPower.Bar:RegisterUnitEvent("UNIT_POWER_UPDATE", "player", "vehicle") -- Not needed?
PlayerPower.Bar:RegisterUnitEvent("UNIT_POWER_FREQUENT", "player", "vehicle")
PlayerPower.Bar:RegisterUnitEvent("UNIT_MAXPOWER", "player", "vehicle")
PlayerPower.Bar:RegisterUnitEvent("UNIT_COMBAT", "player", "vehicle")
PlayerPower.Bar:RegisterEvent("PLAYER_LEVEL_CHANGED")
PlayerPower.Bar:RegisterEvent("PLAYER_ENTER_COMBAT")
PlayerPower.Bar:RegisterEvent("PLAYER_LEAVE_COMBAT")
PlayerPower.Bar:RegisterEvent("PLAYER_REGEN_DISABLED")
PlayerPower.Bar:RegisterEvent("PLAYER_REGEN_ENABLED")
PlayerPower.Bar:RegisterEvent("UNIT_ENTERED_VEHICLE")
PlayerPower.Bar:RegisterEvent("UNIT_EXITING_VEHICLE")
PlayerPower.Bar:RegisterEvent("UNIT_EXITED_VEHICLE")
PlayerPower.Bar:RegisterEvent("UPDATE_SHAPESHIFT_FORM")
PlayerPower.Bar:RegisterEvent("PLAYER_SPECIALIZATION_CHANGED")
PlayerPower.Bar:RegisterEvent("TRAIT_CONFIG_UPDATED")
PlayerPower.Bar:RegisterEvent("ACTIVE_TALENT_GROUP_CHANGED")
PlayerPower.Bar:SetScript("OnEvent", UpdatePlayerPower)



-----------------------------------------------------------
-- Pet Frame
-----------------------------------------------------------

-- Health Frame
local PetHealth = CreateFrame("Button", nil, PlayerHealth.Bar, "SecureUnitButtonTemplate, BackdropTemplate")
PetHealth:SetAttribute("unit", "pet")
PetHealth:SetAttribute("toggleForVehicle", "true")
PetHealth:RegisterForClicks("AnyUp")
PetHealth:SetAttribute("*type1", "target")
PetHealth:SetAttribute("*type2", "togglemenu")
PetHealth:SetScale(scale)
PetHealth:SetPoint("BOTTOM", 0, -12)
PetHealth:SetSize(width-120, height)
PetHealth:SetBackdrop({
	bgFile = "Interface/AddOns/Coffee/Textures/Statusbar",
	edgeFile = "Interface/AddOns/Coffee/Textures/Border",
	tile = false,
	tileSize = 4,
	edgeSize = 4,
	insets = { left = 1, right = 1, top = 1, bottom = 1, },
})
PetHealth:SetBackdropColor(0.133, 0.133, 0.133, 1)
PetHealth:SetBackdropBorderColor(0, 0, 0, 1)
RegisterUnitWatch(PetHealth)


-- Health Bar
PetHealth.Bar = CreateFrame("StatusBar", nil, PetHealth)
PetHealth.Bar:SetPoint("CENTER")
PetHealth.Bar:SetSize(width-120-4, height-4)
PetHealth.Bar:SetStatusBarTexture("Interface/AddOns/Coffee/Textures/Statusbar")
PetHealth.Bar:SetMinMaxValues(0, 1)


-- Status Text
PetHealth.Bar.StatusText = PetHealth.Bar:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
PetHealth.Bar.StatusText:SetPoint("CENTER")
PetHealth.Bar.StatusText:SetFont("Interface/AddOns/Media_Leo/Fonts/SF-Pro-Rounded-Medium.otf", 13)
PetHealth.Bar.StatusText:SetText("Dead")
PetHealth.Bar.StatusText:Hide()


-- Update Health
local function UpdatePetHealth(self, event, ...)
	local class = select(2, UnitClass("player"))
	local spec = C_SpecializationInfo.GetSpecialization()
	local colors = RAID_CLASS_COLORS[class]

	-- Portrait
	if UnitIsVisible("pet") then
		SetPortraitTexture(PetPortrait.Texture, "pet")
		PetPortrait:Show()
	else
		PetPortrait:Hide()
	end

	-- Pet Name
	local name = UnitPVPName("pet") -- Secret value during encounters

	-- Animal Companion Name
	if class == "HUNTER" and spec == 1 and C_SpellBook.IsSpellKnown(267116) then
		local pets = {}
		for i = 1, 5 do
			local pet = C_StableInfo.GetStablePetInfo(i)
			if pet and pet.name then
				pets[pet.name] = true
			end
		end

		local pet = C_StableInfo.GetStablePetInfo(6)
		if issecretvalue(name) and not UnitInVehicle("player") and pet and pet.name then
			-- We can't be 100% sure if name is secret but it's a good guess if we're not in a vehicle
			name = name .. " & " .. pet.name
		elseif not issecretvalue(name) and pets[name] and pet and pet.name then
			name = name .. " & " .. pet.name
		end
	end

	-- Name Text
	PetPortrait.NameText:SetText(name)
	PetPortrait.NameText:SetTextColor(colors.r, colors.g, colors.b, 1)

	-- Bar Value
	PetHealth.Bar:SetValue(UnitHealthPercent("pet"))
	
	-- Status Text
	if UnitIsDead("pet") then
		PetHealth.Bar.StatusText:Show()
	else
		PetHealth.Bar.StatusText:Hide()
	end

	-- Color
	PetHealth.Bar:SetStatusBarColor(colors.r, colors.g, colors.b, 1)
end


-- Events
PetHealth.Bar:RegisterUnitEvent("UNIT_HEALTH", "pet", "vehicle")
PetHealth.Bar:RegisterUnitEvent("UNIT_MAXHEALTH", "pet", "vehicle")
PetHealth.Bar:RegisterUnitEvent("UNIT_PET", "player")
PetHealth.Bar:RegisterUnitEvent("UNIT_NAME_UPDATE", "pet", "vehicle")
PetHealth.Bar:RegisterEvent("UNIT_ENTERED_VEHICLE")
PetHealth.Bar:RegisterEvent("UNIT_EXITING_VEHICLE")
PetHealth.Bar:RegisterEvent("UNIT_EXITED_VEHICLE")
PetHealth.Bar:RegisterEvent("PORTRAITS_UPDATED")
PetHealth.Bar:SetScript("OnEvent", UpdatePetHealth)



-----------------------------------------------------------
-- Hide Blizzard Frames
-----------------------------------------------------------

local Vanish = CreateFrame("Frame")
Vanish:Hide()


-- CompactRaidFrameManager
Vanish.UnregisterAllEvents(CompactRaidFrameManager)
Vanish.Hide(CompactRaidFrameManager)
Vanish.SetParent(CompactRaidFrameManager, Vanish)


-- PlayerFrame
Vanish.UnregisterAllEvents(PlayerFrame)
Vanish.Hide(PlayerFrame)
Vanish.SetParent(PlayerFrame, Vanish)

-- PetFrame (attached to PlayerFrame)
if PetFrame then Vanish.UnregisterAllEvents(PetFrame) end



-----------------------------------------------------------
-- Initialization
-----------------------------------------------------------

function Coffee:OnInitialize()

end

function Coffee:OnEnable()
	local class = select(2, UnitClass("player"))
	local spec = C_SpecializationInfo.GetSpecialization()


	-- Update our frames
	UpdatePlayerHealth()
	C_Timer.After(1, UpdateGuild)
	UpdatePlayerPower()
	UpdatePetHealth()


	-- Class Specific Events
	if class == "DEATHKNIGHT" then
		-- Death Knight for Runes
		PlayerPower.Bar:RegisterEvent("RUNE_POWER_UPDATE")
	elseif (class == "DEMONHUNTER" and spec == 3) or (class == "SHAMAN" and spec == 2) then
		-- Devourer Demon Hunter resources or Enhancement Shaman for Maelstrom Weapon
		PlayerPower.Bar:RegisterEvent("UNIT_AURA", "player")
	end
end
