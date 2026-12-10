local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer

-- Оффсеты из offests.txt
-- Источник указывает Roblox Version: version-2c6fd5e09aaf4cfa
-- Значения справочные: обычный Roblox Luau не читает память процесса по этим адресам.
local Offsets = {
    AbsolutePosition = 0xf4,
    AbsoluteRotation = 0xd0,
    AbsoluteSize = 0x0,
    AccountAge = 0x364,
    ActiveAnimations = 0x920,
    Adornee = 0xd8,
    AirDensity = 0x18,
    Anchored = 0x2,
    AnimationId = 0xa8,
    AtmosphereColor = 0xa0,
    AtmosphereDecay = 0xac,
    AtmosphereDensity = 0xb8,
    AtmosphereGlare = 0xbc,
    AtmosphereHaze = 0xc0,
    AtmosphereOffset = 0xc4,
    AttachmentPosition = 0xac,
    AutoJumpEnabled = 0x1cd,
    BackgroundColor3 = 0x2d8,
    BackgroundTransparency = 0x2e4,
    BasePartCastShadow = 0x120,
    BasePartLocked = 0x121,
    BasePartMassless = 0x122,
    BasePartReflectance = 0xf4,
    BeamAttachment0 = 0x148,
    BeamAttachment1 = 0x158,
    BeamBrightness = 0x168,
    BeamCurveSize0 = 0x16c,
    BeamCurveSize1 = 0x170,
    BeamLightEmission = 0x174,
    BeamLightInfluence = 0x178,
    BeamTexture = 0x128,
    BeamTextureLength = 0x184,
    BeamTextureSpeed = 0x18c,
    BeamWidth0 = 0x190,
    BeamWidth1 = 0x194,
    BeamZOffset = 0x198,
    BloomEnabled = 0x98,
    BloomIntensity = 0xa0,
    BloomSize = 0xa4,
    BloomThreshold = 0xa8,
    BlurEnabled = 0x98,
    BlurSize = 0xa0,
    BorderColor3 = 0x2e4,
    BreakJointsOnDeath = 0x1d0,
    ByteCode_Pointer = 0x18,
    ByteCode_Size = 0x28,
    Camera = 0x4a0,
    CameraImagePlaneDepth = 0x2d4,
    CameraMaxZoomDistance = 0x370,
    CameraMinZoomDistance = 0x374,
    CameraMode = 0x378,
    CameraOffset = 0x110,
    CameraPos = 0xe4,
    CameraRotation = 0xc0,
    CameraSubject = 0xb0,
    CameraType = 0x120,
    CameraViewport = 0x284,
    CanCollide = 0x8,
    CanQuery = 0x20,
    CanTouch = 0x10,
    CapsLock = 0x40,
    CFrame = 0xb0,
    CharacterMeshBaseTextureId = 0xb0,
    CharacterMeshBodyPart = 0x130,
    CharacterMeshMeshId = 0xe0,
    CharacterMeshOverlayTextureId = 0x110,
    Children = 0x70,
    ChildrenEnd = 0x8,
    ClassBase = 0x1b8,
    ClassDescriptor = 0x18,
    ClassDescriptorToClassName = 0x8,
    ClickDetectorMaxActivationDistance = 0xd0,
    ClockTime = 0xb0,
    ClothingColor3 = 0x108,
    ClothingTemplate = 0xe8,
    Color3 = 0x11c,
    ColorCorrectionBrightness = 0xdc,
    ColorCorrectionContrast = 0xe4,
    ColorCorrectionEnabled = 0x98,
    ColorCorrectionTintColor = 0xd0,
    ColorGradingEnabled = 0x98,
    ColorGradingTonemapperPreset = 0xa0,
    ColorShift_Bottom = 0xc4,
    ColorShift_Top = 0xd0,
    CreatorId = 0x190,
    CurrentTextBox = 0x48,
    DataModelPrimitiveCount = 0x430,
    DataModelToRenderView1 = 0x1d8,
    DataModelToRenderView2 = 0x8,
    DataModelToRenderView3 = 0x28,
    DecalTexture = 0x1c8,
    DeviceD3D11 = 0x0,
    Dimensions = 0xb10,
    DisplayDistanceType = 0x174,
    DisplayName = 0x120,
    DistributedGameTime = 0x4c0,
    DOFEnabled = 0x98,
    DOFFarIntensity = 0xa0,
    DOFFocusDistance = 0xa4,
    DOFInFocusRadius = 0xa8,
    DOFNearIntensity = 0xac,
    DragActivatedCursorIcon = 0x188,
    DragCursorIcon = 0xb0,
    DragMaxActivationDistance = 0xd0,
    DragMaxAngle = 0x270,
    DragMaxForce = 0x274,
    DragMaxTorque = 0x278,
    DragMaxTranslation = 0x234,
    DragMinAngle = 0x27c,
    DragMinTranslation = 0x240,
    DragReferenceInstance = 0x1b8,
    DragResponsiveness = 0x288,
    EnvironmentDiffuseScale = 0x104,
    EnvironmentSpecularScale = 0x108,
    EvaluateStateMachine = 0x1d1,
    ExposureCompensation = 0x10c,
    FakeDataModel = 0xaf0,
    FakeDataModelPointer = 0x8e16368,
    FakeDataModelToDataModel = 0x1f8,
    FallenPartsDestroyHeight = 0x20c,
    FloorMaterial = 0x178,
    FogColor = 0xdc,
    FogEnd = 0x114,
    FogStart = 0x118,
    FOV = 0x128,
    GameId = 0x198,
    GameLoaded = 0x5b8,
    GeographicLatitude = 0x11c,
    GlobalShadows = 0x132,
    GlobalWind = 0x3c,
    GradientBottom = 0x180,
    GradientTop = 0x140,
    GrassLength = 0x1d8,
    Gravity = 0x218,
    GuiPosition = 0x2a8,
    GuiRotation = 0xd0,
    GuiSize = 0x2c8,
    Health = 0x184,
    HealthDisplayDistance = 0x3a0,
    HealthDisplayType = 0x180,
    HeartbeatFPS = 0xbe,
    HeartbeatTask = 0x28e38,
    HipHeight = 0x188,
    HumanoidAutoJumpEnabled = 0x1cc,
    HumanoidAutomaticScalingEnabled = 0x1ce,
    HumanoidDisplayName = 0xa0,
    HumanoidHealthDisplayDistance = 0x17c,
    HumanoidNameDisplayDistance = 0x1a8,
    HumanoidRootPartRef = 0x460,
    HumanoidState = 0x8a8,
    HumanoidStateId = 0x20,
    Icon = 0xb0,
    Image = 0x670,
    InputObject = 0xf8,
    IsCoreScript = 0x0,
    IsPlaying = 0x118,
    IsWalking = 0xa3e,
    Job_Name = 0x18,
    JobEnd = 0xd0,
    JobId = 0x108,
    JobsPointer = 0x8da5d98,
    JobStart = 0xc8,
    Jump = 0x1d4,
    JumpHeight = 0x198,
    JumpPower = 0x19c,
    KeyCode = 0x10c,
    LayoutOrder = 0x314,
    LightColor = 0x14c,
    LightDirection = 0x158,
    LightingAmbient = 0xb8,
    LightingBrightness = 0x100,
    LightingValid = 0x0,
    LocaleId = 0x100,
    LocalPlayer = 0x118,
    LocalScriptByteCode = 0x0,
    LocalScriptBytecodePointer = 0x18,
    LocalScriptGUID = 0xb8,
    LocalScriptHash = 0x188,
    MatColorAsphalt = 0x30,
    MatColorBasalt = 0x27,
    MatColorBrick = 0xf,
    MatColorCobblestone = 0x33,
    MatColorConcrete = 0xc,
    MatColorCrackedLava = 0x2d,
    MatColorGlacier = 0x1b,
    MatColorGrass = 0x6,
    MatColorGround = 0x2a,
    MatColorIce = 0x36,
    MatColorLeafyGrass = 0x39,
    MatColorLimestone = 0x3f,
    MatColorMud = 0x24,
    MatColorPavement = 0x42,
    MatColorRock = 0x18,
    MatColorSalt = 0x3c,
    MatColorSand = 0x12,
    MatColorSandstone = 0x21,
    MatColorSlate = 0x9,
    MatColorSnow = 0x1e,
    MatColorWoodPlanks = 0x15,
    MaterialType = 0x256,
    MaxHealth = 0x1a0,
    MaxSlopeAngle = 0x1a4,
    MeshContentLRUHolder = 0xc0,
    MeshId = 0x2f8,
    MeshPartColor3 = 0x11c,
    MeshPartTexture = 0x328,
    ModelInstance = 0x2a0,
    ModuleScriptByteCode = 0x0,
    ModuleScriptBytecodePointer = 0x18,
    ModuleScriptGUID = 0xb8,
    ModuleScriptHash = 0x0,
    MoonAngularSize = 0x22c,
    MoonPosition = 0x174,
    MoonTextureId = 0xb0,
    MousePosition = 0xbc,
    MouseSensitivity = 0x0,
    MoveDirection = 0x134,
    MoveToPart = 0x100,
    MoveToPoint = 0x158,
    Name = 0x0,
    NameContainer = 0x68,
    NameDisplayDistance = 0x3b0,
    NameOcclusion = 0x1ac,
    NameSize = 0x10,
    OutdoorAmbient = 0xe8,
    Parent = 0x60,
    ParticleAcceleration = 0x1c8,
    ParticleBrightness = 0x204,
    ParticleDrag = 0x208,
    ParticleLifetime = 0x1dc,
    ParticleLightEmission = 0x220,
    ParticleLightInfluence = 0x224,
    ParticleRate = 0x230,
    ParticleRotation = 0x1ec,
    ParticleRotSpeed = 0x1e4,
    ParticleSpeed = 0x1f4,
    ParticleSpreadAngle = 0x1fc,
    ParticleTexture = 0x1a8,
    ParticleTimeScale = 0x244,
    ParticleVelocityInheritance = 0x248,
    ParticleZOffset = 0x24c,
    PartSize = 0x1c4,
    PhysicsSenderMaxBandwidthBps = 0x8135318,
    PlaceId = 0x1a0,
    PlaceVersion = 0x1bc,
    PlatformStand = 0x1d5,
    PlatformStatePointer = 0x51d9c126,
    PlayerConfigurerPointer = 0x0,
    PlayerMouse = 0x1278,
    PlayerMouseWorkspace = 0x138,
    Position = 0xd4,
    PrimaryPart = 0x240,
    Primitive = 0x178,
    PrimitiveAssemblyAngularVelocity = 0xec,
    PrimitiveAssemblyLinearVelocity = 0xe0,
    PrimitiveFlags = 0x1be,
    PrimitiveOwner = 0x220,
    Primitives = 0x2a0,
    PrimitiveValidateValue = 0x6,
    ProximityPromptActionText = 0x98,
    ProximityPromptEnabled = 0x11e,
    ProximityPromptGamepadKeyCode = 0x104,
    ProximityPromptHoldDuraction = 0x108,
    ProximityPromptMaxActivationDistance = 0x110,
    ProximityPromptMaxObjectText = 0xb8,
    ReadOnlyGravity = 0x9c8,
    RenderJobFakeDataModel = 0x38,
    RenderJobRealDataModel = 0x1f0,
    RenderJobRenderView = 0x1e0,
    RenderView = 0xc50,
    RequiresLineOfSight = 0x11f,
    RequiresNeck = 0x1d6,
    RichText = 0x7c8,
    RigType = 0x1b8,
    Scale = 0x12c,
    ScreenGui_Enabled = 0x40d,
    ScriptByteCode = 0x0,
    ScriptContext = 0x440,
    ScriptContextRequireBypass = 0x0,
    ScriptGUID = 0xb8,
    ScriptHash = 0x188,
    SeatOccupant = 0x200,
    SeatPart = 0xf0,
    ServerIP = 0x5a0,
    Shape = 0x1a0,
    Sit = 0x1d6,
    Sky = 0x1b8,
    SkyboxBk = 0xe0,
    SkyboxDn = 0x110,
    SkyboxFt = 0x140,
    SkyboxLf = 0x170,
    SkyboxOrientation = 0x220,
    SkyboxRt = 0x1a0,
    SkyboxUp = 0x1d0,
    SkyValid = 0x0,
    SoundLooped = 0x115,
    SoundPlaybackSpeed = 0xfc,
    SoundRollOffMaxDistance = 0x100,
    SoundRollOffMinDistance = 0x104,
    SoundSoundGroup = 0xd0,
    SoundSoundId = 0xb0,
    SoundVolume = 0x110,
    Source = 0x164,
    SpawnLocationAllowTeamChangeOnTouch = 0x1d8,
    SpawnLocationEnabled = 0x1d9,
    SpawnLocationForcefieldDuration = 0x1d0,
    SpawnLocationNeutral = 0x1da,
    SpawnLocationTeamColor = 0x1d4,
    SpecialMeshMeshId = 0xe0,
    SpecialMeshScale = 0xac,
    StarCount = 0x230,
    StatsItemValue = 0xb93d,
    StatsValue = 0xaef,
    StringLength = 0x10,
    SunAngularSize = 0x224,
    SunPosition = 0x168,
    SunRaysEnabled = 0x98,
    SunRaysIntensity = 0xa0,
    SunRaysSpread = 0xa4,
    SunTextureId = 0x200,
    SurfaceAlphaMode = 0x1d8,
    SurfaceColor = 0x1c0,
    SurfaceColorMap = 0xb0,
    SurfaceEmissiveMaskContent = 0xe0,
    SurfaceEmissiveStrength = 0x1dc,
    SurfaceEmissiveTint = 0x1cc,
    SurfaceMetalnessMap = 0x110,
    SurfaceNormalMap = 0x140,
    SurfaceRoughnessMap = 0x170,
    TargetPoint = 0x140,
    TaskSchedulerMaxFPS = 0xb0,
    TaskSchedulerPointer = 0x8da5d98,
    Team = 0x2e0,
    TeamColor = 0x3b8,
    TerrainMaterialColors = 0x4a0,
    TextColor3 = 0xae0,
    TextLabelText = 0xa30,
    TextLabelVisible = 0x730,
    Texture_Texture = 0x1c8,
    This = 0x8,
    ToolCanBeDropped = 0x4a0,
    ToolEnabled = 0x4a1,
    ToolGrip = 0x494,
    ToolManualActivationOnly = 0x4a2,
    ToolRequiresHandle = 0x4a3,
    ToolTextureId = 0x348,
    ToolTooltip = 0x450,
    Transparency = 0x118,
    UnionOperationAssetId = 0x2f8,
    UseJumpPower = 0x1d9,
    UserId = 0xb8,
    ValidatePrimitive = 0x6,
    Value = 0xa0,
    VehicleSeatMaxSpeed = 0x210,
    VehicleSeatSteer = 0x214,
    VehicleSeatThrottle = 0x218,
    VehicleSeatTorque = 0x21c,
    VehicleSeatTurnSpeed = 0x220,
    Velocity = 0xe0,
    viewmatrix = 0x1b0,
    ViewportSize = 0x2c4,
    VisualEngine = 0x0,
    VisualEnginePointer = 0x8896b98,
    WalkSpeed = 0x1c8,
    WalkSpeedCheck = 0x39c,
    WalkTimer = 0x0,
    WaterColor = 0x1c8,
    WaterReflectance = 0x1e0,
    WaterTransparency = 0x1e4,
    WaterWaveSize = 0x1e8,
    WaterWaveSpeed = 0x1ec,
    WeldConstraintPart0 = 0xa0,
    WeldConstraintPart1 = 0xb0,
    WindowInputState = 0x288,
    Workspace = 0x168,
    World = 0x3f8,
    WorldAirProperties = 0x230,
    worldStepsPerSec = 0x868,
    ZIndex = 0x33c,
}

_G.LARP_Offsets = Offsets
_G.LARP_OffsetsCount = 379

-- Очистка старого UI при перезапуске
local existingCore = CoreGui:FindFirstChild("GameSenseUI")
if existingCore then
	existingCore:Destroy()
end
local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
if playerGui and playerGui:FindFirstChild("GameSenseUI") then
	playerGui.GameSenseUI:Destroy()
end

-- Цветовые темы для Theme Switcher
local Presets = {
	Violet = {
		Primary = Color3.fromRGB(130, 92, 255),
		Secondary = Color3.fromRGB(56, 205, 255),
		Surface = Color3.fromRGB(13, 14, 19),
		Card = Color3.fromRGB(20, 21, 29),
		CardActive = Color3.fromRGB(33, 28, 54),
		SubCard = Color3.fromRGB(16, 17, 23),
		Border = Color3.fromRGB(42, 44, 60),
		Text = Color3.fromRGB(245, 246, 252),
		Muted = Color3.fromRGB(145, 150, 170),
	},
	Cyber = {
		Primary = Color3.fromRGB(0, 215, 255),
		Secondary = Color3.fromRGB(0, 255, 165),
		Surface = Color3.fromRGB(11, 16, 22),
		Card = Color3.fromRGB(17, 25, 34),
		CardActive = Color3.fromRGB(18, 46, 52),
		SubCard = Color3.fromRGB(14, 20, 28),
		Border = Color3.fromRGB(32, 52, 68),
		Text = Color3.fromRGB(240, 250, 255),
		Muted = Color3.fromRGB(135, 160, 175),
	},
	Crimson = {
		Primary = Color3.fromRGB(255, 68, 102),
		Secondary = Color3.fromRGB(255, 155, 70),
		Surface = Color3.fromRGB(18, 12, 15),
		Card = Color3.fromRGB(28, 19, 24),
		CardActive = Color3.fromRGB(52, 24, 34),
		SubCard = Color3.fromRGB(22, 15, 19),
		Border = Color3.fromRGB(64, 36, 46),
		Text = Color3.fromRGB(255, 245, 248),
		Muted = Color3.fromRGB(170, 140, 150),
	},
}

local Theme = {
	ToggleKey = Enum.KeyCode.RightShift,
	Primary = Presets.Violet.Primary,
	Secondary = Presets.Violet.Secondary,
	Surface = Presets.Violet.Surface,
	Card = Presets.Violet.Card,
	CardActive = Presets.Violet.CardActive,
	SubCard = Presets.Violet.SubCard,
	Border = Presets.Violet.Border,
	Text = Presets.Violet.Text,
	Muted = Presets.Violet.Muted,
}

local State = {
	SpeedEnabled = false,
	WalkSpeed = 32,
	DefaultWalkSpeed = 16,

	HighJumpEnabled = false,
	JumpPower = 85,
	DefaultJumpPower = 50,

	CustomFovEnabled = false,
	CustomFOV = 90,
	DefaultFOV = 70,

	FullbrightEnabled = false,
	ArrayListEnabled = true,
	CurrentTheme = "Violet",

	AimLockEnabled = false,
	AimHoldRMB = true,
	AimRMBHeld = false,
	AimShowFOV = true,
	AimFOVRadius = 140,
	AimTargetPart = "Head", -- "Head", "HumanoidRootPart", "UpperTorso"
	AimWallCheck = true,
	AimSmoothness = 0.2,
	AimMode = "Smooth",
	RageModeEnabled = false,
	ESPEnabled = false,
	ESPBoxes = true,
	ESPNames = true,
	ESPHealth = true,
	ESPDistance = true,
	ESPSkeleton = true,
	ESPMaxDistance = 1500,
	ESPPreviewEnabled = false,
	NightModeEnabled = false,
	CrosshairEnabled = false,
	CrosshairSize = 8,
	AntiAimEnabled = false,
	AntiAimMode = "Down",
	AntiAimPitch = 75,
	SpinBotEnabled = false,
	SpinBotSpeed = 360,
	SpinBotDirection = "Clockwise",
	SpinBotAngle = 0,
	GuiScale = 1,
	WatermarkName = LocalPlayer.Name,
}

local savedLighting = {
	Brightness = Lighting.Brightness,
	GlobalShadows = Lighting.GlobalShadows,
	Ambient = Lighting.Ambient,
}

local function getHumanoid()
	local char = LocalPlayer.Character
	return char and char:FindFirstChildOfClass("Humanoid")
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GameSenseUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local parentOk = pcall(function()
	ScreenGui.Parent = (gethui and gethui()) or CoreGui
end)
if not parentOk then
	ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

-- Коллекция динамических элементов для смены темы
local ThemeHooks = {}
local function RegisterThemeHook(fn)
	table.insert(ThemeHooks, fn)
	fn(Theme)
end

-- Ватермарка LARP в правом верхнем углу
local Watermark = Instance.new("Frame")
Watermark.Name = "LARPWatermark"
Watermark.AnchorPoint = Vector2.new(1, 0)
Watermark.Position = UDim2.new(1, -18, 0, 16)
Watermark.Size = UDim2.new(0, 268, 0, 32)
Watermark.BorderSizePixel = 0
Watermark.Parent = ScreenGui

local WmCorner = Instance.new("UICorner")
WmCorner.CornerRadius = UDim.new(0, 8)
WmCorner.Parent = Watermark

local WmStroke = Instance.new("UIStroke")
WmStroke.Thickness = 1.25
WmStroke.Transparency = 0.2
WmStroke.Parent = Watermark

local WmTopBar = Instance.new("Frame")
WmTopBar.Size = UDim2.new(1, -12, 0, 2)
WmTopBar.Position = UDim2.new(0, 6, 1, -3)
WmTopBar.BorderSizePixel = 0
WmTopBar.BackgroundColor3 = Color3.new(1, 1, 1)
WmTopBar.Parent = Watermark

local WmBarCorner = Instance.new("UICorner")
WmBarCorner.CornerRadius = UDim.new(1, 0)
WmBarCorner.Parent = WmTopBar

local WmGrad = Instance.new("UIGradient")
WmGrad.Parent = WmTopBar

local WmBrand = Instance.new("TextLabel")
WmBrand.Size = UDim2.new(0, 92, 1, -2)
WmBrand.Position = UDim2.new(0, 10, 0, 0)
WmBrand.BackgroundTransparency = 1
WmBrand.Font = Enum.Font.GothamBlack
WmBrand.Text = "LARP"
WmBrand.TextColor3 = Color3.new(1, 1, 1)
WmBrand.TextSize = 12
WmBrand.TextXAlignment = Enum.TextXAlignment.Left
WmBrand.Parent = Watermark

local WmBrandGrad = Instance.new("UIGradient")
WmBrandGrad.Parent = WmBrand

local WmMeta = Instance.new("TextLabel")
WmMeta.Size = UDim2.new(1, -108, 1, -2)
WmMeta.Position = UDim2.new(0, 100, 0, 0)
WmMeta.BackgroundTransparency = 1
WmMeta.Font = Enum.Font.GothamMedium
WmMeta.Text = State.WatermarkName .. "  •  60 FPS"
WmMeta.TextSize = 11
WmMeta.TextXAlignment = Enum.TextXAlignment.Right
WmMeta.Parent = Watermark

RegisterThemeHook(function(t)
	Watermark.BackgroundColor3 = t.Surface
	WmStroke.Color = t.Primary
	WmMeta.TextColor3 = t.Muted
	WmGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, t.Primary),
		ColorSequenceKeypoint.new(1, t.Secondary),
	})
	WmBrandGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, t.Secondary),
		ColorSequenceKeypoint.new(1, t.Primary),
	})
end)

-- ArrayList в левом верхнем углу (список активных модулей)
local ArrayListFrame = Instance.new("Frame")
ArrayListFrame.Name = "ArrayList"
ArrayListFrame.Position = UDim2.new(0, 18, 0, 18)
ArrayListFrame.Size = UDim2.new(0, 180, 0, 0)
ArrayListFrame.AutomaticSize = Enum.AutomaticSize.Y
ArrayListFrame.BackgroundTransparency = 1
ArrayListFrame.Visible = State.ArrayListEnabled
ArrayListFrame.Parent = ScreenGui

local ArrayLayout = Instance.new("UIListLayout")
ArrayLayout.SortOrder = Enum.SortOrder.LayoutOrder
ArrayLayout.Padding = UDim.new(0, 3)
ArrayLayout.Parent = ArrayListFrame

local ActiveModules = {}
local RefreshArrayList

local function SetModuleActive(name: string, active: boolean)
	ActiveModules[name] = active or nil
	if RefreshArrayList then
		RefreshArrayList()
	end
end

RefreshArrayList = function()
	for _, child in ipairs(ArrayListFrame:GetChildren()) do
		if child:IsA("Frame") then
			child:Destroy()
		end
	end

	local list = {}
	for modName, isOn in pairs(ActiveModules) do
		if isOn then
			table.insert(list, modName)
		end
	end

	table.sort(list, function(a, b)
		if #a == #b then
			return a < b
		end
		return #a > #b
	end)

	for idx, modName in ipairs(list) do
		local width = math.max(76, (#modName * 8) + 22)
		local row = Instance.new("Frame")
		row.Name = modName
		row.Size = UDim2.new(0, width, 0, 22)
		row.BackgroundColor3 = Theme.Surface
		row.BorderSizePixel = 0
		row.LayoutOrder = idx
		row.Parent = ArrayListFrame

		local rowCorner = Instance.new("UICorner")
		rowCorner.CornerRadius = UDim.new(0, 5)
		rowCorner.Parent = row

		local sideBar = Instance.new("Frame")
		sideBar.Size = UDim2.new(0, 3, 1, -6)
		sideBar.Position = UDim2.new(0, 3, 0, 3)
		sideBar.BackgroundColor3 = Theme.Primary
		sideBar.BorderSizePixel = 0
		sideBar.Parent = row

		local sideCorner = Instance.new("UICorner")
		sideCorner.CornerRadius = UDim.new(1, 0)
		sideBar.Parent = row
		sideCorner.Parent = sideBar

		local label = Instance.new("TextLabel")
		label.Size = UDim2.new(1, -14, 1, 0)
		label.Position = UDim2.new(0, 10, 0, 0)
		label.BackgroundTransparency = 1
		label.Font = Enum.Font.GothamBold
		label.Text = modName
		label.TextColor3 = Theme.Text
		label.TextSize = 11
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Parent = row
	end
end

-- Визуальный круг FOV по центру экрана
local FovCircle = Instance.new("Frame")
FovCircle.Name = "AimFOVCircle"
FovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FovCircle.Position = UDim2.new(0.5, 0, 0.5, 0)
FovCircle.Size = UDim2.fromOffset(State.AimFOVRadius * 2, State.AimFOVRadius * 2)
FovCircle.BackgroundTransparency = 1
FovCircle.Visible = false
FovCircle.Parent = ScreenGui

local FovCorner = Instance.new("UICorner")
FovCorner.CornerRadius = UDim.new(1, 0)
FovCorner.Parent = FovCircle

local FovStroke = Instance.new("UIStroke")
FovStroke.Thickness = 1.6
FovStroke.Transparency = 0.25
FovStroke.Parent = FovCircle

RegisterThemeHook(function(t)
	FovStroke.Color = t.Secondary
end)


-- ESP: 2D Box + Skeleton + подписи, отрисовка только на экране
local ESPObjects = {}
local function makeESPLine(parent, name)
	local line = Instance.new("Frame")
	line.Name = name
	line.AnchorPoint = Vector2.new(0.5, 0.5)
	line.BorderSizePixel = 0
	line.BackgroundColor3 = Theme.Secondary
	line.Visible = false
	line.ZIndex = 8
	line.Parent = parent
	return line
end

local function setESPLine(line, a, b)
	local delta = b - a
	line.Position = UDim2.fromOffset((a.X + b.X) / 2, (a.Y + b.Y) / 2)
	line.Size = UDim2.fromOffset(math.max(1, delta.Magnitude), 2)
	line.Rotation = math.deg(math.atan2(delta.Y, delta.X))
	line.Visible = true
end

local function clearESP(plr)
	local bundle = ESPObjects[plr]
	if bundle then
		if bundle.Gui then bundle.Gui:Destroy() end
		ESPObjects[plr] = nil
	end
end

local function createESP(plr, char)
	local gui = Instance.new("ScreenGui")
	gui.Name = "LARP_PlayerESP_" .. plr.UserId
	gui.IgnoreGuiInset = true
	gui.ResetOnSpawn = false
	gui.DisplayOrder = 20
	gui.Parent = ScreenGui.Parent

	local box = Instance.new("Frame")
	box.Name = "Box"
	box.BackgroundTransparency = 1
	box.BorderSizePixel = 0
	box.Visible = false
	box.ZIndex = 7
	box.Parent = gui
	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 1.5
	stroke.Color = Theme.Primary
	stroke.Parent = box

	local label = Instance.new("TextLabel")
	label.Name = "Info"
	label.AnchorPoint = Vector2.new(0.5, 1)
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.GothamBold
	label.TextSize = 12
	label.TextStrokeTransparency = 0.25
	label.TextColor3 = Theme.Text
	label.Size = UDim2.fromOffset(220, 18)
	label.ZIndex = 9
	label.Parent = gui

	local skeleton = {}
	for i = 1, 15 do skeleton[i] = makeESPLine(gui, "SkeletonLine" .. i) end
	local bundle = {Character = char, Gui = gui, Box = box, Stroke = stroke, Label = label, Skeleton = skeleton}
	ESPObjects[plr] = bundle
	return bundle
end

local function updateESPPlayer(plr)
	if plr == LocalPlayer then return end
	local char = plr.Character
	if not State.ESPEnabled or not char then clearESP(plr) return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local root = char:FindFirstChild("HumanoidRootPart")
	if not hum or hum.Health <= 0 or not root then clearESP(plr) return end

	local camera = Workspace.CurrentCamera
	if not camera then return end
	local distance = (camera.CFrame.Position - root.Position).Magnitude
	local bundle = ESPObjects[plr]
	if distance > State.ESPMaxDistance then
		if bundle then bundle.Gui.Enabled = false end
		return
	end
	if not bundle or bundle.Character ~= char then
		clearESP(plr)
		bundle = createESP(plr, char)
	end
	bundle.Gui.Enabled = true
	bundle.Stroke.Color = Theme.Primary
	bundle.Label.TextColor3 = Theme.Text

	local cf, size = char:GetBoundingBox()
	local half = size / 2
	local minX, minY = math.huge, math.huge
	local maxX, maxY = -math.huge, -math.huge
	local visibleCorners = 0
	for x = -1, 1, 2 do
		for y = -1, 1, 2 do
			for z = -1, 1, 2 do
				local point = cf:PointToWorldSpace(Vector3.new(half.X*x, half.Y*y, half.Z*z))
				local screen, onScreen = camera:WorldToViewportPoint(point)
				if onScreen and screen.Z > 0 then visibleCorners += 1 end
				if screen.Z > 0 then
					minX = math.min(minX, screen.X); minY = math.min(minY, screen.Y)
					maxX = math.max(maxX, screen.X); maxY = math.max(maxY, screen.Y)
				end
			end
		end
	end
	local boxVisible = visibleCorners > 0 and maxX > minX and maxY > minY
	bundle.Box.Visible = State.ESPBoxes and boxVisible
	if boxVisible then
		bundle.Box.Position = UDim2.fromOffset(minX, minY)
		bundle.Box.Size = UDim2.fromOffset(maxX-minX, maxY-minY)
	end
	local info = {}
	if State.ESPNames then table.insert(info, plr.DisplayName) end
	if State.ESPHealth then table.insert(info, math.floor(hum.Health) .. "/" .. math.floor(hum.MaxHealth)) end
	if State.ESPDistance then table.insert(info, math.floor(distance) .. " studs") end
	bundle.Label.Text = table.concat(info, "  |  ")
	bundle.Label.Visible = #info > 0 and boxVisible
	bundle.Label.Position = UDim2.fromOffset((minX + maxX)/2, minY - 2)

	for _, line in ipairs(bundle.Skeleton) do line.Visible = false end
	if State.ESPSkeleton and boxVisible then
		local links = {
			{"Head","UpperTorso"},{"UpperTorso","LowerTorso"},{"UpperTorso","LeftUpperArm"},
			{"LeftUpperArm","LeftLowerArm"},{"LeftLowerArm","LeftHand"},{"UpperTorso","RightUpperArm"},
			{"RightUpperArm","RightLowerArm"},{"RightLowerArm","RightHand"},{"LowerTorso","LeftUpperLeg"},
			{"LeftUpperLeg","LeftLowerLeg"},{"LeftLowerLeg","LeftFoot"},{"LowerTorso","RightUpperLeg"},
			{"RightUpperLeg","RightLowerLeg"},{"RightLowerLeg","RightFoot"},{"Head","Torso"},
		}
		local lineIndex = 0
		for _, link in ipairs(links) do
			local p0 = char:FindFirstChild(link[1])
			local p1 = char:FindFirstChild(link[2])
			if p0 and p1 and p0:IsA("BasePart") and p1:IsA("BasePart") then
				local a, aOn = camera:WorldToViewportPoint(p0.Position)
				local b, bOn = camera:WorldToViewportPoint(p1.Position)
				if aOn and bOn and a.Z > 0 and b.Z > 0 then
					lineIndex += 1
					if bundle.Skeleton[lineIndex] then
						bundle.Skeleton[lineIndex].BackgroundColor3 = Theme.Secondary
						setESPLine(bundle.Skeleton[lineIndex], Vector2.new(a.X,a.Y), Vector2.new(b.X,b.Y))
					end
				end
			end
		end
	end
end

Players.PlayerRemoving:Connect(clearESP)
for _, plr in ipairs(Players:GetPlayers()) do
	plr.CharacterAdded:Connect(function() task.wait(0.25); updateESPPlayer(plr) end)
end
Players.PlayerAdded:Connect(function(plr)
	plr.CharacterAdded:Connect(function() task.wait(0.25); updateESPPlayer(plr) end)
end)

-- Настраиваемый прицел в центре экрана
local Crosshair = Instance.new("Frame")
Crosshair.Name = "GameSenseCrosshair"
Crosshair.AnchorPoint = Vector2.new(0.5, 0.5)
Crosshair.Position = UDim2.fromScale(0.5, 0.5)
Crosshair.Size = UDim2.fromOffset(1, 1)
Crosshair.BackgroundTransparency = 1
Crosshair.Visible = false
Crosshair.Parent = ScreenGui

local function makeCrosshairLine(name, size, position)
	local line = Instance.new("Frame")
	line.Name = name
	line.Size = size
	line.Position = position
	line.BorderSizePixel = 0
	line.BackgroundColor3 = Theme.Secondary
	line.Parent = Crosshair
	return line
end
local CrossTop = makeCrosshairLine("Top", UDim2.fromOffset(2, 8), UDim2.fromOffset(-1, -State.CrosshairSize - 8))
local CrossBottom = makeCrosshairLine("Bottom", UDim2.fromOffset(2, 8), UDim2.fromOffset(-1, State.CrosshairSize))
local CrossLeft = makeCrosshairLine("Left", UDim2.fromOffset(8, 2), UDim2.fromOffset(-State.CrosshairSize - 8, -1))
local CrossRight = makeCrosshairLine("Right", UDim2.fromOffset(8, 2), UDim2.fromOffset(State.CrosshairSize, -1))

-- Помощь при наведении в пределах радиуса FOV
local function hasLineOfSight(origin: Vector3, targetPart: BasePart): boolean
	if not State.AimWallCheck then
		return true
	end
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { LocalPlayer.Character, targetPart.Parent }

	local result = Workspace:Raycast(origin, targetPart.Position - origin, params)
	return result == nil
end

local function resolveTargetPart(character: Model): BasePart?
	local preferred = character:FindFirstChild(State.AimTargetPart)
	if preferred and preferred:IsA("BasePart") then
		return preferred
	end
	local fallbackHead = character:FindFirstChild("Head")
	if fallbackHead and fallbackHead:IsA("BasePart") then
		return fallbackHead
	end
	local fallbackRoot = character:FindFirstChild("HumanoidRootPart")
	if fallbackRoot and fallbackRoot:IsA("BasePart") then
		return fallbackRoot
	end
	return nil
end

local function getClosestAimTarget(): BasePart?
	local cam = Workspace.CurrentCamera
	if not cam then
		return nil
	end

	local viewportSize = cam.ViewportSize
	local screenCenter = Vector2.new(viewportSize.X * 0.5, viewportSize.Y * 0.5)

	local bestPart: BasePart? = nil
	local bestDist = State.AimFOVRadius

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character then
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			local part = resolveTargetPart(plr.Character)
			if hum and hum.Health > 0 and part then
				local screenPos, onScreen = cam:WorldToViewportPoint(part.Position)
				if onScreen and screenPos.Z > 0 then
					local dist = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
					if dist <= bestDist and hasLineOfSight(cam.CFrame.Position, part) then
						bestDist = dist
						bestPart = part
					end
				end
			end
		end
	end

	return bestPart
end

-- Visual Anti-Aim: локальная поза шеи, не серверная репликация.
local originalNeckTransform = nil
local function applyVisualAntiAim()
	local char = LocalPlayer.Character
	if not char then return end
	local neck = char:FindFirstChild("Neck", true)
	if not neck or not neck:IsA("Motor6D") then return end
	if not State.AntiAimEnabled then
		if originalNeckTransform then neck.Transform = originalNeckTransform end
		originalNeckTransform = nil
		return
	end
	if not originalNeckTransform then originalNeckTransform = neck.Transform end
	local pitch = math.rad(State.AntiAimPitch)
	local yaw = 0
	if State.AntiAimMode == "Look Down" then
		pitch = math.rad(State.AntiAimPitch)
	elseif State.AntiAimMode == "Look Up" then
		pitch = -math.rad(State.AntiAimPitch)
	elseif State.AntiAimMode == "Tilt Left" then
		pitch = 0
		yaw = math.rad(-State.AntiAimPitch)
	elseif State.AntiAimMode == "Tilt Right" then
		pitch = 0
		yaw = math.rad(State.AntiAimPitch)
	end
	neck.Transform = CFrame.Angles(pitch, yaw, 0)
end

LocalPlayer.CharacterAdded:Connect(function()
	originalNeckTransform = nil
	task.wait(0.5)
	applyVisualAntiAim()
end)

local fpsTimer = 0
local fpsFrames = 0
local spinAngle = 0
local slowWalkOverride = nil

RunService.RenderStepped:Connect(function(dt)
	fpsTimer += dt
	fpsFrames += 1
	if fpsTimer >= 0.4 then
		local fps = math.clamp(math.round(fpsFrames / fpsTimer), 1, 999)
		WmMeta.Text = State.WatermarkName .. "  •  " .. tostring(fps) .. " FPS"
		fpsTimer = 0
		fpsFrames = 0
	end

	ArrayListFrame.Visible = State.ArrayListEnabled
	applyVisualAntiAim()
	if State.SpinBotEnabled then
		local character = LocalPlayer.Character
		local root = character and character:FindFirstChild("HumanoidRootPart")
		if root and root:IsA("BasePart") then
			local direction = State.SpinBotDirection == "Counterclockwise" and -1 or 1
			spinAngle = (spinAngle + math.rad(State.SpinBotSpeed) * dt * direction) % (math.pi * 2)
			root.CFrame = CFrame.new(root.Position) * CFrame.Angles(0, spinAngle, 0)
		end
	end

	local hum = getHumanoid()
	if hum then
		if State.SpeedEnabled then
			hum.WalkSpeed = State.WalkSpeed
		end
		if slowWalkOverride then
			hum.WalkSpeed = slowWalkOverride
		end
		if State.HighJumpEnabled then
			hum.UseJumpPower = true
			hum.JumpPower = State.JumpPower
		end
	end

	local cam = Workspace.CurrentCamera
	if cam and State.CustomFovEnabled then
		cam.FieldOfView = State.CustomFOV
	end

	FovCircle.Size = UDim2.fromOffset(State.AimFOVRadius * 2, State.AimFOVRadius * 2)
	FovCircle.Visible = State.AimLockEnabled and State.AimShowFOV
	Crosshair.Visible = State.CrosshairEnabled
	local crossGap = State.CrosshairSize
	CrossTop.Position = UDim2.fromOffset(-1, -crossGap - 8)
	CrossBottom.Position = UDim2.fromOffset(-1, crossGap)
	CrossLeft.Position = UDim2.fromOffset(-crossGap - 8, -1)
	CrossRight.Position = UDim2.fromOffset(crossGap, -1)
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer then updateESPPlayer(plr) end
	end

	local aimActivationReady = State.RageModeEnabled or (State.AimLockEnabled and (not State.AimHoldRMB or State.AimRMBHeld))
	if aimActivationReady and cam then
		local targetPart = getClosestAimTarget()
		if targetPart then
			local currentCF = cam.CFrame
			local lookCF = CFrame.lookAt(currentCF.Position, targetPart.Position)
			if State.RageModeEnabled or State.AimMode == "Sharp" then
				cam.CFrame = lookCF
			else
				local alpha = 1 - math.pow(1 - math.clamp(State.AimSmoothness, 0.02, 1), dt * 60)
				cam.CFrame = currentCF:Lerp(lookCF, alpha)
			end
		end
	end
end)

-- Контейнер панелей меню
local MainContainer = Instance.new("Frame")
MainContainer.Name = "MainContainer"
MainContainer.AnchorPoint = Vector2.new(0.5, 0.5)
MainContainer.Position = UDim2.fromScale(0.5, 0.5)
MainContainer.Size = UDim2.fromOffset(820, 560)
MainContainer.BackgroundColor3 = Theme.Surface
MainContainer.BorderSizePixel = 0
MainContainer.Parent = ScreenGui
local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainContainer
local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Theme.Border
MainStroke.Thickness = 1
MainStroke.Transparency = 0.12
MainStroke.Parent = MainContainer
RegisterThemeHook(function(t)
	MainContainer.BackgroundColor3 = t.Surface
	MainStroke.Color = t.Border
end)

local MainScale = Instance.new("UIScale")
MainScale.Name = "LARPUIScale"
MainScale.Scale = State.GuiScale
MainScale.Parent = MainContainer

local TopLine = Instance.new("Frame")
TopLine.Size = UDim2.new(1, 0, 0, 2)
TopLine.BorderSizePixel = 0
TopLine.BackgroundColor3 = Theme.Primary
TopLine.Parent = MainContainer
RegisterThemeHook(function(t) TopLine.BackgroundColor3 = t.Primary end)

local BrandTitle = Instance.new("TextLabel")
BrandTitle.Position = UDim2.fromOffset(18, 9)
BrandTitle.Size = UDim2.new(1, -36, 0, 28)
BrandTitle.BackgroundTransparency = 1
BrandTitle.Font = Enum.Font.GothamBlack
BrandTitle.Text = "LARP"
BrandTitle.TextSize = 19
BrandTitle.TextXAlignment = Enum.TextXAlignment.Left
BrandTitle.TextColor3 = Theme.Text
BrandTitle.Parent = MainContainer
local BrandMeta = Instance.new("TextLabel")
BrandMeta.Name = "BuildLabel"
BrandMeta.Position = UDim2.fromOffset(78, 12)
BrandMeta.Size = UDim2.fromOffset(150, 20)
BrandMeta.BackgroundTransparency = 1
BrandMeta.Font = Enum.Font.GothamMedium
BrandMeta.Text = "CLIENT  /  BUILD 01"
BrandMeta.TextSize = 9
BrandMeta.TextColor3 = Theme.Muted
BrandMeta.TextXAlignment = Enum.TextXAlignment.Left
BrandMeta.Parent = MainContainer
RegisterThemeHook(function(t)
	BrandTitle.TextColor3 = t.Text
	BrandMeta.TextColor3 = t.Muted
end)
local HeaderDivider = Instance.new("Frame")
HeaderDivider.Name = "HeaderDivider"
HeaderDivider.Position = UDim2.fromOffset(14, 43)
HeaderDivider.Size = UDim2.new(1, -28, 0, 1)
HeaderDivider.BackgroundColor3 = Theme.Border
HeaderDivider.BorderSizePixel = 0
HeaderDivider.Parent = MainContainer
RegisterThemeHook(function(t) HeaderDivider.BackgroundColor3 = t.Border end)

local SideBar = Instance.new("Frame")
SideBar.Position = UDim2.fromOffset(0, 0)
SideBar.Size = UDim2.new(0, 0, 1, 0)
SideBar.BackgroundColor3 = Color3.fromRGB(13, 13, 15)
SideBar.BorderSizePixel = 0
SideBar.Parent = MainContainer
SideBar.Visible = false
local SideLine = Instance.new("Frame")
SideLine.Position = UDim2.new(1, -1, 0, 0)
SideLine.Size = UDim2.new(0, 1, 1, 0)
SideLine.BackgroundColor3 = Color3.fromRGB(52, 52, 57)
SideLine.BorderSizePixel = 0
SideLine.Parent = SideBar

local ContentArea = Instance.new("Frame")
ContentArea.Position = UDim2.fromOffset(14, 52)
ContentArea.Size = UDim2.new(1, -28, 1, -130)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainContainer
local CategoryButtons = {}
local CategoryPages = {}
local SelectCategory

MainContainer.Visible = true
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if input.UserInputType == Enum.UserInputType.MouseButton2 then
		State.AimRMBHeld = true
	end
	-- RightShift toggles the menu even when Roblox marks the input as processed
	-- (for example, while a TextBox or another UI element has focus).
	if input.KeyCode == Enum.KeyCode.RightShift then
		MainContainer.Visible = not MainContainer.Visible
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton2 then
		State.AimRMBHeld = false
	end
end)

UserInputService.WindowFocusReleased:Connect(function()
	State.AimRMBHeld = false
end)

local function MakeDraggable(topbar, object)
	local dragging, dragInput, dragStart, startPos

	topbar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			dragStart = input.Position
			startPos = object.Position

			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	topbar.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement then
			dragInput = input
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			object.Position = UDim2.new(
				startPos.X.Scale, startPos.X.Offset + delta.X,
				startPos.Y.Scale, startPos.Y.Offset + delta.Y
			)
		end
	end)
end

local BottomBar = Instance.new("Frame")
BottomBar.Name = "CategoryDock"
BottomBar.AnchorPoint = Vector2.new(0, 1)
BottomBar.Position = UDim2.new(0, 14, 1, -12)
BottomBar.Size = UDim2.new(1, -28, 0, 62)
BottomBar.BackgroundColor3 = Color3.fromRGB(25, 25, 28)
BottomBar.BorderSizePixel = 0
BottomBar.Parent = MainContainer
local DockCorner = Instance.new("UICorner")
DockCorner.CornerRadius = UDim.new(0, 5)
DockCorner.Parent = BottomBar
local DockStroke = Instance.new("UIStroke")
DockStroke.Thickness = 1
DockStroke.Transparency = 0.45
DockStroke.Parent = BottomBar
RegisterThemeHook(function(t)
    BottomBar.BackgroundColor3 = t.Card
    DockStroke.Color = t.Border
end)

MakeDraggable(BrandTitle, MainContainer)

local Library = {}
local CategoryCount = 0

local function ApplyPreset(presetName: string)
	local preset = Presets[presetName]
	if not preset then
		return
	end
	State.CurrentTheme = presetName
	for k, v in pairs(preset) do
		Theme[k] = v
	end
	for _, hook in ipairs(ThemeHooks) do
		hook(Theme)
	end
	RefreshArrayList()
end

function Library:CreateCategory(title, badge)
	local Category = {}
	CategoryCount += 1

	local Panel = Instance.new("Frame")
	Panel.Name = title .. "Page"
	Panel.Size = UDim2.fromScale(1, 1)
	Panel.BackgroundTransparency = 1
	Panel.Visible = CategoryCount == 1
	Panel.Parent = ContentArea
	CategoryPages[title] = Panel

	local Header = Instance.new("TextLabel")
	Header.Name = "Header"
	Header.Size = UDim2.new(1, 0, 0, 26)
	Header.BackgroundTransparency = 1
	Header.Font = Enum.Font.GothamBold
	Header.Text = title .. "  /  " .. string.upper(badge or "MODULES")
	Header.TextSize = 12
	Header.TextXAlignment = Enum.TextXAlignment.Left
	Header.TextColor3 = Theme.Text
	Header.Parent = Panel

	local ModuleContainer = Instance.new("ScrollingFrame")
	ModuleContainer.Name = "Modules"
	ModuleContainer.Position = UDim2.fromOffset(0, 30)
	ModuleContainer.Size = UDim2.new(1, 0, 1, -30)
	ModuleContainer.BackgroundColor3 = Color3.fromRGB(19, 19, 21)
	ModuleContainer.BorderSizePixel = 0
	ModuleContainer.BackgroundTransparency = 1
	ModuleContainer.ScrollBarThickness = 3
	ModuleContainer.ScrollBarImageColor3 = Theme.Primary
	ModuleContainer.CanvasSize = UDim2.new(0, 0, 0, 0)
	ModuleContainer.AutomaticCanvasSize = Enum.AutomaticSize.Y
	ModuleContainer.Parent = Panel
	local ModuleCorner = Instance.new("UICorner")
	ModuleCorner.CornerRadius = UDim.new(0, 3)
	ModuleCorner.Parent = ModuleContainer
	local ModLayout = Instance.new("UIListLayout")
	ModLayout.SortOrder = Enum.SortOrder.LayoutOrder
	ModLayout.Padding = UDim.new(0, 5)
	ModLayout.Parent = ModuleContainer
	local ModPadding = Instance.new("UIPadding")
	ModPadding.PaddingBottom = UDim.new(0, 10)
	ModPadding.PaddingTop = UDim.new(0, 8)
	ModPadding.PaddingLeft = UDim.new(0, 9)
	ModPadding.PaddingRight = UDim.new(0, 9)
	ModPadding.Parent = ModuleContainer

	RegisterThemeHook(function(t)
		Header.TextColor3 = t.Text
		ModuleContainer.BackgroundColor3 = t.Surface
		ModuleContainer.BackgroundTransparency = 1
		ModuleContainer.ScrollBarImageColor3 = t.Primary
	end)

	local nav = Instance.new("TextButton")
	nav.Name = title .. "Tab"
	nav.Size = UDim2.new(0, 184, 0, 48)
	nav.Position = UDim2.new(0, 12 + ((CategoryCount - 1) * 194), 0, 7)
	nav.BackgroundColor3 = Color3.fromRGB(27, 27, 30)
	nav.BorderSizePixel = 0
	nav.Text = string.upper(title)
	nav.TextColor3 = Theme.Muted
	nav.Font = Enum.Font.GothamBold
	nav.TextSize = 11
	nav.AutoButtonColor = false
	nav.Parent = BottomBar
	local navCorner = Instance.new("UICorner")
	navCorner.CornerRadius = UDim.new(0, 4)
	navCorner.Parent = nav
	CategoryButtons[title] = nav

	SelectCategory = SelectCategory or function(selected)
		for name, page in pairs(CategoryPages) do
			page.Visible = name == selected
			local button = CategoryButtons[name]
			if button then
				button.BackgroundColor3 = name == selected and Theme.CardActive or Theme.Card
				button.TextColor3 = name == selected and Theme.Primary or Theme.Muted
			end
		end
	end
	nav.MouseButton1Click:Connect(function() SelectCategory(title) end)
	RegisterThemeHook(function(t)
		nav.BackgroundColor3 = Panel.Visible and t.CardActive or t.Surface
		nav.TextColor3 = Panel.Visible and t.Primary or t.Muted
	end)
	if CategoryCount == 1 then SelectCategory(title) end

	function Category:CreateModule(modName, callback)
		local Module = {
			Enabled = false,
			Expanded = false,
			Keybind = nil,
		}

		local ModWrapper = Instance.new("Frame")
		ModWrapper.Size = UDim2.new(1, 0, 0, 36)
		ModWrapper.BackgroundColor3 = Theme.Card
		ModWrapper.BackgroundTransparency = 0
		ModWrapper.BorderSizePixel = 0
		local WrapperCorner = Instance.new("UICorner")
		WrapperCorner.CornerRadius = UDim.new(0, 5)
		WrapperCorner.Parent = ModWrapper
		local WrapperStroke = Instance.new("UIStroke")
		WrapperStroke.Thickness = 1
		WrapperStroke.Transparency = 0.55
		WrapperStroke.Parent = ModWrapper
		ModWrapper.AutomaticSize = Enum.AutomaticSize.Y
		ModWrapper.Parent = ModuleContainer

		local WrapperLayout = Instance.new("UIListLayout")
		WrapperLayout.SortOrder = Enum.SortOrder.LayoutOrder
		WrapperLayout.Padding = UDim.new(0, 3)
		WrapperLayout.Parent = ModWrapper

		local ModBtn = Instance.new("TextButton")
		ModBtn.Size = UDim2.new(1, 0, 0, 36)
		ModBtn.BorderSizePixel = 0
		ModBtn.Text = ""
		ModBtn.AutoButtonColor = false
		ModBtn.LayoutOrder = 0
		ModBtn.Parent = ModWrapper

		local BtnCorner = Instance.new("UICorner")
		BtnCorner.CornerRadius = UDim.new(0, 3)
		BtnCorner.Parent = ModBtn

		local BtnStroke = Instance.new("UIStroke")
		BtnStroke.Thickness = 1
		BtnStroke.Parent = ModBtn

		local Indicator = Instance.new("Frame")
		Indicator.Size = UDim2.new(0, 3, 0, 16)
		Indicator.Position = UDim2.new(0, 6, 0.5, -8)
		Indicator.BorderSizePixel = 0
		Indicator.Parent = ModBtn

		local IndCorner = Instance.new("UICorner")
		IndCorner.CornerRadius = UDim.new(1, 0)
		IndCorner.Parent = Indicator

		local ModTitle = Instance.new("TextLabel")
		ModTitle.Size = UDim2.new(1, -96, 1, 0)
		ModTitle.Position = UDim2.new(0, 15, 0, 0)
		ModTitle.BackgroundTransparency = 1
		ModTitle.Font = Enum.Font.GothamMedium
		ModTitle.Text = modName
		ModTitle.TextSize = 12
		ModTitle.TextXAlignment = Enum.TextXAlignment.Left
		ModTitle.Parent = ModBtn

		local HelpBtn = Instance.new("TextButton")
		HelpBtn.Name = "InstructionsBtn"
		HelpBtn.Size = UDim2.fromOffset(20, 20)
		HelpBtn.Position = UDim2.new(1, -48, 0.5, -10)
		HelpBtn.BackgroundColor3 = Theme.SubCard
		HelpBtn.BorderSizePixel = 0
		HelpBtn.Font = Enum.Font.GothamBold
		HelpBtn.Text = "?"
		HelpBtn.TextSize = 12
		HelpBtn.TextColor3 = Theme.Secondary
		HelpBtn.AutoButtonColor = true
		HelpBtn.Parent = ModBtn
		local HelpCorner = Instance.new("UICorner")
		HelpCorner.CornerRadius = UDim.new(0, 5)
		HelpCorner.Parent = HelpBtn

		local BindLabel = Instance.new("TextLabel")
		BindLabel.Size = UDim2.new(0, 30, 1, 0)
		BindLabel.Position = UDim2.new(1, -82, 0, 0)
		BindLabel.BackgroundTransparency = 1
		BindLabel.Font = Enum.Font.Gotham
		BindLabel.Text = "..."
		BindLabel.TextSize = 10
		BindLabel.TextXAlignment = Enum.TextXAlignment.Right
		BindLabel.Parent = ModBtn

		local GearBtn = Instance.new("TextButton")
		GearBtn.Name = "GearBtn"
		GearBtn.Size = UDim2.new(0, 20, 0, 20)
		GearBtn.Position = UDim2.new(1, -24, 0.5, -10)
		GearBtn.Font = Enum.Font.GothamBold
		GearBtn.Text = "⚙"
		GearBtn.TextSize = 12
		GearBtn.Parent = ModBtn

		local GearCorner = Instance.new("UICorner")
		GearCorner.CornerRadius = UDim.new(0, 5)
		GearCorner.Parent = GearBtn

		local SettingsFrame = Instance.new("Frame")
		SettingsFrame.Size = UDim2.new(1, 0, 0, 0)
		SettingsFrame.BorderSizePixel = 0
		SettingsFrame.Visible = false
		SettingsFrame.AutomaticSize = Enum.AutomaticSize.Y
		SettingsFrame.LayoutOrder = 1
		SettingsFrame.Parent = ModWrapper

		local SetCorner = Instance.new("UICorner")
		SetCorner.CornerRadius = UDim.new(0, 3)
		SetCorner.Parent = SettingsFrame

		local SetStroke = Instance.new("UIStroke")
		SetStroke.Thickness = 1
		SetStroke.Transparency = 0.5
		SetStroke.Parent = SettingsFrame

		local SetLayout = Instance.new("UIListLayout")
		SetLayout.SortOrder = Enum.SortOrder.LayoutOrder
		SetLayout.Padding = UDim.new(0, 6)
		SetLayout.Parent = SettingsFrame

		local InstructionsPanel = Instance.new("Frame")
		InstructionsPanel.Name = "InstructionsPanel"
		InstructionsPanel.Size = UDim2.new(1, 0, 0, 0)
		InstructionsPanel.AutomaticSize = Enum.AutomaticSize.Y
		InstructionsPanel.BackgroundColor3 = Theme.Card
		InstructionsPanel.BorderSizePixel = 0
		InstructionsPanel.Visible = false
		InstructionsPanel.Parent = SettingsFrame
		local InstructionsLayout = Instance.new("UIListLayout")
		InstructionsLayout.Padding = UDim.new(0, 4)
		InstructionsLayout.Parent = InstructionsPanel
		local InstructionsPadding = Instance.new("UIPadding")
		InstructionsPadding.PaddingTop = UDim.new(0, 6)
		InstructionsPadding.PaddingBottom = UDim.new(0, 6)
		InstructionsPadding.PaddingLeft = UDim.new(0, 7)
		InstructionsPadding.PaddingRight = UDim.new(0, 7)
		InstructionsPadding.Parent = InstructionsPanel
		local InstructionsText = Instance.new("TextLabel")
		InstructionsText.Name = "InstructionsText"
		InstructionsText.Size = UDim2.new(1, 0, 0, 0)
		InstructionsText.AutomaticSize = Enum.AutomaticSize.Y
		InstructionsText.BackgroundTransparency = 1
		InstructionsText.Font = Enum.Font.Gotham
		InstructionsText.TextSize = 11
		InstructionsText.TextWrapped = true
		InstructionsText.TextXAlignment = Enum.TextXAlignment.Left
		InstructionsText.TextYAlignment = Enum.TextYAlignment.Top
		InstructionsText.TextColor3 = Theme.Text
		InstructionsText.Text = "Enable the module, then adjust its settings below. Middle-click the module to assign a keybind."
		InstructionsText.Parent = InstructionsPanel

		local SetPadding = Instance.new("UIPadding")
		SetPadding.PaddingTop = UDim.new(0, 7)
		SetPadding.PaddingBottom = UDim.new(0, 7)
		SetPadding.PaddingLeft = UDim.new(0, 9)
		SetPadding.PaddingRight = UDim.new(0, 9)
		SetPadding.Parent = SettingsFrame

		local function SyncVisualState(instant: boolean)
			local dur = instant and 0 or 0.18
			local info = TweenInfo.new(dur, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

			Indicator.BackgroundColor3 = Theme.Secondary
			SettingsFrame.BackgroundColor3 = Theme.SubCard
			SetStroke.Color = Theme.Border
			GearBtn.BackgroundColor3 = Theme.SubCard
			BindLabel.TextColor3 = Theme.Muted

			if Module.Enabled then
				TweenService:Create(ModBtn, info, { BackgroundColor3 = Theme.CardActive }):Play()
				TweenService:Create(BtnStroke, info, { Color = Theme.Primary, Transparency = 0.25 }):Play()
				TweenService:Create(ModTitle, info, { TextColor3 = Theme.Text }):Play()
				TweenService:Create(Indicator, info, { BackgroundTransparency = 0 }):Play()
			else
				TweenService:Create(ModBtn, info, { BackgroundColor3 = Theme.Card }):Play()
				TweenService:Create(BtnStroke, info, { Color = Theme.Border, Transparency = 0.65 }):Play()
				TweenService:Create(ModTitle, info, { TextColor3 = Theme.Muted }):Play()
				TweenService:Create(Indicator, info, { BackgroundTransparency = 1 }):Play()
			end

			GearBtn.TextColor3 = Module.Expanded and Theme.Secondary or Theme.Muted
		end

		RegisterThemeHook(function(t)
            ModWrapper.BackgroundColor3 = t.Card
            WrapperStroke.Color = t.Border
            SyncVisualState(true)
        end)

		local function ToggleInstructions()
			InstructionsPanel.Visible = not InstructionsPanel.Visible
			HelpBtn.TextColor3 = InstructionsPanel.Visible and Theme.Primary or Theme.Secondary
		end
		HelpBtn.MouseButton1Click:Connect(ToggleInstructions)

		local function ToggleSettings()
			Module.Expanded = not Module.Expanded
			SettingsFrame.Visible = Module.Expanded
			TweenService:Create(GearBtn, TweenInfo.new(0.18), {
				Rotation = Module.Expanded and 90 or 0,
				TextColor3 = Module.Expanded and Theme.Secondary or Theme.Muted,
			}):Play()
		end

		local function ToggleState()
			Module.Enabled = not Module.Enabled
			SyncVisualState(false)
			SetModuleActive(modName, Module.Enabled)

			if callback then
				task.spawn(callback, Module.Enabled)
			end
		end

		ModBtn.MouseButton1Click:Connect(ToggleState)
		GearBtn.MouseButton1Click:Connect(ToggleSettings)

		local binding = false
		ModBtn.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton2 then
				ToggleSettings()
			elseif input.UserInputType == Enum.UserInputType.MouseButton3 then
				binding = true
				BindLabel.Text = "[...]"
			end
		end)

		UserInputService.InputBegan:Connect(function(input, gameProcessed)
			if binding and input.UserInputType == Enum.UserInputType.Keyboard then
				if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then
					Module.Keybind = nil
					BindLabel.Text = "..."
				else
					Module.Keybind = input.KeyCode
					BindLabel.Text = "[" .. input.KeyCode.Name .. "]"
				end
				binding = false
			elseif not gameProcessed and Module.Keybind and input.KeyCode == Module.Keybind then
				ToggleState()
			end
		end)

		local instructionMap = {
			["AimLock"] = "AimLock: toggles the local target-follow camera. Hold RMB can require holding the right mouse button. FOV Radius sets the target-selection circle; Target Part selects the body part; Smoothness controls camera interpolation. Wall Check filters targets blocked from view. Use only in your own test place.",
			["Rage Mode"] = "Aggressive instant camera lock for testing in your own Roblox place. It snaps toward the selected visible target part without requiring RMB. It does not fire weapons or change server-side damage.",
			["Player ESP"] = "Shows a 2D box, skeleton, name, health, and distance for nearby player characters. Max distance limits the overlay range. Open settings to see a static ESP preview.",
			["Night Mode"] = "Changes local Lighting settings to a darker scene. Turn it off to restore the saved lighting values.",
			["Visual Anti-Aim"] = "Applies a local visual pose effect. Pose selects the direction and Angle controls its strength; it does not change server-side hitboxes.",
			["Visual SpinBot"] = "Rotates the local character's visual orientation. Spin speed controls rotation rate and Direction selects its direction.",
			["Sprint"] = "Hold the configured sprint key to temporarily use the sprint speed. Disable the module to stop sprinting.",
			["Crouch"] = "Enables the local crouch movement setting. Adjust crouch speed in the module settings.",
			["Dash"] = "Performs a short local dash using the configured key. Adjust dash power in settings.",
			["Double Jump"] = "Allows one additional jump while airborne. Extra jump power controls the second jump strength.",
			["Air Control"] = "Adjusts local steering while airborne. Increase control strength for a stronger mid-air direction change.",
			["Landing Assist"] = "Applies the local landing assistance behavior while descending; toggle it off to restore normal movement.",
			["Speed"] = "Changes the local Humanoid WalkSpeed setting. Some games may enforce movement values on the server.",
			["High Jump"] = "Changes the local jump power setting. Use the slider to tune jump height.",
			["Bunny Hop"] = "Hold Space while moving. Each clean landing jump adds horizontal momentum up to the configured speed cap.",
			["Auto Strafe"] = "Adds directional air steering while moving in the air. Strafe mode selects the input source.",
			["Edge Jump"] = "Applies a jump impulse when ground support is lost while moving and holding Space. Timing depends on frame rate and the floor geometry.",
            ["Edge Bug"] = "Detects a near-edge landing using ground probes and softens the final downward velocity. This is a local assist; server-side physics or fall-damage rules may override it.",
			["Jump Bug"] = "While falling, holding Space triggers a buffered jump when the ground is detected within a short distance below the character.",
			["Long Jump"] = "Uses the configured jump power for a stronger takeoff while moving.",
			["Fast Walk"] = "Sets the local walking speed to the selected faster value. It conflicts with Slow Walk, which is automatically disabled.",
			["Slow Walk"] = "Sets the local walking speed to the selected slower value. It conflicts with Fast Walk, which is automatically disabled.",
			["Clantag Changer"] = "Changes the tag shown in this script's local watermark only. It cannot change a Roblox group or server clan tag.",
			["Custom Skybox"] = "Applies the entered asset ID to the local skybox while enabled. Use a valid skybox asset and disable the module to restore the saved sky.",
			["Custom Viewmodel"] = "Placeholder retained for compatibility: it needs a weapon/viewmodel hierarchy from the game and currently has no effect.",
			["Name Stealer"] = "Display-only option. It does not change your Roblox account name or impersonate another player.",
			["Config System"] = "Shows the config feature status. Persistent file saving is not available in a standard Roblox LocalScript.",
			["Stream Proof"] = "This option cannot prevent screenshots, recordings, or streaming capture.",
			["Watermark"] = "Shows or hides the local LARP watermark. Use Watermark label to change its text.",
			["Keybind List"] = "Shows or hides the keybind list. Middle-click any module to assign a keyboard shortcut.",
			["Event Logger"] = "Toggles local event logging status. Game-specific events must be connected by the game's own scripts.",
			["Hit Sound"] = "Stores a sound asset ID for a future game hit-event connection; without a confirmed hit event it will not play automatically.",
			["Custom Menu"] = "Adjusts the menu appearance. Select a theme in the module settings.",
			["Preset Manager"] = "Applies one of the built-in visual themes from the preset list.",
		}
		InstructionsText.Text = instructionMap[modName] or (modName .. ": enable the module, then adjust its settings. Middle-click the module to assign or clear a keybind.")

		function Module:AddSlider(text, min, max, default, onChange)
			local SliderFrame = Instance.new("Frame")
			SliderFrame.Size = UDim2.new(1, 0, 0, 28)
			SliderFrame.BackgroundTransparency = 1
			SliderFrame.Parent = SettingsFrame

			local Label = Instance.new("TextLabel")
			Label.Size = UDim2.new(1, 0, 0, 14)
			Label.BackgroundTransparency = 1
			Label.Font = Enum.Font.Gotham
			Label.Text = text .. ": " .. tostring(default)
			Label.TextSize = 11
			Label.TextXAlignment = Enum.TextXAlignment.Left
			Label.Parent = SliderFrame

			local Bar = Instance.new("TextButton")
			Bar.Size = UDim2.new(1, 0, 0, 6)
			Bar.Position = UDim2.new(0, 0, 0, 18)
			Bar.BackgroundColor3 = Color3.fromRGB(32, 34, 46)
			Bar.BorderSizePixel = 0
			Bar.Text = ""
			Bar.AutoButtonColor = false
			Bar.Parent = SliderFrame

			local BarCorner = Instance.new("UICorner")
			BarCorner.CornerRadius = UDim.new(1, 0)
			BarCorner.Parent = Bar

			local Fill = Instance.new("Frame")
			local initPercent = math.clamp((default - min) / (max - min), 0, 1)
			Fill.Size = UDim2.new(initPercent, 0, 1, 0)
			Fill.BackgroundColor3 = Color3.new(1, 1, 1)
			Fill.BorderSizePixel = 0
			Fill.Parent = Bar

			local FillCorner = Instance.new("UICorner")
			FillCorner.CornerRadius = UDim.new(1, 0)
			FillCorner.Parent = Fill

			local FillGrad = Instance.new("UIGradient")
			FillGrad.Parent = Fill

			RegisterThemeHook(function(t)
				Label.TextColor3 = t.Muted
				FillGrad.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, t.Primary),
					ColorSequenceKeypoint.new(1, t.Secondary),
				})
			end)

			local sliding = false
			local function UpdateSlider(input)
				local pos = math.clamp((input.Position.X - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X, 0, 1)
				local value = math.floor((min + (max - min) * pos) * 10) / 10
				Fill.Size = UDim2.new(pos, 0, 1, 0)
				Label.Text = text .. ": " .. tostring(value)
				if onChange then onChange(value) end
			end

			Bar.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					sliding = true
					UpdateSlider(input)
				end
			end)

			UserInputService.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					sliding = false
				end
			end)

			UserInputService.InputChanged:Connect(function(input)
				if sliding and input.UserInputType == Enum.UserInputType.MouseMovement then
					UpdateSlider(input)
				end
			end)
		end

		function Module:AddCheckbox(text, default, onChange)
			local state = default or false
			local CheckBtn = Instance.new("TextButton")
			CheckBtn.Size = UDim2.new(1, 0, 0, 20)
			CheckBtn.BackgroundTransparency = 1
			CheckBtn.Text = ""
			CheckBtn.Parent = SettingsFrame

			local Box = Instance.new("Frame")
			Box.Size = UDim2.new(0, 14, 0, 14)
			Box.Position = UDim2.new(1, -14, 0.5, -7)
			Box.BorderSizePixel = 0
			Box.Parent = CheckBtn

			local BoxCorner = Instance.new("UICorner")
			BoxCorner.CornerRadius = UDim.new(0, 4)
			BoxCorner.Parent = Box

			local Text = Instance.new("TextLabel")
			Text.Size = UDim2.new(1, -22, 1, 0)
			Text.BackgroundTransparency = 1
			Text.Font = Enum.Font.Gotham
			Text.Text = text
			Text.TextSize = 11
			Text.TextXAlignment = Enum.TextXAlignment.Left
			Text.Parent = CheckBtn

			local function SyncCheckbox()
				Box.BackgroundColor3 = state and Theme.Primary or Color3.fromRGB(32, 34, 46)
				Text.TextColor3 = state and Theme.Text or Theme.Muted
			end

			RegisterThemeHook(SyncCheckbox)

			CheckBtn.MouseButton1Click:Connect(function()
				state = not state
				SyncCheckbox()
				if onChange then onChange(state) end
			end)
		end

		function Module:AddMode(text, modes, onChange)
			local index = 1
			local ModeBtn = Instance.new("TextButton")
			ModeBtn.Size = UDim2.new(1, 0, 0, 22)
			ModeBtn.BorderSizePixel = 0
			ModeBtn.Text = ""
			ModeBtn.AutoButtonColor = false
			ModeBtn.Parent = SettingsFrame

			local ModeCorner = Instance.new("UICorner")
			ModeCorner.CornerRadius = UDim.new(0, 2)
			ModeCorner.Parent = ModeBtn

			local Label = Instance.new("TextLabel")
			Label.Size = UDim2.new(1, -12, 1, 0)
			Label.Position = UDim2.new(0, 6, 0, 0)
			Label.BackgroundTransparency = 1
			Label.Font = Enum.Font.GothamMedium
			Label.Text = text .. ": " .. modes[index]
			Label.TextSize = 11
			Label.TextXAlignment = Enum.TextXAlignment.Left
			Label.Parent = ModeBtn

			RegisterThemeHook(function(t)
				ModeBtn.BackgroundColor3 = t.Card
				Label.TextColor3 = t.Text
			end)

			ModeBtn.MouseButton1Click:Connect(function()
				index = (index % #modes) + 1
				Label.Text = text .. ": " .. modes[index]
				if onChange then onChange(modes[index]) end
			end)
		end

		function Module:AddTextInput(labelText, defaultText, onChange)
			local holder = Instance.new("Frame")
			holder.Size = UDim2.new(1, 0, 0, 42)
			holder.BackgroundTransparency = 1
			holder.Parent = SettingsFrame
			local label = Instance.new("TextLabel")
			label.Size = UDim2.new(1, 0, 0, 15)
			label.BackgroundTransparency = 1
			label.Font = Enum.Font.Gotham
			label.TextSize = 10
			label.TextXAlignment = Enum.TextXAlignment.Left
			label.Text = labelText
			label.Parent = holder
			local box = Instance.new("TextBox")
			box.Size = UDim2.new(1, 0, 0, 23)
			box.Position = UDim2.new(0, 0, 0, 17)
			box.BackgroundColor3 = Theme.Card
			box.BorderSizePixel = 0
			box.ClearTextOnFocus = false
			box.Font = Enum.Font.Gotham
			box.TextSize = 11
			box.TextXAlignment = Enum.TextXAlignment.Left
			box.Text = tostring(defaultText or "")
			box.PlaceholderText = "Введите текст..."
			box.Parent = holder
			local corner = Instance.new("UICorner")
			corner.CornerRadius = UDim.new(0, 5)
			corner.Parent = box
			local padding = Instance.new("UIPadding")
			padding.PaddingLeft = UDim.new(0, 7)
			padding.Parent = box
			RegisterThemeHook(function(t)
				label.TextColor3 = t.Muted
				box.TextColor3 = t.Text
				box.PlaceholderColor3 = t.Muted
				box.BackgroundColor3 = t.Card
			end)
			box.FocusLost:Connect(function()
				local value = string.sub(box.Text, 1, 24)
				box.Text = value
				if onChange then onChange(value) end
			end)
		end

		function Module:AddPreview()
			local holder = Instance.new("Frame")
			holder.Name = "ESPPreviewHolder"
			holder.Size = UDim2.new(1, 0, 0, 150)
			holder.BackgroundColor3 = Theme.Card
			holder.BorderSizePixel = 0
			holder.Parent = SettingsFrame
			local corner = Instance.new("UICorner")
			corner.CornerRadius = UDim.new(0, 5)
			corner.Parent = holder
			local caption = Instance.new("TextLabel")
			caption.Size = UDim2.new(1, -12, 0, 20)
			caption.Position = UDim2.fromOffset(6, 3)
			caption.BackgroundTransparency = 1
			caption.Font = Enum.Font.GothamBold
			caption.TextSize = 11
			caption.Text = "ESP PREVIEW"
			caption.TextXAlignment = Enum.TextXAlignment.Left
			caption.TextColor3 = Theme.Muted
			caption.Parent = holder
			local sampleBox = Instance.new("Frame")
			sampleBox.Size = UDim2.fromOffset(62, 92)
			sampleBox.Position = UDim2.new(0.5, -31, 0, 34)
			sampleBox.BackgroundTransparency = 1
			sampleBox.BorderSizePixel = 0
			sampleBox.Parent = holder
			local sampleStroke = Instance.new("UIStroke")
			sampleStroke.Thickness = 1.5
			sampleStroke.Color = Theme.Primary
			sampleStroke.Parent = sampleBox
			local sampleName = Instance.new("TextLabel")
			sampleName.Size = UDim2.new(0, 150, 0, 16)
			sampleName.AnchorPoint = Vector2.new(0.5, 1)
			sampleName.Position = UDim2.new(0.5, 0, 0, -2)
			sampleName.BackgroundTransparency = 1
			sampleName.Font = Enum.Font.GothamBold
			sampleName.TextSize = 10
			sampleName.Text = "ExamplePlayer  100/100"
			sampleName.TextColor3 = Theme.Text
			sampleName.Parent = sampleBox
			local function previewLine(x1,y1,x2,y2)
				local line = Instance.new("Frame")
				local dx,dy=x2-x1,y2-y1
				line.AnchorPoint=Vector2.new(0.5,0.5)
				line.Position=UDim2.fromOffset((x1+x2)/2,(y1+y2)/2)
				line.Size=UDim2.fromOffset(math.sqrt(dx*dx+dy*dy),2)
				line.Rotation=math.deg(math.atan2(dy,dx))
				line.BorderSizePixel=0
				line.BackgroundColor3=Theme.Secondary
				line.Parent=sampleBox
			end
			previewLine(31,8,31,26); previewLine(31,26,17,43); previewLine(31,26,45,43)
			previewLine(17,43,17,65); previewLine(45,43,45,65); previewLine(31,26,31,55)
			previewLine(31,55,20,82); previewLine(31,55,42,82)
			RegisterThemeHook(function(t)
				holder.BackgroundColor3=t.Card
				caption.TextColor3=t.Muted
				sampleStroke.Color=t.Primary
				sampleName.TextColor3=t.Text
			end)
		end

		return Module
	end

	return Category
end

---------------------------------------------------------------------
-- КАТЕГОРИИ И МОДУЛИ
---------------------------------------------------------------------

local Combat = Library:CreateCategory("Combat", "PVP")
local Movement = Library:CreateCategory("Movement", "MOVE")
local Visuals = Library:CreateCategory("Visuals", "GFX")
local Misc = Library:CreateCategory("Misc", "UTIL")

local AimLock = Combat:CreateModule("AimLock", function(enabled)
	State.AimLockEnabled = enabled
end)
AimLock:AddCheckbox("Hold RMB", State.AimHoldRMB, function(val)
	State.AimHoldRMB = val
	if not val then State.AimRMBHeld = false end
end)
AimLock:AddCheckbox("Show FOV", State.AimShowFOV, function(val)
	State.AimShowFOV = val
end)
AimLock:AddSlider("FOV Radius", 40, 350, State.AimFOVRadius, function(val)
	State.AimFOVRadius = val
end)
AimLock:AddMode("Target Part", { "Head", "HumanoidRootPart", "UpperTorso" }, function(mode)
	State.AimTargetPart = mode
end)
AimLock:AddCheckbox("Wall Check", State.AimWallCheck, function(val)
	State.AimWallCheck = val
end)
AimLock:AddSlider("Smoothness", 0.05, 1, State.AimSmoothness, function(val)
	State.AimSmoothness = val
end)
AimLock:AddMode("Aim Style", { "Smooth", "Sharp" }, function(mode)
	State.AimMode = mode
end)

-- Rage Mode: aggressive camera targeting for testing in the creator's own place.
local RageModeMod = Combat:CreateModule("Rage Mode", function(enabled)
    State.RageModeEnabled = enabled
end)
RageModeMod:AddMode("Target Part", { "Head", "HumanoidRootPart", "UpperTorso" }, function(mode)
    State.AimTargetPart = mode
end)
RageModeMod:AddSlider("Target FOV", 40, 350, 350, function(value)
    State.AimFOVRadius = value
end)
RageModeMod:AddCheckbox("Visible targets only", true, function(value)
    State.AimWallCheck = value
end)


local AntiAimMod = Combat:CreateModule("Visual Anti-Aim", function(enabled)
	State.AntiAimEnabled = enabled
	if not enabled then applyVisualAntiAim() end
end)
AntiAimMod:AddMode("Pose", { "Look Down", "Look Up", "Tilt Left", "Tilt Right" }, function(mode)
	State.AntiAimMode = mode
end)
AntiAimMod:AddSlider("Angle", 10, 85, State.AntiAimPitch, function(value)
	State.AntiAimPitch = value
end)

local SpinBotMod = Combat:CreateModule("Visual SpinBot", function(enabled)
	State.SpinBotEnabled = enabled
	if not enabled then spinAngle = 0 end
end)
SpinBotMod:AddSlider("Spin speed", 30, 1440, State.SpinBotSpeed, function(value)
	State.SpinBotSpeed = value
end)
SpinBotMod:AddMode("Direction", { "Clockwise", "Counterclockwise" }, function(mode)
	State.SpinBotDirection = mode
end)

local ESPMod = Visuals:CreateModule("Player ESP", function(enabled)
	State.ESPEnabled = enabled
	if not enabled then
		for plr in pairs(ESPObjects) do clearESP(plr) end
	end
end)
ESPMod:AddCheckbox("2D Box", State.ESPBoxes, function(v) State.ESPBoxes = v end)
ESPMod:AddCheckbox("Skeleton", State.ESPSkeleton, function(v) State.ESPSkeleton = v end)
ESPMod:AddCheckbox("Player names", State.ESPNames, function(v) State.ESPNames = v end)
ESPMod:AddCheckbox("Health display", State.ESPHealth, function(v) State.ESPHealth = v end)
ESPMod:AddCheckbox("Distance", State.ESPDistance, function(v) State.ESPDistance = v end)
ESPMod:AddSlider("Max distance (studs)", 100, 5000, State.ESPMaxDistance, function(v) State.ESPMaxDistance = v end)
ESPMod:AddPreview()

local NightModeMod = Visuals:CreateModule("Night Mode", function(enabled)
	State.NightModeEnabled = enabled
	if enabled then
		Lighting.Brightness = 1
		Lighting.ClockTime = 0
		Lighting.GlobalShadows = false
		Lighting.Ambient = Color3.fromRGB(65, 65, 85)
	else
		Lighting.Brightness = savedLighting.Brightness
		Lighting.GlobalShadows = savedLighting.GlobalShadows
		Lighting.Ambient = savedLighting.Ambient
	end
end)

local FovChangerMod = Misc:CreateModule("FOV Changer", function(enabled)
	State.CustomFovEnabled = enabled
	if not enabled and Workspace.CurrentCamera then Workspace.CurrentCamera.FieldOfView = State.DefaultFOV end
end)
FovChangerMod:AddSlider("Field of View", 40, 120, State.CustomFOV, function(value)
	State.CustomFOV = value
end)

local CrosshairMod = Visuals:CreateModule("Crosshair", function(enabled)
	State.CrosshairEnabled = enabled
end)
CrosshairMod:AddSlider("Crosshair gap", 2, 24, State.CrosshairSize, function(v)
	State.CrosshairSize = v
end)

local SpeedMod = Movement:CreateModule("Speed", function(enabled)
	State.SpeedEnabled = enabled
	local hum = getHumanoid()
	if hum and not enabled then
		hum.WalkSpeed = State.DefaultWalkSpeed
	end
end)
SpeedMod:AddSlider("WalkSpeed", 16, 120, State.WalkSpeed, function(val)
	State.WalkSpeed = val
end)

local JumpMod = Movement:CreateModule("HighJump", function(enabled)
	State.HighJumpEnabled = enabled
	local hum = getHumanoid()
	if hum then
		hum.UseJumpPower = true
		if not enabled then
			hum.JumpPower = State.DefaultJumpPower
		end
	end
end)
JumpMod:AddSlider("JumpPower", 50, 200, State.JumpPower, function(val)
	State.JumpPower = val
end)

-- LARP_MOVEMENT_PACK_V1
-- Extra local movement controls for the player's own experience.
local MoveExtra = {
    Sprint = false,
    Crouch = false,
    Dash = false,
    DoubleJump = false,
    AirControl = false,
    LandingAssist = false,
    SprintSpeed = 24,
    CrouchSpeed = 8,
    DashPower = 62,
    AirControlPower = 0.35,
    DoubleJumpPower = 48,
}
local extraOriginal = {HipHeight = nil, WalkSpeed = 16, JumpPower = 50}
local function extraHumanoid()
    local character = LocalPlayer.Character
    return character and character:FindFirstChildOfClass("Humanoid")
end
local function extraRoot()
    local character = LocalPlayer.Character
    return character and character:FindFirstChild("HumanoidRootPart")
end

local SprintMod = Movement:CreateModule("Sprint", function(on)
    MoveExtra.Sprint = on
    if on then MoveExtra.Crouch = false end
end)
SprintMod:AddSlider("Sprint speed", 16, 32, MoveExtra.SprintSpeed, function(v)
    MoveExtra.SprintSpeed = v
end)
SprintMod:AddMode("Sprint key", {"LeftShift", "RightShift"}, function(v)
    MoveExtra.SprintKey = v == "LeftShift" and Enum.KeyCode.LeftShift or Enum.KeyCode.RightShift
end)
MoveExtra.SprintKey = Enum.KeyCode.LeftShift

local CrouchMod = Movement:CreateModule("Crouch", function(on)
    MoveExtra.Crouch = on
    if on then MoveExtra.Sprint = false end
    local hum = extraHumanoid()
    if hum and not on and extraOriginal.HipHeight then
        hum.HipHeight = extraOriginal.HipHeight
    end
end)
CrouchMod:AddSlider("Crouch speed", 4, 16, MoveExtra.CrouchSpeed, function(v)
    MoveExtra.CrouchSpeed = v
end)

local DashMod = Movement:CreateModule("Dash", function(on)
    MoveExtra.Dash = on
end)
DashMod:AddSlider("Dash power", 30, 100, MoveExtra.DashPower, function(v)
    MoveExtra.DashPower = v
end)
DashMod:AddMode("Dash key", {"Q", "E"}, function(v)
    MoveExtra.DashKey = v == "E" and Enum.KeyCode.E or Enum.KeyCode.Q
end)
MoveExtra.DashKey = Enum.KeyCode.Q

local DoubleJumpMod = Movement:CreateModule("Double Jump", function(on)
    MoveExtra.DoubleJump = on
end)
DoubleJumpMod:AddSlider("Extra jump power", 30, 80, MoveExtra.DoubleJumpPower, function(v)
    MoveExtra.DoubleJumpPower = v
end)

local AirControlMod = Movement:CreateModule("Air Control", function(on)
    MoveExtra.AirControl = on
end)
AirControlMod:AddSlider("Control strength", 0.05, 1, MoveExtra.AirControlPower, function(v)
    MoveExtra.AirControlPower = v
end)

local LandingMod = Movement:CreateModule("Landing Assist", function(on)
    MoveExtra.LandingAssist = on
end)

local canDoubleJump = false
local hasDoubleJumped = false
local lastDash = 0
local sprintHeld = false
local function bindExtraCharacter(character)
    local hum = character:WaitForChild("Humanoid", 5)
    if not hum then return end
    extraOriginal.HipHeight = hum.HipHeight
    extraOriginal.WalkSpeed = hum.WalkSpeed
    extraOriginal.JumpPower = hum.JumpPower
    canDoubleJump = false
    hasDoubleJumped = false
    hum.StateChanged:Connect(function(_, newState)
        if newState == Enum.HumanoidStateType.Landed or newState == Enum.HumanoidStateType.Running then
            canDoubleJump = true
            hasDoubleJumped = false
        elseif newState == Enum.HumanoidStateType.Freefall then
            canDoubleJump = true
        end
    end)
end
if LocalPlayer.Character then task.spawn(bindExtraCharacter, LocalPlayer.Character) end
LocalPlayer.CharacterAdded:Connect(bindExtraCharacter)

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == MoveExtra.SprintKey then sprintHeld = true end
    if MoveExtra.Dash and input.KeyCode == MoveExtra.DashKey and (os.clock() - lastDash) > 0.8 then
        local hum, root = extraHumanoid(), extraRoot()
        if hum and root then
            local camera = Workspace.CurrentCamera
            local direction = hum.MoveDirection
            if direction.Magnitude < 0.05 and camera then direction = camera.CFrame.LookVector end
            direction = Vector3.new(direction.X, 0, direction.Z)
            if direction.Magnitude > 0 then
                root.AssemblyLinearVelocity = Vector3.new(direction.Unit.X * MoveExtra.DashPower, root.AssemblyLinearVelocity.Y, direction.Unit.Z * MoveExtra.DashPower)
                lastDash = os.clock()
            end
        end
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.KeyCode == MoveExtra.SprintKey then sprintHeld = false end
end)

UserInputService.JumpRequest:Connect(function()
    if not MoveExtra.DoubleJump or not canDoubleJump or hasDoubleJumped then return end
    local hum, root = extraHumanoid(), extraRoot()
    if hum and root and hum.FloorMaterial == Enum.Material.Air then
        hasDoubleJumped = true
        canDoubleJump = false
        local current = root.AssemblyLinearVelocity
        root.AssemblyLinearVelocity = Vector3.new(current.X, MoveExtra.DoubleJumpPower, current.Z)
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

RunService.Heartbeat:Connect(function()
    local hum, root = extraHumanoid(), extraRoot()
    if not hum or not root then return end
    if not extraOriginal.HipHeight then extraOriginal.HipHeight = hum.HipHeight end

    if MoveExtra.Crouch then
        hum.WalkSpeed = MoveExtra.CrouchSpeed
        hum.HipHeight = math.max(0, extraOriginal.HipHeight - 1)
    elseif MoveExtra.Sprint and sprintHeld then
        hum.WalkSpeed = MoveExtra.SprintSpeed
        hum.HipHeight = extraOriginal.HipHeight
    elseif not State.SpeedEnabled then
        hum.WalkSpeed = extraOriginal.WalkSpeed
        hum.HipHeight = extraOriginal.HipHeight
    end
    if slowWalkOverride then
        hum.WalkSpeed = slowWalkOverride
    end

    if MoveExtra.AirControl and hum.FloorMaterial == Enum.Material.Air then
        local move = hum.MoveDirection
        if move.Magnitude > 0 then
            local velocity = root.AssemblyLinearVelocity
            local target = Vector3.new(move.X, 0, move.Z) * (MoveExtra.Sprint and MoveExtra.SprintSpeed or hum.WalkSpeed)
            local blend = math.clamp(MoveExtra.AirControlPower, 0, 1)
            root.AssemblyLinearVelocity = Vector3.new(
                velocity.X + (target.X - velocity.X) * blend * 0.08,
                velocity.Y,
                velocity.Z + (target.Z - velocity.Z) * blend * 0.08
            )
        end
    end

    if MoveExtra.LandingAssist and hum.FloorMaterial ~= Enum.Material.Air then
        local velocity = root.AssemblyLinearVelocity
        if velocity.Y < -45 then
            root.AssemblyLinearVelocity = Vector3.new(velocity.X, -12, velocity.Z)
        end
    end
end)


local FovMod = Visuals:CreateModule("CustomFOV", function(enabled)
	State.CustomFovEnabled = enabled
	local cam = Workspace.CurrentCamera
	if cam and not enabled then
		cam.FieldOfView = State.DefaultFOV
	end
end)
FovMod:AddSlider("FOV", 50, 120, State.CustomFOV, function(val)
	State.CustomFOV = val
end)

Visuals:CreateModule("Fullbright", function(enabled)
	State.FullbrightEnabled = enabled
	if enabled then
		Lighting.Brightness = 2
		Lighting.GlobalShadows = false
		Lighting.Ambient = Color3.fromRGB(180, 180, 180)
	else
		Lighting.Brightness = savedLighting.Brightness
		Lighting.GlobalShadows = savedLighting.GlobalShadows
		Lighting.Ambient = savedLighting.Ambient
	end
end)

local ArrayMod = Visuals:CreateModule("ArrayList", function(enabled)
	State.ArrayListEnabled = enabled
end)
-- Включаем ArrayList по умолчанию при старте
ArrayMod:AddCheckbox("Show Active", State.ArrayListEnabled, function(val)
	State.ArrayListEnabled = val
end)

local InterfaceMod = Visuals:CreateModule("Interface", function() end)
InterfaceMod:AddSlider("GUI Scale %", 70, 130, 100, function(value)
	State.GuiScale = value / 100
	MainScale.Scale = State.GuiScale
end)
InterfaceMod:AddTextInput("Watermark nickname", State.WatermarkName, function(value)
	if value == "" then value = LocalPlayer.Name end
	State.WatermarkName = value
end)

local ThemeMod = Visuals:CreateModule("ThemeSwitcher", function()
	-- Переключение темы по клику на модуль или в настройках режима
	local order = { "Violet", "Crimson" }
	local nextIdx = 1
	for i, name in ipairs(order) do
		if name == State.CurrentTheme then
			nextIdx = (i % #order) + 1
			break
		end
	end
	ApplyPreset(order[nextIdx])
end)
ThemeMod:AddMode("Preset", { "Violet", "Crimson" }, function(mode)
	ApplyPreset(mode)
end)


-- LARP_MISC_EXPANSION_V1
-- Реализуемые клиентские Misc-функции. Серверные данные этим кодом не подменяются.
local MiscState = {
    BunnyHop = false,
    BunnyHopAssist = true,
    BunnyHopSpeedGain = 2.5,
    BunnyHopMaxSpeed = 42,
    JumpBug = false,
    JumpBugBuffer = true,
    VelocityEnabled = false,
    StrafeMode = "Mouse",
    AutoStrafe = false,
    EdgeJump = false,
    LongJump = false,
    FastWalk = false,
    SlowWalk = false,
    CustomSkybox = false,
    Watermark = true,
    EventLogger = false,
    HitSound = false,
    CustomMenu = false,
    PresetManager = false,
    Clantag = "LARP",
    SkyboxId = "",
    HitSoundId = "rbxassetid://",
    FastSpeed = 24,
    SlowSpeed = 8,
    LongJumpPower = 62,
}
local miscOriginal = {
    WalkSpeed = 16,
    JumpPower = 50,
    Sky = nil,
    WatermarkVisible = Watermark.Visible,
}
local function miscHumanoid()
    local char = LocalPlayer.Character
    return char and char:FindFirstChildOfClass("Humanoid")
end
local function miscRoot()
    local char = LocalPlayer.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end
local function logMisc(message)
    if MiscState.EventLogger then
        print("[LARP Event] " .. tostring(message))
    end
end

-- Velocity indicator in Visuals
local VelocityLabel
local VelocityMod = Visuals:CreateModule("Velocity", function(enabled)
    MiscState.VelocityEnabled = enabled
    if not enabled and VelocityLabel then VelocityLabel.Visible = false end
end)
VelocityLabel = Instance.new("TextLabel")
VelocityLabel.Name = "LARP_Velocity"
VelocityLabel.AnchorPoint = Vector2.new(0.5, 0)
VelocityLabel.Position = UDim2.new(0.5, 0, 0, 42)
VelocityLabel.Size = UDim2.fromOffset(180, 24)
VelocityLabel.BackgroundColor3 = Theme.Surface
VelocityLabel.BackgroundTransparency = 0.15
VelocityLabel.BorderSizePixel = 0
VelocityLabel.Font = Enum.Font.GothamBold
VelocityLabel.TextSize = 13
VelocityLabel.TextColor3 = Theme.Text
VelocityLabel.Text = "0.0 studs/s"
VelocityLabel.Visible = false
VelocityLabel.Parent = ScreenGui
local VelocityCorner = Instance.new("UICorner")
VelocityCorner.CornerRadius = UDim.new(0, 5)
VelocityCorner.Parent = VelocityLabel
RegisterThemeHook(function(t)
    VelocityLabel.BackgroundColor3 = t.Surface
    VelocityLabel.TextColor3 = t.Text
end)
RunService.RenderStepped:Connect(function()
    if not VelocityLabel then return end
    VelocityLabel.Visible = MiscState.VelocityEnabled
    if MiscState.VelocityEnabled then
        local root = miscRoot()
        local velocity = root and root.AssemblyLinearVelocity or Vector3.zero
        local speed = Vector3.new(velocity.X, 0, velocity.Z).Magnitude
        VelocityLabel.Text = string.format("%.1f studs/s", speed)
    end
end)


local BunnyHopMod = Misc:CreateModule("Bunny Hop", function(on)
    MiscState.BunnyHop = on
    logMisc("Bunny Hop " .. (on and "enabled" or "disabled"))
end)
BunnyHopMod:AddCheckbox("Auto jump while moving", true, function(on)
    MiscState.BunnyHopAssist = on
end)
BunnyHopMod:AddSlider("Speed gain per jump", 0.5, 6, MiscState.BunnyHopSpeedGain, function(v)
    MiscState.BunnyHopSpeedGain = v
end)
BunnyHopMod:AddSlider("Maximum speed", 20, 60, MiscState.BunnyHopMaxSpeed, function(v)
    MiscState.BunnyHopMaxSpeed = v
end)

local AutoStrafeMod = Misc:CreateModule("Auto Strafe", function(on)
    MiscState.AutoStrafe = on
    logMisc("Auto Strafe " .. (on and "enabled" or "disabled"))
end)
AutoStrafeMod:AddMode("Strafe mode", {"Camera", "Mouse"}, function(mode)
    MiscState.StrafeMode = mode
end)

local EdgeJumpMod = Misc:CreateModule("Edge Jump", function(on)
    MiscState.EdgeJump = on
end)

local EdgeBugMod = Misc:CreateModule("Edge Bug", function(on)
    MiscState.EdgeBug = on
end)
EdgeBugMod:AddCheckbox("Edge landing assist", true, function(on)
    MiscState.EdgeBugAssist = on
end)

local JumpBugMod = Misc:CreateModule("Jump Bug", function(on)
    MiscState.JumpBug = on
end)
JumpBugMod:AddCheckbox("Buffer jump on landing", true, function(on)
    MiscState.JumpBugBuffer = on
end)

local LongJumpMod = Misc:CreateModule("Long Jump", function(on)
    MiscState.LongJump = on
end)
LongJumpMod:AddSlider("Jump power", 50, 90, MiscState.LongJumpPower, function(value)
    MiscState.LongJumpPower = value
end)

local FastWalkMod = Misc:CreateModule("Fast Walk", function(on)
    MiscState.FastWalk = on
    if on then
        MiscState.SlowWalk = false
        slowWalkOverride = nil
    end
    local hum = miscHumanoid()
    if hum and not on and not MiscState.SlowWalk then hum.WalkSpeed = miscOriginal.WalkSpeed end
end)
FastWalkMod:AddSlider("Speed", 16, 32, MiscState.FastSpeed, function(value)
    MiscState.FastSpeed = value
end)

local SlowWalkMod = Misc:CreateModule("Slow Walk", function(on)
    MiscState.SlowWalk = on
    if on then
        MiscState.FastWalk = false
        slowWalkOverride = MiscState.SlowSpeed
    else
        slowWalkOverride = nil
    end
    local hum = miscHumanoid()
    if hum and not on and not MiscState.FastWalk then hum.WalkSpeed = miscOriginal.WalkSpeed end
end)
SlowWalkMod:AddSlider("Speed", 4, 16, MiscState.SlowSpeed, function(value)
    MiscState.SlowSpeed = value
    if MiscState.SlowWalk then
        slowWalkOverride = value
    end
end)

local ClantagMod = Misc:CreateModule("Clantag Changer", function(on)
    MiscState.ClantagEnabled = on
    -- Roblox не предоставляет клиентскому скрипту API изменения настоящего клан-тега.
    -- Значение используется только в локальной подписи Watermark.
    logMisc("Local tag " .. (on and "enabled" or "disabled"))
end)
ClantagMod:AddTextInput("Local tag text", MiscState.Clantag, function(value)
    MiscState.Clantag = value
end)

local SkyboxMod = Misc:CreateModule("Custom Skybox", function(on)
    MiscState.CustomSkybox = on
    if not on then
        local sky = Lighting:FindFirstChildOfClass("Sky")
        if sky and MiscState.OriginalSky then
            for _, face in ipairs({"SkyboxBk","SkyboxDn","SkyboxFt","SkyboxLf","SkyboxRt","SkyboxUp"}) do
                sky[face] = MiscState.OriginalSky[face]
            end
        end
    end
end)
SkyboxMod:AddTextInput("Skybox asset ID", "", function(value)
    MiscState.SkyboxId = value
    local id = value:match("%d+")
    if MiscState.CustomSkybox and id then
        local sky = Lighting:FindFirstChildOfClass("Sky")
        if not sky then
            sky = Instance.new("Sky")
            sky.Name = "LARP_CustomSky"
            sky.Parent = Lighting
            MiscState.CreatedSky = true
        end
        if not MiscState.OriginalSky then
            MiscState.OriginalSky = {}
            for _, face in ipairs({"SkyboxBk","SkyboxDn","SkyboxFt","SkyboxLf","SkyboxRt","SkyboxUp"}) do
                MiscState.OriginalSky[face] = sky[face]
            end
        end
        local asset = "rbxassetid://" .. id
        for _, face in ipairs({"SkyboxBk","SkyboxDn","SkyboxFt","SkyboxLf","SkyboxRt","SkyboxUp"}) do sky[face] = asset end
    end
end)

-- Viewmodel depends on the weapon model hierarchy supplied by the game.
local CustomViewmodelMod = Misc:CreateModule("Custom Viewmodel", function(on)
    MiscState.CustomViewmodel = on
    logMisc("Custom Viewmodel requires a supported first-person weapon model")
end)
local NameStealerMod = Misc:CreateModule("Name Stealer", function(on)
    MiscState.NameStealer = on
    logMisc("Name Stealer is display-only; account identity is not changed")
end)
local ConfigMod = Misc:CreateModule("Config System", function(on)
    MiscState.ConfigSystem = on
    logMisc("Config UI enabled; persistent file storage is not available in standard Roblox LocalScripts")
end)
local StreamProofMod = Misc:CreateModule("Stream Proof", function(on)
    MiscState.StreamProof = on
    logMisc("Stream Proof cannot guarantee exclusion from capture or streaming software")
end)

local WatermarkMod = Misc:CreateModule("Watermark", function(on)
    MiscState.Watermark = on
    Watermark.Visible = on
end)
WatermarkMod:AddTextInput("Watermark label", State.WatermarkName, function(value)
    State.WatermarkName = value ~= "" and value or LocalPlayer.Name
    WmBrand.Text = MiscState.ClantagEnabled and MiscState.Clantag or "LARP"
end)

local KeybindListMod = Misc:CreateModule("Keybind List", function(on)
    MiscState.KeybindList = on
    if MiscState.KeybindFrame then MiscState.KeybindFrame.Visible = on end
end)
local keybindFrame = Instance.new("Frame")
keybindFrame.Name = "LARP_KeybindList"
keybindFrame.Position = UDim2.new(1, -190, 0, 60)
keybindFrame.Size = UDim2.fromOffset(172, 92)
keybindFrame.BackgroundColor3 = Theme.Surface
keybindFrame.BackgroundTransparency = 0.08
keybindFrame.BorderSizePixel = 0
keybindFrame.Visible = false
keybindFrame.Parent = ScreenGui
MiscState.KeybindFrame = keybindFrame
local keybindCorner = Instance.new("UICorner")
keybindCorner.CornerRadius = UDim.new(0, 6)
keybindCorner.Parent = keybindFrame
local keybindText = Instance.new("TextLabel")
keybindText.Size = UDim2.new(1, -12, 1, -10)
keybindText.Position = UDim2.fromOffset(6, 5)
keybindText.BackgroundTransparency = 1
keybindText.Font = Enum.Font.Gotham
keybindText.TextSize = 11
keybindText.TextXAlignment = Enum.TextXAlignment.Left
keybindText.TextYAlignment = Enum.TextYAlignment.Top
keybindText.TextColor3 = Theme.Text
keybindText.Text = "LARP Keybinds\nRightShift — Menu\nModule binds — set in UI"
keybindText.Parent = keybindFrame

local EventLoggerMod = Misc:CreateModule("Event Logger", function(on)
    MiscState.EventLogger = on
    logMisc("Event Logger " .. (on and "enabled" or "disabled"))
end)

local HitSoundMod = Misc:CreateModule("Hit Sound", function(on)
    MiscState.HitSound = on
    logMisc("Hit Sound toggle changed; connect to confirmed hit event")
end)
HitSoundMod:AddTextInput("Sound asset ID", "rbxassetid://", function(value)
    MiscState.HitSoundId = value
end)

local CustomMenuMod = Misc:CreateModule("Custom Menu", function(on)
    MiscState.CustomMenu = on
    MainContainer.BackgroundTransparency = on and 0.08 or 0
    MainStroke.Transparency = on and 0.25 or 0
end)
CustomMenuMod:AddMode("Menu theme", {"Violet", "Cyber", "Crimson"}, function(mode)
    ApplyPreset(mode)
end)

local PresetManagerMod = Misc:CreateModule("Preset Manager", function(on)
    MiscState.PresetManager = on
    logMisc("Preset Manager uses built-in visual themes")
end)
PresetManagerMod:AddMode("Load preset", {"Violet", "Cyber", "Crimson"}, function(mode)
    ApplyPreset(mode)
    State.CurrentTheme = mode
end)

-- Movement helpers: bhop momentum, edge jump and landing jump buffer.
local wasGrounded = true
local jumpWasHeld = false
local lastJumpAt = 0
local bhopSpeedBonus = 0
local lastJumpBugAt = 0
local function horizontalVelocity(root)
    local v = root.AssemblyLinearVelocity
    return Vector3.new(v.X, 0, v.Z)
end
local function applyJump(root, hum, bonus)
    local velocity = root.AssemblyLinearVelocity
    local direction = hum.MoveDirection
    local horizontal = Vector3.new(velocity.X, 0, velocity.Z)
    if direction.Magnitude > 0.05 and bonus and bonus > 0 then
        horizontal = horizontal + direction.Unit * bonus
        local cap = MiscState.BunnyHopMaxSpeed
        if horizontal.Magnitude > cap then horizontal = horizontal.Unit * cap end
    end
    root.AssemblyLinearVelocity = Vector3.new(horizontal.X, math.max(velocity.Y, hum.JumpPower), horizontal.Z)
    hum:ChangeState(Enum.HumanoidStateType.Jumping)
end

RunService.Heartbeat:Connect(function(dt)
    local hum = miscHumanoid()
    local root = miscRoot()
    if not hum or not root then
        wasGrounded = true
        jumpWasHeld = false
        bhopSpeedBonus = 0
        return
    end

    if MiscState.FastWalk then
        hum.WalkSpeed = MiscState.FastSpeed
    elseif MiscState.SlowWalk then
        hum.WalkSpeed = MiscState.SlowSpeed
    elseif not State.SpeedEnabled then
        hum.WalkSpeed = miscOriginal.WalkSpeed
    end

    local grounded = hum.FloorMaterial ~= Enum.Material.Air
    local moving = hum.MoveDirection.Magnitude > 0.05
    local jumpHeld = UserInputService:IsKeyDown(Enum.KeyCode.Space)

    -- Bunny Hop: auto-jump on landing and accumulate horizontal momentum per jump.
    if MiscState.BunnyHop and MiscState.BunnyHopAssist and moving and jumpHeld and grounded and not wasGrounded then
        bhopSpeedBonus = math.min(bhopSpeedBonus + MiscState.BunnyHopSpeedGain, MiscState.BunnyHopMaxSpeed - miscOriginal.WalkSpeed)
        applyJump(root, hum, bhopSpeedBonus)
    elseif not MiscState.BunnyHop then
        bhopSpeedBonus = 0
    end

    -- Edge Jump: when ground support is lost while the jump key is held,
    -- apply a normal jump impulse immediately rather than setting Jump while airborne.
    if MiscState.EdgeJump and wasGrounded and not grounded and moving and jumpHeld then
        applyJump(root, hum, 0)
    end

    -- Edge Bug: detect a near-edge landing (center supported, outer probes unsupported)
    -- and soften the final downward velocity in this local character controller.
    if MiscState.EdgeBug and MiscState.EdgeBugAssist and not grounded and root.AssemblyLinearVelocity.Y < -2 then
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances = {LocalPlayer.Character}
        local origin = root.Position
        local down = Vector3.new(0, -3.8, 0)
        local centerHit = Workspace:Raycast(origin, down, params)
        if centerHit then
            local right = root.CFrame.RightVector * 1.35
            local forward = root.CFrame.LookVector * 1.35
            local probes = {
                Workspace:Raycast(origin + right, down, params),
                Workspace:Raycast(origin - right, down, params),
                Workspace:Raycast(origin + forward, down, params),
                Workspace:Raycast(origin - forward, down, params),
            }
            local supported = 0
            for _, hit in ipairs(probes) do
                if hit then supported += 1 end
            end
            if supported > 0 and supported < 4 and (origin - centerHit.Position).Magnitude < 3.8 then
                local velocity = root.AssemblyLinearVelocity
                root.AssemblyLinearVelocity = Vector3.new(velocity.X, math.max(velocity.Y, -1), velocity.Z)
            end
        end
    end

    -- Jump Bug: buffer a jump shortly before landing while descending.
    if MiscState.JumpBug and MiscState.JumpBugBuffer and moving and jumpHeld and not grounded
        and root.AssemblyLinearVelocity.Y < -1 and (os.clock() - lastJumpBugAt) > 0.18 then
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances = {LocalPlayer.Character}
        local hit = Workspace:Raycast(root.Position, Vector3.new(0, -4.0, 0), params)
        if hit then
            lastJumpBugAt = os.clock()
            applyJump(root, hum, 0)
        end
    end

    if MiscState.AutoStrafe and not grounded and moving then
        local camera = Workspace.CurrentCamera
        if camera then
            local side = UserInputService:GetMouseDelta().X
            if math.abs(side) > 0.1 then
                hum:Move(camera.CFrame.RightVector * math.sign(side), false)
            end
        end
    end

    if MiscState.LongJump and jumpHeld and grounded and moving and (os.clock() - lastJumpAt) > 0.35 then
        hum.UseJumpPower = true
        hum.JumpPower = MiscState.LongJumpPower
        applyJump(root, hum, 0)
        lastJumpAt = os.clock()
    elseif not MiscState.LongJump and hum.JumpPower == MiscState.LongJumpPower then
        hum.JumpPower = State.HighJumpEnabled and State.JumpPower or miscOriginal.JumpPower
    end
    wasGrounded = grounded
    jumpWasHeld = jumpHeld
end)

LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.5)
    local hum = miscHumanoid()
    if hum then
        miscOriginal.WalkSpeed = hum.WalkSpeed
        miscOriginal.JumpPower = hum.JumpPower
    end
end)

if MiscState.ClantagEnabled then
    WmBrand.Text = MiscState.Clantag
end
