-- HAJA HUB V10.1 FINAL EXPORT

📂 [SERVICE: kyaruishere]
========================================

-- Path: Workspace.kyaruishere.Health
-- [Haja Hub] Decompile Failed after 50 attempts: Workspace.kyaruishere.Health
--------------------
📂 [SERVICE: StarterPlayerScripts]
========================================

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:09:20
-- Luau version 6, Types version 3
-- Time taken: 0.001570 seconds

local module_upvr = {}
module_upvr.__index = module_upvr
function module_upvr.new() -- Line 12
	--[[ Upvalues[1]:
		[1]: module_upvr (readonly)
	]]
	local setmetatable_result1 = setmetatable({}, module_upvr)
	setmetatable_result1.cameras = require(script:WaitForChild("CameraModule"))
	setmetatable_result1.controls = require(script:WaitForChild("ControlModule"))
	return setmetatable_result1
end
function module_upvr.GetCameras(arg1) -- Line 19
	return arg1.cameras
end
function module_upvr.GetControls(arg1) -- Line 23
	return arg1.controls
end
function module_upvr.GetClickToMoveController(arg1) -- Line 27
	return arg1.controls:GetClickToMoveController()
end
return module_upvr.new()
--------------------
📂 [SERVICE: CameraModule]
========================================

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.CameraModule.CameraUtils
KONSTANTERROR: After: K:0: attempt to index nil with 'debug_name'
K
K
K
K
K
K
K

--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.CameraModule.TransparencyController
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:09:22
-- Luau version 6, Types version 3
-- Time taken: 0.018118 seconds

local tbl_2_upvr = {"BasePart", "Decal", "Beam", "ParticleEmitter", "Trail", "Fire", "Smoke", "Sparkles", "Explosion"}
local pcall_result1, pcall_result2 = pcall(function() -- Line 27
	return UserSettings():IsUserFeatureEnabled("UserHideCharacterParticlesInFirstPerson")
end)
local module_upvr = {}
module_upvr.__index = module_upvr
function module_upvr.new() -- Line 38
	--[[ Upvalues[1]:
		[1]: module_upvr (readonly)
	]]
	local setmetatable_result1 = setmetatable({}, module_upvr)
	setmetatable_result1.transparencyDirty = false
	setmetatable_result1.enabled = false
	setmetatable_result1.lastTransparency = nil
	setmetatable_result1.descendantAddedConn = nil
	setmetatable_result1.descendantRemovingConn = nil
	setmetatable_result1.toolDescendantAddedConns = {}
	setmetatable_result1.toolDescendantRemovingConns = {}
	setmetatable_result1.cachedParts = {}
	return setmetatable_result1
end
function module_upvr.HasToolAncestor(arg1, arg2) -- Line 54
	if arg2.Parent == nil then
		return false
	end
	assert(arg2.Parent, "")
	local children = arg2.Parent:IsA("Tool")
	if not children then
		children = arg1:HasToolAncestor(arg2.Parent)
	end
	return children
end
local var8_upvw = pcall_result1 and pcall_result2
function module_upvr.IsValidPartToModify(arg1, arg2) -- Line 60
	--[[ Upvalues[2]:
		[1]: var8_upvw (read and write)
		[2]: tbl_2_upvr (readonly)
	]]
	if var8_upvw then
		for i, v in tbl_2_upvr do
			if arg2:IsA(v) then
				return not arg1:HasToolAncestor(arg2)
			end
		end
	elseif arg2:IsA("BasePart") or arg2:IsA("Decal") then
		i = arg2
		return not arg1:HasToolAncestor(i)
	end
	return false
end
function module_upvr.CachePartsRecursive(arg1, arg2) -- Line 76
	if arg2 then
		if arg1:IsValidPartToModify(arg2) then
			arg1.cachedParts[arg2] = true
			arg1.transparencyDirty = true
		end
		for _, v_2 in pairs(arg2:GetChildren()) do
			arg1:CachePartsRecursive(v_2)
		end
	end
end
function module_upvr.TeardownTransparency(arg1) -- Line 88
	for i_3, _ in pairs(arg1.cachedParts) do
		i_3.LocalTransparencyModifier = 0
	end
	arg1.cachedParts = {}
	arg1.transparencyDirty = true
	arg1.lastTransparency = nil
	if arg1.descendantAddedConn then
		arg1.descendantAddedConn:disconnect()
		arg1.descendantAddedConn = nil
	end
	if arg1.descendantRemovingConn then
		arg1.descendantRemovingConn:disconnect()
		arg1.descendantRemovingConn = nil
	end
	for i_4, v_4 in pairs(arg1.toolDescendantAddedConns) do
		v_4:Disconnect()
		arg1.toolDescendantAddedConns[i_4] = nil
	end
	for i_5, v_5 in pairs(arg1.toolDescendantRemovingConns) do
		v_5:Disconnect()
		arg1.toolDescendantRemovingConns[i_5] = nil
	end
end
function module_upvr.SetupTransparency(arg1, arg2) -- Line 114
	arg1:TeardownTransparency()
	if arg1.descendantAddedConn then
		arg1.descendantAddedConn:disconnect()
	end
	arg1.descendantAddedConn = arg2.DescendantAdded:Connect(function(arg1_2) -- Line 118
		--[[ Upvalues[2]:
			[1]: arg1 (readonly)
			[2]: arg2 (readonly)
		]]
		if arg1:IsValidPartToModify(arg1_2) then
			arg1.cachedParts[arg1_2] = true
			arg1.transparencyDirty = true
		elseif arg1_2:IsA("Tool") then
			if arg1.toolDescendantAddedConns[arg1_2] then
				arg1.toolDescendantAddedConns[arg1_2]:Disconnect()
			end
			arg1.toolDescendantAddedConns[arg1_2] = arg1_2.DescendantAdded:Connect(function(arg1_3) -- Line 126
				--[[ Upvalues[1]:
					[1]: arg1 (copied, readonly)
				]]
				arg1.cachedParts[arg1_3] = nil
				if arg1_3:IsA("BasePart") or arg1_3:IsA("Decal") then
					arg1_3.LocalTransparencyModifier = 0
				end
			end)
			if arg1.toolDescendantRemovingConns[arg1_2] then
				arg1.toolDescendantRemovingConns[arg1_2]:disconnect()
			end
			arg1.toolDescendantRemovingConns[arg1_2] = arg1_2.DescendantRemoving:Connect(function(arg1_4) -- Line 134
				--[[ Upvalues[2]:
					[1]: arg2 (copied, readonly)
					[2]: arg1 (copied, readonly)
				]]
				wait()
				if arg2 and arg1_4 and arg1_4:IsDescendantOf(arg2) and arg1:IsValidPartToModify(arg1_4) then
					arg1.cachedParts[arg1_4] = true
					arg1.transparencyDirty = true
				end
			end)
		end
	end)
	if arg1.descendantRemovingConn then
		arg1.descendantRemovingConn:disconnect()
	end
	arg1.descendantRemovingConn = arg2.DescendantRemoving:connect(function(arg1_5) -- Line 146
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		if arg1.cachedParts[arg1_5] then
			arg1.cachedParts[arg1_5] = nil
			arg1_5.LocalTransparencyModifier = 0
		end
	end)
	arg1:CachePartsRecursive(arg2)
end
function module_upvr.Enable(arg1, arg2) -- Line 157
	if arg1.enabled ~= arg2 then
		arg1.enabled = arg2
	end
end
function module_upvr.SetSubject(arg1, arg2) -- Line 163
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	if arg2 and arg2:IsA("Humanoid") then
		local var35
	end
	if arg2 and arg2:IsA("VehicleSeat") and arg2.Occupant then
		var35 = arg2.Occupant.Parent
		local var36 = var35
	end
	if var36 then
		arg1:SetupTransparency(var36)
	else
		arg1:TeardownTransparency()
	end
end
local module_upvr_2 = require(script.Parent:WaitForChild("CameraUtils"))
local VRService_upvr = game:GetService("VRService")
function module_upvr.Update(arg1, arg2) -- Line 178
	--[[ Upvalues[2]:
		[1]: module_upvr_2 (readonly)
		[2]: VRService_upvr (readonly)
	]]
	local CurrentCamera_2 = workspace.CurrentCamera
	if CurrentCamera_2 then
		local var56
		if arg1.enabled then
			var56 = CurrentCamera_2.Focus.p - CurrentCamera_2.CoordinateFrame.p
			local magnitude_2 = var56.magnitude
			local function INLINED_2() -- Internal function, doesn't exist in bytecode
				var56 = 1 - (magnitude_2 - 0.5) / 1.5
				return var56
			end
			if magnitude_2 >= 2 or not INLINED_2() then
				var56 = 0
			end
			if var56 < 0.5 then
				var56 = 0
			end
			if arg1.lastTransparency and var56 < 1 and arg1.lastTransparency < 0.95 then
				local var58 = 2.8 * arg2
				var56 = arg1.lastTransparency + math.clamp(var56 - arg1.lastTransparency, -var58, var58)
			else
				arg1.transparencyDirty = true
			end
			var56 = math.clamp(module_upvr_2.Round(var56, 2), 0, 1)
			if arg1.transparencyDirty or arg1.lastTransparency ~= var56 then
				for i_6, _ in pairs(arg1.cachedParts) do
					if VRService_upvr.VREnabled and VRService_upvr.AvatarGestures then
						if i_6.Parent:IsA("Accessory") and ({
							[Enum.AccessoryType.Hat] = true;
							[Enum.AccessoryType.Hair] = true;
							[Enum.AccessoryType.Face] = true;
							[Enum.AccessoryType.Eyebrow] = true;
							[Enum.AccessoryType.Eyelash] = true;
						})[i_6.Parent.AccessoryType] or i_6.Name == "Head" then
							i_6.LocalTransparencyModifier = var56
						else
							i_6.LocalTransparencyModifier = 0
						end
					else
						i_6.LocalTransparencyModifier = var56
					end
				end
				arg1.transparencyDirty = false
				arg1.lastTransparency = var56
			end
		end
	end
end
return module_upvr
--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.CameraModule.MouseLockController
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:09:23
-- Luau version 6, Types version 3
-- Time taken: 0.014022 seconds

local Players_upvr = game:GetService("Players")
local ContextActionService_upvr = game:GetService("ContextActionService")
local UserInputService_upvr = game:GetService("UserInputService")
local GameSettings_upvr = UserSettings().GameSettings
local module_upvr_2 = require(script.Parent:WaitForChild("CameraUtils"))
local module_upvr = {}
module_upvr.__index = module_upvr
function module_upvr.new() -- Line 33
	--[[ Upvalues[4]:
		[1]: module_upvr (readonly)
		[2]: GameSettings_upvr (readonly)
		[3]: Players_upvr (readonly)
		[4]: UserInputService_upvr (readonly)
	]]
	local setmetatable_result1_upvr = setmetatable({}, module_upvr)
	setmetatable_result1_upvr.isMouseLocked = false
	setmetatable_result1_upvr.savedMouseCursor = nil
	setmetatable_result1_upvr.boundKeys = {Enum.KeyCode.LeftShift, Enum.KeyCode.RightShift}
	setmetatable_result1_upvr.mouseLockToggledEvent = Instance.new("BindableEvent")
	local BoundKeys = script:FindFirstChild("BoundKeys")
	if not BoundKeys or not BoundKeys:IsA("StringValue") then
		if BoundKeys then
			BoundKeys:Destroy()
		end
		local StringValue = Instance.new("StringValue")
		assert(StringValue, "")
		StringValue.Name = "BoundKeys"
		StringValue.Value = "LeftShift,RightShift"
		StringValue.Parent = script
	end
	if StringValue then
		StringValue.Changed:Connect(function(arg1) -- Line 58
			--[[ Upvalues[1]:
				[1]: setmetatable_result1_upvr (readonly)
			]]
			setmetatable_result1_upvr:OnBoundKeysObjectChanged(arg1)
		end)
		setmetatable_result1_upvr:OnBoundKeysObjectChanged(StringValue.Value)
	end
	GameSettings_upvr.Changed:Connect(function(arg1) -- Line 65
		--[[ Upvalues[1]:
			[1]: setmetatable_result1_upvr (readonly)
		]]
		if arg1 == "ControlMode" or arg1 == "ComputerMovementMode" then
			setmetatable_result1_upvr:UpdateMouseLockAvailability()
		end
	end)
	Players_upvr.LocalPlayer:GetPropertyChangedSignal("DevEnableMouseLock"):Connect(function() -- Line 72
		--[[ Upvalues[1]:
			[1]: setmetatable_result1_upvr (readonly)
		]]
		setmetatable_result1_upvr:UpdateMouseLockAvailability()
	end)
	Players_upvr.LocalPlayer:GetPropertyChangedSignal("DevComputerMovementMode"):Connect(function() -- Line 77
		--[[ Upvalues[1]:
			[1]: setmetatable_result1_upvr (readonly)
		]]
		setmetatable_result1_upvr:UpdateMouseLockAvailability()
	end)
	UserInputService_upvr:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- Line 81
		--[[ Upvalues[1]:
			[1]: setmetatable_result1_upvr (readonly)
		]]
		setmetatable_result1_upvr:UpdateMouseLockAvailability()
	end)
	setmetatable_result1_upvr:UpdateMouseLockAvailability()
	return setmetatable_result1_upvr
end
function module_upvr.GetIsMouseLocked(arg1) -- Line 90
	return arg1.isMouseLocked
end
function module_upvr.GetBindableToggleEvent(arg1) -- Line 94
	return arg1.mouseLockToggledEvent.Event
end
function module_upvr.GetMouseLockOffset(arg1) -- Line 98
	return Vector3.new(1.75, 0, 0)
end
function module_upvr.UpdateMouseLockAvailability(arg1) -- Line 102
	--[[ Upvalues[3]:
		[1]: Players_upvr (readonly)
		[2]: GameSettings_upvr (readonly)
		[3]: UserInputService_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 36 start (CF ANALYSIS FAILED)
	if Players_upvr.LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable then
	else
	end
	if GameSettings_upvr.ControlMode ~= Enum.ControlMode.MouseLockSwitch then
		-- KONSTANTWARNING: GOTO [25] #17
	end
	-- KONSTANTERROR: [0] 1. Error Block 36 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [24] 16. Error Block 39 start (CF ANALYSIS FAILED)
	if GameSettings_upvr.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove then
		-- KONSTANTWARNING: GOTO [34] #23
	end
	-- KONSTANTERROR: [24] 16. Error Block 39 end (CF ANALYSIS FAILED)
end
function module_upvr.OnBoundKeysObjectChanged(arg1, arg2) -- Line 115
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	arg1.boundKeys = {}
	local _, _, _ = string.gmatch(arg2, "[^%s,]+")
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [10] 8. Error Block 2 start (CF ANALYSIS FAILED)
	local _, pairs_result2, _ = pairs(Enum.KeyCode:GetEnumItems())
	-- KONSTANTERROR: [10] 8. Error Block 2 end (CF ANALYSIS FAILED)
end
function module_upvr.OnMouseLockToggled(arg1) -- Line 130
	--[[ Upvalues[1]:
		[1]: module_upvr_2 (readonly)
	]]
	arg1.isMouseLocked = not arg1.isMouseLocked
	if arg1.isMouseLocked then
		local CursorImage = script:FindFirstChild("CursorImage")
		if CursorImage and CursorImage:IsA("StringValue") and CursorImage.Value then
			module_upvr_2.setMouseIconOverride(CursorImage.Value)
		else
			if CursorImage then
				CursorImage:Destroy()
			end
			local StringValue_2 = Instance.new("StringValue")
			assert(StringValue_2, "")
			StringValue_2.Name = "CursorImage"
			StringValue_2.Value = "rbxasset://textures/MouseLockedCursor.png"
			StringValue_2.Parent = script
			module_upvr_2.setMouseIconOverride("rbxasset://textures/MouseLockedCursor.png")
		end
	else
		module_upvr_2.restoreMouseIcon()
	end
	arg1.mouseLockToggledEvent:Fire()
end
function module_upvr.DoMouseLockSwitch(arg1, arg2, arg3, arg4) -- Line 155
	if arg3 == Enum.UserInputState.Begin then
		arg1:OnMouseLockToggled()
		return Enum.ContextActionResult.Sink
	end
	return Enum.ContextActionResult.Pass
end
local Value_upvr = Enum.ContextActionPriority.Medium.Value
function module_upvr.BindContextActions(arg1) -- Line 163
	--[[ Upvalues[2]:
		[1]: ContextActionService_upvr (readonly)
		[2]: Value_upvr (readonly)
	]]
	ContextActionService_upvr:BindActionAtPriority("MouseLockSwitchAction", function(arg1_2, arg2, arg3) -- Line 164
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		return arg1:DoMouseLockSwitch(arg1_2, arg2, arg3)
	end, false, Value_upvr, unpack(arg1.boundKeys))
end
function module_upvr.UnbindContextActions(arg1) -- Line 169
	--[[ Upvalues[1]:
		[1]: ContextActionService_upvr (readonly)
	]]
	ContextActionService_upvr:UnbindAction("MouseLockSwitchAction")
end
function module_upvr.IsMouseLocked(arg1) -- Line 173
	local enabled = arg1.enabled
	if enabled then
		enabled = arg1.isMouseLocked
	end
	return enabled
end
local any_getUserFlag_result1_upvr = require(script.Parent.Parent:WaitForChild("CommonUtils"):WaitForChild("FlagUtil")).getUserFlag("UserFixStuckShiftLock")
function module_upvr.EnableMouseLock(arg1, arg2) -- Line 177
	--[[ Upvalues[2]:
		[1]: module_upvr_2 (readonly)
		[2]: any_getUserFlag_result1_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [22] 16. Error Block 5 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [22] 16. Error Block 5 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [34] 24. Error Block 12 start (CF ANALYSIS FAILED)
	if arg1.isMouseLocked then
		arg1.mouseLockToggledEvent:Fire()
	end
	arg1.isMouseLocked = false
	-- KONSTANTERROR: [34] 24. Error Block 12 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [45] 31. Error Block 10 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [45] 31. Error Block 10 end (CF ANALYSIS FAILED)
end
return module_upvr
--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.CameraModule.Poppercam
KONSTANTERROR: After: K:0: attempt to index nil with 'debug_name'
K
K
K
K
K
K
K

--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.CameraModule.Invisicam
KONSTANTERROR: After: K:0: attempt to index nil with 'debug_name'
K
K
K
K
K
K
K

--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.CameraModule.LegacyCamera
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:09:24
-- Luau version 6, Types version 3
-- Time taken: 0.002815 seconds

local module_upvr = require(script.Parent:WaitForChild("BaseCamera"))
local setmetatable_result1_2_upvr = setmetatable({}, module_upvr)
setmetatable_result1_2_upvr.__index = setmetatable_result1_2_upvr
function setmetatable_result1_2_upvr.new() -- Line 21
	--[[ Upvalues[2]:
		[1]: module_upvr (readonly)
		[2]: setmetatable_result1_2_upvr (readonly)
	]]
	local setmetatable_result1 = setmetatable(module_upvr.new(), setmetatable_result1_2_upvr)
	setmetatable_result1.cameraType = Enum.CameraType.Fixed
	setmetatable_result1.lastUpdate = tick()
	setmetatable_result1.lastDistanceToSubject = nil
	return setmetatable_result1
end
function setmetatable_result1_2_upvr.GetModuleName(arg1) -- Line 31
	return "LegacyCamera"
end
function setmetatable_result1_2_upvr.SetCameraToSubjectDistance(arg1, arg2) -- Line 36
	--[[ Upvalues[1]:
		[1]: module_upvr (readonly)
	]]
	return module_upvr.SetCameraToSubjectDistance(arg1, arg2)
end
local Players_upvr = game:GetService("Players")
local module_upvr_2 = require(script.Parent:WaitForChild("CameraInput"))
function setmetatable_result1_2_upvr.Update(arg1, arg2) -- Line 40
	--[[ Upvalues[2]:
		[1]: Players_upvr (readonly)
		[2]: module_upvr_2 (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [3] 3. Error Block 2 start (CF ANALYSIS FAILED)
	do
		return nil, nil
	end
	-- KONSTANTERROR: [3] 3. Error Block 2 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [6] 6. Error Block 3 start (CF ANALYSIS FAILED)
	local CurrentCamera = workspace.CurrentCamera
	-- KONSTANTERROR: [6] 6. Error Block 3 end (CF ANALYSIS FAILED)
end
return setmetatable_result1_2_upvr
--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.CameraModule.BaseCamera
KONSTANTERROR: After: K:0: attempt to index nil with 'debug_name'
K
K
K
K
K
K
K

--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.CameraModule.CameraInput
KONSTANTERROR: After: K:0: attempt to index nil with 'debug_name'
K
K
K
K
K
K
K

--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.CameraModule.VRCamera
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:09:25
-- Luau version 6, Types version 3
-- Time taken: 0.038182 seconds

local Players_upvr = game:GetService("Players")
local VRService_upvr = game:GetService("VRService")
local module_upvr = require(script.Parent:WaitForChild("VRBaseCamera"))
local setmetatable_result1_upvr = setmetatable({}, module_upvr)
setmetatable_result1_upvr.__index = setmetatable_result1_upvr
function setmetatable_result1_upvr.new() -- Line 28
	--[[ Upvalues[3]:
		[1]: module_upvr (readonly)
		[2]: setmetatable_result1_upvr (readonly)
		[3]: Players_upvr (readonly)
	]]
	local setmetatable_result1 = setmetatable(module_upvr.new(), setmetatable_result1_upvr)
	setmetatable_result1.lastUpdate = tick()
	setmetatable_result1.focusOffset = CFrame.new()
	setmetatable_result1:Reset()
	setmetatable_result1.controlModule = require(Players_upvr.LocalPlayer:WaitForChild("PlayerScripts").PlayerModule:WaitForChild("ControlModule"))
	setmetatable_result1.savedAutoRotate = true
	return setmetatable_result1
end
function setmetatable_result1_upvr.Reset(arg1) -- Line 41
	--[[ Upvalues[1]:
		[1]: module_upvr (readonly)
	]]
	arg1.needsReset = true
	arg1.needsBlackout = true
	arg1.motionDetTime = 0
	arg1.blackOutTimer = 0
	arg1.lastCameraResetPosition = nil
	module_upvr.Reset(arg1)
end
function setmetatable_result1_upvr.Update(arg1, arg2) -- Line 50
	--[[ Upvalues[2]:
		[1]: Players_upvr (readonly)
		[2]: VRService_upvr (readonly)
	]]
	local LocalPlayer = Players_upvr.LocalPlayer
	if arg1.lastUpdate == nil or 1 < arg2 then
		arg1.lastCameraTransform = nil
	end
	arg1:UpdateFadeFromBlack(arg2)
	arg1:UpdateEdgeBlur(LocalPlayer, arg2)
	local any_GetSubjectPosition_result1 = arg1:GetSubjectPosition()
	if arg1.needsBlackout then
		arg1:StartFadeFromBlack()
		arg1.blackOutTimer += math.clamp(arg2, 0.0001, 0.1)
		if 0.1 < arg1.blackOutTimer and game:IsLoaded() then
			arg1.needsBlackout = false
			arg1.needsReset = true
			local var23
		end
	end
	if any_GetSubjectPosition_result1 and LocalPlayer and workspace.CurrentCamera then
		local any_GetVRFocus_result1_3 = arg1:GetVRFocus(any_GetSubjectPosition_result1, arg2)
		if arg1:IsInFirstPerson() then
			if VRService_upvr.AvatarGestures then
				local any_UpdateImmersionCamera_result1_2, any_UpdateImmersionCamera_result2 = arg1:UpdateImmersionCamera(arg2, var23, any_GetVRFocus_result1_3, arg1.lastSubjectPosition, any_GetSubjectPosition_result1)
				var23 = any_UpdateImmersionCamera_result1_2
				any_GetVRFocus_result1_3 = any_UpdateImmersionCamera_result2
				local var27 = any_GetVRFocus_result1_3
			else
				-- KONSTANTERROR: Expression was reused, decompilation is incorrect
				local any_UpdateFirstPersonTransform_result1, any_UpdateFirstPersonTransform_result2 = arg1:UpdateFirstPersonTransform(arg2, var23, var27, arg1.lastSubjectPosition, any_GetSubjectPosition_result1)
				var23 = any_UpdateFirstPersonTransform_result1
				var27 = any_UpdateFirstPersonTransform_result2
			end
		elseif VRService_upvr.ThirdPersonFollowCamEnabled then
			-- KONSTANTERROR: Expression was reused, decompilation is incorrect
			local any_UpdateThirdPersonFollowTransform_result1_2, any_UpdateThirdPersonFollowTransform_result2 = arg1:UpdateThirdPersonFollowTransform(arg2, var23, var27, arg1.lastSubjectPosition, any_GetSubjectPosition_result1)
			var23 = any_UpdateThirdPersonFollowTransform_result1_2
			var27 = any_UpdateThirdPersonFollowTransform_result2
		else
			-- KONSTANTERROR: Expression was reused, decompilation is incorrect
			local any_UpdateThirdPersonComfortTransform_result1_2, any_UpdateThirdPersonComfortTransform_result2_2 = arg1:UpdateThirdPersonComfortTransform(arg2, var23, var27, arg1.lastSubjectPosition, any_GetSubjectPosition_result1)
			var23 = any_UpdateThirdPersonComfortTransform_result1_2
			var27 = any_UpdateThirdPersonComfortTransform_result2_2
		end
		arg1.lastCameraTransform = var23
		arg1.lastCameraFocus = var27
	end
	arg1.lastUpdate = tick()
	return var23, var27
end
function setmetatable_result1_upvr.GetAvatarFeetWorldYValue(arg1) -- Line 112
	local CameraSubject = workspace.CurrentCamera.CameraSubject
	if not CameraSubject then
		return nil
	end
	if CameraSubject:IsA("Humanoid") and CameraSubject.RootPart then
		local RootPart = CameraSubject.RootPart
		return RootPart.Position.Y - RootPart.Size.Y / 2 - CameraSubject.HipHeight
	end
	return nil
end
function setmetatable_result1_upvr.UpdateFirstPersonTransform(arg1, arg2, arg3, arg4, arg5, arg6) -- Line 127
	--[[ Upvalues[1]:
		[1]: Players_upvr (readonly)
	]]
	if arg1.needsReset then
		arg1:StartFadeFromBlack()
		arg1.needsReset = false
	end
	if 0.01 < (arg5 - arg6).magnitude then
		arg1:StartVREdgeBlur(Players_upvr.LocalPlayer)
	end
	local p = arg4.p
	local any_GetCameraLookVector_result1 = arg1:GetCameraLookVector()
	return CFrame.new(p - 0.5 * arg1:CalculateNewLookVectorFromArg(Vector3.new(any_GetCameraLookVector_result1.X, 0, any_GetCameraLookVector_result1.Z).Unit, Vector2.new(arg1:getRotation(arg2), 0)), p), arg4
end
function setmetatable_result1_upvr.UpdateImmersionCamera(arg1, arg2, arg3, arg4, arg5, arg6) -- Line 153
	--[[ Upvalues[2]:
		[1]: Players_upvr (readonly)
		[2]: VRService_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 51 start (CF ANALYSIS FAILED)
	local any_GetSubjectCFrame_result1 = arg1:GetSubjectCFrame()
	local CurrentCamera_2 = workspace.CurrentCamera
	local Character = Players_upvr.LocalPlayer.Character
	local any_GetHumanoid_result1_4 = arg1:GetHumanoid()
	local var42
	if not any_GetHumanoid_result1_4 then
		return CurrentCamera_2.CFrame, CurrentCamera_2.Focus
	end
	local HumanoidRootPart_2 = Character:FindFirstChild("HumanoidRootPart")
	if not HumanoidRootPart_2 then
		return CurrentCamera_2.CFrame, CurrentCamera_2.Focus
	end
	arg1.characterOrientation = HumanoidRootPart_2:FindFirstChild("CharacterAlignOrientation")
	if not arg1.characterOrientation then
		local RootAttachment = HumanoidRootPart_2:FindFirstChild("RootAttachment")
		if not RootAttachment then return end
		arg1.characterOrientation = Instance.new("AlignOrientation")
		arg1.characterOrientation.Name = "CharacterAlignOrientation"
		arg1.characterOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
		arg1.characterOrientation.Attachment0 = RootAttachment
		arg1.characterOrientation.RigidityEnabled = true
		arg1.characterOrientation.Parent = HumanoidRootPart_2
	end
	if arg1.characterOrientation.Enabled == false then
		arg1.characterOrientation.Enabled = true
	end
	if arg1.needsReset then
		arg1.needsReset = false
		arg1.savedAutoRotate = any_GetHumanoid_result1_4.AutoRotate
		any_GetHumanoid_result1_4.AutoRotate = false
		if arg1.NoRecenter then
			arg1.NoRecenter = false
			VRService_upvr:RecenterUserHeadCFrame()
		end
		arg1:StartFadeFromBlack()
		var42 = any_GetSubjectCFrame_result1
		-- KONSTANTWARNING: GOTO [341] #221
	end
	if any_GetHumanoid_result1_4.Sit then
		var42 = any_GetSubjectCFrame_result1
		if 0.01 < (var42.Position - CurrentCamera_2.CFrame.Position).Magnitude then
			arg1:StartVREdgeBlur(Players_upvr.LocalPlayer)
			-- KONSTANTWARNING: GOTO [341] #221
		end
	else
		arg1.characterOrientation.CFrame = CurrentCamera_2.CFrame * arg1.controlModule:GetEstimatedVRTorsoFrame()
		if 0 < arg1.controlModule.inputMoveVector.Magnitude then
			arg1.motionDetTime = 0.1
		end
		if 0 < arg1.controlModule.inputMoveVector.Magnitude or 0 < arg1.motionDetTime then
			arg1.motionDetTime -= arg2
			arg1:StartVREdgeBlur(Players_upvr.LocalPlayer)
			local any_GetUserCFrame_result1 = VRService_upvr:GetUserCFrame(Enum.UserCFrame.Head)
			local HumanoidRootPart = Character.HumanoidRootPart
			local LookVector = HumanoidRootPart.CFrame.LookVector
			local var48 = arg6 - (CurrentCamera_2.CFrame * (any_GetUserCFrame_result1.Rotation + any_GetUserCFrame_result1.Position * CurrentCamera_2.HeadScale) * CFrame.new(0, -0.7 * HumanoidRootPart.Size.Y / 2, 0) - Vector3.new(LookVector.X, 0, LookVector.Z).Unit * HumanoidRootPart.Size.Y * 0.125).Position + CurrentCamera_2.CFrame.Position
			var42 = CurrentCamera_2.CFrame.Rotation + Vector3.new(var48.X, arg6.Y, var48.Z)
		else
			var42 = CurrentCamera_2.CFrame.Rotation + Vector3.new(CurrentCamera_2.CFrame.Position.X, arg6.Y, CurrentCamera_2.CFrame.Position.Z)
		end
		local any_getRotation_result1_2 = arg1:getRotation(arg2)
		if 0 < math.abs(any_getRotation_result1_2) then
			local any_GetUserCFrame_result1_2 = VRService_upvr:GetUserCFrame(Enum.UserCFrame.Head)
			local var51 = any_GetUserCFrame_result1_2.Rotation + any_GetUserCFrame_result1_2.Position * CurrentCamera_2.HeadScale
			local var52 = var42 * var51
			var42 = CFrame.new(var52.Position) * CFrame.Angles(0, -math.rad(any_getRotation_result1_2 * 90), 0) * var52.Rotation * var51:Inverse()
		end
	end
	-- KONSTANTERROR: [0] 1. Error Block 51 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [341] 221. Error Block 30 start (CF ANALYSIS FAILED)
	do
		return var42, var42 * CFrame.new(0, 0, -0.5)
	end
	-- KONSTANTERROR: [341] 221. Error Block 30 end (CF ANALYSIS FAILED)
end
function setmetatable_result1_upvr.UpdateThirdPersonComfortTransform(arg1, arg2, arg3, arg4, arg5, arg6) -- Line 265
	--[[ Upvalues[2]:
		[1]: Players_upvr (readonly)
		[2]: VRService_upvr (readonly)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	local var62
	if var62 < 0.5 then
		var62 = 0.5
	end
	if arg5 ~= nil then
		local var63
		if arg1.lastCameraFocus ~= nil then
			var63 = true
			if 0.01 >= (arg5 - arg6).magnitude then
				if 0.01 >= arg1.controlModule:GetMoveVector().magnitude then
					var63 = false
				else
					var63 = true
				end
			end
			if var63 then
				arg1.motionDetTime = 0.1
			end
			arg1.motionDetTime -= arg2
			if 0 < arg1.motionDetTime then
				local var64
			end
			if true and not arg1.needsReset then
				var64 = arg1.lastCameraFocus
				arg1.VRCameraFocusFrozen = true
				return arg3, var64
			end
			local var65 = true
			if arg1.lastCameraResetPosition ~= nil then
				if 1 >= (arg6 - arg1.lastCameraResetPosition).Magnitude then
					var65 = false
				else
					var65 = true
				end
			end
			if 0 < math.abs(arg1:getRotation(arg2)) then
			end
			local var67
			if arg1.VRCameraFocusFrozen and var65 or arg1.needsReset then
				VRService_upvr:RecenterUserHeadCFrame()
				arg1.VRCameraFocusFrozen = false
				arg1.needsReset = false
				arg1.lastCameraResetPosition = arg6
				arg1:ResetZoom()
				arg1:StartFadeFromBlack()
				local any_GetHumanoid_result1_2 = arg1:GetHumanoid()
				local function INLINED_2() -- Internal function, doesn't exist in bytecode
					var67 = any_GetHumanoid_result1_2.Torso.CFrame.lookVector
					return var67
				end
				if not any_GetHumanoid_result1_2.Torso or not INLINED_2() then
					var67 = Vector3.new(1, 0, 0)
				end
				local var69 = var64.Position - Vector3.new(var67.X, 0, var67.Z) * var62
			end
		end
	end
	return CFrame.new(var69, Vector3.new(var64.Position.X, var69.Y, var64.Position.Z)), var64
end
function setmetatable_result1_upvr.UpdateThirdPersonFollowTransform(arg1, arg2, arg3, arg4, arg5, arg6) -- Line 332
	--[[ Upvalues[2]:
		[1]: VRService_upvr (readonly)
		[2]: Players_upvr (readonly)
	]]
	local CurrentCamera = workspace.CurrentCamera
	local any_GetCameraToSubjectDistance_result1 = arg1:GetCameraToSubjectDistance()
	local any_GetVRFocus_result1_2 = arg1:GetVRFocus(arg6, arg2)
	local var73
	if arg1.needsReset then
		arg1.needsReset = false
		VRService_upvr:RecenterUserHeadCFrame()
		arg1:ResetZoom()
		arg1:StartFadeFromBlack()
	end
	if arg1.recentered then
		local any_GetSubjectCFrame_result1_2 = arg1:GetSubjectCFrame()
		if not any_GetSubjectCFrame_result1_2 then
			return CurrentCamera.CFrame, CurrentCamera.Focus
		end
		var73 = any_GetVRFocus_result1_2 * any_GetSubjectCFrame_result1_2.Rotation * CFrame.new(0, 0, any_GetCameraToSubjectDistance_result1)
		arg1.focusOffset = any_GetVRFocus_result1_2:ToObjectSpace(var73)
		arg1.recentered = false
		return var73, any_GetVRFocus_result1_2
	end
	local any_ToWorldSpace_result1 = any_GetVRFocus_result1_2:ToWorldSpace(arg1.focusOffset)
	local controlModule = arg1.controlModule
	if 0.01 < (arg5 - arg6).magnitude or 0 < controlModule:GetMoveVector().magnitude then
		local any_GetEstimatedVRTorsoFrame_result1 = controlModule:GetEstimatedVRTorsoFrame()
		local var78 = CurrentCamera.CFrame * (any_GetEstimatedVRTorsoFrame_result1.Rotation + any_GetEstimatedVRTorsoFrame_result1.Position * CurrentCamera.HeadScale)
		local LookVector_2 = var78.LookVector
		var73 = any_ToWorldSpace_result1:Lerp(CFrame.new((CurrentCamera.CFrame.Position) + (any_GetVRFocus_result1_2.Position - Vector3.new(LookVector_2.X, 0, LookVector_2.Z).Unit * any_GetCameraToSubjectDistance_result1) - var78.Position) * any_ToWorldSpace_result1.Rotation, 0.01)
	else
		var73 = any_ToWorldSpace_result1
	end
	local any_getRotation_result1_3 = arg1:getRotation(arg2)
	if 0 < math.abs(any_getRotation_result1_3) then
		var73 = any_GetVRFocus_result1_2 * CFrame.Angles(0, -any_getRotation_result1_3, 0) * any_GetVRFocus_result1_2:ToObjectSpace(var73)
	end
	arg1.focusOffset = any_GetVRFocus_result1_2:ToObjectSpace(var73)
	local var81 = var73 * CFrame.new(0, 0, -any_GetCameraToSubjectDistance_result1)
	if 0.01 < (var81.Position - CurrentCamera.Focus.Position).Magnitude then
		arg1:StartVREdgeBlur(Players_upvr.LocalPlayer)
	end
	return var73, var81
end
function setmetatable_result1_upvr.LeaveFirstPerson(arg1) -- Line 410
	--[[ Upvalues[1]:
		[1]: module_upvr (readonly)
	]]
	module_upvr.LeaveFirstPerson(arg1)
	arg1.needsReset = true
	if arg1.VRBlur then
		arg1.VRBlur.Visible = false
	end
	if arg1.characterOrientation then
		arg1.characterOrientation.Enabled = false
	end
	local any_GetHumanoid_result1_3 = arg1:GetHumanoid()
	if any_GetHumanoid_result1_3 then
		any_GetHumanoid_result1_3.AutoRotate = arg1.savedAutoRotate
	end
end
return setmetatable_result1_upvr
--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.CameraModule.VRBaseCamera
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:09:26
-- Luau version 6, Types version 3
-- Time taken: 0.045606 seconds

local pcall_result1, pcall_result2 = pcall(function() -- Line 17
	return UserSettings():IsUserFeatureEnabled("UserVRVehicleCamera2")
end)
local VRService_upvr = game:GetService("VRService")
local Lighting_upvr = game:GetService("Lighting")
local UserGameSettings_upvr = UserSettings():GetService("UserGameSettings")
local module_upvr_3 = require(script.Parent:WaitForChild("CameraInput"))
local module_upvr_2 = require(script.Parent:WaitForChild("BaseCamera"))
local setmetatable_result1_2_upvr = setmetatable({}, module_upvr_2)
setmetatable_result1_2_upvr.__index = setmetatable_result1_2_upvr
function setmetatable_result1_2_upvr.new() -- Line 41
	--[[ Upvalues[2]:
		[1]: module_upvr_2 (readonly)
		[2]: setmetatable_result1_2_upvr (readonly)
	]]
	local setmetatable_result1 = setmetatable(module_upvr_2.new(), setmetatable_result1_2_upvr)
	setmetatable_result1.gamepadZoomLevels = {0, 7}
	setmetatable_result1.headScale = 1
	setmetatable_result1:SetCameraToSubjectDistance(7)
	setmetatable_result1.VRFadeResetTimer = 0
	setmetatable_result1.VREdgeBlurTimer = 0
	setmetatable_result1.gamepadResetConnection = nil
	setmetatable_result1.needsReset = true
	setmetatable_result1.recentered = false
	setmetatable_result1:Reset()
	return setmetatable_result1
end
function setmetatable_result1_2_upvr.Reset(arg1) -- Line 67
	arg1.stepRotateTimeout = 0
end
function setmetatable_result1_2_upvr.GetModuleName(arg1) -- Line 71
	return "VRBaseCamera"
end
function setmetatable_result1_2_upvr.GamepadZoomPress(arg1) -- Line 75
	--[[ Upvalues[1]:
		[1]: module_upvr_2 (readonly)
	]]
	module_upvr_2.GamepadZoomPress(arg1)
	arg1:GamepadReset()
	arg1:ResetZoom()
end
function setmetatable_result1_2_upvr.GamepadReset(arg1) -- Line 83
	arg1.stepRotateTimeout = 0
	arg1.needsReset = true
end
local module_upvr = require(script.Parent:WaitForChild("ZoomController"))
function setmetatable_result1_2_upvr.ResetZoom(arg1) -- Line 88
	--[[ Upvalues[1]:
		[1]: module_upvr (readonly)
	]]
	module_upvr.SetZoomParameters(arg1.currentSubjectDistance, 0)
	module_upvr.ReleaseSpring()
end
local var13_upvw = pcall_result1 and pcall_result2
local LocalPlayer_upvr = game:GetService("Players").LocalPlayer
function setmetatable_result1_2_upvr.OnEnabledChanged(arg1) -- Line 93
	--[[ Upvalues[6]:
		[1]: module_upvr_2 (readonly)
		[2]: module_upvr_3 (readonly)
		[3]: VRService_upvr (readonly)
		[4]: var13_upvw (read and write)
		[5]: LocalPlayer_upvr (readonly)
		[6]: Lighting_upvr (readonly)
	]]
	module_upvr_2.OnEnabledChanged(arg1)
	if arg1.enabled then
		arg1.gamepadResetConnection = module_upvr_3.gamepadReset:Connect(function() -- Line 97
			--[[ Upvalues[1]:
				[1]: arg1 (readonly)
			]]
			arg1:GamepadReset()
		end)
		arg1.thirdPersonOptionChanged = VRService_upvr:GetPropertyChangedSignal("ThirdPersonFollowCamEnabled"):Connect(function() -- Line 102
			--[[ Upvalues[2]:
				[1]: var13_upvw (copied, read and write)
				[2]: arg1 (readonly)
			]]
			if var13_upvw then
				arg1:Reset()
			elseif not arg1:IsInFirstPerson() then
				arg1:Reset()
			end
		end)
		arg1.vrRecentered = VRService_upvr.UserCFrameChanged:Connect(function(arg1_2, arg2) -- Line 113
			--[[ Upvalues[1]:
				[1]: arg1 (readonly)
			]]
			if arg1_2 == Enum.UserCFrame.Floor then
				arg1.recentered = true
			end
		end)
	else
		if arg1.inFirstPerson then
			arg1:GamepadZoomPress()
		end
		if arg1.thirdPersonOptionChanged then
			arg1.thirdPersonOptionChanged:Disconnect()
			arg1.thirdPersonOptionChanged = nil
		end
		if arg1.vrRecentered then
			arg1.vrRecentered:Disconnect()
			arg1.vrRecentered = nil
		end
		if arg1.cameraHeadScaleChangedConn then
			arg1.cameraHeadScaleChangedConn:Disconnect()
			arg1.cameraHeadScaleChangedConn = nil
		end
		if arg1.gamepadResetConnection then
			arg1.gamepadResetConnection:Disconnect()
			arg1.gamepadResetConnection = nil
		end
		arg1.VREdgeBlurTimer = 0
		arg1:UpdateEdgeBlur(LocalPlayer_upvr, 1)
		local VRFade = Lighting_upvr:FindFirstChild("VRFade")
		if VRFade then
			VRFade.Brightness = 0
		end
	end
end
function setmetatable_result1_2_upvr.OnCurrentCameraChanged(arg1) -- Line 155
	--[[ Upvalues[1]:
		[1]: module_upvr_2 (readonly)
	]]
	module_upvr_2.OnCurrentCameraChanged(arg1)
	if arg1.cameraHeadScaleChangedConn then
		arg1.cameraHeadScaleChangedConn:Disconnect()
		arg1.cameraHeadScaleChangedConn = nil
	end
	local CurrentCamera = workspace.CurrentCamera
	if CurrentCamera then
		arg1.cameraHeadScaleChangedConn = CurrentCamera:GetPropertyChangedSignal("HeadScale"):Connect(function() -- Line 167
			--[[ Upvalues[1]:
				[1]: arg1 (readonly)
			]]
			arg1:OnHeadScaleChanged()
		end)
		arg1:OnHeadScaleChanged()
	end
end
function setmetatable_result1_2_upvr.OnHeadScaleChanged(arg1) -- Line 172
	local HeadScale = workspace.CurrentCamera.HeadScale
	for i, v in arg1.gamepadZoomLevels do
		arg1.gamepadZoomLevels[i] = v * HeadScale / arg1.headScale
	end
	arg1:SetCameraToSubjectDistance(arg1:GetCameraToSubjectDistance() * HeadScale / arg1.headScale)
	arg1.headScale = HeadScale
end
function setmetatable_result1_2_upvr.GetVRFocus(arg1, arg2, arg3) -- Line 188
	arg1.cameraTranslationConstraints = Vector3.new(arg1.cameraTranslationConstraints.x, math.min(1, arg1.cameraTranslationConstraints.y + arg3), arg1.cameraTranslationConstraints.z)
	return CFrame.new(Vector3.new(arg2.x, (arg1.lastCameraFocus or arg2).y, arg2.z):Lerp(arg2 + Vector3.new(0, arg1:GetCameraHeight(), 0), arg1.cameraTranslationConstraints.y))
end
function setmetatable_result1_2_upvr.StartFadeFromBlack(arg1) -- Line 204
	--[[ Upvalues[2]:
		[1]: UserGameSettings_upvr (readonly)
		[2]: Lighting_upvr (readonly)
	]]
	if UserGameSettings_upvr.VignetteEnabled == false then
	else
		if not Lighting_upvr:FindFirstChild("VRFade") then
			local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")
			ColorCorrectionEffect.Name = "VRFade"
			ColorCorrectionEffect.Parent = Lighting_upvr
		end
		ColorCorrectionEffect.Brightness = -1
		arg1.VRFadeResetTimer = 0.1
	end
end
function setmetatable_result1_2_upvr.UpdateFadeFromBlack(arg1, arg2) -- Line 219
	--[[ Upvalues[1]:
		[1]: Lighting_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	local VRFade_2 = Lighting_upvr:FindFirstChild("VRFade")
	local VRFadeResetTimer = arg1.VRFadeResetTimer
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [32] 23. Error Block 4 start (CF ANALYSIS FAILED)
	VRFadeResetTimer.Brightness = math.min(VRFadeResetTimer.Brightness + arg2 * 10, 0)
	do
		return
	end
	-- KONSTANTERROR: [32] 23. Error Block 4 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [45] 32. Error Block 8 start (CF ANALYSIS FAILED)
	if VRFade_2 then
		VRFade_2.Brightness = 0
	end
	-- KONSTANTERROR: [45] 32. Error Block 8 end (CF ANALYSIS FAILED)
end
local RunService_upvr = game:GetService("RunService")
function setmetatable_result1_2_upvr.StartVREdgeBlur(arg1, arg2) -- Line 235
	--[[ Upvalues[3]:
		[1]: UserGameSettings_upvr (readonly)
		[2]: RunService_upvr (readonly)
		[3]: VRService_upvr (readonly)
	]]
	if UserGameSettings_upvr.VignetteEnabled == false then
	else
		if not workspace.CurrentCamera:FindFirstChild("VRBlurPart") then
			local Part_upvw = Instance.new("Part")
			Part_upvw.Name = "VRBlurPart"
			Part_upvw.Parent = workspace.CurrentCamera
			Part_upvw.CanTouch = false
			Part_upvw.CanCollide = false
			Part_upvw.CanQuery = false
			Part_upvw.Anchored = true
			Part_upvw.Size = Vector3.new(0.43999, 0.46999, 1)
			Part_upvw.Transparency = 1
			Part_upvw.CastShadow = false
			RunService_upvr.RenderStepped:Connect(function(arg1_3) -- Line 255
				--[[ Upvalues[2]:
					[1]: VRService_upvr (copied, readonly)
					[2]: Part_upvw (read and write)
				]]
				local any_GetUserCFrame_result1 = VRService_upvr:GetUserCFrame(Enum.UserCFrame.Head)
				local var33 = (workspace.CurrentCamera.CFrame) * (CFrame.new(any_GetUserCFrame_result1.p * workspace.CurrentCamera.HeadScale) * (any_GetUserCFrame_result1 - any_GetUserCFrame_result1.p))
				Part_upvw.CFrame = var33 * CFrame.Angles(0, math.pi, 0) + (var33.LookVector) * (1.05 * workspace.CurrentCamera.HeadScale)
				Part_upvw.Size = Vector3.new(0.43999, 0.46999, 1) * workspace.CurrentCamera.HeadScale
			end)
		end
		local VRBlurScreen = arg2.PlayerGui:FindFirstChild("VRBlurScreen")
		local var35
		if VRBlurScreen then
			var35 = VRBlurScreen:FindFirstChild("VRBlur")
			local var36
		end
		if not var35 then
			if not var36 then
				local SurfaceGui = Instance.new("SurfaceGui")
				if not SurfaceGui then
					SurfaceGui = Instance.new("ScreenGui")
				end
				var36 = SurfaceGui
			end
			var36.Name = "VRBlurScreen"
			var36.Parent = arg2.PlayerGui
			var36.Adornee = Part_upvw
			local ImageLabel = Instance.new("ImageLabel")
			ImageLabel.Name = "VRBlur"
			ImageLabel.Parent = var36
			ImageLabel.Image = "rbxasset://textures/ui/VR/edgeBlur.png"
			ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
			ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
			ImageLabel.Size = UDim2.fromScale(workspace.CurrentCamera.ViewportSize.X * 2.3 / 512, workspace.CurrentCamera.ViewportSize.Y * 2.3 / 512)
			ImageLabel.BackgroundTransparency = 1
			ImageLabel.Active = true
			ImageLabel.ScaleType = Enum.ScaleType.Stretch
		end
		ImageLabel.Visible = true
		ImageLabel.ImageTransparency = 0
		arg1.VREdgeBlurTimer = 0.14
	end
end
function setmetatable_result1_2_upvr.UpdateEdgeBlur(arg1, arg2, arg3) -- Line 304
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	local VRBlurScreen_2 = arg2.PlayerGui:FindFirstChild("VRBlurScreen")
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [8] 7. Error Block 2 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [8] 7. Error Block 2 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [13] 11. Error Block 3 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [13] 11. Error Block 3 end (CF ANALYSIS FAILED)
end
function setmetatable_result1_2_upvr.GetCameraHeight(arg1) -- Line 329
	if not arg1.inFirstPerson then
		return 0.25881904510252074 * arg1.currentSubjectDistance
	end
	return 0
end
function setmetatable_result1_2_upvr.GetSubjectCFrame(arg1) -- Line 336
	--[[ Upvalues[1]:
		[1]: module_upvr_2 (readonly)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	local CurrentCamera_3 = workspace.CurrentCamera
	local var41 = CurrentCamera_3
	if var41 then
		var41 = CurrentCamera_3.CameraSubject
	end
	if not var41 then
		return module_upvr_2.GetSubjectCFrame(arg1)
	end
	local var42
	if var42 then
		if var41:GetState() ~= Enum.HumanoidStateType.Dead then
			var42 = false
		else
			var42 = true
		end
		if var42 and var41 == arg1.lastSubject then
			local lastSubjectCFrame = arg1.lastSubjectCFrame
		end
	end
	if lastSubjectCFrame then
		arg1.lastSubjectCFrame = lastSubjectCFrame
	end
	return lastSubjectCFrame
end
function setmetatable_result1_2_upvr.GetSubjectPosition(arg1) -- Line 362
	--[[ Upvalues[1]:
		[1]: module_upvr_2 (readonly)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	-- KONSTANTERROR: [0] 1. Error Block 26 start (CF ANALYSIS FAILED)
	local CurrentCamera_2 = game.Workspace.CurrentCamera
	local var45 = CurrentCamera_2
	if var45 then
		var45 = CurrentCamera_2.CameraSubject
	end
	if var45 then
		local var46
		if var46 then
			if var45:GetState() ~= Enum.HumanoidStateType.Dead then
				var46 = false
			else
				var46 = true
			end
			if var46 and var45 == arg1.lastSubject then
				local lastSubjectPosition = arg1.lastSubjectPosition
				-- KONSTANTWARNING: GOTO [57] #41
			end
		else
			var46 = var45:IsA("VehicleSeat")
			if var46 then
				var46 = var45.CFrame.p
				-- KONSTANTWARNING: GOTO [57] #41
			end
		end
	else
		var46 = nil
		return var46
	end
	-- KONSTANTERROR: [0] 1. Error Block 26 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [57] 41. Error Block 16 start (CF ANALYSIS FAILED)
	arg1.lastSubjectPosition = var46 + var45.CFrame:vectorToWorldSpace(Vector3.new(0, 4, 0))
	-- KONSTANTERROR: Expression was reused, decompilation is incorrect
	do
		return var46 + var45.CFrame:vectorToWorldSpace(Vector3.new(0, 4, 0))
	end
	-- KONSTANTERROR: [57] 41. Error Block 16 end (CF ANALYSIS FAILED)
end
local any_getUserFlag_result1_upvr = require(script.Parent.Parent:WaitForChild("CommonUtils"):WaitForChild("FlagUtil")).getUserFlag("UserCameraInputDt")
function setmetatable_result1_2_upvr.getRotation(arg1, arg2) -- Line 391
	--[[ Upvalues[3]:
		[1]: module_upvr_3 (readonly)
		[2]: UserGameSettings_upvr (readonly)
		[3]: any_getUserFlag_result1_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	local any_getRotation_result1 = module_upvr_3.getRotation(arg2)
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [10] 9. Error Block 18 start (CF ANALYSIS FAILED)
	if any_getUserFlag_result1_upvr then
		return any_getRotation_result1.X
	end
	do
		return any_getRotation_result1.X * 40 * arg2
	end
	-- KONSTANTERROR: [10] 9. Error Block 18 end (CF ANALYSIS FAILED)
end
return setmetatable_result1_2_upvr
--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.CameraModule.ZoomController
KONSTANTERROR: After: buffer access out of bounds
K
K
K
K
K
K
K

--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.CameraModule.ClassicCamera
KONSTANTERROR: After: Corrupted bytecode. If the `luau_load` is able to load this bytecode, then this is a bug
K
K
K
K
K
K
K

--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.CameraModule.OrbitalCamera
KONSTANTERROR: After: K:0: attempt to index nil with 'debug_name'
K
K
K
K
K
K
K

--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.CameraModule.VRVehicleCamera
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:09:35
-- Luau version 6, Types version 3
-- Time taken: 0.001352 seconds

-- Global Warnings[1]:
---- 1. KONSTANTWARNING: A SETGLOBAL instruction specified an invalid constant.

-- KONSTANTERROR: Failed to generate AST for unnamed function:
assertion failed!
Traceback:
K
K
K
K
K
K
K
K
K
K
K
--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.CameraModule.VehicleCamera
KONSTANTERROR: After: Unknown constant type 128
K
K
K
K
K
K
K

--------------------
📂 [SERVICE: CommonUtils]
========================================

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.CommonUtils.FlagUtil
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:09:21
-- Luau version 6, Types version 3
-- Time taken: 0.000947 seconds

return {
	getUserFlag = function(arg1) -- Line 11, Named "getUserFlag"
		local pcall_result1, pcall_result2 = pcall(function() -- Line 12
			--[[ Upvalues[1]:
				[1]: arg1 (readonly)
			]]
			return UserSettings():IsUserFeatureEnabled(arg1)
		end)
		return pcall_result1 and pcall_result2
	end;
}
--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.CommonUtils.ConnectionUtil
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:09:22
-- Luau version 6, Types version 3
-- Time taken: 0.002691 seconds

local module_upvr = {}
module_upvr.__index = module_upvr
function module_upvr.new() -- Line 25
	--[[ Upvalues[1]:
		[1]: module_upvr (readonly)
	]]
	local setmetatable_result1 = setmetatable({}, module_upvr)
	setmetatable_result1._connections = {}
	return setmetatable_result1
end
function module_upvr.trackConnection(arg1, arg2, arg3) -- Line 33
	if arg1._connections[arg2] then
		arg1._connections[arg2]()
	end
	arg1._connections[arg2] = function() -- Line 38
		--[[ Upvalues[1]:
			[1]: arg3 (readonly)
		]]
		arg3:Disconnect()
	end
end
function module_upvr.trackBoundFunction(arg1, arg2, arg3) -- Line 41
	if arg1._connections[arg2] then
		arg1._connections[arg2]()
	end
	arg1._connections[arg2] = arg3
end
function module_upvr.disconnect(arg1, arg2) -- Line 48
	if arg1._connections[arg2] then
		arg1._connections[arg2]()
		arg1._connections[arg2] = nil
	end
end
function module_upvr.disconnectAll(arg1) -- Line 55
	for _, v in pairs(arg1._connections) do
		v()
	end
	arg1._connections = {}
end
return module_upvr
--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.CommonUtils.CharacterUtil
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:09:33
-- Luau version 6, Types version 3
-- Time taken: 0.011016 seconds

local Players_upvr = game:GetService("Players")
local module_upvr = {
	LOCAL_PLAYER = "LOCAL_PLAYER";
	ON_LOCAL_PLAYER = "ON_LOCAL_PLAYER";
	CHARACTER_ADDED = "CHARACTER_ADDED";
	ON_CHARACTER = "ON_CHARACTER";
	CHARACTER_CHILD_ADDED = "CHARACTER_CHILD_ADDED";
}
local module_upvr_2 = {
	_connectionUtil = require(script.Parent:WaitForChild("ConnectionUtil")).new();
	_boundEvents = {};
	getLocalPlayer = function() -- Line 53, Named "getLocalPlayer"
		--[[ Upvalues[1]:
			[1]: Players_upvr (readonly)
		]]
		return Players_upvr.LocalPlayer
	end;
}
function module_upvr_2.onLocalPlayer(arg1) -- Line 57
	--[[ Upvalues[3]:
		[1]: module_upvr_2 (readonly)
		[2]: module_upvr (readonly)
		[3]: Players_upvr (readonly)
	]]
	local any_getLocalPlayer_result1 = module_upvr_2.getLocalPlayer()
	if any_getLocalPlayer_result1 then
		arg1(any_getLocalPlayer_result1)
	end
	module_upvr_2._connectionUtil:trackConnection(module_upvr.LOCAL_PLAYER, Players_upvr:GetPropertyChangedSignal("LocalPlayer"):Connect(function() -- Line 66
		--[[ Upvalues[2]:
			[1]: module_upvr_2 (copied, readonly)
			[2]: module_upvr (copied, readonly)
		]]
		local any_getLocalPlayer_result1_2 = module_upvr_2.getLocalPlayer()
		assert(any_getLocalPlayer_result1_2)
		module_upvr_2._getOrCreateBoundEvent(module_upvr.LOCAL_PLAYER):Fire(any_getLocalPlayer_result1_2)
	end))
	return module_upvr_2._getOrCreateBoundEvent(module_upvr.LOCAL_PLAYER).Event:Connect(arg1)
end
function module_upvr_2.getCharacter() -- Line 77
	--[[ Upvalues[1]:
		[1]: module_upvr_2 (readonly)
	]]
	local any_getLocalPlayer_result1_3 = module_upvr_2.getLocalPlayer()
	if not any_getLocalPlayer_result1_3 then
		return nil
	end
	return any_getLocalPlayer_result1_3.Character
end
function module_upvr_2.onCharacter(arg1) -- Line 85
	--[[ Upvalues[2]:
		[1]: module_upvr_2 (readonly)
		[2]: module_upvr (readonly)
	]]
	module_upvr_2._connectionUtil:trackConnection(module_upvr.ON_LOCAL_PLAYER, module_upvr_2.onLocalPlayer(function(arg1_2) -- Line 89
		--[[ Upvalues[3]:
			[1]: module_upvr_2 (copied, readonly)
			[2]: arg1 (readonly)
			[3]: module_upvr (copied, readonly)
		]]
		local any_getCharacter_result1 = module_upvr_2.getCharacter()
		if any_getCharacter_result1 then
			arg1(any_getCharacter_result1)
		end
		module_upvr_2._connectionUtil:trackConnection(module_upvr.CHARACTER_ADDED, arg1_2.CharacterAdded:Connect(function(arg1_3) -- Line 98
			--[[ Upvalues[2]:
				[1]: module_upvr_2 (copied, readonly)
				[2]: module_upvr (copied, readonly)
			]]
			assert(arg1_3)
			module_upvr_2._getOrCreateBoundEvent(module_upvr.CHARACTER_ADDED):Fire(arg1_3)
		end))
	end))
	return module_upvr_2._getOrCreateBoundEvent(module_upvr.CHARACTER_ADDED).Event:Connect(arg1)
end
function module_upvr_2.getChild(arg1, arg2) -- Line 110
	--[[ Upvalues[1]:
		[1]: module_upvr_2 (readonly)
	]]
	local any_getCharacter_result1_2 = module_upvr_2.getCharacter()
	if not any_getCharacter_result1_2 then
		return nil
	end
	local SOME = any_getCharacter_result1_2:FindFirstChild(arg1)
	if SOME and SOME:IsA(arg2) then
		return SOME
	end
	return nil
end
function module_upvr_2.onChild(arg1, arg2, arg3) -- Line 122
	--[[ Upvalues[2]:
		[1]: module_upvr_2 (readonly)
		[2]: module_upvr (readonly)
	]]
	module_upvr_2._connectionUtil:trackConnection(module_upvr.ON_CHARACTER, module_upvr_2.onCharacter(function(arg1_4) -- Line 126
		--[[ Upvalues[5]:
			[1]: module_upvr_2 (copied, readonly)
			[2]: arg1 (readonly)
			[3]: arg2 (readonly)
			[4]: arg3 (readonly)
			[5]: module_upvr (copied, readonly)
		]]
		local any_getChild_result1 = module_upvr_2.getChild(arg1, arg2)
		if any_getChild_result1 then
			arg3(any_getChild_result1)
		end
		module_upvr_2._connectionUtil:trackConnection(module_upvr.CHARACTER_CHILD_ADDED, arg1_4.ChildAdded:Connect(function(arg1_5) -- Line 135
			--[[ Upvalues[4]:
				[1]: arg1 (copied, readonly)
				[2]: arg2 (copied, readonly)
				[3]: module_upvr_2 (copied, readonly)
				[4]: module_upvr (copied, readonly)
			]]
			if arg1_5.Name == arg1 and arg1_5:IsA(arg2) then
				module_upvr_2._getOrCreateBoundEvent(module_upvr.CHARACTER_CHILD_ADDED..arg1..arg2):Fire(arg1_5)
			end
		end))
	end))
	return module_upvr_2._getOrCreateBoundEvent(module_upvr.CHARACTER_CHILD_ADDED..arg1..arg2).Event:Connect(arg3)
end
function module_upvr_2._getOrCreateBoundEvent(arg1) -- Line 149
	--[[ Upvalues[1]:
		[1]: module_upvr_2 (readonly)
	]]
	if not module_upvr_2._boundEvents[arg1] then
		module_upvr_2._boundEvents[arg1] = Instance.new("BindableEvent")
	end
	return module_upvr_2._boundEvents[arg1]
end
return module_upvr_2
--------------------
📂 [SERVICE: PlayerModule]
========================================

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.CameraModule
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:09:21
-- Luau version 6, Types version 3
-- Time taken: 0.036787 seconds

local tbl_upvr_3 = {}
tbl_upvr_3.__index = tbl_upvr_3
local tbl_2_upvr = {"CameraMinZoomDistance", "CameraMaxZoomDistance", "CameraMode", "DevCameraOcclusionMode", "DevComputerCameraMode", "DevTouchCameraMode", "DevComputerMovementMode", "DevTouchMovementMode", "DevEnableMouseLock"}
local tbl_upvr = {"ComputerCameraMovementMode", "ComputerMovementMode", "ControlMode", "GamepadCameraSensitivity", "MouseSensitivity", "RotationType", "TouchCameraMovementMode", "TouchMovementMode"}
local Players_upvr = game:GetService("Players")
local UserInputService_upvr = game:GetService("UserInputService")
local UserGameSettings_upvr = UserSettings():GetService("UserGameSettings")
local CommonUtils = script.Parent:WaitForChild("CommonUtils")
local module = require(CommonUtils:WaitForChild("FlagUtil"))
local module_upvr_6 = require(script:WaitForChild("CameraUtils"))
if not Players_upvr.LocalPlayer then
	return {}
end
assert(Players_upvr.LocalPlayer, "Strict typing check")
local PlayerScripts = Players_upvr.LocalPlayer:WaitForChild("PlayerScripts")
PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Default)
PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Follow)
PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Classic)
PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Default)
PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Follow)
PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Classic)
PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.CameraToggle)
local any_getUserFlag_result1_upvr_2 = module.getUserFlag("UserPlayerConnectionMemoryLeak")
local module_upvr_10 = require(script:WaitForChild("TransparencyController"))
local module_upvr_3 = require(CommonUtils:WaitForChild("ConnectionUtil"))
local module_upvr_7 = require(script:WaitForChild("MouseLockController"))
local RunService_upvr = game:GetService("RunService")
function tbl_upvr_3.new() -- Line 144
	--[[ Upvalues[11]:
		[1]: module_upvr_10 (readonly)
		[2]: any_getUserFlag_result1_upvr_2 (readonly)
		[3]: module_upvr_3 (readonly)
		[4]: tbl_upvr_3 (readonly)
		[5]: Players_upvr (readonly)
		[6]: module_upvr_7 (readonly)
		[7]: RunService_upvr (readonly)
		[8]: tbl_2_upvr (readonly)
		[9]: tbl_upvr (readonly)
		[10]: UserGameSettings_upvr (readonly)
		[11]: UserInputService_upvr (readonly)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	local tbl = {}
	local any_new_result1 = module_upvr_10.new()
	tbl.activeTransparencyController = any_new_result1
	if any_getUserFlag_result1_upvr_2 then
		any_new_result1 = module_upvr_3.new()
	else
		any_new_result1 = nil
	end
	tbl.connectionUtil = any_new_result1
	local setmetatable_result1 = setmetatable(tbl, tbl_upvr_3)
	setmetatable_result1.activeCameraController = nil
	setmetatable_result1.activeOcclusionModule = nil
	setmetatable_result1.activeMouseLockController = nil
	setmetatable_result1.currentComputerCameraMovementMode = nil
	setmetatable_result1.cameraSubjectChangedConn = nil
	setmetatable_result1.cameraTypeChangedConn = nil
	for var50, v in pairs(Players_upvr:GetPlayers()) do
		setmetatable_result1:OnPlayerAdded(v)
		local var46_upvr
	end
	Players_upvr.PlayerAdded:Connect(function(arg1) -- Line 167
		--[[ Upvalues[1]:
			[1]: var46_upvr (readonly)
		]]
		var46_upvr:OnPlayerAdded(arg1)
	end)
	if any_getUserFlag_result1_upvr_2 then
		Players_upvr.PlayerRemoving:Connect(function(arg1) -- Line 172
			--[[ Upvalues[1]:
				[1]: var46_upvr (readonly)
			]]
			var46_upvr:OnPlayerRemoving(arg1)
		end)
	end
	var46_upvr.activeTransparencyController:Enable(true)
	var46_upvr.activeMouseLockController = module_upvr_7.new()
	assert(var46_upvr.activeMouseLockController, "Strict typing check")
	local any_GetBindableToggleEvent_result1 = var46_upvr.activeMouseLockController:GetBindableToggleEvent()
	if any_GetBindableToggleEvent_result1 then
		function var50() -- Line 184
			--[[ Upvalues[1]:
				[1]: var46_upvr (readonly)
			]]
			var46_upvr:OnMouseLockToggled()
		end
		any_GetBindableToggleEvent_result1:Connect(var50)
	end
	var46_upvr:ActivateCameraController()
	var46_upvr:ActivateOcclusionModule(Players_upvr.LocalPlayer.DevCameraOcclusionMode)
	var46_upvr:OnCurrentCameraChanged()
	RunService_upvr:BindToRenderStep("cameraRenderUpdate", Enum.RenderPriority.Camera.Value, function(arg1) -- Line 192
		--[[ Upvalues[1]:
			[1]: var46_upvr (readonly)
		]]
		var46_upvr:Update(arg1)
	end)
	for _, v_2_upvr in pairs(tbl_2_upvr) do
		Players_upvr.LocalPlayer:GetPropertyChangedSignal(v_2_upvr):Connect(function() -- Line 196
			--[[ Upvalues[2]:
				[1]: var46_upvr (readonly)
				[2]: v_2_upvr (readonly)
			]]
			var46_upvr:OnLocalPlayerCameraPropertyChanged(v_2_upvr)
		end)
		local var56_upvr
	end
	for _, v_3_upvr in pairs(tbl_upvr) do
		UserGameSettings_upvr:GetPropertyChangedSignal(v_3_upvr):Connect(function() -- Line 202
			--[[ Upvalues[2]:
				[1]: var56_upvr (readonly)
				[2]: v_3_upvr (readonly)
			]]
			var56_upvr:OnUserGameSettingsPropertyChanged(v_3_upvr)
		end)
		local var61_upvr
	end
	game.Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() -- Line 206
		--[[ Upvalues[1]:
			[1]: var61_upvr (readonly)
		]]
		var61_upvr:OnCurrentCameraChanged()
	end)
	UserInputService_upvr:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- Line 209
		--[[ Upvalues[1]:
			[1]: var61_upvr (readonly)
		]]
		var61_upvr:OnPreferredInputChanged()
	end)
	return var61_upvr
end
function tbl_upvr_3.GetCameraMovementModeFromSettings(arg1) -- Line 216
	--[[ Upvalues[4]:
		[1]: Players_upvr (readonly)
		[2]: module_upvr_6 (readonly)
		[3]: UserInputService_upvr (readonly)
		[4]: UserGameSettings_upvr (readonly)
	]]
	local var64
	if Players_upvr.LocalPlayer.CameraMode == Enum.CameraMode.LockFirstPerson then
		var64 = module_upvr_6
		var64 = Enum.ComputerCameraMovementMode.Classic
		return var64.ConvertCameraModeEnumToStandard(var64)
	end
	local var65
	var64 = nil
	if UserInputService_upvr.PreferredInput == Enum.PreferredInput.Touch then
		var65 = module_upvr_6.ConvertCameraModeEnumToStandard(Players_upvr.LocalPlayer.DevTouchCameraMode)
		var64 = module_upvr_6.ConvertCameraModeEnumToStandard(UserGameSettings_upvr.TouchCameraMovementMode)
	else
		var65 = module_upvr_6.ConvertCameraModeEnumToStandard(Players_upvr.LocalPlayer.DevComputerCameraMode)
		var64 = module_upvr_6.ConvertCameraModeEnumToStandard(UserGameSettings_upvr.ComputerCameraMovementMode)
	end
	if var65 == Enum.DevComputerCameraMovementMode.UserChoice then
		return var64
	end
	return var65
end
local module_upvr_4 = require(script:WaitForChild("Poppercam"))
local module_upvr_2 = require(script:WaitForChild("Invisicam"))
local tbl_3_upvr = {}
function tbl_upvr_3.ActivateOcclusionModule(arg1, arg2) -- Line 241
	--[[ Upvalues[4]:
		[1]: module_upvr_4 (readonly)
		[2]: module_upvr_2 (readonly)
		[3]: tbl_3_upvr (readonly)
		[4]: Players_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 54 start (CF ANALYSIS FAILED)
	local var69
	if arg2 == Enum.DevCameraOcclusionMode.Zoom then
		var69 = module_upvr_4
	elseif arg2 == Enum.DevCameraOcclusionMode.Invisicam then
		var69 = module_upvr_2
	else
		warn("CameraScript ActivateOcclusionModule called with unsupported mode")
		return
	end
	arg1.occlusionMode = arg2
	-- KONSTANTERROR: [0] 1. Error Block 54 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [23] 17. Error Block 9 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [23] 17. Error Block 9 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [30] 21. Error Block 38 start (CF ANALYSIS FAILED)
	if not arg1.activeOcclusionModule:GetEnabled() then
		arg1.activeOcclusionModule:Enable(true)
	end
	do
		return
	end
	-- KONSTANTERROR: [30] 21. Error Block 38 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [43] 30. Error Block 13 start (CF ANALYSIS FAILED)
	arg1.activeOcclusionModule = tbl_3_upvr[var69]
	-- KONSTANTERROR: [43] 30. Error Block 13 end (CF ANALYSIS FAILED)
end
function tbl_upvr_3.ShouldUseVehicleCamera(arg1) -- Line 320
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	local CurrentCamera_5 = workspace.CurrentCamera
	local var77
	if not CurrentCamera_5 then
		return false
	end
	local CameraType_3 = CurrentCamera_5.CameraType
	local var80 = true
	var77 = Enum.CameraType.Custom
	if CameraType_3 ~= var77 then
		var77 = Enum.CameraType.Follow
		if CameraType_3 ~= var77 then
			var80 = false
		else
			var80 = true
		end
	end
	local function INLINED_2() -- Internal function, doesn't exist in bytecode
		var77 = CurrentCamera_5.CameraSubject:IsA("VehicleSeat")
		return var77
	end
	if not CurrentCamera_5.CameraSubject or not INLINED_2() then
		var77 = false
	end
	if arg1.occlusionMode == Enum.DevCameraOcclusionMode.Invisicam then
	else
	end
	if var77 then
		if var80 then
		end
	end
	return true
end
local module_upvr_9 = require(script:WaitForChild("LegacyCamera"))
local VRService_upvr = game:GetService("VRService")
local module_upvr_8 = require(script:WaitForChild("VRCamera"))
local module_upvr_5 = require(script:WaitForChild("ClassicCamera"))
local module_upvr_13 = require(script:WaitForChild("OrbitalCamera"))
local module_upvr = require(script:WaitForChild("VRVehicleCamera"))
local module_upvr_12 = require(script:WaitForChild("VehicleCamera"))
local tbl_upvr_2 = {}
local any_getUserFlag_result1_upvr = module.getUserFlag("UserPSFixCameraControllerReset")
function tbl_upvr_3.ActivateCameraController(arg1) -- Line 336
	--[[ Upvalues[9]:
		[1]: module_upvr_9 (readonly)
		[2]: VRService_upvr (readonly)
		[3]: module_upvr_8 (readonly)
		[4]: module_upvr_5 (readonly)
		[5]: module_upvr_13 (readonly)
		[6]: module_upvr (readonly)
		[7]: module_upvr_12 (readonly)
		[8]: tbl_upvr_2 (readonly)
		[9]: any_getUserFlag_result1_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 104 start (CF ANALYSIS FAILED)
	local CameraType = workspace.CurrentCamera.CameraType
	if CameraType == Enum.CameraType.Scriptable then
		if arg1.activeCameraController then
			arg1.activeCameraController:Enable(false)
			arg1.activeCameraController = nil
		end
		return
	end
	if CameraType == Enum.CameraType.Custom then
		-- KONSTANTWARNING: GOTO [76] #48
	end
	-- KONSTANTERROR: [0] 1. Error Block 104 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [36] 24. Error Block 98 start (CF ANALYSIS FAILED)
	if CameraType == Enum.CameraType.Track then
		-- KONSTANTWARNING: GOTO [76] #48
	end
	-- KONSTANTERROR: [36] 24. Error Block 98 end (CF ANALYSIS FAILED)
end
function tbl_upvr_3.OnCameraSubjectChanged(arg1) -- Line 442
	local CurrentCamera = workspace.CurrentCamera
	local var92
	if CurrentCamera then
		var92 = CurrentCamera.CameraSubject
	else
		var92 = nil
	end
	if arg1.activeTransparencyController then
		arg1.activeTransparencyController:SetSubject(var92)
	end
	if arg1.activeOcclusionModule then
		arg1.activeOcclusionModule:OnCameraSubjectChanged(var92)
	end
	arg1:ActivateCameraController()
end
function tbl_upvr_3.OnCameraTypeChanged(arg1, arg2) -- Line 457
	--[[ Upvalues[2]:
		[1]: UserInputService_upvr (readonly)
		[2]: module_upvr_6 (readonly)
	]]
	if arg2 == Enum.CameraType.Scriptable and UserInputService_upvr.MouseBehavior == Enum.MouseBehavior.LockCenter then
		module_upvr_6.restoreMouseBehavior()
	end
	arg1:ActivateCameraController()
end
function tbl_upvr_3.OnCurrentCameraChanged(arg1) -- Line 469
	local CurrentCamera_4_upvr = game.Workspace.CurrentCamera
	if not CurrentCamera_4_upvr then
	else
		if arg1.cameraSubjectChangedConn then
			arg1.cameraSubjectChangedConn:Disconnect()
		end
		if arg1.cameraTypeChangedConn then
			arg1.cameraTypeChangedConn:Disconnect()
		end
		arg1.cameraSubjectChangedConn = CurrentCamera_4_upvr:GetPropertyChangedSignal("CameraSubject"):Connect(function() -- Line 481
			--[[ Upvalues[1]:
				[1]: arg1 (readonly)
			]]
			arg1:OnCameraSubjectChanged()
		end)
		arg1.cameraTypeChangedConn = CurrentCamera_4_upvr:GetPropertyChangedSignal("CameraType"):Connect(function() -- Line 485
			--[[ Upvalues[2]:
				[1]: arg1 (readonly)
				[2]: CurrentCamera_4_upvr (readonly)
			]]
			arg1:OnCameraTypeChanged(CurrentCamera_4_upvr.CameraType)
		end)
		arg1:OnCameraSubjectChanged()
		arg1:OnCameraTypeChanged(CurrentCamera_4_upvr.CameraType)
	end
end
function tbl_upvr_3.OnLocalPlayerCameraPropertyChanged(arg1, arg2) -- Line 493
	--[[ Upvalues[1]:
		[1]: Players_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [33] 21. Error Block 34 start (CF ANALYSIS FAILED)
	if Players_upvr.LocalPlayer.CameraMode == Enum.CameraMode.Classic then
		arg1:ActivateCameraController()
		return
	end
	warn("Unhandled value for property player.CameraMode: ", Players_upvr.LocalPlayer.CameraMode)
	do
		return
	end
	-- KONSTANTERROR: [33] 21. Error Block 34 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [56] 36. Error Block 12 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [56] 36. Error Block 12 end (CF ANALYSIS FAILED)
end
function tbl_upvr_3.OnUserGameSettingsPropertyChanged(arg1, arg2) -- Line 535
	if arg2 == "ComputerCameraMovementMode" or arg2 == "TouchCameraMovementMode" then
		arg1:ActivateCameraController()
	end
end
function tbl_upvr_3.OnPreferredInputChanged(arg1) -- Line 541
	arg1:ActivateCameraController()
end
local module_upvr_11 = require(script:WaitForChild("CameraInput"))
function tbl_upvr_3.Update(arg1, arg2) -- Line 551
	--[[ Upvalues[1]:
		[1]: module_upvr_11 (readonly)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	if arg1.activeCameraController then
		arg1.activeCameraController:UpdateMouseBehavior()
		local any_Update_result1_2, any_Update_result2 = arg1.activeCameraController:Update(arg2)
		if arg1.activeOcclusionModule then
			local any_Update_result1, any_Update_result2_2 = arg1.activeOcclusionModule:Update(arg2, any_Update_result1_2, any_Update_result2)
			any_Update_result1_2 = any_Update_result1
		end
		local CurrentCamera_2 = game.Workspace.CurrentCamera
		CurrentCamera_2.CFrame = any_Update_result1_2
		CurrentCamera_2.Focus = any_Update_result2_2
		if arg1.activeTransparencyController then
			arg1.activeTransparencyController:Update(arg2)
		end
		if module_upvr_11.getInputEnabled() then
			module_upvr_11.resetInputForFrameEnd()
		end
	end
end
function tbl_upvr_3.OnCharacterAdded(arg1, arg2, arg3) -- Line 577
	if arg1.activeOcclusionModule then
		arg1.activeOcclusionModule:CharacterAdded(arg2, arg3)
	end
end
function tbl_upvr_3.OnCharacterRemoving(arg1, arg2, arg3) -- Line 583
	if arg1.activeOcclusionModule then
		arg1.activeOcclusionModule:CharacterRemoving(arg2, arg3)
	end
end
function tbl_upvr_3.OnPlayerAdded(arg1, arg2) -- Line 589
	--[[ Upvalues[1]:
		[1]: any_getUserFlag_result1_upvr_2 (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [5] 5. Error Block 3 start (CF ANALYSIS FAILED)
	arg1.connectionUtil:trackConnection(`{arg2.UserId}CharacterAdded`, arg2.CharacterAdded:Connect(function(arg1_2) -- Line 593
		--[[ Upvalues[2]:
			[1]: arg1 (readonly)
			[2]: arg2 (readonly)
		]]
		arg1:OnCharacterAdded(arg1_2, arg2)
	end))
	arg1.connectionUtil:trackConnection(`{arg2.UserId}CharacterRemoving`, arg2.CharacterRemoving:Connect(function(arg1_3) -- Line 596
		--[[ Upvalues[2]:
			[1]: arg1 (readonly)
			[2]: arg2 (readonly)
		]]
		arg1:OnCharacterRemoving(arg1_3, arg2)
	end))
	do
		return
	end
	-- KONSTANTERROR: [5] 5. Error Block 3 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [46] 34. Error Block 4 start (CF ANALYSIS FAILED)
	arg2.CharacterAdded:Connect(function(arg1_4) -- Line 601
		--[[ Upvalues[2]:
			[1]: arg1 (readonly)
			[2]: arg2 (readonly)
		]]
		arg1:OnCharacterAdded(arg1_4, arg2)
	end)
	arg2.CharacterRemoving:Connect(function(arg1_5) -- Line 604
		--[[ Upvalues[2]:
			[1]: arg1 (readonly)
			[2]: arg2 (readonly)
		]]
		arg1:OnCharacterRemoving(arg1_5, arg2)
	end)
	-- KONSTANTERROR: [46] 34. Error Block 4 end (CF ANALYSIS FAILED)
end
function tbl_upvr_3.OnPlayerRemoving(arg1, arg2) -- Line 610
	if arg1.connectionUtil then
		arg1.connectionUtil:disconnect(`{arg2.UserId}CharacterAdded`)
		arg1.connectionUtil:disconnect(`{arg2.UserId}CharacterRemoving`)
	end
end
function tbl_upvr_3.OnMouseLockToggled(arg1) -- Line 618
	if arg1.activeMouseLockController and arg1.activeCameraController then
		arg1.activeCameraController:SetIsMouseLocked(arg1.activeMouseLockController:GetIsMouseLocked())
		arg1.activeCameraController:SetMouseLockOffset(arg1.activeMouseLockController:GetMouseLockOffset())
	end
end
tbl_upvr_3.new()
return {}
--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.ControlModule
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:09:27
-- Luau version 6, Types version 3
-- Time taken: 0.057537 seconds

local module_upvr = {}
module_upvr.__index = module_upvr
local Players_upvr = game:GetService("Players")
local UserInputService_upvr = game:GetService("UserInputService")
local GuiService_upvr = game:GetService("GuiService")
local UserGameSettings_upvr = UserSettings():GetService("UserGameSettings")
local VRService_upvr = game:GetService("VRService")
local module_upvr_5 = require(script:WaitForChild("Keyboard"))
local module_upvr_4 = require(script:WaitForChild("Gamepad"))
local module_upvr_2 = require(script:WaitForChild("DynamicThumbstick"))
local pcall_result1, pcall_result2 = pcall(function() -- Line 41
	return UserSettings():IsUserFeatureEnabled("UserDynamicThumbstickSafeAreaUpdate")
end)
local module_upvr_7 = require(script:WaitForChild("TouchThumbstick"))
local module_upvr_8 = require(script:WaitForChild("ClickToMoveController"))
local Value_upvr = Enum.ContextActionPriority.Medium.Value
local tbl_upvr = {
	[Enum.TouchMovementMode.DPad] = module_upvr_2;
	[Enum.DevTouchMovementMode.DPad] = module_upvr_2;
	[Enum.TouchMovementMode.Thumbpad] = module_upvr_2;
	[Enum.DevTouchMovementMode.Thumbpad] = module_upvr_2;
	[Enum.TouchMovementMode.Thumbstick] = module_upvr_7;
	[Enum.DevTouchMovementMode.Thumbstick] = module_upvr_7;
	[Enum.TouchMovementMode.DynamicThumbstick] = module_upvr_2;
	[Enum.DevTouchMovementMode.DynamicThumbstick] = module_upvr_2;
	[Enum.TouchMovementMode.ClickToMove] = module_upvr_8;
	[Enum.DevTouchMovementMode.ClickToMove] = module_upvr_8;
	[Enum.TouchMovementMode.Default] = module_upvr_2;
	[Enum.ComputerMovementMode.Default] = module_upvr_5;
	[Enum.ComputerMovementMode.KeyboardMouse] = module_upvr_5;
	[Enum.DevComputerMovementMode.KeyboardMouse] = module_upvr_5;
	[Enum.DevComputerMovementMode.Scriptable] = nil;
	[Enum.ComputerMovementMode.ClickToMove] = module_upvr_8;
	[Enum.DevComputerMovementMode.ClickToMove] = module_upvr_8;
}
local module_upvr_3 = require(script:WaitForChild("VehicleController"))
local RunService_upvr = game:GetService("RunService")
function module_upvr.new() -- Line 84
	--[[ Upvalues[8]:
		[1]: module_upvr (readonly)
		[2]: Players_upvr (readonly)
		[3]: module_upvr_3 (readonly)
		[4]: Value_upvr (readonly)
		[5]: RunService_upvr (readonly)
		[6]: UserGameSettings_upvr (readonly)
		[7]: GuiService_upvr (readonly)
		[8]: UserInputService_upvr (readonly)
	]]
	local setmetatable_result1_upvr = setmetatable({}, module_upvr)
	setmetatable_result1_upvr.controllers = {}
	setmetatable_result1_upvr.activeControlModule = nil
	setmetatable_result1_upvr.activeController = nil
	setmetatable_result1_upvr.touchJumpController = nil
	setmetatable_result1_upvr.moveFunction = Players_upvr.LocalPlayer.Move
	setmetatable_result1_upvr.humanoid = nil
	setmetatable_result1_upvr.controlsEnabled = true
	setmetatable_result1_upvr.humanoidSeatedConn = nil
	setmetatable_result1_upvr.vehicleController = nil
	setmetatable_result1_upvr.touchControlFrame = nil
	setmetatable_result1_upvr.currentTorsoAngle = 0
	setmetatable_result1_upvr.inputMoveVector = Vector3.new(0, 0, 0)
	setmetatable_result1_upvr.vehicleController = module_upvr_3.new(Value_upvr)
	Players_upvr.LocalPlayer.CharacterAdded:Connect(function(arg1) -- Line 109
		--[[ Upvalues[1]:
			[1]: setmetatable_result1_upvr (readonly)
		]]
		setmetatable_result1_upvr:OnCharacterAdded(arg1)
	end)
	Players_upvr.LocalPlayer.CharacterRemoving:Connect(function(arg1) -- Line 110
		--[[ Upvalues[1]:
			[1]: setmetatable_result1_upvr (readonly)
		]]
		setmetatable_result1_upvr:OnCharacterRemoving(arg1)
	end)
	if Players_upvr.LocalPlayer.Character then
		setmetatable_result1_upvr:OnCharacterAdded(Players_upvr.LocalPlayer.Character)
	end
	RunService_upvr:BindToRenderStep("ControlScriptRenderstep", Enum.RenderPriority.Input.Value, function(arg1) -- Line 115
		--[[ Upvalues[1]:
			[1]: setmetatable_result1_upvr (readonly)
		]]
		setmetatable_result1_upvr:OnRenderStepped(arg1)
	end)
	UserGameSettings_upvr:GetPropertyChangedSignal("TouchMovementMode"):Connect(function() -- Line 119
		--[[ Upvalues[1]:
			[1]: setmetatable_result1_upvr (readonly)
		]]
		setmetatable_result1_upvr:UpdateMovementMode()
	end)
	Players_upvr.LocalPlayer:GetPropertyChangedSignal("DevTouchMovementMode"):Connect(function() -- Line 122
		--[[ Upvalues[1]:
			[1]: setmetatable_result1_upvr (readonly)
		]]
		setmetatable_result1_upvr:UpdateMovementMode()
	end)
	UserGameSettings_upvr:GetPropertyChangedSignal("ComputerMovementMode"):Connect(function() -- Line 126
		--[[ Upvalues[1]:
			[1]: setmetatable_result1_upvr (readonly)
		]]
		setmetatable_result1_upvr:UpdateMovementMode()
	end)
	Players_upvr.LocalPlayer:GetPropertyChangedSignal("DevComputerMovementMode"):Connect(function() -- Line 129
		--[[ Upvalues[1]:
			[1]: setmetatable_result1_upvr (readonly)
		]]
		setmetatable_result1_upvr:UpdateMovementMode()
	end)
	setmetatable_result1_upvr.playerGui = nil
	setmetatable_result1_upvr.touchGui = nil
	setmetatable_result1_upvr.playerGuiAddedConn = nil
	GuiService_upvr:GetPropertyChangedSignal("TouchControlsEnabled"):Connect(function() -- Line 138
		--[[ Upvalues[1]:
			[1]: setmetatable_result1_upvr (readonly)
		]]
		setmetatable_result1_upvr:UpdateMovementMode()
		setmetatable_result1_upvr:UpdateActiveControlModuleEnabled()
	end)
	UserInputService_upvr:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- Line 143
		--[[ Upvalues[1]:
			[1]: setmetatable_result1_upvr (readonly)
		]]
		setmetatable_result1_upvr:UpdateMovementMode()
	end)
	setmetatable_result1_upvr.playerGui = Players_upvr.LocalPlayer:FindFirstChildOfClass("PlayerGui")
	if not setmetatable_result1_upvr.playerGui then
		setmetatable_result1_upvr.playerGuiAddedConn = Players_upvr.LocalPlayer.ChildAdded:Connect(function(arg1) -- Line 149
			--[[ Upvalues[1]:
				[1]: setmetatable_result1_upvr (readonly)
			]]
			if arg1:IsA("PlayerGui") then
				setmetatable_result1_upvr.playerGui = arg1
				setmetatable_result1_upvr.playerGuiAddedConn:Disconnect()
				setmetatable_result1_upvr.playerGuiAddedConn = nil
				setmetatable_result1_upvr:UpdateMovementMode()
			end
		end)
	end
	setmetatable_result1_upvr:UpdateMovementMode()
	return setmetatable_result1_upvr
end
function module_upvr.GetMoveVector(arg1) -- Line 167
	if arg1.activeController then
		return arg1.activeController:GetMoveVector()
	end
	return Vector3.new(0, 0, 0)
end
local function _(arg1) -- Line 174, Named "NormalizeAngle"
	arg1 = (arg1 + 12.566370614359172) % (-math.pi*2)
	local var30 = arg1
	if math.pi < var30 then
		var30 -= (-math.pi*2)
	end
	return var30
end
local function _(arg1, arg2) -- Line 182, Named "AverageAngle"
	local var31 = (arg2 - arg1 + 12.566370614359172) % (-math.pi*2)
	if math.pi < var31 then
		var31 -= (-math.pi*2)
	end
	local var32 = (arg1 + var31 / 2 + 12.566370614359172) % (-math.pi*2)
	if math.pi < var32 then
		var32 -= (-math.pi*2)
	end
	return var32
end
function module_upvr.GetEstimatedVRTorsoFrame(arg1) -- Line 187
	--[[ Upvalues[1]:
		[1]: VRService_upvr (readonly)
	]]
	local any_GetUserCFrame_result1 = VRService_upvr:GetUserCFrame(Enum.UserCFrame.Head)
	local _, any_ToEulerAnglesYXZ_result2, _ = any_GetUserCFrame_result1:ToEulerAnglesYXZ()
	local var37
	if not VRService_upvr:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) or not VRService_upvr:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
		arg1.currentTorsoAngle = -any_ToEulerAnglesYXZ_result2
	else
		local var38 = any_GetUserCFrame_result1.Position - VRService_upvr:GetUserCFrame(Enum.UserCFrame.LeftHand).Position
		local _ = any_GetUserCFrame_result1.Position - VRService_upvr:GetUserCFrame(Enum.UserCFrame.RightHand).Position
		local _ = -math.atan2(var38.X, var38.Z)
		var37 = _.Z
		var37 = -math.atan2(_.X, var37) - _
		var37 = (var37 + 12.566370614359172) % (-math.pi*2)
		if math.pi < var37 then
			var37 -= (-math.pi*2)
		end
		var37 = _ + var37 / 2
		var37 = (var37 + 12.566370614359172) % (-math.pi*2)
		if math.pi < var37 then
			var37 -= (-math.pi*2)
		end
		-- KONSTANTERROR: Expression was reused, decompilation is incorrect
		if math.pi < (-any_ToEulerAnglesYXZ_result2 - arg1.currentTorsoAngle + 12.566370614359172) % (-math.pi*2) then
			-- KONSTANTERROR: Expression was reused, decompilation is incorrect
		end
		local var41 = (-any_ToEulerAnglesYXZ_result2 - arg1.currentTorsoAngle + 12.566370614359172) % (-math.pi*2) - (-math.pi*2)
		local var42 = (var37 - arg1.currentTorsoAngle + 12.566370614359172) % (-math.pi*2)
		if math.pi < var42 then
			var42 -= (-math.pi*2)
		end
		var42 = false
		local var43 = var42
		if (-math.pi/2) < var42 then
			-- KONSTANTERROR: Expression was reused, decompilation is incorrect
			if var42 >= (math.pi/2) then
				var43 = false
			else
				var43 = true
			end
		end
		if not var43 then
		end
		local minimum = math.min(var41, var41)
		-- KONSTANTERROR: Expression was reused, decompilation is incorrect
		local maximum = math.max(var41, var41)
		local var46 = 0
		if 0 < minimum then
			var46 = minimum
		elseif maximum < 0 then
			var46 = maximum
		end
		arg1.currentTorsoAngle = var46 + arg1.currentTorsoAngle
	end
	return CFrame.new(any_GetUserCFrame_result1.Position) * CFrame.fromEulerAnglesYXZ(0, -arg1.currentTorsoAngle, 0)
end
function module_upvr.GetActiveController(arg1) -- Line 231
	return arg1.activeController
end
local module_upvr_6 = require(script:WaitForChild("TouchJump"))
function module_upvr.UpdateActiveControlModuleEnabled(arg1) -- Line 236
	--[[ Upvalues[7]:
		[1]: Players_upvr (readonly)
		[2]: UserInputService_upvr (readonly)
		[3]: module_upvr_8 (readonly)
		[4]: module_upvr_7 (readonly)
		[5]: module_upvr_2 (readonly)
		[6]: module_upvr_6 (readonly)
		[7]: GuiService_upvr (readonly)
	]]
	local function _() -- Line 238
		--[[ Upvalues[2]:
			[1]: arg1 (readonly)
			[2]: Players_upvr (copied, readonly)
		]]
		arg1.activeController:Enable(false)
		if arg1.touchJumpController then
			arg1.touchJumpController:Enable(false)
		end
		if arg1.moveFunction then
			arg1.moveFunction(Players_upvr.LocalPlayer, Vector3.new(0, 0, 0), true)
		end
	end
	if not arg1.activeController then
	else
		if not arg1.controlsEnabled then
			arg1.activeController:Enable(false)
			if arg1.touchJumpController then
				arg1.touchJumpController:Enable(false)
			end
			if arg1.moveFunction then
				arg1.moveFunction(Players_upvr.LocalPlayer, Vector3.new(0, 0, 0), true)
			end
			return
		end
		if not GuiService_upvr.TouchControlsEnabled and UserInputService_upvr.PreferredInput == Enum.PreferredInput.Touch and (arg1.activeControlModule == module_upvr_8 or arg1.activeControlModule == module_upvr_7 or arg1.activeControlModule == module_upvr_2) then
			arg1.activeController:Enable(false)
			if arg1.touchJumpController then
				arg1.touchJumpController:Enable(false)
			end
			if arg1.moveFunction then
				arg1.moveFunction(Players_upvr.LocalPlayer, Vector3.new(0, 0, 0), true)
			end
			return
		end
		;(function() -- Line 249
			--[[ Upvalues[7]:
				[1]: arg1 (readonly)
				[2]: UserInputService_upvr (copied, readonly)
				[3]: module_upvr_8 (copied, readonly)
				[4]: module_upvr_7 (copied, readonly)
				[5]: module_upvr_2 (copied, readonly)
				[6]: module_upvr_6 (copied, readonly)
				[7]: Players_upvr (copied, readonly)
			]]
			if arg1.touchControlFrame and UserInputService_upvr.PreferredInput == Enum.PreferredInput.Touch and (arg1.activeControlModule == module_upvr_8 or arg1.activeControlModule == module_upvr_7 or arg1.activeControlModule == module_upvr_2) then
				if not arg1.controllers[module_upvr_6] then
					arg1.controllers[module_upvr_6] = module_upvr_6.new()
				end
				arg1.touchJumpController = arg1.controllers[module_upvr_6]
				arg1.touchJumpController:Enable(true, arg1.touchControlFrame)
			elseif arg1.touchJumpController then
				arg1.touchJumpController:Enable(false)
			end
			local var50
			if arg1.activeControlModule == module_upvr_8 then
				if Players_upvr.LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.UserChoice then
					var50 = false
				else
					var50 = true
				end
				arg1.activeController:Enable(true, var50, arg1.touchJumpController)
			else
				if arg1.touchControlFrame then
					var50 = arg1.touchControlFrame
					arg1.activeController:Enable(true, var50)
					return
				end
				arg1.activeController:Enable(true)
			end
		end)()
	end
end
function module_upvr.Enable(arg1, arg2) -- Line 307
	if arg2 == nil then
		local var51 = true
	end
	if arg1.controlsEnabled == var51 then
	else
		arg1.controlsEnabled = var51
		if not arg1.activeController then return end
		arg1:UpdateActiveControlModuleEnabled()
	end
end
function module_upvr.Disable(arg1) -- Line 322
	arg1:Enable(false)
end
function module_upvr.SelectComputerMovementModule(arg1) -- Line 328
	--[[ Upvalues[7]:
		[1]: UserInputService_upvr (readonly)
		[2]: Players_upvr (readonly)
		[3]: module_upvr_4 (readonly)
		[4]: module_upvr_5 (readonly)
		[5]: UserGameSettings_upvr (readonly)
		[6]: module_upvr_8 (readonly)
		[7]: tbl_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [4] 4. Error Block 2 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [4] 4. Error Block 2 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [8] 7. Error Block 3 start (CF ANALYSIS FAILED)
	do
		return nil, false
	end
	-- KONSTANTERROR: [8] 7. Error Block 3 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [11] 10. Error Block 4 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [11] 10. Error Block 4 end (CF ANALYSIS FAILED)
end
function module_upvr.SelectTouchModule(arg1) -- Line 371
	--[[ Upvalues[3]:
		[1]: Players_upvr (readonly)
		[2]: tbl_upvr (readonly)
		[3]: UserGameSettings_upvr (readonly)
	]]
	local var52
	local DevTouchMovementMode = Players_upvr.LocalPlayer.DevTouchMovementMode
	if DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then
		var52 = tbl_upvr[UserGameSettings_upvr.TouchMovementMode]
	else
		if DevTouchMovementMode == Enum.DevTouchMovementMode.Scriptable then
			return nil, true
		end
		var52 = tbl_upvr[DevTouchMovementMode]
	end
	return var52, true
end
local function getGamepadRightThumbstickPosition_upvr() -- Line 384, Named "getGamepadRightThumbstickPosition"
	--[[ Upvalues[1]:
		[1]: UserInputService_upvr (readonly)
	]]
	for _, v in pairs(UserInputService_upvr:GetGamepadState(Enum.UserInputType.Gamepad1)) do
		if v.KeyCode == Enum.KeyCode.Thumbstick2 then
			return v.Position
		end
	end
	return Vector3.new(0, 0, 0)
end
local Workspace_upvr = game:GetService("Workspace")
function module_upvr.calculateRawMoveVector(arg1, arg2, arg3) -- Line 394
	--[[ Upvalues[3]:
		[1]: Workspace_upvr (readonly)
		[2]: VRService_upvr (readonly)
		[3]: getGamepadRightThumbstickPosition_upvr (readonly)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	local CurrentCamera = Workspace_upvr.CurrentCamera
	if not CurrentCamera then
		return arg3
	end
	local var61
	if VRService_upvr.VREnabled and arg2.RootPart then
		local any_GetEstimatedVRTorsoFrame_result1 = arg1:GetEstimatedVRTorsoFrame()
		if (CurrentCamera.Focus.Position - var61.Position).Magnitude < 3 then
			var61 *= any_GetEstimatedVRTorsoFrame_result1
		else
			var61 = CurrentCamera.CFrame * (any_GetEstimatedVRTorsoFrame_result1.Rotation + any_GetEstimatedVRTorsoFrame_result1.Position * CurrentCamera.HeadScale)
		end
	end
	if arg2:GetState() == Enum.HumanoidStateType.Swimming then
		if VRService_upvr.VREnabled then
			local vector3 = Vector3.new(arg3.X, 0, arg3.Z)
			if vector3.Magnitude < 0.01 then
				return Vector3.new(0, 0, 0)
			end
			local _, any_ToEulerAnglesYXZ_result2_2, _ = var61:ToEulerAnglesYXZ()
			return CFrame.fromEulerAnglesYXZ(-getGamepadRightThumbstickPosition_upvr().Y * 1.3962634015954636, math.atan2(-vector3.X, -vector3.Z) + any_ToEulerAnglesYXZ_result2_2, 0).LookVector
		end
		return var61:VectorToWorldSpace(vector3)
	end
	local _, _, _, any_GetComponents_result4, any_GetComponents_result5, any_GetComponents_result6, _, _, any_GetComponents_result9, _, _, any_GetComponents_result12 = var61:GetComponents()
	local var79
	if any_GetComponents_result9 < 1 and -1 < any_GetComponents_result9 then
		var79 = any_GetComponents_result12
		local _ = any_GetComponents_result6
	else
		var79 = any_GetComponents_result4
	end
	-- KONSTANTERROR: Expression was reused, decompilation is incorrect
	local squareroot = math.sqrt(var79 * var79 + (-any_GetComponents_result5 * math.sign(any_GetComponents_result9)) * (-any_GetComponents_result5 * math.sign(any_GetComponents_result9)))
	-- KONSTANTERROR: Expression was reused, decompilation is incorrect (x2)
	return Vector3.new((var79 * vector3.X + -any_GetComponents_result5 * math.sign(any_GetComponents_result9) * vector3.Z) / squareroot, 0, (var79 * vector3.Z - -any_GetComponents_result5 * math.sign(any_GetComponents_result9) * vector3.X) / squareroot)
end
function module_upvr.OnRenderStepped(arg1, arg2) -- Line 453
	--[[ Upvalues[3]:
		[1]: module_upvr_4 (readonly)
		[2]: VRService_upvr (readonly)
		[3]: Players_upvr (readonly)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	local var95
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [3] 3. Error Block 2 start (CF ANALYSIS FAILED)
	var95 = arg1.activeController.enabled
	-- KONSTANTERROR: [3] 3. Error Block 2 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [8] 6. Error Block 3 start (CF ANALYSIS FAILED)
	var95 = arg1.humanoid
	-- KONSTANTERROR: [8] 6. Error Block 3 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [33] 22. Error Block 41 start (CF ANALYSIS FAILED)
	if 0 < var95.magnitude then
		-- KONSTANTWARNING: Failed to evaluate expression, replaced with nil [38.4]
		nil:CleanupPath()
	else
		nil:OnRenderStepped(arg2)
		var95 = nil:GetMoveVector()
		local any_IsMoveVectorCameraRelative_result1_3 = nil:IsMoveVectorCameraRelative()
	end
	local var97
	if arg1.vehicleController then
		if arg1.activeControlModule ~= module_upvr_4 then
			var97 = false
		else
			var97 = true
		end
		local any_Update_result1, _ = arg1.vehicleController:Update(var95, any_IsMoveVectorCameraRelative_result1_3, var97)
		var95 = any_Update_result1
	end
	if any_IsMoveVectorCameraRelative_result1_3 then
		var95 = arg1:calculateRawMoveVector(arg1.humanoid, var95)
	end
	arg1.inputMoveVector = var95
	if VRService_upvr.VREnabled then
		var95 = arg1:updateVRMoveVector(var95)
	end
	arg1.moveFunction(Players_upvr.LocalPlayer, var95, false)
	local any_GetIsJumping_result1 = arg1.activeController:GetIsJumping()
	if not any_GetIsJumping_result1 then
		any_GetIsJumping_result1 = arg1.touchJumpController
		if any_GetIsJumping_result1 then
			any_GetIsJumping_result1 = arg1.touchJumpController:GetIsJumping()
		end
	end
	arg1.humanoid.Jump = any_GetIsJumping_result1
	-- KONSTANTERROR: [33] 22. Error Block 41 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [119] 83. Error Block 25 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [119] 83. Error Block 25 end (CF ANALYSIS FAILED)
end
function module_upvr.updateVRMoveVector(arg1, arg2) -- Line 502
	--[[ Upvalues[1]:
		[1]: VRService_upvr (readonly)
	]]
	local CurrentCamera_2 = workspace.CurrentCamera
	local var102
	if (CurrentCamera_2.Focus.Position - CurrentCamera_2.CFrame.Position).Magnitude < 5 then
		var102 = true
	end
	if arg2.Magnitude == 0 and var102 and VRService_upvr.AvatarGestures and arg1.humanoid and not arg1.humanoid.Sit then
		local any_GetUserCFrame_result1_2 = VRService_upvr:GetUserCFrame(Enum.UserCFrame.Head)
		local var104 = (CurrentCamera_2.CFrame * (any_GetUserCFrame_result1_2.Rotation + any_GetUserCFrame_result1_2.Position * CurrentCamera_2.HeadScale) * CFrame.new(0, -0.7 * arg1.humanoid.RootPart.Size.Y / 2, 0)).Position - arg1.humanoid.RootPart.CFrame.Position
		return Vector3.new(var104.x, 0, var104.z)
	end
	return arg2
end
function module_upvr.OnHumanoidSeated(arg1, arg2, arg3) -- Line 527
	--[[ Upvalues[1]:
		[1]: Value_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [7] 7. Error Block 12 start (CF ANALYSIS FAILED)
	if not arg1.vehicleController then
		arg1.vehicleController = arg1.vehicleController.new(Value_upvr)
	end
	arg1.vehicleController:Enable(true, arg3)
	do
		return
	end
	-- KONSTANTERROR: [7] 7. Error Block 12 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [26] 20. Error Block 10 start (CF ANALYSIS FAILED)
	if arg1.vehicleController then
		arg1.vehicleController:Enable(false, arg3)
	end
	-- KONSTANTERROR: [26] 20. Error Block 10 end (CF ANALYSIS FAILED)
end
function module_upvr.OnCharacterAdded(arg1, arg2) -- Line 542
	arg1.humanoid = arg2:FindFirstChildOfClass("Humanoid")
	while not arg1.humanoid do
		arg2.ChildAdded:wait()
		arg1.humanoid = arg2:FindFirstChildOfClass("Humanoid")
	end
	if arg1.humanoidSeatedConn then
		arg1.humanoidSeatedConn:Disconnect()
		arg1.humanoidSeatedConn = nil
	end
	arg1.humanoidSeatedConn = arg1.humanoid.Seated:Connect(function(arg1_2, arg2_2) -- Line 553
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		arg1:OnHumanoidSeated(arg1_2, arg2_2)
	end)
	arg1:UpdateMovementMode()
end
function module_upvr.OnCharacterRemoving(arg1, arg2) -- Line 560
	arg1.humanoid = nil
	arg1:UpdateMovementMode()
end
function module_upvr.UpdateTouchGuiVisibility(arg1) -- Line 566
	--[[ Upvalues[2]:
		[1]: GuiService_upvr (readonly)
		[2]: UserInputService_upvr (readonly)
	]]
	local var107
	if var107 then
		var107 = GuiService_upvr.TouchControlsEnabled
		if var107 then
			if UserInputService_upvr.PreferredInput ~= Enum.PreferredInput.Touch then
				var107 = false
			else
				var107 = true
			end
		end
	end
	if var107 and not arg1.touchGui then
		arg1:CreateTouchGuiContainer()
	end
	if arg1.touchGui then
		arg1.touchGui.Enabled = not not var107
	end
end
function module_upvr.SwitchToController(arg1, arg2) -- Line 585
	--[[ Upvalues[1]:
		[1]: Value_upvr (readonly)
	]]
	if not arg2 then
		if arg1.activeController then
			arg1.activeController:Enable(false)
		end
		arg1.activeController = nil
		arg1.activeControlModule = nil
	else
		if not arg1.controllers[arg2] then
			arg1.controllers[arg2] = arg2.new(Value_upvr)
		end
		if arg1.activeController ~= arg1.controllers[arg2] then
			if arg1.activeController then
				arg1.activeController:Enable(false)
			end
			arg1.activeController = arg1.controllers[arg2]
			arg1.activeControlModule = arg2
			arg1:UpdateActiveControlModuleEnabled()
		end
	end
end
function module_upvr.UpdateMovementMode(arg1) -- Line 624
	--[[ Upvalues[1]:
		[1]: UserInputService_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	arg1:UpdateTouchGuiVisibility()
	local PreferredInput = UserInputService_upvr.PreferredInput
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [17] 12. Error Block 4 start (CF ANALYSIS FAILED)
	arg1:SwitchToController(PreferredInput)
	do
		return
	end
	-- KONSTANTERROR: [17] 12. Error Block 4 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [22] 16. Error Block 5 start (CF ANALYSIS FAILED)
	arg1:SwitchToController(arg1:SelectComputerMovementModule())
	-- KONSTANTERROR: [22] 16. Error Block 5 end (CF ANALYSIS FAILED)
end
local var109_upvw = pcall_result1 and pcall_result2
function module_upvr.CreateTouchGuiContainer(arg1) -- Line 640
	--[[ Upvalues[1]:
		[1]: var109_upvw (read and write)
	]]
	if not arg1.playerGui then
	else
		if arg1.touchGui then
			arg1.touchGui:Destroy()
		end
		arg1.touchGui = Instance.new("ScreenGui")
		arg1.touchGui.Name = "TouchGui"
		arg1.touchGui.ResetOnSpawn = false
		arg1.touchGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		if var109_upvw then
			arg1.touchGui.ClipToDeviceSafeArea = false
		end
		arg1.touchControlFrame = Instance.new("Frame")
		arg1.touchControlFrame.Name = "TouchControlFrame"
		arg1.touchControlFrame.Size = UDim2.new(1, 0, 1, 0)
		arg1.touchControlFrame.BackgroundTransparency = 1
		arg1.touchControlFrame.Parent = arg1.touchGui
		arg1.touchGui.Parent = arg1.playerGui
	end
end
function module_upvr.GetClickToMoveController(arg1) -- Line 666
	--[[ Upvalues[2]:
		[1]: module_upvr_8 (readonly)
		[2]: Value_upvr (readonly)
	]]
	if not arg1.controllers[module_upvr_8] then
		arg1.controllers[module_upvr_8] = module_upvr_8.new(Value_upvr)
	end
	return arg1.controllers[module_upvr_8]
end
return module_upvr.new()
--------------------
📂 [SERVICE: ControlModule]
========================================

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.ControlModule.Keyboard
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:09:28
-- Luau version 6, Types version 3
-- Time taken: 0.021576 seconds

local zero_vector3_upvr = Vector3.new()
local module_upvr = require(script.Parent:WaitForChild("BaseCharacterController"))
local setmetatable_result1_2_upvr = setmetatable({}, module_upvr)
setmetatable_result1_2_upvr.__index = setmetatable_result1_2_upvr
function setmetatable_result1_2_upvr.new(arg1) -- Line 22
	--[[ Upvalues[2]:
		[1]: module_upvr (readonly)
		[2]: setmetatable_result1_2_upvr (readonly)
	]]
	local setmetatable_result1 = setmetatable(module_upvr.new(), setmetatable_result1_2_upvr)
	setmetatable_result1.CONTROL_ACTION_PRIORITY = arg1
	setmetatable_result1.forwardValue = 0
	setmetatable_result1.backwardValue = 0
	setmetatable_result1.leftValue = 0
	setmetatable_result1.rightValue = 0
	setmetatable_result1.jumpEnabled = true
	return setmetatable_result1
end
function setmetatable_result1_2_upvr.Enable(arg1, arg2) -- Line 37
	--[[ Upvalues[1]:
		[1]: zero_vector3_upvr (readonly)
	]]
	if arg2 == arg1.enabled then
		return true
	end
	arg1.forwardValue = 0
	arg1.backwardValue = 0
	arg1.leftValue = 0
	arg1.rightValue = 0
	arg1.moveVector = zero_vector3_upvr
	arg1.jumpRequested = false
	arg1:UpdateJump()
	if arg2 then
		arg1:BindContextActions()
		arg1:ConnectFocusEventListeners()
	else
		arg1._connectionUtil:disconnectAll()
	end
	arg1.enabled = arg2
	return true
end
function setmetatable_result1_2_upvr.UpdateMovement(arg1, arg2) -- Line 64
	--[[ Upvalues[1]:
		[1]: zero_vector3_upvr (readonly)
	]]
	if arg2 == Enum.UserInputState.Cancel then
		arg1.moveVector = zero_vector3_upvr
	else
		arg1.moveVector = Vector3.new(arg1.leftValue + arg1.rightValue, 0, arg1.forwardValue + arg1.backwardValue)
	end
end
function setmetatable_result1_2_upvr.UpdateJump(arg1) -- Line 72
	arg1.isJumping = arg1.jumpRequested
end
local ContextActionService_upvr = game:GetService("ContextActionService")
function setmetatable_result1_2_upvr.BindContextActions(arg1) -- Line 76
	--[[ Upvalues[1]:
		[1]: ContextActionService_upvr (readonly)
	]]
	ContextActionService_upvr:BindActionAtPriority("moveForwardAction", function(arg1_2, arg2, arg3) -- Line 82
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		local var7
		if arg2 == Enum.UserInputState.Begin then
			var7 = -1
		else
			var7 = 0
		end
		arg1.forwardValue = var7
		arg1:UpdateMovement(arg2)
		return Enum.ContextActionResult.Pass
	end, false, arg1.CONTROL_ACTION_PRIORITY, Enum.PlayerActions.CharacterForward)
	ContextActionService_upvr:BindActionAtPriority("moveBackwardAction", function(arg1_3, arg2, arg3) -- Line 88
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		local var9
		if arg2 == Enum.UserInputState.Begin then
			var9 = 1
		else
			var9 = 0
		end
		arg1.backwardValue = var9
		arg1:UpdateMovement(arg2)
		return Enum.ContextActionResult.Pass
	end, false, arg1.CONTROL_ACTION_PRIORITY, Enum.PlayerActions.CharacterBackward)
	ContextActionService_upvr:BindActionAtPriority("moveLeftAction", function(arg1_4, arg2, arg3) -- Line 94
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		local var11
		if arg2 == Enum.UserInputState.Begin then
			var11 = -1
		else
			var11 = 0
		end
		arg1.leftValue = var11
		arg1:UpdateMovement(arg2)
		return Enum.ContextActionResult.Pass
	end, false, arg1.CONTROL_ACTION_PRIORITY, Enum.PlayerActions.CharacterLeft)
	ContextActionService_upvr:BindActionAtPriority("moveRightAction", function(arg1_5, arg2, arg3) -- Line 100
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		local var13
		if arg2 == Enum.UserInputState.Begin then
			var13 = 1
		else
			var13 = 0
		end
		arg1.rightValue = var13
		arg1:UpdateMovement(arg2)
		return Enum.ContextActionResult.Pass
	end, false, arg1.CONTROL_ACTION_PRIORITY, Enum.PlayerActions.CharacterRight)
	ContextActionService_upvr:BindActionAtPriority("jumpAction", function(arg1_6, arg2, arg3) -- Line 106
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		local jumpEnabled = arg1.jumpEnabled
		if jumpEnabled then
			if arg2 ~= Enum.UserInputState.Begin then
				jumpEnabled = false
			else
				jumpEnabled = true
			end
		end
		arg1.jumpRequested = jumpEnabled
		arg1:UpdateJump()
		return Enum.ContextActionResult.Pass
	end, false, arg1.CONTROL_ACTION_PRIORITY, Enum.PlayerActions.CharacterJump)
	arg1._connectionUtil:trackBoundFunction("moveForwardAction", function() -- Line 125
		--[[ Upvalues[1]:
			[1]: ContextActionService_upvr (copied, readonly)
		]]
		ContextActionService_upvr:UnbindAction("moveForwardAction")
	end)
	arg1._connectionUtil:trackBoundFunction("moveBackwardAction", function() -- Line 126
		--[[ Upvalues[1]:
			[1]: ContextActionService_upvr (copied, readonly)
		]]
		ContextActionService_upvr:UnbindAction("moveBackwardAction")
	end)
	arg1._connectionUtil:trackBoundFunction("moveLeftAction", function() -- Line 127
		--[[ Upvalues[1]:
			[1]: ContextActionService_upvr (copied, readonly)
		]]
		ContextActionService_upvr:UnbindAction("moveLeftAction")
	end)
	arg1._connectionUtil:trackBoundFunction("moveRightAction", function() -- Line 128
		--[[ Upvalues[1]:
			[1]: ContextActionService_upvr (copied, readonly)
		]]
		ContextActionService_upvr:UnbindAction("moveRightAction")
	end)
	arg1._connectionUtil:trackBoundFunction("jumpAction", function() -- Line 129
		--[[ Upvalues[1]:
			[1]: ContextActionService_upvr (copied, readonly)
		]]
		ContextActionService_upvr:UnbindAction("jumpAction")
	end)
end
local UserInputService_upvr = game:GetService("UserInputService")
function setmetatable_result1_2_upvr.ConnectFocusEventListeners(arg1) -- Line 132
	--[[ Upvalues[2]:
		[1]: zero_vector3_upvr (readonly)
		[2]: UserInputService_upvr (readonly)
	]]
	local function onFocusReleased() -- Line 133
		--[[ Upvalues[2]:
			[1]: arg1 (readonly)
			[2]: zero_vector3_upvr (copied, readonly)
		]]
		arg1.moveVector = zero_vector3_upvr
		arg1.forwardValue = 0
		arg1.backwardValue = 0
		arg1.leftValue = 0
		arg1.rightValue = 0
		arg1.jumpRequested = false
		arg1:UpdateJump()
	end
	arg1._connectionUtil:trackConnection("textBoxFocusReleased", UserInputService_upvr.TextBoxFocusReleased:Connect(onFocusReleased))
	arg1._connectionUtil:trackConnection("textBoxFocused", UserInputService_upvr.TextBoxFocused:Connect(function(arg1_7) -- Line 143, Named "onTextFocusGained"
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		arg1.jumpRequested = false
		arg1:UpdateJump()
	end))
	arg1._connectionUtil:trackConnection("windowFocusReleased", UserInputService_upvr.WindowFocused:Connect(onFocusReleased))
end
return setmetatable_result1_2_upvr
--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.ControlModule.BaseCharacterController
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:09:28
-- Luau version 6, Types version 3
-- Time taken: 0.002144 seconds

local module_upvr_2 = {}
module_upvr_2.__index = module_upvr_2
local zero_vector3_upvr = Vector3.new()
local module_upvr = require(script.Parent.Parent:WaitForChild("CommonUtils"):WaitForChild("ConnectionUtil"))
function module_upvr_2.new() -- Line 33
	--[[ Upvalues[3]:
		[1]: module_upvr_2 (readonly)
		[2]: zero_vector3_upvr (readonly)
		[3]: module_upvr (readonly)
	]]
	local setmetatable_result1 = setmetatable({}, module_upvr_2)
	setmetatable_result1.enabled = false
	setmetatable_result1.moveVector = zero_vector3_upvr
	setmetatable_result1.moveVectorIsCameraRelative = true
	setmetatable_result1.isJumping = false
	setmetatable_result1._connectionUtil = module_upvr.new()
	return setmetatable_result1
end
function module_upvr_2.GetMoveVector(arg1) -- Line 45
	return arg1.moveVector
end
function module_upvr_2.IsMoveVectorCameraRelative(arg1) -- Line 49
	return arg1.moveVectorIsCameraRelative
end
function module_upvr_2.GetIsJumping(arg1) -- Line 53
	return arg1.isJumping
end
function module_upvr_2.Enable(arg1, arg2) -- Line 59
	error("BaseCharacterController:Enable must be overridden in derived classes and should not be called.")
	return false
end
return module_upvr_2
--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.ControlModule.Gamepad
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:09:28
-- Luau version 6, Types version 3
-- Time taken: 0.013202 seconds

local UserInputService_upvr = game:GetService("UserInputService")
local ContextActionService_upvr = game:GetService("ContextActionService")
local None_upvr = Enum.UserInputType.None
local module_upvr = require(script.Parent:WaitForChild("BaseCharacterController"))
local setmetatable_result1_upvr = setmetatable({}, module_upvr)
setmetatable_result1_upvr.__index = setmetatable_result1_upvr
function setmetatable_result1_upvr.new(arg1) -- Line 23
	--[[ Upvalues[3]:
		[1]: module_upvr (readonly)
		[2]: setmetatable_result1_upvr (readonly)
		[3]: None_upvr (readonly)
	]]
	local setmetatable_result1 = setmetatable(module_upvr.new(), setmetatable_result1_upvr)
	setmetatable_result1.CONTROL_ACTION_PRIORITY = arg1
	setmetatable_result1.forwardValue = 0
	setmetatable_result1.backwardValue = 0
	setmetatable_result1.leftValue = 0
	setmetatable_result1.rightValue = 0
	setmetatable_result1.activeGamepad = None_upvr
	setmetatable_result1.gamepadConnectedConn = nil
	setmetatable_result1.gamepadDisconnectedConn = nil
	return setmetatable_result1
end
function setmetatable_result1_upvr.Enable(arg1, arg2) -- Line 39
	--[[ Upvalues[1]:
		[1]: None_upvr (readonly)
	]]
	if arg2 == arg1.enabled then
		return true
	end
	arg1.forwardValue = 0
	arg1.backwardValue = 0
	arg1.leftValue = 0
	arg1.rightValue = 0
	arg1.moveVector = Vector3.new(0, 0, 0)
	arg1.isJumping = false
	if arg2 then
		arg1.activeGamepad = arg1:GetHighestPriorityGamepad()
		if arg1.activeGamepad ~= None_upvr then
			arg1:BindContextActions()
			arg1:ConnectGamepadConnectionListeners()
		else
			return false
		end
	else
		arg1:UnbindContextActions()
		arg1:DisconnectGamepadConnectionListeners()
		arg1.activeGamepad = None_upvr
	end
	arg1.enabled = arg2
	return true
end
function setmetatable_result1_upvr.GetHighestPriorityGamepad(arg1) -- Line 75
	--[[ Upvalues[2]:
		[1]: UserInputService_upvr (readonly)
		[2]: None_upvr (readonly)
	]]
	local var14
	for _, v in pairs(UserInputService_upvr:GetConnectedGamepads()) do
		if v.Value < var14.Value then
			var14 = v
		end
	end
	return var14
end
function setmetatable_result1_upvr.BindContextActions(arg1) -- Line 86
	--[[ Upvalues[2]:
		[1]: None_upvr (readonly)
		[2]: ContextActionService_upvr (readonly)
	]]
	if arg1.activeGamepad == None_upvr then
		return false
	end
	ContextActionService_upvr:BindActivate(arg1.activeGamepad, Enum.KeyCode.ButtonR2)
	ContextActionService_upvr:BindActionAtPriority("jumpAction", function(arg1_2, arg2, arg3) -- Line 93
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		local var16
		if arg2 ~= Enum.UserInputState.Begin then
			var16 = false
		else
			var16 = true
		end
		arg1.isJumping = var16
		return Enum.ContextActionResult.Sink
	end, false, arg1.CONTROL_ACTION_PRIORITY, Enum.KeyCode.ButtonA)
	ContextActionService_upvr:BindActionAtPriority("moveThumbstick", function(arg1_3, arg2, arg3) -- Line 98
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		if arg2 == Enum.UserInputState.Cancel then
			arg1.moveVector = Vector3.new(0, 0, 0)
			return Enum.ContextActionResult.Sink
		end
		if arg1.activeGamepad ~= arg3.UserInputType then
			return Enum.ContextActionResult.Pass
		end
		if arg3.KeyCode ~= Enum.KeyCode.Thumbstick1 then return end
		if 0.2 < arg3.Position.magnitude then
			arg1.moveVector = Vector3.new(arg3.Position.X, 0, -arg3.Position.Y)
		else
			arg1.moveVector = Vector3.new(0, 0, 0)
		end
		return Enum.ContextActionResult.Sink
	end, false, arg1.CONTROL_ACTION_PRIORITY, Enum.KeyCode.Thumbstick1)
	return true
end
function setmetatable_result1_upvr.UnbindContextActions(arg1) -- Line 127
	--[[ Upvalues[2]:
		[1]: None_upvr (readonly)
		[2]: ContextActionService_upvr (readonly)
	]]
	if arg1.activeGamepad ~= None_upvr then
		ContextActionService_upvr:UnbindActivate(arg1.activeGamepad, Enum.KeyCode.ButtonR2)
	end
	ContextActionService_upvr:UnbindAction("moveThumbstick")
	ContextActionService_upvr:UnbindAction("jumpAction")
end
function setmetatable_result1_upvr.OnNewGamepadConnected(arg1) -- Line 135
	--[[ Upvalues[1]:
		[1]: None_upvr (readonly)
	]]
	local any_GetHighestPriorityGamepad_result1_2 = arg1:GetHighestPriorityGamepad()
	if any_GetHighestPriorityGamepad_result1_2 == arg1.activeGamepad then
	else
		if any_GetHighestPriorityGamepad_result1_2 == None_upvr then
			warn("Gamepad:OnNewGamepadConnected found no connected gamepads")
			arg1:UnbindContextActions()
			return
		end
		if arg1.activeGamepad ~= None_upvr then
			arg1:UnbindContextActions()
		end
		arg1.activeGamepad = any_GetHighestPriorityGamepad_result1_2
		arg1:BindContextActions()
	end
end
function setmetatable_result1_upvr.OnCurrentGamepadDisconnected(arg1) -- Line 162
	--[[ Upvalues[2]:
		[1]: None_upvr (readonly)
		[2]: ContextActionService_upvr (readonly)
	]]
	if arg1.activeGamepad ~= None_upvr then
		ContextActionService_upvr:UnbindActivate(arg1.activeGamepad, Enum.KeyCode.ButtonR2)
	end
	local any_GetHighestPriorityGamepad_result1 = arg1:GetHighestPriorityGamepad()
	if arg1.activeGamepad ~= None_upvr and any_GetHighestPriorityGamepad_result1 == arg1.activeGamepad then
		warn("Gamepad:OnCurrentGamepadDisconnected found the supposedly disconnected gamepad in connectedGamepads.")
		arg1:UnbindContextActions()
		arg1.activeGamepad = None_upvr
	else
		if any_GetHighestPriorityGamepad_result1 == None_upvr then
			arg1:UnbindContextActions()
			arg1.activeGamepad = None_upvr
			return
		end
		arg1.activeGamepad = any_GetHighestPriorityGamepad_result1
		ContextActionService_upvr:BindActivate(arg1.activeGamepad, Enum.KeyCode.ButtonR2)
	end
end
function setmetatable_result1_upvr.ConnectGamepadConnectionListeners(arg1) -- Line 187
	--[[ Upvalues[1]:
		[1]: UserInputService_upvr (readonly)
	]]
	arg1.gamepadConnectedConn = UserInputService_upvr.GamepadConnected:Connect(function(arg1_4) -- Line 188
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		arg1:OnNewGamepadConnected()
	end)
	arg1.gamepadDisconnectedConn = UserInputService_upvr.GamepadDisconnected:Connect(function(arg1_5) -- Line 192
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		if arg1.activeGamepad == arg1_5 then
			arg1:OnCurrentGamepadDisconnected()
		end
	end)
end
function setmetatable_result1_upvr.DisconnectGamepadConnectionListeners(arg1) -- Line 200
	if arg1.gamepadConnectedConn then
		arg1.gamepadConnectedConn:Disconnect()
		arg1.gamepadConnectedConn = nil
	end
	if arg1.gamepadDisconnectedConn then
		arg1.gamepadDisconnectedConn:Disconnect()
		arg1.gamepadDisconnectedConn = nil
	end
end
return setmetatable_result1_upvr
--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.ControlModule.DynamicThumbstick
KONSTANTERROR: After: K:0: attempt to index nil with 'debug_name'
K
K
K
K
K
K
K

--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.ControlModule.TouchThumbstick
KONSTANTERROR: After: invalid argument #1 to 'create' (size out of range)
K
K
K
K
K
K
K

--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.ControlModule.ClickToMoveController
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:09:30
-- Luau version 6, Types version 3
-- Time taken: 0.182901 seconds

local pcall_result1, pcall_result2 = pcall(function() -- Line 10
	return UserSettings():IsUserFeatureEnabled("UserExcludeNonCollidableForPathfinding")
end)
local pcall_result1_2, pcall_result2_2 = pcall(function() -- Line 14
	return UserSettings():IsUserFeatureEnabled("UserClickToMoveSupportAgentCanClimb2")
end)
local UserInputService_upvr = game:GetService("UserInputService")
local Players_upvr = game:GetService("Players")
local Workspace_upvr = game:GetService("Workspace")
local any_getUserFlag_result1_upvr = require(script.Parent.Parent:WaitForChild("CommonUtils"):WaitForChild("FlagUtil")).getUserFlag("UserRaycastUpdateAPI")
local var11_upvw = true
local var12_upvw = true
local var13_upvw = false
local var14_upvw = 1
local var15_upvw = 8
local tbl_4_upvr = {
	[Enum.KeyCode.W] = true;
	[Enum.KeyCode.A] = true;
	[Enum.KeyCode.S] = true;
	[Enum.KeyCode.D] = true;
	[Enum.KeyCode.Up] = true;
	[Enum.KeyCode.Down] = true;
}
local LocalPlayer_upvr = Players_upvr.LocalPlayer
local module_upvr = require(script.Parent:WaitForChild("ClickToMoveDisplay"))
local RaycastParams_new_result1_upvr = RaycastParams.new()
RaycastParams_new_result1_upvr.FilterType = Enum.RaycastFilterType.Exclude
local tbl_6_upvr = {}
if not any_getUserFlag_result1_upvr then
	local function FindCharacterAncestor_upvr(arg1) -- Line 65, Named "FindCharacterAncestor"
		--[[ Upvalues[1]:
			[1]: FindCharacterAncestor_upvr (readonly)
		]]
		if arg1 then
			local class_Humanoid = arg1:FindFirstChildOfClass("Humanoid")
			if class_Humanoid then
				return arg1, class_Humanoid
			end
			return FindCharacterAncestor_upvr(arg1.Parent)
		end
	end
	tbl_6_upvr.FindCharacterAncestor = FindCharacterAncestor_upvr
	local function findPlayerHumanoid_upvr(arg1, arg2, arg3) -- Line 77, Named "Raycast"
		--[[ Upvalues[3]:
			[1]: Workspace_upvr (readonly)
			[2]: FindCharacterAncestor_upvr (readonly)
			[3]: findPlayerHumanoid_upvr (readonly)
		]]
		local var32 = arg3
		if not var32 then
			var32 = {}
		end
		local var33 = var32
		local any_FindPartOnRayWithIgnoreList_result1, any_FindPartOnRayWithIgnoreList_result2_2, any_FindPartOnRayWithIgnoreList_result3_2, any_FindPartOnRayWithIgnoreList_result4_2 = Workspace_upvr:FindPartOnRayWithIgnoreList(arg1, var33)
		if any_FindPartOnRayWithIgnoreList_result1 then
			if arg2 then
				local var38
				if any_FindPartOnRayWithIgnoreList_result1.CanCollide == false then
					if any_FindPartOnRayWithIgnoreList_result1 then
						local class_Humanoid_2 = any_FindPartOnRayWithIgnoreList_result1:FindFirstChildOfClass("Humanoid")
						if class_Humanoid_2 then
							var38 = class_Humanoid_2
						else
							local _, FindCharacterAncestor_result2 = FindCharacterAncestor_upvr(any_FindPartOnRayWithIgnoreList_result1.Parent)
							var38 = FindCharacterAncestor_result2
						end
					else
						var38 = nil
					end
					if var38 == nil then
						table.insert(var33, any_FindPartOnRayWithIgnoreList_result1)
						return findPlayerHumanoid_upvr(arg1, arg2, var33)
					end
				end
			end
			return any_FindPartOnRayWithIgnoreList_result1, any_FindPartOnRayWithIgnoreList_result2_2, any_FindPartOnRayWithIgnoreList_result3_2, any_FindPartOnRayWithIgnoreList_result4_2
		end
		return nil, nil
	end
	tbl_6_upvr.Raycast = findPlayerHumanoid_upvr
end
FindCharacterAncestor_upvr = {}
local var42_upvr = FindCharacterAncestor_upvr
function findPlayerHumanoid_upvr(arg1) -- Line 99, Named "findPlayerHumanoid"
	--[[ Upvalues[1]:
		[1]: var42_upvr (readonly)
	]]
	local var43 = arg1
	if var43 then
		var43 = arg1.Character
	end
	if var43 then
		local var44 = var42_upvr[arg1]
		if var44 and var44.Parent == var43 then
			return var44
		end
		var42_upvr[arg1] = nil
		local class_Humanoid_7 = var43:FindFirstChildOfClass("Humanoid")
		if class_Humanoid_7 then
			var42_upvr[arg1] = class_Humanoid_7
		end
		return class_Humanoid_7
	end
end
local var46_upvw
local var47_upvw
local function _() -- Line 123, Named "GetCharacter"
	--[[ Upvalues[1]:
		[1]: LocalPlayer_upvr (readonly)
	]]
	local var48 = LocalPlayer_upvr
	if var48 then
		var48 = LocalPlayer_upvr.Character
	end
	return var48
end
local var49_upvw
local var50_upvw
local CollectionService_upvr = game:GetService("CollectionService")
local function UpdateIgnoreTag_upvr(arg1) -- Line 127, Named "UpdateIgnoreTag"
	--[[ Upvalues[6]:
		[1]: var47_upvw (read and write)
		[2]: var49_upvw (read and write)
		[3]: var50_upvw (read and write)
		[4]: var46_upvw (read and write)
		[5]: LocalPlayer_upvr (readonly)
		[6]: CollectionService_upvr (readonly)
	]]
	if arg1 == var47_upvw then
	else
		if var49_upvw then
			var49_upvw:Disconnect()
			var49_upvw = nil
		end
		if var50_upvw then
			var50_upvw:Disconnect()
			var50_upvw = nil
		end
		var47_upvw = arg1
		local tbl_5 = {}
		local var57 = LocalPlayer_upvr
		if var57 then
			var57 = LocalPlayer_upvr.Character
		end
		tbl_5[1] = var57
		var46_upvw = tbl_5
		if var47_upvw ~= nil then
			for _, v_7 in ipairs(CollectionService_upvr:GetTagged(var47_upvw)) do
				table.insert(var46_upvw, v_7)
			end
			var49_upvw = CollectionService_upvr:GetInstanceAddedSignal(var47_upvw):Connect(function(arg1_2) -- Line 147
				--[[ Upvalues[1]:
					[1]: var46_upvw (copied, read and write)
				]]
				table.insert(var46_upvw, arg1_2)
			end)
			var50_upvw = CollectionService_upvr:GetInstanceRemovedSignal(var47_upvw):Connect(function(arg1_3) -- Line 151
				--[[ Upvalues[1]:
					[1]: var46_upvw (copied, read and write)
				]]
				for i_8 = 1, #var46_upvw do
					if var46_upvw[i_8] == arg1_3 then
						var46_upvw[i_8] = var46_upvw[#var46_upvw]
						table.remove(var46_upvw)
						return
					end
				end
			end)
		end
	end
end
local function _() -- Line 163, Named "getIgnoreList"
	--[[ Upvalues[2]:
		[1]: var46_upvw (read and write)
		[2]: LocalPlayer_upvr (readonly)
	]]
	if var46_upvw then
		return var46_upvw
	end
	var46_upvw = {}
	assert(var46_upvw, "")
	local var64 = LocalPlayer_upvr
	if var64 then
		var64 = LocalPlayer_upvr.Character
	end
	table.insert(var46_upvw, var64)
	return var46_upvw
end
local function _(arg1, arg2) -- Line 173, Named "minV"
	return Vector3.new(math.min(arg1.X, arg2.X), math.min(arg1.Y, arg2.Y), math.min(arg1.Z, arg2.Z))
end
local function _(arg1, arg2) -- Line 176, Named "maxV"
	return Vector3.new(math.max(arg1.X, arg2.X), math.max(arg1.Y, arg2.Y), math.max(arg1.Z, arg2.Z))
end
local function getCollidableExtentsSize_upvr(arg1) -- Line 179, Named "getCollidableExtentsSize"
	if arg1 == nil or arg1.PrimaryPart == nil then return end
	assert(arg1, "")
	assert(arg1.PrimaryPart, "")
	for _, v in pairs(arg1:GetDescendants()) do
		if v:IsA("BasePart") and v.CanCollide then
			local vector3 = Vector3.new(v.Size.X / 2, v.Size.Y / 2, v.Size.Z / 2)
			for _, v_2 in ipairs({Vector3.new(vector3.X, vector3.Y, vector3.Z), Vector3.new(vector3.X, vector3.Y, -vector3.Z), Vector3.new(vector3.X, -vector3.Y, vector3.Z), Vector3.new(vector3.X, -vector3.Y, -vector3.Z), Vector3.new(-vector3.X, vector3.Y, vector3.Z), Vector3.new(-vector3.X, vector3.Y, -vector3.Z), Vector3.new(-vector3.X, -vector3.Y, vector3.Z), Vector3.new(-vector3.X, -vector3.Y, -vector3.Z)}) do
				local var81 = arg1.PrimaryPart.CFrame:Inverse() * v.CFrame * v_2
				local const_vector = Vector3.new(math.huge, math.huge, math.huge)
				local const_vector_2 = Vector3.new((-math.huge), (-math.huge), (-math.huge))
				local var84
			end
		end
	end
	local var85 = Vector3.new(math.max(const_vector_2.X, var81.X), math.max(const_vector_2.Y, var81.Y), math.max(const_vector_2.Z, var81.Z)) - Vector3.new(math.min(const_vector.X, var81.X), math.min(const_vector.Y, var81.Y), math.min(const_vector.Z, var81.Z))
	if var85.X < 0 or var85.Y < 0 or var85.Z < 0 then
		return nil
	end
	return var85
end
local var86_upvr = pcall_result1 and pcall_result2
local var87_upvr = pcall_result1_2 and pcall_result2_2
local PathfindingService_upvr = game:GetService("PathfindingService")
local function Pather_upvr(arg1, arg2, arg3) -- Line 214, Named "Pather"
	--[[ Upvalues[15]:
		[1]: var13_upvw (read and write)
		[2]: LocalPlayer_upvr (readonly)
		[3]: var42_upvr (readonly)
		[4]: var14_upvw (read and write)
		[5]: var86_upvr (readonly)
		[6]: getCollidableExtentsSize_upvr (readonly)
		[7]: var87_upvr (readonly)
		[8]: PathfindingService_upvr (readonly)
		[9]: var11_upvw (read and write)
		[10]: module_upvr (readonly)
		[11]: var15_upvw (read and write)
		[12]: any_getUserFlag_result1_upvr (readonly)
		[13]: RaycastParams_new_result1_upvr (readonly)
		[14]: var46_upvw (read and write)
		[15]: Workspace_upvr (readonly)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	-- KONSTANTERROR: [0] 1. Error Block 112 start (CF ANALYSIS FAILED)
	local module_upvr_2 = {}
	local var141
	if arg3 ~= nil then
		local _ = arg3
	else
	end
	module_upvr_2.Cancelled = false
	module_upvr_2.Started = false
	module_upvr_2.Finished = Instance.new("BindableEvent")
	module_upvr_2.PathFailed = Instance.new("BindableEvent")
	module_upvr_2.PathComputing = false
	module_upvr_2.PathComputed = false
	module_upvr_2.OriginalTargetPoint = arg1
	module_upvr_2.TargetPoint = arg1
	module_upvr_2.TargetSurfaceNormal = arg2
	module_upvr_2.DiedConn = nil
	module_upvr_2.SeatedConn = nil
	module_upvr_2.BlockedConn = nil
	module_upvr_2.TeleportedConn = nil
	module_upvr_2.CurrentPoint = 0
	module_upvr_2.HumanoidOffsetFromPath = Vector3.new(0, 0, 0)
	module_upvr_2.CurrentWaypointPosition = nil
	module_upvr_2.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0)
	module_upvr_2.CurrentWaypointPlaneDistance = 0
	module_upvr_2.CurrentWaypointNeedsJump = false
	module_upvr_2.CurrentHumanoidPosition = Vector3.new(0, 0, 0)
	module_upvr_2.CurrentHumanoidVelocity = 0
	module_upvr_2.NextActionMoveDirection = Vector3.new(0, 0, 0)
	module_upvr_2.NextActionJump = false
	module_upvr_2.Timeout = 0
	local var143 = LocalPlayer_upvr
	var141 = var143
	if var141 then
		var141 = var143.Character
	end
	if var141 then
		local var144 = var42_upvr[var143]
		if var144 and var144.Parent == var141 then
		else
			var42_upvr[var143] = nil
			local class_Humanoid_8 = var141:FindFirstChildOfClass("Humanoid")
			if class_Humanoid_8 then
				var42_upvr[var143] = class_Humanoid_8
			end
		end
	else
	end
	module_upvr_2.Humanoid = nil
	module_upvr_2.OriginPoint = nil
	module_upvr_2.AgentCanFollowPath = false
	module_upvr_2.DirectPath = false
	module_upvr_2.DirectPathRiseFirst = false
	module_upvr_2.stopTraverseFunc = nil
	module_upvr_2.setPointFunc = nil
	module_upvr_2.pointList = nil
	if module_upvr_2.Humanoid then
		local RootPart_2 = module_upvr_2.Humanoid.RootPart
		local var147
	end
	if RootPart_2 then
		var141 = RootPart_2.CFrame
		module_upvr_2.OriginPoint = var141.Position
		var141 = 5
		var147 = module_upvr_2.Humanoid
		local SeatPart = var147.SeatPart
		if SeatPart then
			var147 = SeatPart:IsA("VehicleSeat")
			if var147 then
				var147 = SeatPart:FindFirstAncestorOfClass("Model")
				if var147 then
					var147.PrimaryPart = SeatPart
					if true then
						var141 = var14_upvw * var147:GetExtentsSize().Y
						module_upvr_2.AgentCanFollowPath = true
						-- KONSTANTERROR: Expression was reused, decompilation is incorrect
						module_upvr_2.DirectPath = true
					end
					var147.PrimaryPart = var147.PrimaryPart
					-- KONSTANTWARNING: GOTO [282] #200
				end
				-- KONSTANTWARNING: GOTO [282] #200
			end
		end
		var147 = nil
		local var150
		if var86_upvr then
			local var151 = LocalPlayer_upvr
			if var151 then
				var151 = LocalPlayer_upvr.Character
			end
			if var151 ~= nil then
				var147 = getCollidableExtentsSize_upvr(var151)
			end
		end
		if var147 == nil then
			var151 = LocalPlayer_upvr
			local var152 = var151
			if var152 then
				var152 = LocalPlayer_upvr.Character
			end
			var147 = var152:GetExtentsSize()
		end
		assert(var147, "")
		var141 = var14_upvw * var147.Y
		if 0 >= module_upvr_2.Humanoid.JumpPower then
		else
		end
		module_upvr_2.AgentCanFollowPath = true
		module_upvr_2.DirectPath = var13_upvw
		module_upvr_2.DirectPathRiseFirst = module_upvr_2.Humanoid.Sit
		var147 = var87_upvr
		if var147 then
			var147 = PathfindingService_upvr
			var147 = var147:CreatePath({
				AgentRadius = var14_upvw * 0.5 * math.sqrt(var147.X * var147.X + var147.Z * var147.Z);
				AgentHeight = var141;
				AgentCanJump = true;
				AgentCanClimb = true;
			})
			module_upvr_2.pathResult = var147
		else
			var147 = PathfindingService_upvr
			local tbl = {}
			-- KONSTANTERROR: Expression was reused, decompilation is incorrect
			tbl.AgentRadius = var14_upvw * 0.5 * math.sqrt(var147.X * var147.X + var147.Z * var147.Z)
			tbl.AgentHeight = var141
			-- KONSTANTERROR: Expression was reused, decompilation is incorrect
			tbl.AgentCanJump = true
			var147 = var147:CreatePath(tbl)
			module_upvr_2.pathResult = var147
		end
	end
	function module_upvr_2.Cleanup(arg1_18) -- Line 332
		--[[ Upvalues[1]:
			[1]: module_upvr_2 (readonly)
		]]
		if module_upvr_2.stopTraverseFunc then
			module_upvr_2.stopTraverseFunc()
			module_upvr_2.stopTraverseFunc = nil
		end
		if module_upvr_2.BlockedConn then
			module_upvr_2.BlockedConn:Disconnect()
			module_upvr_2.BlockedConn = nil
		end
		if module_upvr_2.DiedConn then
			module_upvr_2.DiedConn:Disconnect()
			module_upvr_2.DiedConn = nil
		end
		if module_upvr_2.SeatedConn then
			module_upvr_2.SeatedConn:Disconnect()
			module_upvr_2.SeatedConn = nil
		end
		if module_upvr_2.TeleportedConn then
			module_upvr_2.TeleportedConn:Disconnect()
			module_upvr_2.TeleportedConn = nil
		end
		module_upvr_2.Started = false
	end
	function module_upvr_2.Cancel(arg1_19) -- Line 361
		--[[ Upvalues[1]:
			[1]: module_upvr_2 (readonly)
		]]
		module_upvr_2.Cancelled = true
		module_upvr_2:Cleanup()
	end
	function module_upvr_2.IsActive(arg1_20) -- Line 366
		--[[ Upvalues[1]:
			[1]: module_upvr_2 (readonly)
		]]
		local AgentCanFollowPath = module_upvr_2.AgentCanFollowPath
		if AgentCanFollowPath then
			AgentCanFollowPath = module_upvr_2.Started
			if AgentCanFollowPath then
				AgentCanFollowPath = not module_upvr_2.Cancelled
			end
		end
		return AgentCanFollowPath
	end
	function module_upvr_2.OnPathInterrupted(arg1_21) -- Line 370
		--[[ Upvalues[1]:
			[1]: module_upvr_2 (readonly)
		]]
		module_upvr_2.Cancelled = true
		module_upvr_2:OnPointReached(false)
	end
	function module_upvr_2.ComputePath(arg1_22) -- Line 376
		--[[ Upvalues[1]:
			[1]: module_upvr_2 (readonly)
		]]
		-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
		if module_upvr_2.OriginPoint then
			if module_upvr_2.PathComputed or module_upvr_2.PathComputing then return end
			module_upvr_2.PathComputing = true
			if module_upvr_2.AgentCanFollowPath then
				local var156
				if module_upvr_2.DirectPath then
					var156 = {}
					if not module_upvr_2.DirectPathRiseFirst or not Enum.PathWaypointAction.Jump then
					end
					var156[1] = PathWaypoint.new(module_upvr_2.OriginPoint, Enum.PathWaypointAction.Walk)
					var156[2] = PathWaypoint.new(module_upvr_2.TargetPoint, Enum.PathWaypointAction.Walk)
					module_upvr_2.pointList = var156
					var156 = true
					module_upvr_2.PathComputed = var156
				else
					var156 = module_upvr_2
					var156.pathResult:ComputeAsync(module_upvr_2.OriginPoint, module_upvr_2.TargetPoint)
					var156 = module_upvr_2.pathResult:GetWaypoints()
					module_upvr_2.pointList = var156
					var156 = module_upvr_2.pathResult.Blocked
					var156 = var156:Connect(function(arg1_23) -- Line 390
						--[[ Upvalues[1]:
							[1]: module_upvr_2 (copied, readonly)
						]]
						module_upvr_2:OnPathBlocked(arg1_23)
					end)
					module_upvr_2.BlockedConn = var156
					if module_upvr_2.pathResult.Status ~= Enum.PathStatus.Success then
						var156 = false
					else
						var156 = true
					end
					module_upvr_2.PathComputed = var156
				end
			end
			module_upvr_2.PathComputing = false
		end
	end
	function module_upvr_2.IsValidPath(arg1_24) -- Line 398
		--[[ Upvalues[1]:
			[1]: module_upvr_2 (readonly)
		]]
		module_upvr_2:ComputePath()
		local PathComputed_2 = module_upvr_2.PathComputed
		if PathComputed_2 then
			PathComputed_2 = module_upvr_2.AgentCanFollowPath
		end
		return PathComputed_2
	end
	module_upvr_2.Recomputing = false
	function module_upvr_2.OnPathBlocked(arg1_25, arg2_8) -- Line 404
		--[[ Upvalues[3]:
			[1]: module_upvr_2 (readonly)
			[2]: var11_upvw (copied, read and write)
			[3]: module_upvr (copied, readonly)
		]]
		-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
		local var159
		if module_upvr_2.CurrentPoint > arg2_8 then
			var159 = false
		else
			var159 = true
		end
		if not var159 or module_upvr_2.Recomputing then
		else
			module_upvr_2.Recomputing = true
			if module_upvr_2.stopTraverseFunc then
				module_upvr_2.stopTraverseFunc()
				module_upvr_2.stopTraverseFunc = nil
			end
			module_upvr_2.OriginPoint = module_upvr_2.Humanoid.RootPart.CFrame.p
			module_upvr_2.pathResult:ComputeAsync(module_upvr_2.OriginPoint, module_upvr_2.TargetPoint)
			module_upvr_2.pointList = module_upvr_2.pathResult:GetWaypoints()
			if 0 < #module_upvr_2.pointList then
				module_upvr_2.HumanoidOffsetFromPath = module_upvr_2.pointList[1].Position - module_upvr_2.OriginPoint
			end
			if module_upvr_2.pathResult.Status ~= Enum.PathStatus.Success then
			else
			end
			module_upvr_2.PathComputed = true
			if var11_upvw then
				local any_CreatePathDisplay_result1_4, any_CreatePathDisplay_result2 = module_upvr.CreatePathDisplay(module_upvr_2.pointList)
				module_upvr_2.stopTraverseFunc = any_CreatePathDisplay_result1_4
				module_upvr_2.setPointFunc = any_CreatePathDisplay_result2
			end
			if module_upvr_2.PathComputed then
				module_upvr_2.CurrentPoint = 1
				module_upvr_2:OnPointReached(true)
			else
				module_upvr_2.PathFailed:Fire()
				module_upvr_2:Cleanup()
			end
			module_upvr_2.Recomputing = false
		end
	end
	local function OnRenderStepped(arg1_26, arg2_9) -- Line 440
		--[[ Upvalues[2]:
			[1]: module_upvr_2 (readonly)
			[2]: var15_upvw (copied, read and write)
		]]
		if module_upvr_2.Started then
			if not module_upvr_2.Cancelled then
				module_upvr_2.Timeout += arg2_9
				if var15_upvw < module_upvr_2.Timeout then
					module_upvr_2:OnPointReached(false)
					return
				end
				module_upvr_2.CurrentHumanoidPosition = module_upvr_2.Humanoid.RootPart.Position + module_upvr_2.HumanoidOffsetFromPath
				module_upvr_2.CurrentHumanoidVelocity = module_upvr_2.Humanoid.RootPart.Velocity
				while module_upvr_2.Started and module_upvr_2:IsCurrentWaypointReached() do
					module_upvr_2:OnPointReached(true)
				end
				if module_upvr_2.Started then
					module_upvr_2.NextActionMoveDirection = module_upvr_2.CurrentWaypointPosition - module_upvr_2.CurrentHumanoidPosition
					if 0.000001 < module_upvr_2.NextActionMoveDirection.Magnitude then
						module_upvr_2.NextActionMoveDirection = module_upvr_2.NextActionMoveDirection.Unit
					else
						module_upvr_2.NextActionMoveDirection = Vector3.new(0, 0, 0)
					end
					if module_upvr_2.CurrentWaypointNeedsJump then
						module_upvr_2.NextActionJump = true
						module_upvr_2.CurrentWaypointNeedsJump = false
						return
					end
					module_upvr_2.NextActionJump = false
				end
			end
		end
	end
	module_upvr_2.OnRenderStepped = OnRenderStepped
	function module_upvr_2.IsCurrentWaypointReached(arg1_27) -- Line 478
		--[[ Upvalues[1]:
			[1]: module_upvr_2 (readonly)
		]]
		local var162 = false
		if module_upvr_2.CurrentWaypointPlaneNormal ~= Vector3.new(0, 0, 0) then
			if module_upvr_2.CurrentWaypointPlaneNormal:Dot(module_upvr_2.CurrentHumanoidPosition) - module_upvr_2.CurrentWaypointPlaneDistance >= math.max(1, 0.0625 * -module_upvr_2.CurrentWaypointPlaneNormal:Dot(module_upvr_2.CurrentHumanoidVelocity)) then
				var162 = false
			else
				var162 = true
			end
		else
			var162 = true
		end
		if var162 then
			module_upvr_2.CurrentWaypointPosition = nil
			module_upvr_2.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0)
			module_upvr_2.CurrentWaypointPlaneDistance = 0
		end
		return var162
	end
	function module_upvr_2.OnPointReached(arg1_28, arg2_10) -- Line 504
		--[[ Upvalues[1]:
			[1]: module_upvr_2 (readonly)
		]]
		if arg2_10 and not module_upvr_2.Cancelled then
			if module_upvr_2.setPointFunc then
				module_upvr_2.setPointFunc(module_upvr_2.CurrentPoint)
			end
			local var163 = module_upvr_2.CurrentPoint + 1
			if #module_upvr_2.pointList < var163 then
				if module_upvr_2.stopTraverseFunc then
					module_upvr_2.stopTraverseFunc()
				end
				module_upvr_2.Finished:Fire()
				module_upvr_2:Cleanup()
			else
				local var164 = module_upvr_2.pointList[module_upvr_2.CurrentPoint]
				local var165 = module_upvr_2.pointList[var163]
				local any_GetState_result1_3 = module_upvr_2.Humanoid:GetState()
				local var167 = true
				if any_GetState_result1_3 ~= Enum.HumanoidStateType.FallingDown then
					var167 = true
					if any_GetState_result1_3 ~= Enum.HumanoidStateType.Freefall then
						if any_GetState_result1_3 ~= Enum.HumanoidStateType.Jumping then
							var167 = false
						else
							var167 = true
						end
					end
				end
				if var167 then
					local var168
					if var165.Action ~= Enum.PathWaypointAction.Jump then
						var168 = false
					else
						var168 = true
					end
					if not var168 and 1 < module_upvr_2.CurrentPoint then
						local var169 = var164.Position - module_upvr_2.pointList[module_upvr_2.CurrentPoint - 1].Position
						local var170 = var165.Position - var164.Position
						if Vector2.new(var169.x, var169.z).Unit:Dot(Vector2.new(var170.x, var170.z).Unit) >= 0.996 then
							var168 = false
						else
							var168 = true
						end
					end
					if var168 then
						module_upvr_2.Humanoid.FreeFalling:Wait()
						wait(0.1)
					end
				end
				module_upvr_2:MoveToNextWayPoint(var164, var165, var163)
			end
		end
		module_upvr_2.PathFailed:Fire()
		module_upvr_2:Cleanup()
	end
	function module_upvr_2.MoveToNextWayPoint(arg1_29, arg2_11, arg3_3, arg4) -- Line 567
		--[[ Upvalues[2]:
			[1]: module_upvr_2 (readonly)
			[2]: var87_upvr (copied, readonly)
		]]
		module_upvr_2.CurrentWaypointPlaneNormal = arg2_11.Position - arg3_3.Position
		local var171
		if not var87_upvr or arg3_3.Label ~= "Climb" then
			var171 = Vector3.new(module_upvr_2.CurrentWaypointPlaneNormal.X, 0, module_upvr_2.CurrentWaypointPlaneNormal.Z)
			module_upvr_2.CurrentWaypointPlaneNormal = var171
		end
		var171 = module_upvr_2.CurrentWaypointPlaneNormal
		var171 = 0.000001
		if var171 < var171.Magnitude then
			var171 = module_upvr_2.CurrentWaypointPlaneNormal.Unit
			module_upvr_2.CurrentWaypointPlaneNormal = var171
			var171 = module_upvr_2.CurrentWaypointPlaneNormal:Dot(arg3_3.Position)
			module_upvr_2.CurrentWaypointPlaneDistance = var171
		else
			var171 = Vector3.new(0, 0, 0)
			module_upvr_2.CurrentWaypointPlaneNormal = var171
			var171 = 0
			module_upvr_2.CurrentWaypointPlaneDistance = var171
		end
		if arg3_3.Action ~= Enum.PathWaypointAction.Jump then
			var171 = false
		else
			var171 = true
		end
		module_upvr_2.CurrentWaypointNeedsJump = var171
		var171 = arg3_3.Position
		module_upvr_2.CurrentWaypointPosition = var171
		module_upvr_2.CurrentPoint = arg4
		var171 = 0
		module_upvr_2.Timeout = var171
	end
	local function Start(arg1_30, arg2_12) -- Line 599
		--[[ Upvalues[3]:
			[1]: module_upvr_2 (readonly)
			[2]: module_upvr (copied, readonly)
			[3]: var11_upvw (copied, read and write)
		]]
		if not module_upvr_2.AgentCanFollowPath then
			module_upvr_2.PathFailed:Fire()
		else
			if module_upvr_2.Started then return end
			module_upvr_2.Started = true
			module_upvr.CancelFailureAnimation()
			if var11_upvw and (arg2_12 == nil or arg2_12) then
				local any_CreatePathDisplay_result1, any_CreatePathDisplay_result2_2 = module_upvr.CreatePathDisplay(module_upvr_2.pointList, module_upvr_2.OriginalTargetPoint)
				module_upvr_2.stopTraverseFunc = any_CreatePathDisplay_result1
				module_upvr_2.setPointFunc = any_CreatePathDisplay_result2_2
			end
			if 0 < #module_upvr_2.pointList then
				module_upvr_2.HumanoidOffsetFromPath = Vector3.new(0, module_upvr_2.pointList[1].Position.Y - module_upvr_2.OriginPoint.Y, 0)
				module_upvr_2.CurrentHumanoidPosition = module_upvr_2.Humanoid.RootPart.Position + module_upvr_2.HumanoidOffsetFromPath
				module_upvr_2.CurrentHumanoidVelocity = module_upvr_2.Humanoid.RootPart.Velocity
				module_upvr_2.SeatedConn = module_upvr_2.Humanoid.Seated:Connect(function(arg1_31, arg2_13) -- Line 626
					--[[ Upvalues[1]:
						[1]: module_upvr_2 (copied, readonly)
					]]
					module_upvr_2:OnPathInterrupted()
				end)
				module_upvr_2.DiedConn = module_upvr_2.Humanoid.Died:Connect(function() -- Line 627
					--[[ Upvalues[1]:
						[1]: module_upvr_2 (copied, readonly)
					]]
					module_upvr_2:OnPathInterrupted()
				end)
				module_upvr_2.TeleportedConn = module_upvr_2.Humanoid.RootPart:GetPropertyChangedSignal("CFrame"):Connect(function() -- Line 628
					--[[ Upvalues[1]:
						[1]: module_upvr_2 (copied, readonly)
					]]
					module_upvr_2:OnPathInterrupted()
				end)
				module_upvr_2.CurrentPoint = 1
				module_upvr_2:OnPointReached(true)
				return
			end
			module_upvr_2.PathFailed:Fire()
			if module_upvr_2.stopTraverseFunc then
				module_upvr_2.stopTraverseFunc()
			end
		end
	end
	module_upvr_2.Start = Start
	var141 = module_upvr_2.TargetPoint
	var141 = any_getUserFlag_result1_upvr
	local var177
	if var141 then
		var141 = RaycastParams_new_result1_upvr
		if var46_upvw then
		else
			var46_upvw = {}
			var147 = var46_upvw
			var177 = ""
			assert(var147, var177)
			var147 = var46_upvw
			var177 = LocalPlayer_upvr
			if var177 then
				var177 = LocalPlayer_upvr.Character
			end
			table.insert(var147, var177)
		end
		var141.FilterDescendantsInstances = var46_upvw
		var141 = Workspace_upvr
		var147 = Vector3.new(-0, -50, -0)
		var141 = var141:Raycast(var141 + module_upvr_2.TargetSurfaceNormal * 1.5, var147, RaycastParams_new_result1_upvr)
		if var141 then
			module_upvr_2.TargetPoint = var141.Position
			-- KONSTANTWARNING: GOTO [460] #333
		end
	else
		var141 = Ray.new
		-- KONSTANTERROR: Expression was reused, decompilation is incorrect
		var141 = var141(var141 + module_upvr_2.TargetSurfaceNormal * 1.5, Vector3.new(0, -50, 0))
		var147 = var141
		if var46_upvw then
		else
			var46_upvw = {}
			assert(var46_upvw, "")
			local var178 = LocalPlayer_upvr
			if var178 then
				var178 = LocalPlayer_upvr.Character
			end
			table.insert(var46_upvw, var178)
		end
		local any_FindPartOnRayWithIgnoreList_result1_4, any_FindPartOnRayWithIgnoreList_result2_4 = Workspace_upvr:FindPartOnRayWithIgnoreList(var147, var46_upvw)
		if any_FindPartOnRayWithIgnoreList_result1_4 then
			module_upvr_2.TargetPoint = any_FindPartOnRayWithIgnoreList_result2_4
		end
	end
	-- KONSTANTERROR: [0] 1. Error Block 112 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [460] 333. Error Block 63 start (CF ANALYSIS FAILED)
	var141 = module_upvr_2:ComputePath
	var141()
	do
		return module_upvr_2
	end
	-- KONSTANTERROR: [460] 333. Error Block 63 end (CF ANALYSIS FAILED)
end
local function _() -- Line 664, Named "CheckAlive"
	--[[ Upvalues[2]:
		[1]: LocalPlayer_upvr (readonly)
		[2]: var42_upvr (readonly)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	local var181 = LocalPlayer_upvr
	local var182 = var181
	if var182 then
		var182 = var181.Character
	end
	if var182 then
		local var183 = var42_upvr[var181]
		if var183 and var183.Parent == var182 then
			local _ = var183
		else
			var42_upvr[var181] = nil
			local class_Humanoid_5 = var182:FindFirstChildOfClass("Humanoid")
			if class_Humanoid_5 then
				var42_upvr[var181] = class_Humanoid_5
			end
		end
	else
	end
	var181 = false
	local var186 = var181
	if nil ~= nil then
		-- KONSTANTERROR: Expression was reused, decompilation is incorrect
		if 0 >= nil.Health then
			var186 = false
		else
			var186 = true
		end
	end
	return var186
end
local function GetEquippedTool_upvr(arg1) -- Line 669, Named "GetEquippedTool"
	if arg1 ~= nil then
		for _, v_3 in pairs(arg1:GetChildren()) do
			if v_3:IsA("Tool") then
				return v_3
			end
		end
	end
end
local var192_upvw
local var193_upvw
local var194_upvw
local function CleanupPath() -- Line 684
	--[[ Upvalues[3]:
		[1]: var192_upvw (read and write)
		[2]: var193_upvw (read and write)
		[3]: var194_upvw (read and write)
	]]
	if var192_upvw then
		var192_upvw:Cancel()
		var192_upvw = nil
	end
	if var193_upvw then
		var193_upvw:Disconnect()
		var193_upvw = nil
	end
	if var194_upvw then
		var194_upvw:Disconnect()
		var194_upvw = nil
	end
end
local function HandleMoveTo_upvr(arg1, arg2, arg3, arg4, arg5) -- Line 702, Named "HandleMoveTo"
	--[[ Upvalues[6]:
		[1]: var192_upvw (read and write)
		[2]: var193_upvw (read and write)
		[3]: var194_upvw (read and write)
		[4]: GetEquippedTool_upvr (readonly)
		[5]: var12_upvw (read and write)
		[6]: module_upvr (readonly)
	]]
	if var192_upvw then
		if var192_upvw then
			var192_upvw:Cancel()
			var192_upvw = nil
		end
		if var193_upvw then
			var193_upvw:Disconnect()
			var193_upvw = nil
		end
		if var194_upvw then
			var194_upvw:Disconnect()
			var194_upvw = nil
		end
	end
	var192_upvw = arg1
	arg1:Start(arg5)
	var193_upvw = arg1.Finished.Event:Connect(function() -- Line 709
		--[[ Upvalues[6]:
			[1]: var192_upvw (copied, read and write)
			[2]: var193_upvw (copied, read and write)
			[3]: var194_upvw (copied, read and write)
			[4]: arg3 (readonly)
			[5]: GetEquippedTool_upvr (copied, readonly)
			[6]: arg4 (readonly)
		]]
		if var192_upvw then
			var192_upvw:Cancel()
			var192_upvw = nil
		end
		if var193_upvw then
			var193_upvw:Disconnect()
			var193_upvw = nil
		end
		if var194_upvw then
			var194_upvw:Disconnect()
			var194_upvw = nil
		end
		if arg3 then
			local GetEquippedTool_upvr_result1 = GetEquippedTool_upvr(arg4)
			if GetEquippedTool_upvr_result1 then
				GetEquippedTool_upvr_result1:Activate()
			end
		end
	end)
	var194_upvw = arg1.PathFailed.Event:Connect(function() -- Line 718
		--[[ Upvalues[7]:
			[1]: var192_upvw (copied, read and write)
			[2]: var193_upvw (copied, read and write)
			[3]: var194_upvw (copied, read and write)
			[4]: arg5 (readonly)
			[5]: var12_upvw (copied, read and write)
			[6]: module_upvr (copied, readonly)
			[7]: arg2 (readonly)
		]]
		-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [2] 3. Error Block 2 start (CF ANALYSIS FAILED)
		var192_upvw:Cancel()
		var192_upvw = nil
		-- KONSTANTERROR: [2] 3. Error Block 2 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [8] 8. Error Block 3 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [8] 8. Error Block 3 end (CF ANALYSIS FAILED)
	end)
end
local function _(arg1) -- Line 730, Named "ShowPathFailedFeedback"
	--[[ Upvalues[3]:
		[1]: var192_upvw (read and write)
		[2]: var12_upvw (read and write)
		[3]: module_upvr (readonly)
	]]
	if var192_upvw and var192_upvw:IsActive() then
		var192_upvw:Cancel()
	end
	if var12_upvw then
		module_upvr.PlayFailureAnimation()
	end
	module_upvr.DisplayFailureWaypoint(arg1)
end
local StarterGui_upvr = game:GetService("StarterGui")
function OnTap(arg1, arg2, arg3) -- Line 740
	--[[ Upvalues[17]:
		[1]: Workspace_upvr (readonly)
		[2]: LocalPlayer_upvr (readonly)
		[3]: var42_upvr (readonly)
		[4]: any_getUserFlag_result1_upvr (readonly)
		[5]: var46_upvw (read and write)
		[6]: RaycastParams_new_result1_upvr (readonly)
		[7]: StarterGui_upvr (readonly)
		[8]: Players_upvr (readonly)
		[9]: var192_upvw (read and write)
		[10]: var193_upvw (read and write)
		[11]: var194_upvw (read and write)
		[12]: Pather_upvr (readonly)
		[13]: HandleMoveTo_upvr (readonly)
		[14]: var12_upvw (read and write)
		[15]: module_upvr (readonly)
		[16]: tbl_6_upvr (readonly)
		[17]: GetEquippedTool_upvr (readonly)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	-- KONSTANTERROR: [0] 1. Error Block 176 start (CF ANALYSIS FAILED)
	local var200 = LocalPlayer_upvr
	local var201 = var200
	if var201 then
		var201 = var200.Character
	end
	if var201 then
		local var202 = var42_upvr[var200]
		if var202 and var202.Parent == var201 then
			local _ = var202
		else
			var42_upvr[var200] = nil
			local class_Humanoid_4 = var201:FindFirstChildOfClass("Humanoid")
			if class_Humanoid_4 then
				var42_upvr[var200] = class_Humanoid_4
			end
		end
	else
	end
	-- KONSTANTERROR: [0] 1. Error Block 176 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [37] 31. Error Block 166 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: Expression was reused, decompilation is incorrect
	if 0 >= nil.Health then
	else
	end
	-- KONSTANTERROR: [37] 31. Error Block 166 end (CF ANALYSIS FAILED)
end
local function _(arg1) -- Line 850, Named "DisconnectEvent"
	if arg1 then
		arg1:Disconnect()
	end
end
local module_upvr_4 = require(script.Parent:WaitForChild("Keyboard"))
local setmetatable_result1_2_upvr = setmetatable({}, module_upvr_4)
setmetatable_result1_2_upvr.__index = setmetatable_result1_2_upvr
function setmetatable_result1_2_upvr.new(arg1) -- Line 861
	--[[ Upvalues[2]:
		[1]: module_upvr_4 (readonly)
		[2]: setmetatable_result1_2_upvr (readonly)
	]]
	local setmetatable_result1 = setmetatable(module_upvr_4.new(arg1), setmetatable_result1_2_upvr)
	setmetatable_result1.fingerTouches = {}
	setmetatable_result1.numUnsunkTouches = 0
	setmetatable_result1.mouse2DownTime = tick()
	setmetatable_result1.mouse2DownPos = Vector2.new()
	setmetatable_result1.mouse2UpTime = tick()
	setmetatable_result1.keyboardMoveVector = Vector3.new(0, 0, 0)
	setmetatable_result1.tapConn = nil
	setmetatable_result1.inputBeganConn = nil
	setmetatable_result1.inputChangedConn = nil
	setmetatable_result1.inputEndedConn = nil
	setmetatable_result1.humanoidDiedConn = nil
	setmetatable_result1.characterChildAddedConn = nil
	setmetatable_result1.onCharacterAddedConn = nil
	setmetatable_result1.characterChildRemovedConn = nil
	setmetatable_result1.renderSteppedConn = nil
	setmetatable_result1.menuOpenedConnection = nil
	setmetatable_result1.preferredInputChangedConnection = nil
	setmetatable_result1.running = false
	setmetatable_result1.wasdEnabled = false
	return setmetatable_result1
end
function setmetatable_result1_2_upvr.DisconnectEvents(arg1) -- Line 892
	local tapConn = arg1.tapConn
	if tapConn then
		tapConn:Disconnect()
	end
	local inputBeganConn = arg1.inputBeganConn
	if inputBeganConn then
		inputBeganConn:Disconnect()
	end
	local inputChangedConn = arg1.inputChangedConn
	if inputChangedConn then
		inputChangedConn:Disconnect()
	end
	local inputEndedConn = arg1.inputEndedConn
	if inputEndedConn then
		inputEndedConn:Disconnect()
	end
	local humanoidDiedConn_2 = arg1.humanoidDiedConn
	if humanoidDiedConn_2 then
		humanoidDiedConn_2:Disconnect()
	end
	local characterChildAddedConn = arg1.characterChildAddedConn
	if characterChildAddedConn then
		characterChildAddedConn:Disconnect()
	end
	local onCharacterAddedConn = arg1.onCharacterAddedConn
	if onCharacterAddedConn then
		onCharacterAddedConn:Disconnect()
	end
	local renderSteppedConn = arg1.renderSteppedConn
	if renderSteppedConn then
		renderSteppedConn:Disconnect()
	end
	local characterChildRemovedConn = arg1.characterChildRemovedConn
	if characterChildRemovedConn then
		characterChildRemovedConn:Disconnect()
	end
	local menuOpenedConnection = arg1.menuOpenedConnection
	if menuOpenedConnection then
		menuOpenedConnection:Disconnect()
	end
	local preferredInputChangedConnection = arg1.preferredInputChangedConnection
	if preferredInputChangedConnection then
		preferredInputChangedConnection:Disconnect()
	end
end
function setmetatable_result1_2_upvr.OnTouchBegan(arg1, arg2, arg3) -- Line 906
	if arg1.fingerTouches[arg2] == nil then
		if not arg3 then
			arg1.numUnsunkTouches += 1
		end
	end
	arg1.fingerTouches[arg2] = arg3
end
function setmetatable_result1_2_upvr.OnTouchChanged(arg1, arg2, arg3) -- Line 913
	if arg1.fingerTouches[arg2] == nil then
		arg1.fingerTouches[arg2] = arg3
		if not arg3 then
			arg1.numUnsunkTouches += 1
		end
	end
end
function setmetatable_result1_2_upvr.OnTouchEnded(arg1, arg2, arg3) -- Line 922
	if arg1.fingerTouches[arg2] ~= nil then
		if arg1.fingerTouches[arg2] == false then
			arg1.numUnsunkTouches -= 1
		end
	end
	arg1.fingerTouches[arg2] = nil
end
function setmetatable_result1_2_upvr.OnPreferredInputChanged(arg1) -- Line 929
	--[[ Upvalues[2]:
		[1]: LocalPlayer_upvr (readonly)
		[2]: UserInputService_upvr (readonly)
	]]
	local Character_4 = LocalPlayer_upvr.Character
	local var224
	if Character_4 then
		if UserInputService_upvr.PreferredInput ~= Enum.PreferredInput.Touch then
			var224 = false
		else
			var224 = true
		end
		for _, v_4 in pairs(Character_4:GetChildren()) do
			if v_4:IsA("Tool") then
				v_4.ManualActivationOnly = var224
			end
		end
	end
end
local GuiService_upvr = game:GetService("GuiService")
function setmetatable_result1_2_upvr.OnCharacterAdded(arg1, arg2) -- Line 941
	--[[ Upvalues[7]:
		[1]: UserInputService_upvr (readonly)
		[2]: tbl_4_upvr (readonly)
		[3]: var192_upvw (read and write)
		[4]: var193_upvw (read and write)
		[5]: var194_upvw (read and write)
		[6]: module_upvr (readonly)
		[7]: GuiService_upvr (readonly)
	]]
	arg1:DisconnectEvents()
	arg1.inputBeganConn = UserInputService_upvr.InputBegan:Connect(function(arg1_32, arg2_14) -- Line 944
		--[[ Upvalues[6]:
			[1]: arg1 (readonly)
			[2]: tbl_4_upvr (copied, readonly)
			[3]: var192_upvw (copied, read and write)
			[4]: var193_upvw (copied, read and write)
			[5]: var194_upvw (copied, read and write)
			[6]: module_upvr (copied, readonly)
		]]
		if arg1_32.UserInputType == Enum.UserInputType.Touch then
			arg1:OnTouchBegan(arg1_32, arg2_14)
		end
		if arg1.wasdEnabled then
			if arg2_14 == false and arg1_32.UserInputType == Enum.UserInputType.Keyboard and tbl_4_upvr[arg1_32.KeyCode] then
				if var192_upvw then
					var192_upvw:Cancel()
					var192_upvw = nil
				end
				if var193_upvw then
					var193_upvw:Disconnect()
					var193_upvw = nil
				end
				if var194_upvw then
					var194_upvw:Disconnect()
					var194_upvw = nil
				end
				module_upvr.CancelFailureAnimation()
			end
		end
		if arg1_32.UserInputType == Enum.UserInputType.MouseButton2 then
			arg1.mouse2DownTime = tick()
			arg1.mouse2DownPos = arg1_32.Position
		end
	end)
	arg1.inputChangedConn = UserInputService_upvr.InputChanged:Connect(function(arg1_33, arg2_15) -- Line 961
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		if arg1_33.UserInputType == Enum.UserInputType.Touch then
			arg1:OnTouchChanged(arg1_33, arg2_15)
		end
	end)
	arg1.inputEndedConn = UserInputService_upvr.InputEnded:Connect(function(arg1_34, arg2_16) -- Line 967
		--[[ Upvalues[2]:
			[1]: arg1 (readonly)
			[2]: var192_upvw (copied, read and write)
		]]
		if arg1_34.UserInputType == Enum.UserInputType.Touch then
			arg1:OnTouchEnded(arg1_34, arg2_16)
		end
		local var236
		if arg1_34.UserInputType == var236 then
			var236 = tick()
			arg1.mouse2UpTime = var236
			local Position = arg1_34.Position
			var236 = var192_upvw
			if not var236 then
				if arg1.keyboardMoveVector.Magnitude > 0 then
					var236 = false
				else
					var236 = true
				end
			end
			if arg1.mouse2UpTime - arg1.mouse2DownTime < 0.25 and (Position - arg1.mouse2DownPos).magnitude < 5 and var236 then
				OnTap({Position})
			end
		end
	end)
	arg1.tapConn = UserInputService_upvr.TouchTap:Connect(function(arg1_35, arg2_17) -- Line 984
		if not arg2_17 then
			OnTap(arg1_35, nil, true)
		end
	end)
	arg1.menuOpenedConnection = GuiService_upvr.MenuOpened:Connect(function() -- Line 990
		--[[ Upvalues[3]:
			[1]: var192_upvw (copied, read and write)
			[2]: var193_upvw (copied, read and write)
			[3]: var194_upvw (copied, read and write)
		]]
		if var192_upvw then
			var192_upvw:Cancel()
			var192_upvw = nil
		end
		if var193_upvw then
			var193_upvw:Disconnect()
			var193_upvw = nil
		end
		if var194_upvw then
			var194_upvw:Disconnect()
			var194_upvw = nil
		end
	end)
	local function OnCharacterChildAdded_upvr(arg1_36) -- Line 994, Named "OnCharacterChildAdded"
		--[[ Upvalues[2]:
			[1]: UserInputService_upvr (copied, readonly)
			[2]: arg1 (readonly)
		]]
		if UserInputService_upvr.PreferredInput == Enum.PreferredInput.Touch and arg1_36:IsA("Tool") then
			arg1_36.ManualActivationOnly = true
		end
		if arg1_36:IsA("Humanoid") then
			local humanoidDiedConn = arg1.humanoidDiedConn
			if humanoidDiedConn then
				humanoidDiedConn:Disconnect()
			end
			arg1.humanoidDiedConn = arg1_36.Died:Connect(function() -- Line 1002
			end)
		end
	end
	arg1.characterChildAddedConn = arg2.ChildAdded:Connect(function(arg1_37) -- Line 1010
		--[[ Upvalues[1]:
			[1]: OnCharacterChildAdded_upvr (readonly)
		]]
		OnCharacterChildAdded_upvr(arg1_37)
	end)
	arg1.characterChildRemovedConn = arg2.ChildRemoved:Connect(function(arg1_38) -- Line 1013
		--[[ Upvalues[1]:
			[1]: UserInputService_upvr (copied, readonly)
		]]
		if UserInputService_upvr.PreferredInput == Enum.PreferredInput.Touch and arg1_38:IsA("Tool") then
			arg1_38.ManualActivationOnly = false
		end
	end)
	for _, v_5 in pairs(arg2:GetChildren()) do
		OnCharacterChildAdded_upvr(v_5)
	end
	arg1.preferredInputChangedConnection = UserInputService_upvr:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- Line 1024
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		arg1:OnPreferredInputChanged()
	end)
end
function setmetatable_result1_2_upvr.Start(arg1) -- Line 1029
	arg1:Enable(true)
end
function setmetatable_result1_2_upvr.Stop(arg1) -- Line 1033
	arg1:Enable(false)
end
function setmetatable_result1_2_upvr.CleanupPath(arg1) -- Line 1037
	--[[ Upvalues[3]:
		[1]: var192_upvw (read and write)
		[2]: var193_upvw (read and write)
		[3]: var194_upvw (read and write)
	]]
	if var192_upvw then
		var192_upvw:Cancel()
		var192_upvw = nil
	end
	if var193_upvw then
		var193_upvw:Disconnect()
		var193_upvw = nil
	end
	if var194_upvw then
		var194_upvw:Disconnect()
		var194_upvw = nil
	end
end
function setmetatable_result1_2_upvr.Enable(arg1, arg2, arg3, arg4) -- Line 1041
	--[[ Upvalues[6]:
		[1]: LocalPlayer_upvr (readonly)
		[2]: var192_upvw (read and write)
		[3]: var193_upvw (read and write)
		[4]: var194_upvw (read and write)
		[5]: UserInputService_upvr (readonly)
		[6]: module_upvr_4 (readonly)
	]]
	if arg2 then
		if not arg1.running then
			if LocalPlayer_upvr.Character then
				arg1:OnCharacterAdded(LocalPlayer_upvr.Character)
			end
			arg1.onCharacterAddedConn = LocalPlayer_upvr.CharacterAdded:Connect(function(arg1_40) -- Line 1047
				--[[ Upvalues[1]:
					[1]: arg1 (readonly)
				]]
				arg1:OnCharacterAdded(arg1_40)
			end)
			arg1.running = true
		end
		arg1.touchJumpController = arg4
		if arg1.touchJumpController then
			arg1.touchJumpController:Enable(arg1.jumpEnabled)
			-- KONSTANTWARNING: GOTO [116] #84
		end
	else
		if arg1.running then
			arg1:DisconnectEvents()
			if var192_upvw then
				var192_upvw:Cancel()
				var192_upvw = nil
			end
			if var193_upvw then
				var193_upvw:Disconnect()
				var193_upvw = nil
			end
			if var194_upvw then
				var194_upvw:Disconnect()
				var194_upvw = nil
			end
			if UserInputService_upvr.PreferredInput == Enum.PreferredInput.Touch then
				local Character = LocalPlayer_upvr.Character
				if Character then
					for _, v_6 in pairs(Character:GetChildren()) do
						if v_6:IsA("Tool") then
							v_6.ManualActivationOnly = false
						end
					end
				end
			end
			arg1.running = false
		end
		if arg1.touchJumpController and not arg1.jumpEnabled then
			arg1.touchJumpController:Enable(true)
		end
		arg1.touchJumpController = nil
	end
	module_upvr_4.Enable(arg1, arg2)
	if not arg2 or not arg3 then
	end
	arg1.wasdEnabled = false
	arg1.enabled = arg2
end
function setmetatable_result1_2_upvr.OnRenderStepped(arg1, arg2) -- Line 1086
	--[[ Upvalues[1]:
		[1]: var192_upvw (read and write)
	]]
	arg1.isJumping = false
	if var192_upvw then
		var192_upvw:OnRenderStepped(arg2)
		if var192_upvw then
			arg1.moveVector = var192_upvw.NextActionMoveDirection
			arg1.moveVectorIsCameraRelative = false
			if var192_upvw.NextActionJump then
				arg1.isJumping = true
				-- KONSTANTWARNING: GOTO [43] #31
			end
		else
			arg1.moveVector = arg1.keyboardMoveVector
			arg1.moveVectorIsCameraRelative = true
		end
	else
		arg1.moveVector = arg1.keyboardMoveVector
		arg1.moveVectorIsCameraRelative = true
	end
	if arg1.jumpRequested then
		arg1.isJumping = true
	end
end
function setmetatable_result1_2_upvr.UpdateMovement(arg1, arg2) -- Line 1121
	if arg2 == Enum.UserInputState.Cancel then
		arg1.keyboardMoveVector = Vector3.new(0, 0, 0)
	elseif arg1.wasdEnabled then
		arg1.keyboardMoveVector = Vector3.new(arg1.leftValue + arg1.rightValue, 0, arg1.forwardValue + arg1.backwardValue)
	end
end
function setmetatable_result1_2_upvr.UpdateJump(arg1) -- Line 1130
end
function setmetatable_result1_2_upvr.SetShowPath(arg1, arg2) -- Line 1135
	--[[ Upvalues[1]:
		[1]: var11_upvw (read and write)
	]]
	var11_upvw = arg2
end
function setmetatable_result1_2_upvr.GetShowPath(arg1) -- Line 1139
	--[[ Upvalues[1]:
		[1]: var11_upvw (read and write)
	]]
	return var11_upvw
end
function setmetatable_result1_2_upvr.SetWaypointTexture(arg1, arg2) -- Line 1143
	--[[ Upvalues[1]:
		[1]: module_upvr (readonly)
	]]
	module_upvr.SetWaypointTexture(arg2)
end
function setmetatable_result1_2_upvr.GetWaypointTexture(arg1) -- Line 1147
	--[[ Upvalues[1]:
		[1]: module_upvr (readonly)
	]]
	return module_upvr.GetWaypointTexture()
end
function setmetatable_result1_2_upvr.SetWaypointRadius(arg1, arg2) -- Line 1151
	--[[ Upvalues[1]:
		[1]: module_upvr (readonly)
	]]
	module_upvr.SetWaypointRadius(arg2)
end
function setmetatable_result1_2_upvr.GetWaypointRadius(arg1) -- Line 1155
	--[[ Upvalues[1]:
		[1]: module_upvr (readonly)
	]]
	return module_upvr.GetWaypointRadius()
end
function setmetatable_result1_2_upvr.SetEndWaypointTexture(arg1, arg2) -- Line 1159
	--[[ Upvalues[1]:
		[1]: module_upvr (readonly)
	]]
	module_upvr.SetEndWaypointTexture(arg2)
end
function setmetatable_result1_2_upvr.GetEndWaypointTexture(arg1) -- Line 1163
	--[[ Upvalues[1]:
		[1]: module_upvr (readonly)
	]]
	return module_upvr.GetEndWaypointTexture()
end
function setmetatable_result1_2_upvr.SetWaypointsAlwaysOnTop(arg1, arg2) -- Line 1167
	--[[ Upvalues[1]:
		[1]: module_upvr (readonly)
	]]
	module_upvr.SetWaypointsAlwaysOnTop(arg2)
end
function setmetatable_result1_2_upvr.GetWaypointsAlwaysOnTop(arg1) -- Line 1171
	--[[ Upvalues[1]:
		[1]: module_upvr (readonly)
	]]
	return module_upvr.GetWaypointsAlwaysOnTop()
end
function setmetatable_result1_2_upvr.SetFailureAnimationEnabled(arg1, arg2) -- Line 1175
	--[[ Upvalues[1]:
		[1]: var12_upvw (read and write)
	]]
	var12_upvw = arg2
end
function setmetatable_result1_2_upvr.GetFailureAnimationEnabled(arg1) -- Line 1179
	--[[ Upvalues[1]:
		[1]: var12_upvw (read and write)
	]]
	return var12_upvw
end
function setmetatable_result1_2_upvr.SetIgnoredPartsTag(arg1, arg2) -- Line 1183
	--[[ Upvalues[1]:
		[1]: UpdateIgnoreTag_upvr (readonly)
	]]
	UpdateIgnoreTag_upvr(arg2)
end
function setmetatable_result1_2_upvr.GetIgnoredPartsTag(arg1) -- Line 1187
	--[[ Upvalues[1]:
		[1]: var47_upvw (read and write)
	]]
	return var47_upvw
end
function setmetatable_result1_2_upvr.SetUseDirectPath(arg1, arg2) -- Line 1191
	--[[ Upvalues[1]:
		[1]: var13_upvw (read and write)
	]]
	var13_upvw = arg2
end
function setmetatable_result1_2_upvr.GetUseDirectPath(arg1) -- Line 1195
	--[[ Upvalues[1]:
		[1]: var13_upvw (read and write)
	]]
	return var13_upvw
end
function setmetatable_result1_2_upvr.SetAgentSizeIncreaseFactor(arg1, arg2) -- Line 1199
	--[[ Upvalues[1]:
		[1]: var14_upvw (read and write)
	]]
	var14_upvw = arg2 / 100 + 1
end
function setmetatable_result1_2_upvr.GetAgentSizeIncreaseFactor(arg1) -- Line 1203
	--[[ Upvalues[1]:
		[1]: var14_upvw (read and write)
	]]
	return (var14_upvw - 1) * 100
end
function setmetatable_result1_2_upvr.SetUnreachableWaypointTimeout(arg1, arg2) -- Line 1207
	--[[ Upvalues[1]:
		[1]: var15_upvw (read and write)
	]]
	var15_upvw = arg2
end
function setmetatable_result1_2_upvr.GetUnreachableWaypointTimeout(arg1) -- Line 1211
	--[[ Upvalues[1]:
		[1]: var15_upvw (read and write)
	]]
	return var15_upvw
end
function setmetatable_result1_2_upvr.SetUserJumpEnabled(arg1, arg2) -- Line 1215
	arg1.jumpEnabled = arg2
	if arg1.touchJumpController then
		arg1.touchJumpController:Enable(arg2)
	end
end
function setmetatable_result1_2_upvr.GetUserJumpEnabled(arg1) -- Line 1222
	return arg1.jumpEnabled
end
function setmetatable_result1_2_upvr.MoveTo(arg1, arg2, arg3, arg4) -- Line 1226
	--[[ Upvalues[3]:
		[1]: LocalPlayer_upvr (readonly)
		[2]: Pather_upvr (readonly)
		[3]: HandleMoveTo_upvr (readonly)
	]]
	local Character_2 = LocalPlayer_upvr.Character
	if Character_2 == nil then
		return false
	end
	local Pather_result1 = Pather_upvr(arg2, Vector3.new(0, 1, 0), arg4)
	if Pather_result1 then
		if Pather_result1:IsValidPath() then
			HandleMoveTo_upvr(Pather_result1, arg2, nil, Character_2, arg3)
			return true
		end
	end
	return false
end
return setmetatable_result1_2_upvr
--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.ControlModule.ClickToMoveDisplay
KONSTANTERROR: After: Unknown constant type 251
K
K
K
K
K
K
K

--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.ControlModule.VehicleController
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:09:32
-- Luau version 6, Types version 3
-- Time taken: 0.012578 seconds

local ContextActionService_upvr = game:GetService("ContextActionService")
local module_upvr = {}
module_upvr.__index = module_upvr
function module_upvr.new(arg1) -- Line 27
	--[[ Upvalues[1]:
		[1]: module_upvr (readonly)
	]]
	local setmetatable_result1 = setmetatable({}, module_upvr)
	setmetatable_result1.CONTROL_ACTION_PRIORITY = arg1
	setmetatable_result1.enabled = false
	setmetatable_result1.vehicleSeat = nil
	setmetatable_result1.throttle = 0
	setmetatable_result1.steer = 0
	setmetatable_result1.acceleration = 0
	setmetatable_result1.decceleration = 0
	setmetatable_result1.turningRight = 0
	setmetatable_result1.turningLeft = 0
	setmetatable_result1.vehicleMoveVector = Vector3.new(0, 0, 0)
	setmetatable_result1.autoPilot = {}
	setmetatable_result1.autoPilot.MaxSpeed = 0
	setmetatable_result1.autoPilot.MaxSteeringAngle = 0
	return setmetatable_result1
end
function module_upvr.BindContextActions(arg1) -- Line 51
	--[[ Upvalues[1]:
		[1]: ContextActionService_upvr (readonly)
	]]
	ContextActionService_upvr:BindActionAtPriority("throttleAccel", function(arg1_2, arg2, arg3) -- Line 53
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		arg1:OnThrottleAccel(arg1_2, arg2, arg3)
		return Enum.ContextActionResult.Pass
	end, false, arg1.CONTROL_ACTION_PRIORITY, Enum.KeyCode.ButtonR2)
	ContextActionService_upvr:BindActionAtPriority("throttleDeccel", function(arg1_3, arg2, arg3) -- Line 57
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		arg1:OnThrottleDeccel(arg1_3, arg2, arg3)
		return Enum.ContextActionResult.Pass
	end, false, arg1.CONTROL_ACTION_PRIORITY, Enum.KeyCode.ButtonL2)
	ContextActionService_upvr:BindActionAtPriority("arrowSteerRight", function(arg1_4, arg2, arg3) -- Line 62
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		arg1:OnSteerRight(arg1_4, arg2, arg3)
		return Enum.ContextActionResult.Pass
	end, false, arg1.CONTROL_ACTION_PRIORITY, Enum.KeyCode.Right)
	ContextActionService_upvr:BindActionAtPriority("arrowSteerLeft", function(arg1_5, arg2, arg3) -- Line 66
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		arg1:OnSteerLeft(arg1_5, arg2, arg3)
		return Enum.ContextActionResult.Pass
	end, false, arg1.CONTROL_ACTION_PRIORITY, Enum.KeyCode.Left)
end
function module_upvr.Enable(arg1, arg2, arg3) -- Line 72
	--[[ Upvalues[1]:
		[1]: ContextActionService_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [4] 3. Error Block 2 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [4] 3. Error Block 2 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [8] 5. Error Block 3 start (CF ANALYSIS FAILED)
	do
		return
	end
	-- KONSTANTERROR: [8] 5. Error Block 3 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [9] 6. Error Block 4 start (CF ANALYSIS FAILED)
	arg1.enabled = arg2
	arg1.vehicleMoveVector = Vector3.new(0, 0, 0)
	-- KONSTANTERROR: [9] 6. Error Block 4 end (CF ANALYSIS FAILED)
end
function module_upvr.OnThrottleAccel(arg1, arg2, arg3, arg4) -- Line 98
	if arg3 == Enum.UserInputState.End or arg3 == Enum.UserInputState.Cancel then
		arg1.acceleration = 0
	else
		arg1.acceleration = -1
	end
	arg1.throttle = arg1.acceleration + arg1.decceleration
end
function module_upvr.OnThrottleDeccel(arg1, arg2, arg3, arg4) -- Line 107
	if arg3 == Enum.UserInputState.End or arg3 == Enum.UserInputState.Cancel then
		arg1.decceleration = 0
	else
		arg1.decceleration = 1
	end
	arg1.throttle = arg1.acceleration + arg1.decceleration
end
function module_upvr.OnSteerRight(arg1, arg2, arg3, arg4) -- Line 116
	if arg3 == Enum.UserInputState.End or arg3 == Enum.UserInputState.Cancel then
		arg1.turningRight = 0
	else
		arg1.turningRight = 1
	end
	arg1.steer = arg1.turningRight + arg1.turningLeft
end
function module_upvr.OnSteerLeft(arg1, arg2, arg3, arg4) -- Line 125
	if arg3 == Enum.UserInputState.End or arg3 == Enum.UserInputState.Cancel then
		arg1.turningLeft = 0
	else
		arg1.turningLeft = -1
	end
	arg1.steer = arg1.turningRight + arg1.turningLeft
end
function module_upvr.Update(arg1, arg2, arg3, arg4) -- Line 135
	-- KONSTANTERROR: Failed to generate AST for function `Update`:
K:0: attempt to index nil with 'reads'
Traceback:
K
K
K
K
K
K
K
K
K
K
K
K
K
K
K
K
K
K
K
K

end
function module_upvr.ComputeThrottle(arg1, arg2) -- Line 161
	if arg2 ~= Vector3.new(0, 0, 0) then
		return -arg2.Z
	end
	return 0
end
function module_upvr.ComputeSteer(arg1, arg2) -- Line 170
	if arg2 ~= Vector3.new(0, 0, 0) then
		return -math.atan2(-arg2.x, -arg2.z) * 57.29577951308232 / arg1.autoPilot.MaxSteeringAngle
	end
	return 0
end
function module_upvr.SetupAutoPilot(arg1) -- Line 179
	arg1.autoPilot.MaxSpeed = arg1.vehicleSeat.MaxSpeed
	arg1.autoPilot.MaxSteeringAngle = 35
end
return module_upvr
--------------------

-- Path: StarterPlayer.StarterPlayerScripts.PlayerModule.ControlModule.TouchJump
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:09:33
-- Luau version 6, Types version 3
-- Time taken: 0.013216 seconds

local CommonUtils = script.Parent.Parent:WaitForChild("CommonUtils")
local module_upvr_2 = require(CommonUtils:WaitForChild("CharacterUtil"))
local tbl_upvr = {
	HUMANOID_STATE_ENABLED_CHANGED = "HUMANOID_STATE_ENABLED_CHANGED";
	HUMANOID_JUMP_POWER = "HUMANOID_JUMP_POWER";
	HUMANOID_JUMP_HEIGHT = "HUMANOID_JUMP_HEIGHT";
	HUMANOID = "HUMANOID";
	JUMP_INPUT_ENDED = "JUMP_INPUT_ENDED";
	MENU_OPENED = "MENU_OPENED";
}
local module_upvr = require(script.Parent:WaitForChild("BaseCharacterController"))
local setmetatable_result1_upvr = setmetatable({}, module_upvr)
setmetatable_result1_upvr.__index = setmetatable_result1_upvr
local module_upvr_3 = require(CommonUtils:WaitForChild("ConnectionUtil"))
function setmetatable_result1_upvr.new() -- Line 51
	--[[ Upvalues[3]:
		[1]: module_upvr (readonly)
		[2]: setmetatable_result1_upvr (readonly)
		[3]: module_upvr_3 (readonly)
	]]
	local setmetatable_result1 = setmetatable(module_upvr.new(), setmetatable_result1_upvr)
	setmetatable_result1.parentUIFrame = nil
	setmetatable_result1.jumpButton = nil
	setmetatable_result1.externallyEnabled = false
	setmetatable_result1.isJumping = false
	setmetatable_result1._active = false
	setmetatable_result1._connectionUtil = module_upvr_3.new()
	return setmetatable_result1
end
function setmetatable_result1_upvr._reset(arg1) -- Line 65
	arg1.isJumping = false
	arg1.touchObject = nil
	if arg1.jumpButton then
		arg1.jumpButton.ImageRectOffset = Vector2.new(1, 146)
	end
end
local GuiService_upvr = game:GetService("GuiService")
function setmetatable_result1_upvr.EnableButton(arg1, arg2) -- Line 76
	--[[ Upvalues[2]:
		[1]: tbl_upvr (readonly)
		[2]: GuiService_upvr (readonly)
	]]
	if arg2 == arg1._active then
	else
		if arg2 then
			if not arg1.jumpButton then
				arg1:Create()
			end
			arg1.jumpButton.Visible = true
			arg1._connectionUtil:trackConnection(tbl_upvr.JUMP_INPUT_ENDED, arg1.jumpButton.InputEnded:Connect(function(arg1_2) -- Line 91
				--[[ Upvalues[1]:
					[1]: arg1 (readonly)
				]]
				if arg1_2 == arg1.touchObject then
					arg1:_reset()
				end
			end))
			arg1._connectionUtil:trackConnection(tbl_upvr.MENU_OPENED, GuiService_upvr.MenuOpened:Connect(function() -- Line 101
				--[[ Upvalues[1]:
					[1]: arg1 (readonly)
				]]
				if arg1.touchObject then
					arg1:_reset()
				end
			end))
		else
			if arg1.jumpButton then
				arg1.jumpButton.Visible = false
			end
			arg1._connectionUtil:disconnect(tbl_upvr.JUMP_INPUT_ENDED)
			arg1._connectionUtil:disconnect(tbl_upvr.MENU_OPENED)
		end
		arg1:_reset()
		arg1._active = arg2
	end
end
function setmetatable_result1_upvr.UpdateEnabled(arg1) -- Line 118
	--[[ Upvalues[1]:
		[1]: module_upvr_2 (readonly)
	]]
	local any_getChild_result1 = module_upvr_2.getChild("Humanoid", "Humanoid")
	if any_getChild_result1 and arg1.externallyEnabled then
		if any_getChild_result1.UseJumpPower and 0 < any_getChild_result1.JumpPower or not any_getChild_result1.UseJumpPower and 0 < any_getChild_result1.JumpHeight then
			if any_getChild_result1:GetStateEnabled(Enum.HumanoidStateType.Jumping) then
				arg1:EnableButton(true)
				return
			end
		end
	end
	arg1:EnableButton(false)
end
function setmetatable_result1_upvr._setupConfigurations(arg1) -- Line 127
	--[[ Upvalues[2]:
		[1]: module_upvr_2 (readonly)
		[2]: tbl_upvr (readonly)
	]]
	local function update_upvr() -- Line 128, Named "update"
		--[[ Upvalues[1]:
			[1]: arg1 (readonly)
		]]
		arg1:UpdateEnabled()
	end
	arg1._connectionUtil:trackConnection(tbl_upvr.HUMANOID, module_upvr_2.onChild("Humanoid", "Humanoid", function(arg1_3) -- Line 133
		--[[ Upvalues[3]:
			[1]: arg1 (readonly)
			[2]: tbl_upvr (copied, readonly)
			[3]: update_upvr (readonly)
		]]
		arg1:UpdateEnabled()
		arg1:_reset()
		arg1._connectionUtil:trackConnection(tbl_upvr.HUMANOID_JUMP_POWER, arg1_3:GetPropertyChangedSignal("JumpPower"):Connect(update_upvr))
		arg1._connectionUtil:trackConnection(tbl_upvr.HUMANOID_JUMP_HEIGHT, arg1_3:GetPropertyChangedSignal("JumpHeight"):Connect(update_upvr))
		arg1._connectionUtil:trackConnection(tbl_upvr.HUMANOID_STATE_ENABLED_CHANGED, arg1_3.StateEnabledChanged:Connect(function(arg1_4, arg2) -- Line 146
			--[[ Upvalues[1]:
				[1]: arg1 (copied, readonly)
			]]
			if arg1_4 == Enum.HumanoidStateType.Jumping and arg2 ~= arg1._active then
				arg1:UpdateEnabled()
			end
		end))
	end))
end
function setmetatable_result1_upvr.Enable(arg1, arg2, arg3) -- Line 158
	if arg3 then
		arg1.parentUIFrame = arg3
	end
	if arg1.externallyEnabled == arg2 then
	else
		arg1.externallyEnabled = arg2
		arg1:UpdateEnabled()
		if arg2 then
			arg1:_setupConfigurations()
			return
		end
		arg1._connectionUtil:disconnectAll()
	end
end
function setmetatable_result1_upvr.Create(arg1) -- Line 175
	if not arg1.parentUIFrame then
	else
		if arg1.jumpButton then
			arg1.jumpButton:Destroy()
			arg1.jumpButton = nil
		end
		if arg1.absoluteSizeChangedConn then
			arg1.absoluteSizeChangedConn:Disconnect()
			arg1.absoluteSizeChangedConn = nil
		end
		arg1.jumpButton = Instance.new("ImageButton")
		arg1.jumpButton.Name = "JumpButton"
		arg1.jumpButton.Visible = false
		arg1.jumpButton.BackgroundTransparency = 1
		arg1.jumpButton.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png"
		arg1.jumpButton.ImageRectOffset = Vector2.new(1, 146)
		arg1.jumpButton.ImageRectSize = Vector2.new(144, 144)
		local function ResizeJumpButton() -- Line 198
			--[[ Upvalues[1]:
				[1]: arg1 (readonly)
			]]
			-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
			local x = arg1.parentUIFrame.AbsoluteSize.x
			local var15
			if math.min(x, arg1.parentUIFrame.AbsoluteSize.y) > var15 then
				x = false
			else
				x = true
			end
			if x then
				var15 = 70
			else
				var15 = 120
			end
			arg1.jumpButton.Size = UDim2.new(0, var15, 0, var15)
			if not x or not UDim2.new(1, -(var15 * 1.5 - 10), 1, -var15 - 20) then
			end
			arg1.jumpButton.Position = UDim2.new(1, -(var15 * 1.5 - 10), 1, -var15 * 1.75)
		end
		ResizeJumpButton()
		arg1.absoluteSizeChangedConn = arg1.parentUIFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(ResizeJumpButton)
		arg1.touchObject = nil
		arg1.jumpButton.InputBegan:connect(function(arg1_5) -- Line 212
			--[[ Upvalues[1]:
				[1]: arg1 (readonly)
			]]
			if arg1.touchObject or arg1_5.UserInputType ~= Enum.UserInputType.Touch or arg1_5.UserInputState ~= Enum.UserInputState.Begin then
			else
				arg1.touchObject = arg1_5
				arg1.jumpButton.ImageRectOffset = Vector2.new(146, 146)
				arg1.isJumping = true
			end
		end)
		arg1.jumpButton.Parent = arg1.parentUIFrame
	end
end
return setmetatable_result1_upvr
--------------------
📂 [SERVICE: BASIC ROD]
========================================

-- Path: Players.kyaruishere.Backpack.BASIC ROD.SimpleFishingRodClient
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:09:19
-- Luau version 6, Types version 3
-- Time taken: 0.852005 seconds

-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
print("?? [SimpleFishingRodClient] VERSION: V4-OPTIMIZED loaded!")
local Players_upvr_2 = game:GetService("Players")
local UserInputService_upvr_2 = game:GetService("UserInputService")
local ReplicatedStorage_upvr_2 = game:GetService("ReplicatedStorage")
local RunService_upvr = game:GetService("RunService")
local TweenService_upvr = game:GetService("TweenService")
local var931_upvw
pcall(function() -- Line 20
	--[[ Upvalues[2]:
		[1]: Players_upvr_2 (readonly)
		[2]: var931_upvw (read and write)
	]]
	var931_upvw = require(Players_upvr_2.LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetControls()
end)
local function _(arg1) -- Line 36, Named "setMovementEnabled"
	--[[ Upvalues[1]:
		[1]: var931_upvw (read and write)
	]]
	if var931_upvw then
		if arg1 then
			var931_upvw:Enable()
			return
		end
		var931_upvw:Disable()
	end
end
local function _() -- Line 47, Named "cancelThrowRecovery"
	if ToolInstance then
		if ToolInstance.ClientState and ToolInstance.ClientState.throwRecoveryTask then
			task.cancel(ToolInstance.ClientState.throwRecoveryTask)
			ToolInstance.ClientState.throwRecoveryTask = nil
		end
	end
end
local function startThrowRecovery_upvr() -- Line 54, Named "startThrowRecovery"
	--[[ Upvalues[2]:
		[1]: Players_upvr_2 (readonly)
		[2]: var931_upvw (read and write)
	]]
	if not AUTO_RECOVERY_ENABLED then
	else
		if ToolInstance and ToolInstance.ClientState then
			if ToolInstance.ClientState.throwRecoveryTask then
				task.cancel(ToolInstance.ClientState.throwRecoveryTask)
				ToolInstance.ClientState.throwRecoveryTask = nil
			end
		end
		local ToolInstance_upvr_2 = ToolInstance
		if ToolInstance_upvr_2 then
			ToolInstance_upvr_2 = ToolInstance.ClientState
		end
		if not ToolInstance_upvr_2 then return end
		ToolInstance_upvr_2.lastThrowFiredTime = tick()
		ToolInstance_upvr_2.throwRecoveryTask = task.spawn(function() -- Line 66
			--[[ Upvalues[3]:
				[1]: ToolInstance_upvr_2 (readonly)
				[2]: Players_upvr_2 (copied, readonly)
				[3]: var931_upvw (copied, read and write)
			]]
			-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
			task.wait(1.5)
			local var935 = ToolInstance_upvr_2
			-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [34] 25. Error Block 4 start (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [34] 25. Error Block 4 end (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [53] 39. Error Block 29 start (CF ANALYSIS FAILED)
			-- KONSTANTWARNING: Failed to evaluate expression, replaced with nil [53.2]
			local Position = nil.Position
			if not Position then
				-- KONSTANTERROR: [56] 41. Error Block 27 start (CF ANALYSIS FAILED)
				Position = var935.Position + var935.CFrame.LookVector * 15 + Vector3.new(0, -2, 0)
				-- KONSTANTERROR: [56] 41. Error Block 27 end (CF ANALYSIS FAILED)
			end
			ToolInstance_upvr_2.cachedBobberPosition = Position
			warn("[FishingRod Client] 🛡️ Fallback bite timer started (8s default, no buffs)")
			ToolInstance_upvr_2.biteTimerTask = task.delay(8, function() -- Line 88
				--[[ Upvalues[1]:
					[1]: ToolInstance_upvr_2 (copied, readonly)
				]]
				if ToolInstance_upvr_2.state == "WAITING" and not ToolInstance_upvr_2.minigameActive then
					warn("[FishingRod Client] 🛡️ Fallback bite triggered!")
					setState("MINIGAME")
					ToolInstance_upvr_2.minigameActive = true
					if mobileThrowState then
						mobileThrowState:Fire("minigame")
					end
					AnimationManager.play("REELING_POSE", true, Enum.AnimationPriority.Action4, 0.4, 1)
				end
			end)
			-- KONSTANTERROR: [53] 39. Error Block 29 end (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [82] 60. Error Block 36 start (CF ANALYSIS FAILED)
			task.wait(AUTO_RECOVERY_TIMEOUT - 1.5)
			if ToolInstance_upvr_2.state == "THROWING" then
				local var938 = tick() - ToolInstance_upvr_2.lastThrowFiredTime
				local var939
				if AUTO_RECOVERY_TIMEOUT - 0.1 <= var938 then
					var939 = "[FishingRod Client] ?? AUTO-RECOVERY: Stuck in THROWING for"
					warn(var939, string.format("%.1f", var938), "s - Resetting to IDLE")
					var939 = "IDLE"
					ToolInstance_upvr_2.state = var939
					var939 = false
					ToolInstance_upvr_2.throwLocked = var939
					var939 = nil
					ToolInstance_upvr_2.pendingThrowPower = var939
					var939 = Players_upvr_2.LocalPlayer
					var939 = var939.Character
					if var939 then
						var939 = var939.Character:FindFirstChildOfClass("Humanoid")
					end
					if var939 then
						var939.WalkSpeed = 16
						if var939.UseJumpPower then
							var939.JumpPower = 50
						else
							var939.JumpHeight = 7.2
						end
					end
					if var931_upvw then
						var931_upvw:Enable()
					end
					pcall(function() -- Line 129
						local tracks = AnimationManager.tracks
						if not tracks then
							tracks = {}
						end
						for _, v_8 in pairs(tracks) do
							if v_8 then
								if v_8.IsPlaying then
									v_8:Stop(0.1)
								end
							end
						end
					end)
					print("[FishingRod Client] ?? AUTO-RECOVERY complete - Ready to fish again")
				end
			end
			ToolInstance_upvr_2.throwRecoveryTask = nil
			-- KONSTANTERROR: [82] 60. Error Block 36 end (CF ANALYSIS FAILED)
		end)
	end
end
local function forceRestoreMovement_upvr() -- Line 147, Named "forceRestoreMovement"
	--[[ Upvalues[2]:
		[1]: Players_upvr_2 (readonly)
		[2]: var931_upvw (read and write)
	]]
	local Character_35 = Players_upvr_2.LocalPlayer.Character
	if not Character_35 then
	else
		local Humanoid_10 = Character_35:FindFirstChild("Humanoid")
		local HumanoidRootPart_4 = Character_35:FindFirstChild("HumanoidRootPart")
		if Humanoid_10 then
			Humanoid_10.WalkSpeed = 16
			if Humanoid_10.UseJumpPower then
				Humanoid_10.JumpPower = 50
			else
				Humanoid_10.JumpHeight = 7.2
			end
			Humanoid_10.AutoRotate = true
			Humanoid_10.PlatformStand = false
			Humanoid_10:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid_10:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics, true)
			Humanoid_10:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid_10:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
			Humanoid_10:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
			Humanoid_10:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
		end
		if HumanoidRootPart_4 and HumanoidRootPart_4.Anchored then
			HumanoidRootPart_4.Anchored = false
		end
		if var931_upvw then
			var931_upvw:Disable()
			task.wait()
			var931_upvw:Enable()
		end
		if _G.RefreshSprintSystem then
			task.defer(_G.RefreshSprintSystem)
		end
		print("[FishingRod] Movement force-restored (respawn fix)")
	end
end
local BobberShop_2 = ReplicatedStorage_upvr_2:WaitForChild("BobberShop", 5)
local var954
if not BobberShop_2 then
	var954 = warn
	var954("[FishingRod Client] BobberShop folder not found - bobber buffs disabled")
end
var954 = BobberShop_2
if var954 then
	var954 = BobberShop_2:WaitForChild("ToServer", 5)
end
local var955_upvr = var954
if var955_upvr then
	var955_upvr = var954:WaitForChild("GetEquippedBobber", 5)
end
local LocalPlayer_upvr_2 = Players_upvr_2.LocalPlayer
local Parent_upvr_2 = script.Parent
local HttpService_upvr_2 = game:GetService("HttpService")
local getToolId_result1_upvr = (function(arg1) -- Line 211, Named "getToolId"
	--[[ Upvalues[1]:
		[1]: HttpService_upvr_2 (readonly)
	]]
	if not arg1 then
		return "UNKNOWN"
	end
	if not arg1:GetAttribute("ToolUniqueId") then
		local any_GenerateGUID_result1_2 = HttpService_upvr_2:GenerateGUID(false)
		arg1:SetAttribute("ToolUniqueId", any_GenerateGUID_result1_2)
		print("[Client] ?? Generated new GUID (should be set by server):", any_GenerateGUID_result1_2)
		return any_GenerateGUID_result1_2
	end
	print("[Client] ? Using existing Tool ID:", any_GenerateGUID_result1_2)
	return any_GenerateGUID_result1_2
end)(Parent_upvr_2)
local var961_upvr = "FishingRod_"..LocalPlayer_upvr_2.UserId..'_'..getToolId_result1_upvr
local tbl_40_upvr = {
	TOOL_ID = getToolId_result1_upvr;
	UNIQUE_PREFIX = var961_upvr;
	tool = Parent_upvr_2;
	isAutoFishingActive = false;
	isActive = true;
}
;(function() -- Line 243, Named "makeToolNonCollidable"
	--[[ Upvalues[1]:
		[1]: Parent_upvr_2 (readonly)
	]]
	for _, v in ipairs(Parent_upvr_2:GetDescendants()) do
		if v:IsA("BasePart") and v.Name ~= "BOBBER" then
			v.CanCollide = false
		end
	end
end)()
Parent_upvr_2.DescendantAdded:Connect(function(arg1) -- Line 255
	if arg1:IsA("BasePart") and arg1.Name ~= "BOBBER" then
		arg1.CanCollide = false
	end
end)
task.spawn(function() -- Line 263
	--[[ Upvalues[3]:
		[1]: LocalPlayer_upvr_2 (readonly)
		[2]: Parent_upvr_2 (readonly)
		[3]: var931_upvw (read and write)
	]]
	task.wait(0.1)
	local Character_39 = LocalPlayer_upvr_2.Character
	if Character_39 then
		if Parent_upvr_2.Parent == Character_39 then
			print("[FishingRod] ?? SAFETY: Tool already equipped on script load - restoring controls")
			if var931_upvw then
				var931_upvw:Enable()
			end
			local class_Humanoid_3 = Character_39:FindFirstChildOfClass("Humanoid")
			if class_Humanoid_3 then
				if class_Humanoid_3.WalkSpeed == 0 then
					class_Humanoid_3.WalkSpeed = 16
					if class_Humanoid_3.UseJumpPower then
						class_Humanoid_3.JumpPower = 50
					else
						class_Humanoid_3.JumpHeight = 7.2
					end
					print("[FishingRod] ?? SAFETY: Humanoid movement restored (was stuck at 0)")
				end
			end
		end
	end
end)
local var972_upvw = 0
local var973_upvw = 0
local var974_upvw = 0
local var975_upvw
local var976_upvw
local function _() -- Line 309, Named "ensureFishingStateBroadcaster"
	--[[ Upvalues[3]:
		[1]: var976_upvw (read and write)
		[2]: LocalPlayer_upvr_2 (readonly)
		[3]: ReplicatedStorage_upvr_2 (readonly)
	]]
	if not var976_upvw then
		local var977 = "FishingState_"..LocalPlayer_upvr_2.UserId
		var976_upvw = ReplicatedStorage_upvr_2:FindFirstChild(var977)
		if not var976_upvw then
			var976_upvw = Instance.new("BindableEvent")
			var976_upvw.Name = var977
			var976_upvw.Parent = ReplicatedStorage_upvr_2
		end
	end
	return var976_upvw
end
local var978_upvw
local function _() -- Line 325, Named "ensureCooldownBroadcaster"
	--[[ Upvalues[3]:
		[1]: var978_upvw (read and write)
		[2]: LocalPlayer_upvr_2 (readonly)
		[3]: ReplicatedStorage_upvr_2 (readonly)
	]]
	if not var978_upvw then
		local var979 = "FishingCooldown_"..LocalPlayer_upvr_2.UserId
		var978_upvw = ReplicatedStorage_upvr_2:FindFirstChild(var979)
		if not var978_upvw then
			var978_upvw = Instance.new("BindableEvent")
			var978_upvw.Name = var979
			var978_upvw.Parent = ReplicatedStorage_upvr_2
		end
	end
	return var978_upvw
end
local var980_upvw
local function startCooldownBroadcast_upvr() -- Line 338, Named "startCooldownBroadcast"
	--[[ Upvalues[5]:
		[1]: var978_upvw (read and write)
		[2]: LocalPlayer_upvr_2 (readonly)
		[3]: ReplicatedStorage_upvr_2 (readonly)
		[4]: var980_upvw (read and write)
		[5]: RunService_upvr (readonly)
	]]
	if not var978_upvw then
		local var981 = "FishingCooldown_"..LocalPlayer_upvr_2.UserId
		var978_upvw = ReplicatedStorage_upvr_2:FindFirstChild(var981)
		if not var978_upvw then
			var978_upvw = Instance.new("BindableEvent")
			var978_upvw.Name = var981
			var978_upvw.Parent = ReplicatedStorage_upvr_2
		end
	end
	local var982 = var978_upvw
	if var982 then
		var982:Fire({
			cooldownActive = true;
			remainingTime = 0.5;
		})
	end
	if var980_upvw then
		var980_upvw:Disconnect()
	end
	var980_upvw = RunService_upvr.Heartbeat:Connect(function() -- Line 353
		--[[ Upvalues[4]:
			[1]: var980_upvw (copied, read and write)
			[2]: var978_upvw (copied, read and write)
			[3]: LocalPlayer_upvr_2 (copied, readonly)
			[4]: ReplicatedStorage_upvr_2 (copied, readonly)
		]]
		-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [3] 3. Error Block 23 start (CF ANALYSIS FAILED)
		if var980_upvw then
			var980_upvw:Disconnect()
			var980_upvw = nil
		end
		do
			return
		end
		-- KONSTANTERROR: [3] 3. Error Block 23 end (CF ANALYSIS FAILED)
	end)
end
local function _(arg1, arg2) -- Line 392, Named "broadcastFishingState"
	--[[ Upvalues[4]:
		[1]: var976_upvw (read and write)
		[2]: LocalPlayer_upvr_2 (readonly)
		[3]: ReplicatedStorage_upvr_2 (readonly)
		[4]: getToolId_result1_upvr (readonly)
	]]
	if not var976_upvw then
		local var985 = "FishingState_"..LocalPlayer_upvr_2.UserId
		var976_upvw = ReplicatedStorage_upvr_2:FindFirstChild(var985)
		if not var976_upvw then
			var976_upvw = Instance.new("BindableEvent")
			var976_upvw.Name = var985
			var976_upvw.Parent = ReplicatedStorage_upvr_2
		end
	end
	local var986 = var976_upvw
	if var986 then
		local tbl_68 = {}
		tbl_68.state = arg1
		tbl_68.isActive = arg2
		tbl_68.toolId = getToolId_result1_upvr
		var986:Fire(tbl_68)
	end
end
print("[FishingRod Client] Tool ID:", getToolId_result1_upvr)
print("[FishingRod Client] Unique Prefix:", var961_upvr)
tbl_40_upvr.ClientState = {
	state = "UNEQUIPPED";
	lastStateChange = 0;
	stateChangeCounter = 0;
	equipped = false;
	meter = 0;
	meterActive = false;
	meterDirection = 1;
	lastMeterTime = 0;
	currentAnimation = nil;
	animationLocked = false;
	animationInitialized = false;
	uiVisible = false;
	uiAnimating = false;
	minigameActive = false;
	lastCatchResult = nil;
	catchResultTime = 0;
	lastThrowTime = 0;
	lastRetractTime = 0;
	lastEquipTime = 0;
	lastCastTime = 0;
	pendingThrowPower = nil;
	cachedRodLevel = 1;
	autoUnequipConnection = nil;
	throwRecoveryTask = nil;
	lastThrowFiredTime = 0;
	potionBuff = nil;
	boostBuff = nil;
	bobberBuff = nil;
	biteTimerTask = nil;
	cachedBobberPosition = nil;
}
local ClientState_upvr_2 = tbl_40_upvr.ClientState
local var990_upvw = false
local var992_upvw = false
task.spawn(function() -- Line 477
	--[[ Upvalues[3]:
		[1]: ReplicatedStorage_upvr_2 (readonly)
		[2]: var990_upvw (read and write)
		[3]: var992_upvw (read and write)
	]]
	local pcall_result1_15, pcall_result2_2 = pcall(function() -- Line 478
		--[[ Upvalues[3]:
			[1]: ReplicatedStorage_upvr_2 (copied, readonly)
			[2]: var990_upvw (copied, read and write)
			[3]: var992_upvw (copied, read and write)
		]]
		local FishUI = ReplicatedStorage_upvr_2:WaitForChild("FishUI", 10)
		if not FishUI then
			warn("[FishingRod] FishUI not found - Sell UI integration unavailable")
		else
			local Bridge_2 = FishUI:WaitForChild("Bridge", 5)
			if not Bridge_2 then
				warn("[FishingRod] FishUI.Bridge not found - Sell UI integration unavailable")
				return
			end
			local SellUIState = Bridge_2:WaitForChild("SellUIState", 5)
			if not SellUIState then
				warn("[FishingRod] SellUIState event not found - Sell UI integration unavailable")
				return
			end
			SellUIState.Event:Connect(function(arg1) -- Line 497
				--[[ Upvalues[1]:
					[1]: var990_upvw (copied, read and write)
				]]
				var990_upvw = arg1
				local var998
				if arg1 then
					var998 = "OPEN (blocked)"
				else
					var998 = "CLOSED (allowed)"
				end
				print("[FishingRod] Sell UI state:", var998)
			end)
			var992_upvw = true
			print("[FishingRod] ? Sell UI integration successful")
		end
	end)
	if not pcall_result1_15 then
		warn("[FishingRod] ?? Sell UI integration failed:", pcall_result2_2 or "unknown error")
		warn("[FishingRod] Continuing without Sell UI block functionality")
	end
end)
local var1001_upvw = false
local var1002_upvw = 0
local function setState_upvr(arg1) -- Line 516, Named "setState"
	--[[ Upvalues[10]:
		[1]: var1001_upvw (read and write)
		[2]: var1002_upvw (read and write)
		[3]: ClientState_upvr_2 (readonly)
		[4]: var972_upvw (read and write)
		[5]: var974_upvw (read and write)
		[6]: var973_upvw (read and write)
		[7]: var976_upvw (read and write)
		[8]: LocalPlayer_upvr_2 (readonly)
		[9]: ReplicatedStorage_upvr_2 (readonly)
		[10]: getToolId_result1_upvr (readonly)
	]]
	local var1003
	if var1001_upvw then
		var1003 = var1002_upvw
		local var1004 = tick() - var1003
		if 0.5 < var1004 then
			var1003 = "[Client] StateLock stuck for"
			warn(var1003, math.floor(var1004 * 1000), "ms - auto-clearing!")
			var1001_upvw = false
		else
			var1003 = "[Client] State change blocked - lock active"
			warn(var1003)
			return false
		end
	end
	var1001_upvw = true
	var1002_upvw = tick()
	ClientState_upvr_2.state = arg1
	var1003 = tick()
	ClientState_upvr_2.lastStateChange = var1003
	var1003 = ClientState_upvr_2.stateChangeCounter + 1
	ClientState_upvr_2.stateChangeCounter = var1003
	var1003 = "[Client State]"
	print(var1003, ClientState_upvr_2.state, "->", arg1)
	if arg1 == "IDLE" then
		var972_upvw = 0
		var974_upvw = 0
		var973_upvw = 0
		var1003 = "[Client State] ? All cooldowns reset - ready to fish"
		print(var1003)
	end
	local tbl_70 = {}
	var1003 = true
	tbl_70.CHARGING = var1003
	var1003 = true
	tbl_70.THROWING = var1003
	var1003 = true
	tbl_70.WAITING = var1003
	var1003 = true
	tbl_70.MINIGAME = var1003
	var1003 = true
	tbl_70.REELING = var1003
	if tbl_70[arg1] ~= true then
		var1003 = false
	else
		var1003 = true
	end
	if not var976_upvw then
		local var1006 = "FishingState_"..LocalPlayer_upvr_2.UserId
		var976_upvw = ReplicatedStorage_upvr_2:FindFirstChild(var1006)
		if not var976_upvw then
			var976_upvw = Instance.new("BindableEvent")
			var976_upvw.Name = var1006
			var976_upvw.Parent = ReplicatedStorage_upvr_2
		end
	end
	local var1007 = var976_upvw
	if var1007 then
		local tbl_50 = {}
		tbl_50.state = arg1
		tbl_50.isActive = var1003
		tbl_50.toolId = getToolId_result1_upvr
		var1007:Fire(tbl_50)
	end
	if mobileThrowState then
		local var1009 = "idle"
		if arg1 == "CHARGING" then
			var1009 = "charging"
		elseif arg1 == "THROWING" then
			var1009 = "casting"
		elseif arg1 == "WAITING" then
			var1009 = "parked"
		elseif arg1 == "MINIGAME" or arg1 == "REELING" then
			var1009 = "minigame"
		elseif arg1 == "RETRACTING" then
			var1009 = "retracting"
		end
		mobileThrowState:Fire(var1009)
	end
	var1001_upvw = false
	return true
end
local function canTransition_upvr(arg1, arg2) -- Line 572, Named "canTransition"
	--[[ Upvalues[1]:
		[1]: ClientState_upvr_2 (readonly)
	]]
	local var1014
	if type(arg1) == "string" then
		var1014 = {var1014}
	end
	for _, v_2 in ipairs(var1014) do
		if ClientState_upvr_2.state == v_2 then
			return true
		end
	end
	return false
end
local function _() -- Line 587, Named "detectMobile"
	--[[ Upvalues[1]:
		[1]: UserInputService_upvr_2 (readonly)
	]]
	local TouchEnabled_3 = UserInputService_upvr_2.TouchEnabled
	if TouchEnabled_3 and not UserInputService_upvr_2.KeyboardEnabled then
		return true
	end
	local ViewportSize_8 = workspace.CurrentCamera.ViewportSize
	if TouchEnabled_3 and (ViewportSize_8.X < 800 or ViewportSize_8.Y < 600) then
		return true
	end
	return false
end
local TouchEnabled_2 = UserInputService_upvr_2.TouchEnabled
local var1022_upvr
if TouchEnabled_2 and not UserInputService_upvr_2.KeyboardEnabled then
	var1022_upvr = true
else
	local ViewportSize_7 = workspace.CurrentCamera.ViewportSize
	if TouchEnabled_2 and (ViewportSize_7.X < 800 or ViewportSize_7.Y < 600) then
		var1022_upvr = true
	else
		var1022_upvr = false
	end
end
local tbl_63_upvr = {
	POWER_METER = {
		PC = {
			width = 260;
			height = 45;
			textSize = 9;
			barHeight = 13;
		};
		MOBILE = {
			width = 320;
			height = 64;
			textSize = 13;
			barHeight = 18;
		};
	};
	MINIGAME = {
		PC = {
			width = 340;
			height = 100;
			textSize = 10;
			bar1Height = 23;
			bar2Height = 13;
		};
		MOBILE = {
			width = 360;
			height = 85;
			textSize = 12;
			bar1Height = 24;
			bar2Height = 14;
		};
	};
}
if var1022_upvr then
	-- KONSTANTWARNING: GOTO [402] #301
end
local const_string_2_upvr = "PC"
local tbl_62_upvr = {
	POWER_METER_BOTTOM = -15;
	MINIGAME_BOTTOM = -15;
}
local function _() -- Line 628, Named "calculateUIScale"
	--[[ Upvalues[1]:
		[1]: var1022_upvr (readonly)
	]]
	if not var1022_upvr then
		return 1
	end
	local ViewportSize_2 = workspace.CurrentCamera.ViewportSize
	return math.clamp(math.min(ViewportSize_2.X, ViewportSize_2.Y) / 550, 0.75, 1.25)
end
if not var1022_upvr then
else
	local ViewportSize_9 = workspace.CurrentCamera.ViewportSize
end
local clamped_5_upvr = math.clamp(math.min(ViewportSize_9.X, ViewportSize_9.Y) / 550, 0.75, 1.25)
local function setupResponsiveScale_upvr(arg1) -- Line 645, Named "setupResponsiveScale"
	--[[ Upvalues[2]:
		[1]: clamped_5_upvr (readonly)
		[2]: var1022_upvr (readonly)
	]]
	local UIScale_upvr_2 = Instance.new("UIScale")
	UIScale_upvr_2.Name = "AutoScale"
	UIScale_upvr_2.Scale = clamped_5_upvr
	UIScale_upvr_2.Parent = arg1
	if var1022_upvr then
		workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- Line 653
			--[[ Upvalues[2]:
				[1]: var1022_upvr (copied, readonly)
				[2]: UIScale_upvr_2 (readonly)
			]]
			local var1038
			if not var1022_upvr then
				var1038 = 1
			else
				local ViewportSize = workspace.CurrentCamera.ViewportSize
				var1038 = math.clamp(math.min(ViewportSize.X, ViewportSize.Y) / 550, 0.75, 1.25)
			end
			UIScale_upvr_2.Scale = var1038
		end)
	end
	return UIScale_upvr_2
end
local tbl_31_upvr = {
	DARK_BLUE = Color3.fromRGB(0, 31, 63);
	MEDIUM_BLUE = Color3.fromRGB(0, 102, 204);
	LIGHT_BLUE = Color3.fromRGB(100, 181, 246);
	WHITE = Color3.fromRGB(255, 255, 255);
	ACCENT_BLUE = Color3.fromRGB(41, 182, 246);
	GLOW_BLUE = Color3.fromRGB(3, 169, 244);
}
local function getOrCreateBindable_upvr(arg1) -- Line 677, Named "getOrCreateBindable"
	--[[ Upvalues[2]:
		[1]: var961_upvr (readonly)
		[2]: ReplicatedStorage_upvr_2 (readonly)
	]]
	local var1041 = var961_upvr..'_'..arg1
	if not ReplicatedStorage_upvr_2:FindFirstChild(var1041) then
		local BindableEvent_3 = Instance.new("BindableEvent")
		BindableEvent_3.Name = var1041
		BindableEvent_3.Parent = ReplicatedStorage_upvr_2
		print("[Client] ? Created event:", var1041)
		return BindableEvent_3
	end
	print("[Client] ? Found existing event:", var1041)
	return BindableEvent_3
end
print("[Client] ?? Creating universal events with prefix:", var961_upvr)
local getOrCreateBindable_result1_upvw_8 = getOrCreateBindable_upvr("StartMeter")
local getOrCreateBindable_result1_upvw_10 = getOrCreateBindable_upvr("StopMeter")
local getOrCreateBindable_result1_upvw_7 = getOrCreateBindable_upvr("ThrowState")
print("[Client] ? All universal events ready")
print("[Client] ?? Event names:")
local function broadcastToolId_upvr() -- Line 705, Named "broadcastToolId"
	--[[ Upvalues[5]:
		[1]: LocalPlayer_upvr_2 (readonly)
		[2]: ReplicatedStorage_upvr_2 (readonly)
		[3]: getToolId_result1_upvr (readonly)
		[4]: var961_upvr (readonly)
		[5]: Parent_upvr_2 (readonly)
	]]
	local var1046 = "AutoFishing_ToolEquipped_"..LocalPlayer_upvr_2.UserId
	if not ReplicatedStorage_upvr_2:FindFirstChild(var1046) then
		local BindableEvent_4 = Instance.new("BindableEvent")
		BindableEvent_4.Name = var1046
		BindableEvent_4.Parent = ReplicatedStorage_upvr_2
	end
	task.wait(0.05)
	BindableEvent_4:Fire({
		toolId = getToolId_result1_upvr;
		uniquePrefix = var961_upvr;
		toolName = Parent_upvr_2.Name;
	})
	print("[SimpleFishingRodClient] ? Broadcasted TOOL_ID:", getToolId_result1_upvr)
	print("[SimpleFishingRodClient] ? Unique Prefix:", var961_upvr)
end
local function broadcastToolUnequipped_upvr() -- Line 728, Named "broadcastToolUnequipped"
	--[[ Upvalues[3]:
		[1]: LocalPlayer_upvr_2 (readonly)
		[2]: ReplicatedStorage_upvr_2 (readonly)
		[3]: getToolId_result1_upvr (readonly)
	]]
	local var1049 = "AutoFishing_ToolUnequipped_"..LocalPlayer_upvr_2.UserId
	if not ReplicatedStorage_upvr_2:FindFirstChild(var1049) then
		local BindableEvent_2 = Instance.new("BindableEvent")
		BindableEvent_2.Name = var1049
		BindableEvent_2.Parent = ReplicatedStorage_upvr_2
	end
	BindableEvent_2:Fire({
		toolId = getToolId_result1_upvr;
	})
	print("[SimpleFishingRodClient] ? Broadcasted Unequipped:", getToolId_result1_upvr)
end
print("  - StartMeter:", var961_upvr.."_StartMeter")
print("  - StopMeter:", var961_upvr.."_StopMeter")
local function _(arg1) -- Line 748, Named "R"
	--[[ Upvalues[1]:
		[1]: ReplicatedStorage_upvr_2 (readonly)
	]]
	if not ReplicatedStorage_upvr_2:FindFirstChild(arg1) then
		local RemoteEvent_9 = Instance.new("RemoteEvent")
		RemoteEvent_9.Name = arg1
		RemoteEvent_9.Parent = ReplicatedStorage_upvr_2
		warn("[FishingRod Client] Created missing remote:", arg1)
	end
	return RemoteEvent_9
end
if not ReplicatedStorage_upvr_2:FindFirstChild("Fishing_RemoteThrow") then
	local RemoteEvent_10 = Instance.new("RemoteEvent")
	RemoteEvent_10.Name = "Fishing_RemoteThrow"
	RemoteEvent_10.Parent = ReplicatedStorage_upvr_2
	warn("[FishingRod Client] Created missing remote:", "Fishing_RemoteThrow")
end
local var1054_upvr = RemoteEvent_10
if not ReplicatedStorage_upvr_2:FindFirstChild("Fishing_RemoteRetract") then
	local RemoteEvent_8 = Instance.new("RemoteEvent")
	RemoteEvent_8.Name = "Fishing_RemoteRetract"
	RemoteEvent_8.Parent = ReplicatedStorage_upvr_2
	warn("[FishingRod Client] Created missing remote:", "Fishing_RemoteRetract")
end
local var1056_upvr = RemoteEvent_8
if not ReplicatedStorage_upvr_2:FindFirstChild("Fishing_RemoteReset") then
	local RemoteEvent_4 = Instance.new("RemoteEvent")
	RemoteEvent_4.Name = "Fishing_RemoteReset"
	RemoteEvent_4.Parent = ReplicatedStorage_upvr_2
	warn("[FishingRod Client] Created missing remote:", "Fishing_RemoteReset")
end
if not ReplicatedStorage_upvr_2:FindFirstChild("Fishing_RemoteParked") then
	local RemoteEvent_7 = Instance.new("RemoteEvent")
	RemoteEvent_7.Name = "Fishing_RemoteParked"
	RemoteEvent_7.Parent = ReplicatedStorage_upvr_2
	warn("[FishingRod Client] Created missing remote:", "Fishing_RemoteParked")
end
local Fishing = ReplicatedStorage_upvr_2:WaitForChild("Fishing", 10)
if not Fishing then
	error("[FishingRod Client] CRITICAL: Fishing folder not found - cannot continue!")
end
local ToClient_2 = Fishing:WaitForChild("ToClient", 10)
local ToServer_7 = Fishing:WaitForChild("ToServer", 10)
if not ToClient_2 then
	error("[FishingRod Client] CRITICAL: ToClient folder not found - cannot continue!")
end
if not ToServer_7 then
	error("[FishingRod Client] CRITICAL: ToServer folder not found - cannot continue!")
end
local StartBite = ToClient_2:WaitForChild("StartBite", 10)
local ThrowRejected_2 = ToClient_2:WaitForChild("ThrowRejected", 10)
local CancelPendingBite_upvr = ToServer_7:WaitForChild("CancelPendingBite", 10)
local ReelFinished_upvr_2 = ToServer_7:WaitForChild("ReelFinished", 10)
if not StartBite then
	warn("[FishingRod Client] ⚠️ EV_StartBite not found - creating placeholder")
	StartBite = Instance.new("RemoteEvent")
	StartBite.Name = "StartBite_Placeholder"
end
if not ToClient_2:WaitForChild("Landed", 10) then
	warn("[FishingRod Client] ⚠️ EV_Landed not found - creating placeholder")
	Instance.new("RemoteEvent").Name = "Landed_Placeholder"
end
if not ToClient_2:WaitForChild("NoBite", 10) then
	warn("[FishingRod Client] ⚠️ EV_NoBite not found - creating placeholder")
	Instance.new("RemoteEvent").Name = "NoBite_Placeholder"
end
if not ToClient_2:WaitForChild("FishCatchBroadcast", 10) then
	warn("[FishingRod Client] ⚠️ EV_FishCatchBroadcast not found - creating placeholder")
	Instance.new("RemoteEvent").Name = "FishCatchBroadcast_Placeholder"
end
if not CancelPendingBite_upvr then
	warn("[FishingRod Client] ⚠️ EV_CancelPending not found")
end
if not ReelFinished_upvr_2 then
	warn("[FishingRod Client] ⚠️ REM_ReelFinished not found")
end
print("[FishingRod Client] ✅ All critical events verified/created")
if not ToClient_2:FindFirstChild("GroundHit") then
	local RemoteEvent_5 = Instance.new("RemoteEvent")
	RemoteEvent_5.Name = "GroundHit"
	RemoteEvent_5.Parent = ToClient_2
	warn("[FishingRod Client] Created missing GroundHit event")
end
RemoteEvent_5.OnClientEvent:Connect(function(arg1) -- Line 829
	--[[ Upvalues[6]:
		[1]: getToolId_result1_upvr (readonly)
		[2]: var972_upvw (read and write)
		[3]: var974_upvw (read and write)
		[4]: var973_upvw (read and write)
		[5]: ClientState_upvr_2 (readonly)
		[6]: setState_upvr (readonly)
	]]
	if arg1 and arg1 ~= getToolId_result1_upvr then
	else
		print("[FishingRod Client] ??? GROUND HIT DETECTED - Auto-retract in 1s")
		var972_upvw = tick()
		task.delay(1.5, function() -- Line 841
			--[[ Upvalues[5]:
				[1]: var972_upvw (copied, read and write)
				[2]: var974_upvw (copied, read and write)
				[3]: var973_upvw (copied, read and write)
				[4]: ClientState_upvr_2 (copied, readonly)
				[5]: setState_upvr (copied, readonly)
			]]
			var972_upvw = 0
			var974_upvw = 0
			var973_upvw = 0
			if ClientState_upvr_2.state == "THROWING" or ClientState_upvr_2.state == "WAITING" then
				setState_upvr("IDLE")
				print("[FishingRod Client] ? State reset to IDLE after ground hit")
			end
			print("[FishingRod Client] ? All cooldowns reset after ground hit - ready to fish")
		end)
	end
end)
local RodShop = ReplicatedStorage_upvr_2:WaitForChild("RodShop", 10)
if RodShop then
	local ToClient = RodShop:WaitForChild("ToClient", 5)
	if ToClient then
		local ForceCleanupHolsteredRod = ToClient:WaitForChild("ForceCleanupHolsteredRod", 5)
		if ForceCleanupHolsteredRod then
			ForceCleanupHolsteredRod.OnClientEvent:Connect(function(arg1) -- Line 867
				--[[ Upvalues[1]:
					[1]: LocalPlayer_upvr_2 (readonly)
				]]
				-- KONSTANTERROR: [0] 1. Error Block 16 start (CF ANALYSIS FAILED)
				print("[FishingRod Client] ?? SERVER FORCE CLEANUP REQUEST")
				print("[FishingRod Client]   Specific Rod:", arg1 or "ALL")
				local Character_9 = LocalPlayer_upvr_2.Character
				if not Character_9 then return end
				local ipairs_result1_25, ipairs_result2, ipairs_result3_20 = ipairs(Character_9:GetChildren())
				-- KONSTANTERROR: [0] 1. Error Block 16 end (CF ANALYSIS FAILED)
				-- KONSTANTERROR: [68] 52. Error Block 13 start (CF ANALYSIS FAILED)
				-- KONSTANTERROR: [68] 52. Error Block 13 end (CF ANALYSIS FAILED)
				-- KONSTANTERROR: [22] 18. Error Block 4 start (CF ANALYSIS FAILED)
				-- KONSTANTWARNING: Failed to evaluate expression, replaced with nil [68.8]
				-- KONSTANTERROR: [22] 18. Error Block 4 end (CF ANALYSIS FAILED)
			end)
			print("[FishingRod Client] ? Force cleanup listener registered")
		else
			warn("[FishingRod Client] ?? ForceCleanupHolsteredRod event not found")
		end
		-- KONSTANTWARNING: GOTO [841] #650
	end
else
	warn("[FishingRod Client] ?? RodShop folder not found - cleanup listener not registered")
end
local var1077_upvw
local var1078_upvw
if RodShop then
	local ToServer = RodShop:FindFirstChild("ToServer")
	if ToServer then
		var1077_upvw = ToServer:FindFirstChild("CreateHolsteredRod")
		var1078_upvw = ToServer:FindFirstChild("RemoveHolsteredRod")
		if var1077_upvw and var1078_upvw then
			print("[FishingRod Client] ?? Server-side holstered rod remotes found")
		end
	end
end
local RodSkin_6 = ReplicatedStorage_upvr_2:FindFirstChild("RodSkin")
if RodSkin_6 then
	local ToClient_3 = RodSkin_6:FindFirstChild("ToClient")
	if ToClient_3 then
		local RestoreMovement = ToClient_3:FindFirstChild("RestoreMovement")
		if RestoreMovement then
			RestoreMovement.OnClientEvent:Connect(function() -- Line 920
				--[[ Upvalues[2]:
					[1]: var931_upvw (read and write)
					[2]: LocalPlayer_upvr_2 (readonly)
				]]
				print("[FishingRod Client] ?? SERVER RESTORE MOVEMENT SIGNAL")
				if var931_upvw then
					var931_upvw:Enable()
				end
				local Character_26 = LocalPlayer_upvr_2.Character
				if Character_26 then
					local class_Humanoid_15 = Character_26:FindFirstChildOfClass("Humanoid")
					if class_Humanoid_15 then
						class_Humanoid_15.WalkSpeed = 16
						if class_Humanoid_15.UseJumpPower then
							class_Humanoid_15.JumpPower = 50
						else
							class_Humanoid_15.JumpHeight = 7.2
						end
						print("[FishingRod Client] ?? Movement restored via server signal")
					end
				end
			end)
			print("[FishingRod Client] ? RestoreMovement listener registered")
		end
	end
end
tbl_40_upvr.AnimationManager = {}
local AnimationManager_upvr = tbl_40_upvr.AnimationManager
AnimationManager_upvr.tracks = {}
AnimationManager_upvr.currentTrack = nil
AnimationManager_upvr.transitionLock = false
AnimationManager_upvr.preloaded = false
AnimationManager_upvr.ids = {
	EQUIP_POSE = "rbxassetid://125447382712548";
	HOLD_ANIM = "rbxassetid://108641779400997";
	RELEASE_ANIM = "rbxassetid://90138238542926";
	WAITING_POSE = "rbxassetid://134149817976731";
	REELING_POSE = "rbxassetid://111816228301569";
}
function AnimationManager_upvr.preload() -- Line 963
	--[[ Upvalues[2]:
		[1]: AnimationManager_upvr (readonly)
		[2]: LocalPlayer_upvr_2 (readonly)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	if AnimationManager_upvr.preloaded then
	else
		local Character_40 = LocalPlayer_upvr_2.Character
		if not Character_40 then return end
		local class_Humanoid_2 = Character_40:FindFirstChildOfClass("Humanoid")
		if not class_Humanoid_2 then return end
		local class_Animator_3_upvr = class_Humanoid_2:FindFirstChildOfClass("Animator")
		if not class_Animator_3_upvr then return end
		for _, v_9 in pairs(AnimationManager_upvr.ids) do
			local Animation_upvr = Instance.new("Animation")
			Animation_upvr.AnimationId = v_9
			pcall(function() -- Line 979
				--[[ Upvalues[2]:
					[1]: class_Animator_3_upvr (readonly)
					[2]: Animation_upvr (readonly)
				]]
				local any_LoadAnimation_result1_2 = class_Animator_3_upvr:LoadAnimation(Animation_upvr)
				any_LoadAnimation_result1_2:Play()
				any_LoadAnimation_result1_2:Stop()
			end)
			local _
		end
		AnimationManager_upvr.preloaded = true
		print("[AnimationManager] Preloaded all animations")
	end
end
function AnimationManager_upvr.play(arg1, arg2, arg3, arg4, arg5) -- Line 990
	--[[ Upvalues[2]:
		[1]: AnimationManager_upvr (readonly)
		[2]: LocalPlayer_upvr_2 (readonly)
	]]
	if AnimationManager_upvr.transitionLock then
		return nil
	end
	AnimationManager_upvr.transitionLock = true
	local Character_38 = LocalPlayer_upvr_2.Character
	if not Character_38 then
		AnimationManager_upvr.transitionLock = false
		return nil
	end
	local class_Humanoid_8 = Character_38:FindFirstChildOfClass("Humanoid")
	if not class_Humanoid_8 then
		AnimationManager_upvr.transitionLock = false
		return nil
	end
	local class_Animator_upvr = class_Humanoid_8:FindFirstChildOfClass("Animator")
	if not class_Animator_upvr then
		AnimationManager_upvr.transitionLock = false
		return nil
	end
	if AnimationManager_upvr.currentTrack then
		pcall(function() -- Line 1020
			--[[ Upvalues[2]:
				[1]: AnimationManager_upvr (copied, readonly)
				[2]: arg4 (readonly)
			]]
			AnimationManager_upvr.currentTrack:Stop(arg4 or 0.3)
		end)
	end
	local pcall_result1_7, pcall_result2_3 = pcall(function() -- Line 1025
		--[[ Upvalues[7]:
			[1]: AnimationManager_upvr (copied, readonly)
			[2]: arg1 (readonly)
			[3]: class_Animator_upvr (readonly)
			[4]: arg2 (readonly)
			[5]: arg3 (readonly)
			[6]: arg5 (readonly)
			[7]: arg4 (readonly)
		]]
		local var1111 = AnimationManager_upvr.ids[arg1]
		if not var1111 or var1111 == "" then
			warn("[AnimationManager] Invalid or empty animation name/ID:", arg1, var1111)
			return nil
		end
		local Animation_2 = Instance.new("Animation")
		Animation_2.AnimationId = var1111
		local any_LoadAnimation_result1 = class_Animator_upvr:LoadAnimation(Animation_2)
		any_LoadAnimation_result1.Looped = arg2 or false
		local var1114 = arg3
		if not var1114 then
			var1114 = Enum.AnimationPriority.Action
		end
		any_LoadAnimation_result1.Priority = var1114
		if arg5 then
			any_LoadAnimation_result1:AdjustSpeed(arg5)
		end
		any_LoadAnimation_result1:Play(arg4 or 0.3)
		return any_LoadAnimation_result1
	end)
	if not pcall_result1_7 then
		warn("[AnimationManager] Failed to play animation:", arg1, pcall_result2_3)
		AnimationManager_upvr.transitionLock = false
		return nil
	end
	AnimationManager_upvr.currentTrack = pcall_result2_3
	AnimationManager_upvr.tracks[arg1] = pcall_result2_3
	task.defer(function() -- Line 1059
		--[[ Upvalues[1]:
			[1]: AnimationManager_upvr (copied, readonly)
		]]
		AnimationManager_upvr.transitionLock = false
	end)
	return pcall_result2_3
end
function AnimationManager_upvr.stop(arg1, arg2) -- Line 1066
	--[[ Upvalues[1]:
		[1]: AnimationManager_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [6] 6. Error Block 3 start (CF ANALYSIS FAILED)
	local var1118_upvr = AnimationManager_upvr.tracks[arg1]
	var1118_upvr:Stop(arg2 or 0.3)
	task.delay((arg2 or 0.3) + 0.1, function() -- Line 1072
		--[[ Upvalues[1]:
			[1]: var1118_upvr (readonly)
		]]
		pcall(function() -- Line 1073
			--[[ Upvalues[1]:
				[1]: var1118_upvr (copied, readonly)
			]]
			var1118_upvr:Destroy()
		end)
	end)
	AnimationManager_upvr.tracks[arg1] = nil
	do
		return
	end
	-- KONSTANTERROR: [6] 6. Error Block 3 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [27] 23. Error Block 7 start (CF ANALYSIS FAILED)
	var1118_upvr = AnimationManager_upvr.currentTrack
	if var1118_upvr then
		var1118_upvr = AnimationManager_upvr.currentTrack
		local var1121_upvr = var1118_upvr
		var1121_upvr:Stop(arg2 or 0.3)
		task.delay((arg2 or 0.3) + 0.1, function() -- Line 1082
			--[[ Upvalues[1]:
				[1]: var1121_upvr (readonly)
			]]
			pcall(function() -- Line 1083
				--[[ Upvalues[1]:
					[1]: var1121_upvr (copied, readonly)
				]]
				var1121_upvr:Destroy()
			end)
		end)
		AnimationManager_upvr.currentTrack = nil
	end
	-- KONSTANTERROR: [27] 23. Error Block 7 end (CF ANALYSIS FAILED)
end
function AnimationManager_upvr.stopAll(arg1) -- Line 1090
	--[[ Upvalues[1]:
		[1]: AnimationManager_upvr (readonly)
	]]
	for _, v_3 in pairs(AnimationManager_upvr.tracks) do
		if v_3 then
			v_3:Stop(arg1 or 0.3)
			table.insert({}, v_3)
		end
	end
	AnimationManager_upvr.tracks = {}
	AnimationManager_upvr.currentTrack = nil
	local tbl_54_upvr = {}
	task.delay((arg1 or 0.3) + 0.1, function() -- Line 1102
		--[[ Upvalues[1]:
			[1]: tbl_54_upvr (readonly)
		]]
		for _, v_4_upvr in ipairs(tbl_54_upvr) do
			pcall(function() -- Line 1104
				--[[ Upvalues[1]:
					[1]: v_4_upvr (readonly)
				]]
				v_4_upvr:Destroy()
			end)
		end
	end)
end
local tbl_43_upvr = {
	MINIGAME_START = "rbxassetid://112483945212843";
	MINIGAME_LOOP = "rbxassetid://112385654874940";
	FAIL_AFTER_MG = "rbxassetid://136120281824734";
	CAST_RELEASE = "rbxassetid://118343461058079";
	SUCCESS_LANDED = "rbxassetid://127236290342006";
	SUCCESS_CELEBRATION = "rbxassetid://103663988568936";
}
local tbl_59_upvr = {}
local var1139_upvw = false
local SoundService_upvr_2 = game:GetService("SoundService")
local function ensureSFX_upvr() -- Line 1122, Named "ensureSFX"
	--[[ Upvalues[6]:
		[1]: var1139_upvw (read and write)
		[2]: LocalPlayer_upvr_2 (readonly)
		[3]: getToolId_result1_upvr (readonly)
		[4]: SoundService_upvr_2 (readonly)
		[5]: tbl_59_upvr (readonly)
		[6]: tbl_43_upvr (readonly)
	]]
	if var1139_upvw then
	else
		local var1141 = "FishingSFX_"..LocalPlayer_upvr_2.UserId..'_'..getToolId_result1_upvr
		local SOME_25_upvr = SoundService_upvr_2:FindFirstChild(var1141)
		if not SOME_25_upvr then
			SOME_25_upvr = Instance.new("Folder")
		end
		SOME_25_upvr.Name = var1141
		SOME_25_upvr.Parent = SoundService_upvr_2
		local function _(arg1, arg2, arg3, arg4) -- Line 1130, Named "make"
			--[[ Upvalues[2]:
				[1]: SOME_25_upvr (readonly)
				[2]: tbl_59_upvr (copied, readonly)
			]]
			local SOME_24 = SOME_25_upvr:FindFirstChild(arg1)
			if not SOME_24 then
				SOME_24 = Instance.new("Sound")
			end
			SOME_24.Name = arg1
			SOME_24.SoundId = arg2
			SOME_24.Looped = arg3 or false
			SOME_24.Volume = arg4 or 0.7
			SOME_24.Parent = SOME_25_upvr
			tbl_59_upvr[arg1] = SOME_24
		end
		local MINIGAME_START_2 = SOME_25_upvr:FindFirstChild("MINIGAME_START")
		if not MINIGAME_START_2 then
			MINIGAME_START_2 = Instance.new("Sound")
		end
		MINIGAME_START_2.Name = "MINIGAME_START"
		MINIGAME_START_2.SoundId = tbl_43_upvr.MINIGAME_START
		MINIGAME_START_2.Looped = false
		MINIGAME_START_2.Volume = 0.2
		MINIGAME_START_2.Parent = SOME_25_upvr
		tbl_59_upvr.MINIGAME_START = MINIGAME_START_2
		local MINIGAME_LOOP_2 = SOME_25_upvr:FindFirstChild("MINIGAME_LOOP")
		if not MINIGAME_LOOP_2 then
			MINIGAME_LOOP_2 = Instance.new("Sound")
		end
		MINIGAME_LOOP_2.Name = "MINIGAME_LOOP"
		MINIGAME_LOOP_2.SoundId = tbl_43_upvr.MINIGAME_LOOP
		MINIGAME_LOOP_2.Looped = true
		MINIGAME_LOOP_2.Volume = 0.2
		MINIGAME_LOOP_2.Parent = SOME_25_upvr
		tbl_59_upvr.MINIGAME_LOOP = MINIGAME_LOOP_2
		local FAIL_AFTER_MG = SOME_25_upvr:FindFirstChild("FAIL_AFTER_MG")
		if not FAIL_AFTER_MG then
			FAIL_AFTER_MG = Instance.new("Sound")
		end
		FAIL_AFTER_MG.Name = "FAIL_AFTER_MG"
		FAIL_AFTER_MG.SoundId = tbl_43_upvr.FAIL_AFTER_MG
		FAIL_AFTER_MG.Looped = false
		FAIL_AFTER_MG.Volume = 0.2
		FAIL_AFTER_MG.Parent = SOME_25_upvr
		tbl_59_upvr.FAIL_AFTER_MG = FAIL_AFTER_MG
		local CAST_RELEASE_2 = SOME_25_upvr:FindFirstChild("CAST_RELEASE")
		if not CAST_RELEASE_2 then
			CAST_RELEASE_2 = Instance.new("Sound")
		end
		CAST_RELEASE_2.Name = "CAST_RELEASE"
		CAST_RELEASE_2.SoundId = tbl_43_upvr.CAST_RELEASE
		CAST_RELEASE_2.Looped = false
		CAST_RELEASE_2.Volume = 0.2
		CAST_RELEASE_2.Parent = SOME_25_upvr
		tbl_59_upvr.CAST_RELEASE = CAST_RELEASE_2
		local SUCCESS_LANDED_2 = SOME_25_upvr:FindFirstChild("SUCCESS_LANDED")
		if not SUCCESS_LANDED_2 then
			SUCCESS_LANDED_2 = Instance.new("Sound")
		end
		SUCCESS_LANDED_2.Name = "SUCCESS_LANDED"
		SUCCESS_LANDED_2.SoundId = tbl_43_upvr.SUCCESS_LANDED
		SUCCESS_LANDED_2.Looped = false
		SUCCESS_LANDED_2.Volume = 0.2
		SUCCESS_LANDED_2.Parent = SOME_25_upvr
		tbl_59_upvr.SUCCESS_LANDED = SUCCESS_LANDED_2
		local SUCCESS_CELEBRATION = SOME_25_upvr:FindFirstChild("SUCCESS_CELEBRATION")
		if not SUCCESS_CELEBRATION then
			SUCCESS_CELEBRATION = Instance.new("Sound")
		end
		SUCCESS_CELEBRATION.Name = "SUCCESS_CELEBRATION"
		SUCCESS_CELEBRATION.SoundId = tbl_43_upvr.SUCCESS_CELEBRATION
		SUCCESS_CELEBRATION.Looped = false
		SUCCESS_CELEBRATION.Volume = 0.2
		SUCCESS_CELEBRATION.Parent = SOME_25_upvr
		tbl_59_upvr.SUCCESS_CELEBRATION = SUCCESS_CELEBRATION
		var1139_upvw = true
	end
end
local function stopAllSounds_upvr() -- Line 1150, Named "stopAllSounds"
	--[[ Upvalues[2]:
		[1]: var1139_upvw (read and write)
		[2]: tbl_59_upvr (readonly)
	]]
	if not var1139_upvw then
	else
		for _, v_10 in pairs(tbl_59_upvr) do
			if v_10 and v_10:IsA("Sound") and v_10.IsPlaying then
				v_10:Stop()
			end
		end
	end
end
tbl_40_upvr.ui = {
	gui = nil;
	fill = nil;
	root = nil;
	glowFrame = nil;
	uiBuilt = false;
	uiTweens = {};
}
local function _() -- Line 1171, Named "getUI"
	--[[ Upvalues[1]:
		[1]: tbl_40_upvr (readonly)
	]]
	return tbl_40_upvr.ui
end
local function cleanupUI_upvr() -- Line 1175, Named "cleanupUI"
	--[[ Upvalues[3]:
		[1]: getToolId_result1_upvr (readonly)
		[2]: tbl_40_upvr (readonly)
		[3]: LocalPlayer_upvr_2 (readonly)
	]]
	print("[Client] ??? Cleaning UI for tool:", getToolId_result1_upvr)
	local ui_2_upvr = tbl_40_upvr.ui
	for i_5, v_5_upvr in ipairs(ui_2_upvr.uiTweens) do
		if v_5_upvr then
			pcall(function() -- Line 1183
				--[[ Upvalues[1]:
					[1]: v_5_upvr (readonly)
				]]
				v_5_upvr:Cancel()
				v_5_upvr:Destroy()
			end)
			ui_2_upvr.uiTweens[i_5] = nil
		end
	end
	ui_2_upvr.uiTweens = {}
	table.clear(ui_2_upvr.uiTweens)
	if ui_2_upvr.gui and ui_2_upvr.gui.Parent then
		pcall(function() -- Line 1197
			--[[ Upvalues[1]:
				[1]: ui_2_upvr (readonly)
			]]
			ui_2_upvr.gui:Destroy()
		end)
		ui_2_upvr.gui = nil
		ui_2_upvr.fill = nil
		ui_2_upvr.root = nil
		ui_2_upvr.glowFrame = nil
		ui_2_upvr.uiBuilt = false
	end
	for i_6, v_6_upvr in ipairs(LocalPlayer_upvr_2.PlayerGui:GetChildren()) do
		if v_6_upvr.Name:match("^FishingRod_UI_") then
			print("[Client] ??? Removing old UI:", v_6_upvr.Name)
			pcall(function() -- Line 1209
				--[[ Upvalues[1]:
					[1]: v_6_upvr (readonly)
				]]
				v_6_upvr:Destroy()
			end)
		end
	end
	print("[Client] ? UI cleanup complete")
	if 0 < #ui_2_upvr.uiTweens then
		i_6 = ui_2_upvr.uiTweens
		i_6 = "active tweens"
		print("[Client] Cleared", #i_6, i_6)
	end
end
local function buildUI_upvr() -- Line 1221, Named "buildUI"
	--[[ Upvalues[11]:
		[1]: cleanupUI_upvr (readonly)
		[2]: tbl_40_upvr (readonly)
		[3]: tbl_63_upvr (readonly)
		[4]: const_string_2_upvr (readonly)
		[5]: LocalPlayer_upvr_2 (readonly)
		[6]: getToolId_result1_upvr (readonly)
		[7]: tbl_62_upvr (readonly)
		[8]: tbl_31_upvr (readonly)
		[9]: setupResponsiveScale_upvr (readonly)
		[10]: var1022_upvr (readonly)
		[11]: TweenService_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 104 start (CF ANALYSIS FAILED)
	cleanupUI_upvr()
	local ui_4 = tbl_40_upvr.ui
	local var1171 = tbl_63_upvr.POWER_METER[const_string_2_upvr]
	ui_4.gui = Instance.new("ScreenGui")
	ui_4.gui.Name = "FishingRod_UI_"..LocalPlayer_upvr_2.UserId..'_'..getToolId_result1_upvr
	ui_4.gui.ResetOnSpawn = false
	ui_4.gui.IgnoreGuiInset = true
	ui_4.gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ui_4.gui.Parent = LocalPlayer_upvr_2:WaitForChild("PlayerGui")
	ui_4.root = Instance.new("Frame")
	ui_4.root.Name = "Root"
	ui_4.root.Parent = ui_4.gui
	ui_4.root.AnchorPoint = Vector2.new(0.5, 1)
	ui_4.root.Position = UDim2.new(0.5, 0, 1, tbl_62_upvr.POWER_METER_BOTTOM)
	local height = var1171.height
	ui_4.root.Size = UDim2.fromOffset(var1171.width, height)
	ui_4.root.BackgroundColor3 = tbl_31_upvr.DARK_BLUE
	ui_4.root.BackgroundTransparency = 0.3
	ui_4.root.BorderSizePixel = 0
	ui_4.root.ZIndex = 1
	setupResponsiveScale_upvr(ui_4.root)
	if var1022_upvr then
		height = 16
	else
		height = 10
	end
	Instance.new("UICorner", ui_4.root).CornerRadius = UDim.new(0, height)
	local Frame_2 = Instance.new("Frame")
	Frame_2.Name = "BlurOverlay"
	Frame_2.Size = UDim2.new(1, 0, 1, 0)
	Frame_2.BackgroundColor3 = tbl_31_upvr.MEDIUM_BLUE
	Frame_2.BackgroundTransparency = 0.9
	Frame_2.BorderSizePixel = 0
	Frame_2.ZIndex = 1
	Frame_2.Parent = ui_4.root
	if var1022_upvr then
		-- KONSTANTWARNING: GOTO [192] #130
	end
	-- KONSTANTERROR: [0] 1. Error Block 104 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [191] 129. Error Block 120 start (CF ANALYSIS FAILED)
	Instance.new("UICorner", Frame_2).CornerRadius = UDim.new(0, 10)
	if var1022_upvr then
		-- KONSTANTWARNING: GOTO [206] #141
	end
	-- KONSTANTERROR: [191] 129. Error Block 120 end (CF ANALYSIS FAILED)
end
local function showUI_upvr(arg1) -- Line 1379, Named "showUI"
	--[[ Upvalues[5]:
		[1]: tbl_40_upvr (readonly)
		[2]: buildUI_upvr (readonly)
		[3]: TweenService_upvr (readonly)
		[4]: tbl_62_upvr (readonly)
		[5]: ClientState_upvr_2 (readonly)
	]]
	local ui_upvr_3 = tbl_40_upvr.ui
	if not ui_upvr_3.uiBuilt then
		buildUI_upvr()
	end
	if not ui_upvr_3.gui or not ui_upvr_3.root then
	else
		if arg1 and _G.AutoFishingActive then
			print("[FishingRod Client] ?? Force showing UI for auto fishing")
		end
		if arg1 then
			ui_upvr_3.root.Position = UDim2.new(0.5, 0, 1, 50)
			ui_upvr_3.root.BackgroundTransparency = 1
			ui_upvr_3.gui.Enabled = true
			local any_Create_result1_2 = TweenService_upvr:Create(ui_upvr_3.root, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
				Position = UDim2.new(0.5, 0, 1, tbl_62_upvr.POWER_METER_BOTTOM);
				BackgroundTransparency = 0.3;
			})
			table.insert(ui_upvr_3.uiTweens, any_Create_result1_2)
			any_Create_result1_2:Play()
			ClientState_upvr_2.uiVisible = true
			return
		end
		local any_Create_result1 = TweenService_upvr:Create(ui_upvr_3.root, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
			Position = UDim2.new(0.5, 0, 1, 50);
			BackgroundTransparency = 1;
		})
		table.insert(ui_upvr_3.uiTweens, any_Create_result1)
		any_Create_result1:Play()
		task.spawn(function() -- Line 1411
			--[[ Upvalues[1]:
				[1]: ui_upvr_3 (readonly)
			]]
			task.wait(0.2)
			if ui_upvr_3.gui then
				if ui_upvr_3.gui.Parent then
					ui_upvr_3.gui.Enabled = false
				end
			end
		end)
		ClientState_upvr_2.uiVisible = false
	end
end
local function setMeter_upvr(arg1) -- Line 1422, Named "setMeter"
	--[[ Upvalues[3]:
		[1]: ClientState_upvr_2 (readonly)
		[2]: tbl_40_upvr (readonly)
		[3]: TweenService_upvr (readonly)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	ClientState_upvr_2.meter = math.clamp(arg1, 0, 1)
	local ui = tbl_40_upvr.ui
	local var1181
	if not ui.fill then
	else
		local any_Create_result1_9 = TweenService_upvr:Create(ui.fill, TweenInfo.new(0.08, Enum.EasingStyle.Sine), {
			Size = UDim2.new(ClientState_upvr_2.meter, 0, 1, 0);
		})
		var1181 = table.insert
		var1181(ui.uiTweens, any_Create_result1_9)
		var1181 = any_Create_result1_9:Play
		var1181()
		var1181 = nil
		if ClientState_upvr_2.meter < 0.3 then
			var1181 = Color3.fromRGB(244, 67, 54)
		elseif ClientState_upvr_2.meter < 0.7 then
			var1181 = Color3.fromRGB(255, 193, 7)
		else
			var1181 = Color3.fromRGB(76, 175, 80)
		end
		local any_Create_result1_6 = TweenService_upvr:Create(ui.fill, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
			BackgroundColor3 = var1181;
			BackgroundTransparency = 0.1;
		})
		table.insert(ui.uiTweens, any_Create_result1_6)
		any_Create_result1_6:Play()
		local Shimmer_2 = ui.fill:FindFirstChild("Shimmer")
		if Shimmer_2 and 0.1 < ClientState_upvr_2.meter then
			Shimmer_2.Position = UDim2.new(-0.3, 0, 0, 0)
			local any_Create_result1_5 = TweenService_upvr:Create(Shimmer_2, TweenInfo.new(0.8, Enum.EasingStyle.Linear), {
				Position = UDim2.new(1.1, 0, 0, 0);
			})
			table.insert(ui.uiTweens, any_Create_result1_5)
			any_Create_result1_5:Play()
		end
	end
end
local function startMeter_upvr() -- Line 1466, Named "startMeter"
	--[[ Upvalues[6]:
		[1]: ClientState_upvr_2 (readonly)
		[2]: canTransition_upvr (readonly)
		[3]: setState_upvr (readonly)
		[4]: setMeter_upvr (readonly)
		[5]: showUI_upvr (readonly)
		[6]: AnimationManager_upvr (readonly)
	]]
	local var1189
	if _G.AutoFishingActive ~= true then
		var1189 = false
	else
		var1189 = true
	end
	if not var1189 then
		local var1190 = tick() - (ClientState_upvr_2.lastCastTime or 0)
		if var1190 < 0.5 then
			print(string.format("[FishingRod Client] ⏱️ Cooldown active - wait %.2fs before next cast", 0.5 - var1190))
			return
		end
	end
	if var1189 then
		print("[FishingRod Client] ?? Auto mode - forcing startMeter")
		if ClientState_upvr_2.state ~= "CHARGING" then
			ClientState_upvr_2.state = "IDLE"
		end
	end
	if not canTransition_upvr({"IDLE"}, "CHARGING") then
		if not var1189 then return end
		print("[FishingRod Client] ?? Force transition to CHARGING")
		ClientState_upvr_2.state = "IDLE"
	end
	setState_upvr("CHARGING")
	ClientState_upvr_2.meterActive = true
	ClientState_upvr_2.meterDirection = 1
	setMeter_upvr(0)
	ClientState_upvr_2.lastMeterTime = os.clock()
	showUI_upvr(true)
	print("[FishingRod Client] ?? Playing HOLD_ANIM")
	AnimationManager_upvr.play("HOLD_ANIM", true, Enum.AnimationPriority.Action, 0.2)
end
local function _() -- Line 1510, Named "stopMeter"
	--[[ Upvalues[2]:
		[1]: ClientState_upvr_2 (readonly)
		[2]: showUI_upvr (readonly)
	]]
	if ClientState_upvr_2.state ~= "CHARGING" then
		if ClientState_upvr_2.state ~= "IDLE" then
			warn("[FishingRod Client] ?? stopMeter called in wrong state:", ClientState_upvr_2.state, "- expected CHARGING")
		end
		return 0
	end
	ClientState_upvr_2.meterActive = false
	showUI_upvr(false)
	return ClientState_upvr_2.meter
end
local tbl_39_upvr = {}
local Debris_upvr = game:GetService("Debris")
local function showCatchJump_upvr(arg1, arg2) -- Line 1531, Named "showCatchJump"
	--[[ Upvalues[7]:
		[1]: LocalPlayer_upvr_2 (readonly)
		[2]: tbl_39_upvr (readonly)
		[3]: getToolId_result1_upvr (readonly)
		[4]: ReplicatedStorage_upvr_2 (readonly)
		[5]: Debris_upvr (readonly)
		[6]: TweenService_upvr (readonly)
		[7]: RunService_upvr (readonly)
	]]
	if arg2 ~= nil then
		local _ = false
		-- KONSTANTWARNING: Skipped task `defvar` above
	else
	end
	if not true or not LocalPlayer_upvr_2.UserId then
		local CatcherUserId_2 = arg2.CatcherUserId
	end
	-- KONSTANTERROR: Expression was reused, decompilation is incorrect
	if not true or not LocalPlayer_upvr_2.Name then
		local var1200 = arg2.CatcherName or "Unknown"
	end
	local tick_result1 = tick()
	if tick_result1 - (tbl_39_upvr[CatcherUserId_2] or 0) < 1.5 then
		warn("[FishingRod] Animation for", var1200, "too soon, ignoring")
	else
		tbl_39_upvr[CatcherUserId_2] = tick_result1
		print("[FishingRod] ===== CATCH ANIMATION START =====")
		print("[FishingRod] Time:", os.date("%X"))
		-- KONSTANTERROR: Expression was reused, decompilation is incorrect
		print("[FishingRod] Catcher:", var1200, "(Local:", tostring(true)..')')
		if arg1 then
			print("[FishingRod] - Species:", arg1.Species)
			print("[FishingRod] - WeightKg:", arg1.WeightKg)
			print("[FishingRod] - BobberPosition:", arg1.BobberPosition)
		else
			warn("[FishingRod] NIL PAYLOAD!")
		end
		print("[FishingRod] ====================================")
		if not arg1 or not arg1.Species then
			local const_string = "DEFAULT"
		end
		if not arg1 or not arg1.WeightKg then
		end
		if arg1 then
			local BobberPosition = arg1.BobberPosition
		end
		-- KONSTANTERROR: Expression was reused, decompilation is incorrect
		if not true or not getToolId_result1_upvr then
		end
		local var1204 = "CatchVFX_"..CatcherUserId_2..'_'.."broadcast"
		local SOME_20_upvr = workspace:FindFirstChild(var1204)
		if SOME_20_upvr then
			pcall(function() -- Line 1565
				--[[ Upvalues[1]:
					[1]: SOME_20_upvr (readonly)
				]]
				SOME_20_upvr:Destroy()
			end)
		end
		local Models = ReplicatedStorage_upvr_2:WaitForChild("FishTemplates"):WaitForChild("Models")
		local SOME_9 = Models:FindFirstChild(const_string)
		if not SOME_9 then
			SOME_9 = Models:FindFirstChild(const_string:gsub('_', ' '))
		end
		if not SOME_9 then
		end
		if not Models:FindFirstChild("DEFAULT") then
		end
		local var1209_upvw
		if Models:FindFirstChild("TUNA") then
			var1209_upvw = Models:FindFirstChild("TUNA"):Clone()
			-- KONSTANTERROR: Expression was reused, decompilation is incorrect
			print("[FishingRod] Using model:", Models:FindFirstChild("TUNA").Name)
		else
			warn("[FishingRod] No model found for", const_string, "- using fallback Part")
			local Part_2 = Instance.new("Part")
			Part_2.Size = Vector3.new(3, 1.5, 0.75)
			Part_2.Color = Color3.fromRGB(255, 210, 120)
			Part_2.Material = Enum.Material.SmoothPlastic
			Part_2.Name = "FallbackFish"
			var1209_upvw = Part_2
		end
		var1209_upvw.Name = var1204
		var1209_upvw.Parent = workspace
		if var1209_upvw:IsA("Model") then
			local PrimaryPart = var1209_upvw.PrimaryPart
			if not PrimaryPart then
				PrimaryPart = var1209_upvw:FindFirstChildWhichIsA("BasePart", true)
			end
			local var1212 = PrimaryPart
			if var1212 then
				var1209_upvw.PrimaryPart = var1212
				-- KONSTANTWARNING: GOTO [230] #179
			end
		else
		end
		if not var1209_upvw then
			var1209_upvw:Destroy()
			return
		end
		-- KONSTANTERROR: Expression was reused, decompilation is incorrect
		if true then
			local Character_33 = LocalPlayer_upvr_2.Character
			if Character_33 then
				Character_33 = LocalPlayer_upvr_2.Character:FindFirstChild("HumanoidRootPart")
			end
			if not Character_33 then
				Debris_upvr:AddItem(var1209_upvw, 3)
				return
			end
			local _ = Character_33.Position
			local _ = Character_33.CFrame.LookVector
		elseif not arg2.CatcherPosition then
			warn("[FishingRod] No catcher position in broadcast data!")
			Debris_upvr:AddItem(var1209_upvw, 3)
			return
		end
		if not arg1 then
			warn("[FishingRod] NIL PAYLOAD - Cannot show animation!")
			return
		end
		if BobberPosition then
			print("[FishingRod] Using payload bobber:", BobberPosition)
			-- KONSTANTWARNING: GOTO [378] #292
		end
		local var1216_upvw
		local SOME_19 = workspace:FindFirstChild("Bobber_"..CatcherUserId_2..'_'..getToolId_result1_upvr)
		if SOME_19 and SOME_19:IsA("BasePart") then
			var1216_upvw = SOME_19.Position
			print("[FishingRod] Using workspace bobber")
		else
			-- KONSTANTERROR: Expression was reused, decompilation is incorrect
			local RaycastParams_new_result1_2 = RaycastParams.new()
			-- KONSTANTERROR: Expression was reused, decompilation is incorrect
			if true and LocalPlayer_upvr_2.Character then
				RaycastParams_new_result1_2.FilterDescendantsInstances = {LocalPlayer_upvr_2.Character}
			end
			RaycastParams_new_result1_2.FilterType = Enum.RaycastFilterType.Exclude
			local workspace_Raycast_result1 = workspace:Raycast(arg2.CatcherPosition + arg2.CatcherLookVector * 15 + Vector3.new(0, 20, 0), Vector3.new(0, -100, 0), RaycastParams_new_result1_2)
			if workspace_Raycast_result1 then
				var1216_upvw = workspace_Raycast_result1.Position
				print("[FishingRod] Using raycast water position:", var1216_upvw)
			else
				-- KONSTANTERROR: Expression was reused, decompilation is incorrect (x2)
				var1216_upvw = arg2.CatcherPosition + arg2.CatcherLookVector * 12 + Vector3.new(0, -3, 0)
				warn("[FishingRod] NO BOBBER & NO WATER FOUND! Using fallback")
			end
		end
		-- KONSTANTERROR: Expression was reused, decompilation is incorrect (x2)
		local var1221 = arg2.CatcherPosition + arg2.CatcherRightVector * 2.5 + arg2.CatcherLookVector * -1.5
		-- KONSTANTERROR: Expression was reused, decompilation is incorrect
		local var1222 = arg2.CatcherPosition.Y - 3
		print("[FishingRod] ✅ Using player feet level, Y:", var1222)
		if var1209_upvw:IsA("Model") then
			local geometry_0 = var1209_upvw:FindFirstChild("geometry_0", true)
			local var1224
			if geometry_0 and geometry_0:IsA("MeshPart") then
				var1224 = math.max(geometry_0.Size.X, geometry_0.Size.Y, geometry_0.Size.Z)
				print("[FishingRod] Found geometry_0, size:", geometry_0.Size)
			else
				local _, any_GetBoundingBox_result2 = var1209_upvw:GetBoundingBox()
				var1224 = math.max(any_GetBoundingBox_result2.Y, any_GetBoundingBox_result2.X, any_GetBoundingBox_result2.Z)
				print("[FishingRod] No geometry_0, using bounding box:", any_GetBoundingBox_result2)
			end
			local clamped_8 = math.clamp(4 / var1224, 0.3, 5)
			var1209_upvw:ScaleTo(clamped_8)
			print("[FishingRod] Scaled fish uniformly:", clamped_8, "x (target:", 4, "studs)")
		else
			-- KONSTANTERROR: Expression was reused, decompilation is incorrect
			var1209_upvw.Size = Vector3.new(3.20000, 1.60000, 0.80000)
		end
		for _, v_11 in ipairs(var1209_upvw:GetDescendants()) do
			if v_11:IsA("BasePart") then
				v_11.Transparency = 0
				v_11.CanCollide = false
				v_11.Anchored = true
				v_11.CastShadow = true
			end
		end
		if var1209_upvw:IsA("Model") then
			var1209_upvw:PivotTo(CFrame.new(var1216_upvw) * CFrame.Angles(0, 0.7853981633974483, 0))
		else
			-- KONSTANTERROR: Expression was reused, decompilation is incorrect (x2)
			var1209_upvw.CFrame = CFrame.new(var1216_upvw) * CFrame.Angles(0, 0.7853981633974483, 0)
		end
		local Part_6 = Instance.new("Part")
		Part_6.Size = Vector3.new(1.20000, 0.10000, 1.20000)
		Part_6.Position = var1216_upvw
		Part_6.Anchored = true
		Part_6.CanCollide = false
		Part_6.Transparency = 0.5
		Part_6.Color = Color3.fromRGB(100, 181, 246)
		Part_6.Material = Enum.Material.Neon
		Part_6.Parent = workspace
		Instance.new("CylinderMesh", Part_6)
		TweenService_upvr:Create(Part_6, TweenInfo.new(0.3), {
			Size = Vector3.new(2.5, 0.10000, 2.5);
			Transparency = 1;
		}):Play()
		Debris_upvr:AddItem(Part_6, 0.4)
		local var1234_upvw
		local os_clock_result1_3_upvr = os.clock()
		local vector3_upvw_2 = Vector3.new(var1221.X, var1222, var1221.Z)
		var1234_upvw = RunService_upvr.Heartbeat:Connect(function() -- Line 1762
			--[[ Upvalues[8]:
				[1]: var1209_upvw (read and write)
				[2]: var1234_upvw (read and write)
				[3]: os_clock_result1_3_upvr (readonly)
				[4]: var1216_upvw (read and write)
				[5]: vector3_upvw_2 (read and write)
				[6]: var1209_upvw (read and write)
				[7]: TweenService_upvr (copied, readonly)
				[8]: Debris_upvr (copied, readonly)
			]]
			-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [2] 3. Error Block 47 start (CF ANALYSIS FAILED)
			if not var1209_upvw.Parent then
				-- KONSTANTERROR: [6] 6. Error Block 38 start (CF ANALYSIS FAILED)
				if var1234_upvw then
					var1234_upvw:Disconnect()
				end
				do
					return
				end
				-- KONSTANTERROR: [6] 6. Error Block 38 end (CF ANALYSIS FAILED)
			end
			local clamped_7 = math.clamp((os.clock() - os_clock_result1_3_upvr) / 1.2, 0, 1)
			local var1242
			if clamped_7 < 0.6 then
				var1242 = math.sin(clamped_7 / 0.6 * (math.pi/2)) * 4
			else
				local var1243 = (clamped_7 - 0.6) / 0.4
				var1242 = (1 - var1243 * var1243) * 4
			end
			if var1209_upvw:IsA("Model") then
				var1209_upvw:PivotTo(CFrame.new(var1216_upvw:Lerp(vector3_upvw_2, 1 - math.pow(1 - clamped_7, 3)) + Vector3.new(0, var1242, 0)) * CFrame.Angles(math.rad(clamped_7 * 360 * 1.5), math.rad(clamped_7 * 90 + 45), math.rad(math.sin(clamped_7 * math.pi * 2) * 15)))
			else
				-- KONSTANTERROR: Expression was reused, decompilation is incorrect
				var1209_upvw.CFrame = CFrame.new(var1216_upvw:Lerp(vector3_upvw_2, 1 - math.pow(1 - clamped_7, 3)) + Vector3.new(0, var1242, 0)) * CFrame.Angles(math.rad(clamped_7 * 360 * 1.5), math.rad(clamped_7 * 90 + 45), math.rad(math.sin(clamped_7 * math.pi * 2) * 15))
			end
			if 0.95 <= clamped_7 and not var1209_upvw:GetAttribute("SplashCreated") then
				var1209_upvw:SetAttribute("SplashCreated", true)
				local Part_3 = Instance.new("Part")
				Part_3.Size = Vector3.new(1, 0.10000, 1)
				Part_3.Position = vector3_upvw_2
				Part_3.Anchored = true
				Part_3.CanCollide = false
				Part_3.Transparency = 0.6
				Part_3.Color = Color3.fromRGB(100, 181, 246)
				Part_3.Material = Enum.Material.Neon
				Part_3.Parent = workspace
				Instance.new("CylinderMesh", Part_3)
				TweenService_upvr:Create(Part_3, TweenInfo.new(0.25), {
					Size = Vector3.new(2, 0.10000, 2);
					Transparency = 1;
				}):Play()
				Debris_upvr:AddItem(Part_3, 0.3)
			end
			if 1 <= clamped_7 then
				if var1234_upvw then
					var1234_upvw:Disconnect()
				end
				task.wait(3)
				for _, v_12 in ipairs(var1209_upvw:GetDescendants()) do
					if v_12:IsA("BasePart") then
						TweenService_upvr:Create(v_12, TweenInfo.new(1), {
							Transparency = 1;
						}):Play()
					end
				end
				task.wait(1)
				if var1209_upvw and var1209_upvw.Parent then
					pcall(function() -- Line 1838
						--[[ Upvalues[1]:
							[1]: var1209_upvw (copied, read and write)
						]]
						var1209_upvw:Destroy()
					end)
				end
			end
			-- KONSTANTERROR: [2] 3. Error Block 47 end (CF ANALYSIS FAILED)
		end)
		Debris_upvr:AddItem(var1209_upvw, 6)
	end
end
local var1251_upvw
local var1252_upvw = 0
local function getEquippedBobber_upvr(arg1) -- Line 1854, Named "getEquippedBobber"
	--[[ Upvalues[3]:
		[1]: var1251_upvw (read and write)
		[2]: var1252_upvw (read and write)
		[3]: var955_upvr (readonly)
	]]
	if arg1 == nil then
	end
	if var1251_upvw then
		if os.time() - var1252_upvw < 5 then
			return var1251_upvw
		end
	end
	if not true then
		print("[SimpleFishingRod] ?? Using cached bobber data (no network delay)")
		return var1251_upvw
	end
	local pcall_result1_14, pcall_result2_6 = pcall(function() -- Line 1868
		--[[ Upvalues[1]:
			[1]: var955_upvr (copied, readonly)
		]]
		return var955_upvr:InvokeServer()
	end)
	if pcall_result1_14 then
		var1251_upvw = pcall_result2_6
		-- KONSTANTERROR: Expression was reused, decompilation is incorrect
		var1252_upvw = os.time()
		return pcall_result2_6
	end
	warn("[SimpleFishingRod] ?? Failed to get equipped bobber:", pcall_result2_6)
	return nil
end
local function _(arg1) -- Line 1884, Named "getBobberFillRateMultiplier"
	--[[ Upvalues[1]:
		[1]: getEquippedBobber_upvr (readonly)
	]]
	if arg1 == nil then
	end
	local getEquippedBobber_result1 = getEquippedBobber_upvr(true)
	if getEquippedBobber_result1 == "BOBBER_LUNAR" then
		return 1.15
	end
	if getEquippedBobber_result1 == "BOBBER_VORTEX" then
		return 1.25
	end
	if getEquippedBobber_result1 == "BOBBER_ROYAL" then
		return 1.35
	end
	return 1
end
BobberShop_2:WaitForChild("ToClient"):WaitForChild("BobberUpdate").OnClientEvent:Connect(function(arg1) -- Line 1904
	--[[ Upvalues[2]:
		[1]: var1251_upvw (read and write)
		[2]: var1252_upvw (read and write)
	]]
	var1251_upvw = nil
	var1252_upvw = 0
	if arg1.equipped then
		print("[SimpleFishingRod] ?? Bobber equipped:", arg1.equipped, "- Cache invalidated")
	else
		print("[SimpleFishingRod] ?? Bobber unequipped - Cache invalidated")
	end
end)
local function PlayFishingMinigame_upvr(arg1, arg2, arg3, arg4) -- Line 1917, Named "PlayFishingMinigame"
	--[[ Upvalues[15]:
		[1]: getEquippedBobber_upvr (readonly)
		[2]: LocalPlayer_upvr_2 (readonly)
		[3]: tbl_63_upvr (readonly)
		[4]: const_string_2_upvr (readonly)
		[5]: tbl_62_upvr (readonly)
		[6]: tbl_31_upvr (readonly)
		[7]: setupResponsiveScale_upvr (readonly)
		[8]: var1022_upvr (readonly)
		[9]: TweenService_upvr (readonly)
		[10]: UserInputService_upvr_2 (readonly)
		[11]: RunService_upvr (readonly)
		[12]: ClientState_upvr_2 (readonly)
		[13]: tbl_59_upvr (readonly)
		[14]: ensureSFX_upvr (readonly)
		[15]: ReelFinished_upvr_2 (readonly)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	-- KONSTANTERROR: [0] 1. Error Block 233 start (CF ANALYSIS FAILED)
	math.randomseed(arg1 or 123456)
	local var1258 = arg4 or 1
	local var1260 = ({1, 1.3, 1.6, 1.9, 1.9})[var1258] or 1
	local _ = {
		BASE_SPEED = 0.28;
		MIN_MULTIPLIER = 0.55;
		DIST_MULTIPLIER = 1.2;
		MAX_SPEED = 0.5;
		SMOOTHING = 0.85;
	}
	print("[Minigame] ?? Rod Level:", var1258, "| Window Multiplier:", var1260)
	print("[Minigame] ?? Yellow bar width:", math.floor(0.32 * var1260 * 100), "% (Level", var1258, "bonus)")
	print("[Minigame] ?? Red dot speed:", math.floor((({0.65, 0.75, 0.85, 0.95, 1})[var1258] or 1) * 100).."% (Level", var1258, "scaling)")
	local var1263 = false
	if var1263 == nil then
		var1263 = true
	end
	local getEquippedBobber_upvr_result1 = getEquippedBobber_upvr(var1263)
	if getEquippedBobber_upvr_result1 == "BOBBER_LUNAR" then
		-- KONSTANTWARNING: GOTO [104] #88
	end
	-- KONSTANTERROR: [0] 1. Error Block 233 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [95] 81. Error Block 234 start (CF ANALYSIS FAILED)
	if getEquippedBobber_upvr_result1 == "BOBBER_VORTEX" then
	elseif getEquippedBobber_upvr_result1 == "BOBBER_ROYAL" then
	else
	end
	local getEquippedBobber_upvr_result1_2 = getEquippedBobber_upvr(false)
	if getEquippedBobber_upvr_result1_2 then
		print("[Minigame] ?? Bobber Buff Active:", getEquippedBobber_upvr_result1_2, "| Fill Rate:", 1.."x (cached)")
		-- KONSTANTWARNING: GOTO [122] #104
	end
	-- KONSTANTERROR: [95] 81. Error Block 234 end (CF ANALYSIS FAILED)
end
local function _() -- Line 2353, Named "isPlayerSwimming"
	--[[ Upvalues[1]:
		[1]: LocalPlayer_upvr_2 (readonly)
	]]
	local Character_29 = LocalPlayer_upvr_2.Character
	if not Character_29 then
		return false
	end
	local Humanoid_6 = Character_29:FindFirstChild("Humanoid")
	if not Humanoid_6 then
		return false
	end
	if Humanoid_6:GetState() == Enum.HumanoidStateType.Swimming then
		return true
	end
	return false
end
local var1268_upvw = false
local var1269_upvw
local var1270_upvw
local function setupMobileEventConnections_upvr() -- Line 2375, Named "setupMobileEventConnections"
	--[[ Upvalues[20]:
		[1]: var1269_upvw (read and write)
		[2]: var1270_upvw (read and write)
		[3]: getOrCreateBindable_result1_upvw_8 (read and write)
		[4]: LocalPlayer_upvr_2 (readonly)
		[5]: ReplicatedStorage_upvr_2 (readonly)
		[6]: ClientState_upvr_2 (readonly)
		[7]: var973_upvw (read and write)
		[8]: var990_upvw (read and write)
		[9]: var1268_upvw (read and write)
		[10]: startMeter_upvr (readonly)
		[11]: getOrCreateBindable_result1_upvw_10 (read and write)
		[12]: showUI_upvr (readonly)
		[13]: setState_upvr (readonly)
		[14]: ensureSFX_upvr (readonly)
		[15]: tbl_59_upvr (readonly)
		[16]: AnimationManager_upvr (readonly)
		[17]: var1054_upvr (readonly)
		[18]: getToolId_result1_upvr (readonly)
		[19]: var974_upvw (read and write)
		[20]: getOrCreateBindable_result1_upvw_7 (read and write)
	]]
	if var1269_upvw then
		pcall(function() -- Line 2378
			--[[ Upvalues[1]:
				[1]: var1269_upvw (copied, read and write)
			]]
			var1269_upvw:Disconnect()
		end)
		var1269_upvw = nil
		print("[FishingRod Client] ?? Disconnected old StartMeter")
	end
	if var1270_upvw then
		pcall(function() -- Line 2383
			--[[ Upvalues[1]:
				[1]: var1270_upvw (copied, read and write)
			]]
			var1270_upvw:Disconnect()
		end)
		var1270_upvw = nil
		print("[FishingRod Client] ?? Disconnected old StopMeter")
	end
	print("[FishingRod Client] ?? Setting up mobile event connections...")
	var1269_upvw = getOrCreateBindable_result1_upvw_8.Event:Connect(function() -- Line 2391
		--[[ Upvalues[7]:
			[1]: LocalPlayer_upvr_2 (copied, readonly)
			[2]: ReplicatedStorage_upvr_2 (copied, readonly)
			[3]: ClientState_upvr_2 (copied, readonly)
			[4]: var973_upvw (copied, read and write)
			[5]: var990_upvw (copied, read and write)
			[6]: var1268_upvw (copied, read and write)
			[7]: startMeter_upvr (copied, readonly)
		]]
		-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
		print("[FishingRod Client] ?? StartMeter event received")
		local var1275
		if LocalPlayer_upvr_2.Character then
			var1275 = LocalPlayer_upvr_2.Character:FindFirstChildOfClass("Humanoid")
			if var1275 and var1275.SeatPart and var1275.SeatPart:IsA("VehicleSeat") then
				print("[FishingRod Client] ? Cannot fish while riding vehicle!")
				local Fishing_5 = ReplicatedStorage_upvr_2:FindFirstChild("Fishing")
				if Fishing_5 then
					local ToClient_6 = Fishing_5:FindFirstChild("ToClient")
					if ToClient_6 then
						local Toast_6 = ToClient_6:FindFirstChild("Toast")
						if Toast_6 and Toast_6:IsA("RemoteEvent") then
							Toast_6:FireServer("? Tidak bisa mancing saat mengendarai kendaraan!", "warning")
						end
					end
				end
				return
			end
		end
		var1275 = _G.FishInventoryState
		if var1275 then
			var1275 = _G.FishInventoryState
			if var1275.isFull and not var1275.autoSellEnabled then
				print("[FishingRod Client] Inventory full! Enable Auto Sell or sell fish first.")
				local StarterGui_upvr_3 = game:GetService("StarterGui")
				pcall(function() -- Line 2426
					--[[ Upvalues[1]:
						[1]: StarterGui_upvr_3 (readonly)
					]]
					StarterGui_upvr_3:SetCore("SendNotification", {
						Title = "Inventory Full!";
						Text = "Enable Auto Sell or sell fish first";
						Duration = 3;
					})
				end)
				return
			end
		end
		StarterGui_upvr_3 = _G.AutoFishingActive
		if StarterGui_upvr_3 ~= true then
			var1275 = false
		else
			var1275 = true
		end
		if var1275 then
			StarterGui_upvr_3 = print
			StarterGui_upvr_3("[FishingRod Client] ?? AUTO MODE - FORCING START")
			StarterGui_upvr_3 = ClientState_upvr_2
			StarterGui_upvr_3.state = "IDLE"
			StarterGui_upvr_3 = ClientState_upvr_2
			StarterGui_upvr_3.meterActive = false
			StarterGui_upvr_3 = ClientState_upvr_2
			StarterGui_upvr_3.throwLocked = false
			StarterGui_upvr_3 = print
			StarterGui_upvr_3("[FishingRod Client] ? State reset for auto mode")
		else
			StarterGui_upvr_3 = ClientState_upvr_2.state
			if StarterGui_upvr_3 ~= "IDLE" then
				StarterGui_upvr_3 = print
				StarterGui_upvr_3("[FishingRod Client] ? Charging rejected - State not IDLE:", ClientState_upvr_2.state)
				StarterGui_upvr_3 = tick() - ClientState_upvr_2.lastStateChange
				print("[FishingRod Client]    State age:", math.floor(StarterGui_upvr_3 * 1000), "ms")
				return
			end
			StarterGui_upvr_3 = tick() - var973_upvw
			local var1282 = StarterGui_upvr_3
			if var1282 < 0.15 then
				print("[FishingRod Client] ? Debounce - wait", math.floor((0.15 - var1282) * 1000), "ms")
				return
			end
			local Character_2 = LocalPlayer_upvr_2.Character
			if not Character_2 then
				-- KONSTANTWARNING: GOTO [188] #142
			end
			local Humanoid_5 = Character_2:FindFirstChild("Humanoid")
			if not Humanoid_5 then
			elseif Humanoid_5:GetState() == Enum.HumanoidStateType.Swimming then
			else
			end
			if false then return end
			if var990_upvw then return end
			local var1285 = tick() - (ClientState_upvr_2.lastCastTime or 0)
			if var1285 < 0.5 then
				print(string.format("[FishingRod Client] ⏱️ Mobile input blocked - cooldown active (%.2fs remaining)", 0.5 - var1285))
				return
			end
		end
		var1282 = true
		var1268_upvw = var1282
		var1282 = print
		var1282("[FishingRod Client] ? Starting meter animation")
		var1282 = startMeter_upvr
		var1282()
	end)
	var1270_upvw = getOrCreateBindable_result1_upvw_10.Event:Connect(function() -- Line 2480
		--[[ Upvalues[13]:
			[1]: LocalPlayer_upvr_2 (copied, readonly)
			[2]: ClientState_upvr_2 (copied, readonly)
			[3]: showUI_upvr (copied, readonly)
			[4]: setState_upvr (copied, readonly)
			[5]: var1268_upvw (copied, read and write)
			[6]: ensureSFX_upvr (copied, readonly)
			[7]: tbl_59_upvr (copied, readonly)
			[8]: AnimationManager_upvr (copied, readonly)
			[9]: var1054_upvr (copied, readonly)
			[10]: getToolId_result1_upvr (copied, readonly)
			[11]: var973_upvw (copied, read and write)
			[12]: var974_upvw (copied, read and write)
			[13]: getOrCreateBindable_result1_upvw_7 (copied, read and write)
		]]
		-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
		-- KONSTANTERROR: [0] 1. Error Block 64 start (CF ANALYSIS FAILED)
		print("[FishingRod Client] ?? StopMeter event - releasing throw")
		local var1288
		if LocalPlayer_upvr_2.Character then
			var1288 = LocalPlayer_upvr_2.Character:FindFirstChildOfClass("Humanoid")
			if var1288 and var1288.SeatPart and var1288.SeatPart:IsA("VehicleSeat") then
				print("[FishingRod Client] ? Cannot fish while riding vehicle!")
				return
			end
		end
		if _G.AutoFishingActive ~= true then
			var1288 = false
		else
			var1288 = true
		end
		-- KONSTANTERROR: [0] 1. Error Block 64 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [63] 47. Error Block 69 start (CF ANALYSIS FAILED)
		if ClientState_upvr_2.state ~= "CHARGING" then
			print("[FishingRod Client] ? Not charging")
			return
		end
		local Character_34 = LocalPlayer_upvr_2.Character
		if not Character_34 then
		else
			local Humanoid_4 = Character_34:FindFirstChild("Humanoid")
			if not Humanoid_4 then
			elseif Humanoid_4:GetState() == Enum.HumanoidStateType.Swimming then
			else
			end
		end
		-- KONSTANTERROR: [63] 47. Error Block 69 end (CF ANALYSIS FAILED)
	end)
	print("[FishingRod Client] ? Mobile event connections established")
end
if not var1022_upvr then
	UserInputService_upvr_2.InputBegan:Connect(function(arg1, arg2) -- Line 2618
		--[[ Upvalues[6]:
			[1]: ReplicatedStorage_upvr_2 (readonly)
			[2]: LocalPlayer_upvr_2 (readonly)
			[3]: var990_upvw (read and write)
			[4]: ClientState_upvr_2 (readonly)
			[5]: var1268_upvw (read and write)
			[6]: startMeter_upvr (readonly)
		]]
		-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
		if arg2 then
		else
			local var1292
			local function INLINED_9() -- Internal function, doesn't exist in bytecode
				var1292 = Enum.UserInputType.Touch
				return arg1.UserInputType == var1292
			end
			if arg1.UserInputType == var1292 or INLINED_9() then
				var1292 = _G
				if var1292.AutoFishingActive then
					var1292 = "[FishingRod Client] ?? Manual fishing blocked - Auto fishing active"
					print(var1292)
					if ReplicatedStorage_upvr_2:FindFirstChild("Fishing") then
						var1292 = ReplicatedStorage_upvr_2:FindFirstChild("Fishing"):FindFirstChild("ToClient")
						local var1294 = var1292
						if var1294 then
							local Toast_5 = var1294:FindFirstChild("Toast")
							if Toast_5 and Toast_5:IsA("RemoteEvent") then
								Toast_5:FireServer("?? Auto fishing aktif! Manual fishing diblokir.")
							end
						end
					end
					return
				end
				var1294 = LocalPlayer_upvr_2
				if var1294.Character then
					var1294 = var1294.Character:FindFirstChildOfClass("Humanoid")
					local var1297 = var1294
					if var1297 then
						if var1297.SeatPart and var1297.SeatPart:IsA("VehicleSeat") then
							print("[FishingRod Client] ? Cannot fish while riding vehicle!")
							local Fishing_4 = ReplicatedStorage_upvr_2:FindFirstChild("Fishing")
							if Fishing_4 then
								local ToClient_9 = Fishing_4:FindFirstChild("ToClient")
								if ToClient_9 then
									local Toast = ToClient_9:FindFirstChild("Toast")
									if Toast and Toast:IsA("RemoteEvent") then
										Toast:FireServer("? Tidak bisa mancing saat mengendarai kendaraan!", "warning")
									end
								end
							end
							return
						end
					end
				end
				local Character_31 = LocalPlayer_upvr_2.Character
				if not Character_31 then
					var1297 = false
					-- KONSTANTWARNING: GOTO [122] #93
				end
				local Humanoid_3 = Character_31:FindFirstChild("Humanoid")
				if not Humanoid_3 then
					var1297 = false
				elseif Humanoid_3:GetState() == Enum.HumanoidStateType.Swimming then
					var1297 = true
				else
					var1297 = false
				end
				if var1297 then return end
				var1297 = var990_upvw
				if var1297 then return end
				var1297 = _G.FishInventoryState
				if var1297 then
					var1297 = _G.FishInventoryState
					local var1303 = var1297
					if var1303.isFull and not var1303.autoSellEnabled then
						print("[FishingRod Client] Inventory full! Enable Auto Sell or sell fish first.")
						local StarterGui_upvr_2 = game:GetService("StarterGui")
						pcall(function() -- Line 2674
							--[[ Upvalues[1]:
								[1]: StarterGui_upvr_2 (readonly)
							]]
							StarterGui_upvr_2:SetCore("SendNotification", {
								Title = "Inventory Full!";
								Text = "Enable Auto Sell or sell fish first";
								Duration = 3;
							})
						end)
						return
					end
				end
				var1303 = tick()
				StarterGui_upvr_2 = var1303 - (ClientState_upvr_2.lastCastTime or 0)
				local var1307 = StarterGui_upvr_2
				if var1307 < 0.5 then
					print(string.format("[FishingRod Client] ⏱️ PC input blocked - cooldown active (%.2fs remaining)", 0.5 - var1307))
					return
				end
				var1268_upvw = true
				if ClientState_upvr_2.state == "IDLE" then
					startMeter_upvr()
				end
			end
		end
	end)
	UserInputService_upvr_2.InputEnded:Connect(function(arg1, arg2) -- Line 2701
		--[[ Upvalues[17]:
			[1]: var1268_upvw (read and write)
			[2]: LocalPlayer_upvr_2 (readonly)
			[3]: ClientState_upvr_2 (readonly)
			[4]: showUI_upvr (readonly)
			[5]: setState_upvr (readonly)
			[6]: var973_upvw (read and write)
			[7]: ensureSFX_upvr (readonly)
			[8]: tbl_59_upvr (readonly)
			[9]: var1054_upvr (readonly)
			[10]: getToolId_result1_upvr (readonly)
			[11]: startThrowRecovery_upvr (readonly)
			[12]: AnimationManager_upvr (readonly)
			[13]: var972_upvw (read and write)
			[14]: TweenService_upvr (readonly)
			[15]: var974_upvw (read and write)
			[16]: var1056_upvr (readonly)
			[17]: CancelPendingBite_upvr (readonly)
		]]
		-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [1] 2. Error Block 2 start (CF ANALYSIS FAILED)
		do
			return
		end
		-- KONSTANTERROR: [1] 2. Error Block 2 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [2] 3. Error Block 3 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [2] 3. Error Block 3 end (CF ANALYSIS FAILED)
	end)
end
RunService_upvr.RenderStepped:Connect(function(arg1) -- Line 2844
	--[[ Upvalues[2]:
		[1]: ClientState_upvr_2 (readonly)
		[2]: setMeter_upvr (readonly)
	]]
	if ClientState_upvr_2.meterActive and ClientState_upvr_2.state == "CHARGING" then
		local os_clock_result1 = os.clock()
		ClientState_upvr_2.lastMeterTime = os_clock_result1
		local var1311 = ClientState_upvr_2.meter + ClientState_upvr_2.meterDirection * 1.25 * (os_clock_result1 - ClientState_upvr_2.lastMeterTime)
		if 1 <= var1311 then
			var1311 = 1
			ClientState_upvr_2.meterDirection = -1
		elseif var1311 <= 0 then
			var1311 = 0
			ClientState_upvr_2.meterDirection = 1
		end
		setMeter_upvr(var1311)
	end
end)
local function animateBeamRetract_upvr() -- Line 2863, Named "animateBeamRetract"
	--[[ Upvalues[4]:
		[1]: LocalPlayer_upvr_2 (readonly)
		[2]: getToolId_result1_upvr (readonly)
		[3]: RunService_upvr (readonly)
		[4]: TweenService_upvr (readonly)
	]]
	local SOME_16_upvr = workspace:FindFirstChild("BeamHolder_"..LocalPlayer_upvr_2.UserId..'_'..getToolId_result1_upvr)
	if not SOME_16_upvr then
	else
		local tbl_44_upvr = {}
		for _, v_13 in pairs(SOME_16_upvr:GetChildren()) do
			if v_13:IsA("Beam") then
				table.insert(tbl_44_upvr, v_13)
			end
		end
		if #tbl_44_upvr == 0 then return end
		for _, v_14 in ipairs(tbl_44_upvr) do
			({})[v_14] = {
				w0 = v_14.Width0;
				w1 = v_14.Width1;
				speed = v_14.TextureSpeed or 0;
			}
			local var1329_upvr
		end
		local Attachment0 = tbl_44_upvr[1].Attachment0
		local Attachment1_upvr = tbl_44_upvr[1].Attachment1
		if not Attachment0 or not Attachment1_upvr then return end
		local tick_result1_5_upvr = tick()
		local WorldPosition_upvr_2 = Attachment1_upvr.WorldPosition
		local WorldPosition_upvr_3 = Attachment0.WorldPosition
		local var1336_upvw
		var1336_upvw = RunService_upvr.RenderStepped:Connect(function() -- Line 2897
			--[[ Upvalues[9]:
				[1]: tick_result1_5_upvr (readonly)
				[2]: WorldPosition_upvr_2 (readonly)
				[3]: WorldPosition_upvr_3 (readonly)
				[4]: Attachment1_upvr (readonly)
				[5]: tbl_44_upvr (readonly)
				[6]: var1329_upvr (readonly)
				[7]: var1336_upvw (read and write)
				[8]: TweenService_upvr (copied, readonly)
				[9]: SOME_16_upvr (readonly)
			]]
			local clamped_6 = math.clamp((tick() - tick_result1_5_upvr) / 0.6, 0, 1)
			local var1346 = 1 - math.pow(1 - clamped_6, 3)
			Attachment1_upvr.WorldPosition = WorldPosition_upvr_2:Lerp(WorldPosition_upvr_3, var1346)
			local var1347 = var1346 * 0.7
			for _, v_15 in ipairs(tbl_44_upvr) do
				local var1351 = var1329_upvr[v_15]
				v_15.Width0 = var1351.w0 * (1 - var1346 * 0.3)
				v_15.Width1 = var1351.w1 * (1 - var1346 * 0.8)
				v_15.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, var1347 + 0.1), NumberSequenceKeypoint.new(0.5, var1347 * 0.5 + 0.05), NumberSequenceKeypoint.new(1, var1347 + 0.15)})
				v_15.TextureSpeed = var1351.speed + clamped_6 * (var1346 * 3 + 1)
			end
			if 1 <= clamped_6 then
				if var1336_upvw then
					var1336_upvw:Disconnect()
					var1336_upvw = nil
				end
				for _, v_16 in ipairs(tbl_44_upvr) do
					TweenService_upvr:Create(v_16, TweenInfo.new(0.15), {
						Width0 = 0;
						Width1 = 0;
					}):Play()
				end
				task.wait(0.2)
				pcall(function() -- Line 2944
					--[[ Upvalues[1]:
						[1]: SOME_16_upvr (copied, readonly)
					]]
					if SOME_16_upvr then
						if SOME_16_upvr.Parent then
							SOME_16_upvr:Destroy()
						end
					end
				end)
			end
		end)
	end
end
local tbl_32_upvw = {}
local function stopPlayerIdleAnimations_upvr() -- Line 2956, Named "stopPlayerIdleAnimations"
	--[[ Upvalues[3]:
		[1]: LocalPlayer_upvr_2 (readonly)
		[2]: AnimationManager_upvr (readonly)
		[3]: tbl_32_upvw (read and write)
	]]
	local Character_20 = LocalPlayer_upvr_2.Character
	if not Character_20 then
	else
		local class_Humanoid_7 = Character_20:FindFirstChildOfClass("Humanoid")
		if not class_Humanoid_7 then return end
		local class_Animator = class_Humanoid_7:FindFirstChildOfClass("Animator")
		if not class_Animator then return end
		for i_17, v_17 in ipairs(class_Animator:GetPlayingAnimationTracks()) do
			if v_17 ~= AnimationManager_upvr.currentTrack then
				if v_17.Priority == Enum.AnimationPriority.Idle then
					table.insert(tbl_32_upvw, {
						animation = v_17.Animation;
						priority = v_17.Priority;
						looped = v_17.Looped;
					})
					v_17:Stop(0.2)
				end
			end
		end
		if 0 < #tbl_32_upvw then
			i_17 = tbl_32_upvw
			i_17 = "idle animations"
			print("[FishingRod] Stopped", #i_17, i_17)
		end
	end
end
local function _() -- Line 2990, Named "restorePlayerIdleAnimations"
	--[[ Upvalues[1]:
		[1]: tbl_32_upvw (read and write)
	]]
	if 0 < #tbl_32_upvw then
		print("[FishingRod] Restored", #tbl_32_upvw, "idle animations")
		tbl_32_upvw = {}
	end
end
local function isInBonusZone_upvr(arg1) -- Line 3002, Named "isInBonusZone"
	if not arg1 then
		return false
	end
	for _, v_7 in ipairs(workspace:GetChildren()) do
		if v_7.Name:match("^BONUS_PART") and v_7:IsA("BasePart") and v_7.Transparency < 0.5 then
			local var1373 = v_7.Size / 2
			local any_PointToObjectSpace_result1_2 = v_7.CFrame:PointToObjectSpace(arg1)
			if math.abs(any_PointToObjectSpace_result1_2.X) <= var1373.X and math.abs(any_PointToObjectSpace_result1_2.Y) <= var1373.Y and math.abs(any_PointToObjectSpace_result1_2.Z) <= var1373.Z then
				return true
			end
		end
	end
	return false
end
local function calculateClientBiteDelay_upvr(arg1) -- Line 3025, Named "calculateClientBiteDelay"
	--[[ Upvalues[2]:
		[1]: ClientState_upvr_2 (readonly)
		[2]: isInBonusZone_upvr (readonly)
	]]
	if ClientState_upvr_2.potionBuff and ClientState_upvr_2.potionBuff.active and os.time() < ClientState_upvr_2.potionBuff.endTime then
		return ClientState_upvr_2.potionBuff.biteDelay
	end
	if isInBonusZone_upvr(arg1) then
		return 3
	end
	if ClientState_upvr_2.boostBuff and ClientState_upvr_2.boostBuff.active then
		-- KONSTANTERROR: Expression was reused, decompilation is incorrect
		if os.time() < ClientState_upvr_2.boostBuff.endTime then
			return ClientState_upvr_2.boostBuff.biteDelay
		end
	end
	if ClientState_upvr_2.bobberBuff and ClientState_upvr_2.bobberBuff.active then
		return 8 / (ClientState_upvr_2.bobberBuff.speedMultiplier or 1)
	end
	return 8
end
local function startClientBiteTimer_upvr(arg1) -- Line 3057, Named "startClientBiteTimer"
	--[[ Upvalues[16]:
		[1]: ClientState_upvr_2 (readonly)
		[2]: calculateClientBiteDelay_upvr (readonly)
		[3]: tbl_40_upvr (readonly)
		[4]: LocalPlayer_upvr_2 (readonly)
		[5]: getToolId_result1_upvr (readonly)
		[6]: setState_upvr (readonly)
		[7]: getOrCreateBindable_result1_upvw_7 (read and write)
		[8]: stopPlayerIdleAnimations_upvr (readonly)
		[9]: var1022_upvr (readonly)
		[10]: ReplicatedStorage_upvr_2 (readonly)
		[11]: AnimationManager_upvr (readonly)
		[12]: ensureSFX_upvr (readonly)
		[13]: tbl_59_upvr (readonly)
		[14]: PlayFishingMinigame_upvr (readonly)
		[15]: tbl_32_upvw (read and write)
		[16]: startCooldownBroadcast_upvr (readonly)
	]]
	if ClientState_upvr_2.biteTimerTask then
		pcall(function() -- Line 3060
			--[[ Upvalues[1]:
				[1]: ClientState_upvr_2 (copied, readonly)
			]]
			task.cancel(ClientState_upvr_2.biteTimerTask)
		end)
		ClientState_upvr_2.biteTimerTask = nil
	end
	local calculateClientBiteDelay_result1 = calculateClientBiteDelay_upvr(arg1)
	print("[FishingRod Client] 🎣 Bite timer started:", calculateClientBiteDelay_result1, "seconds (CLIENT-SIDE)")
	ClientState_upvr_2.biteTimerTask = task.delay(calculateClientBiteDelay_result1, function() -- Line 3069
		--[[ Upvalues[15]:
			[1]: ClientState_upvr_2 (copied, readonly)
			[2]: tbl_40_upvr (copied, readonly)
			[3]: LocalPlayer_upvr_2 (copied, readonly)
			[4]: getToolId_result1_upvr (copied, readonly)
			[5]: setState_upvr (copied, readonly)
			[6]: getOrCreateBindable_result1_upvw_7 (copied, read and write)
			[7]: stopPlayerIdleAnimations_upvr (copied, readonly)
			[8]: var1022_upvr (copied, readonly)
			[9]: ReplicatedStorage_upvr_2 (copied, readonly)
			[10]: AnimationManager_upvr (copied, readonly)
			[11]: ensureSFX_upvr (copied, readonly)
			[12]: tbl_59_upvr (copied, readonly)
			[13]: PlayFishingMinigame_upvr (copied, readonly)
			[14]: tbl_32_upvw (copied, read and write)
			[15]: startCooldownBroadcast_upvr (copied, readonly)
		]]
		local var1378
		if ClientState_upvr_2.state ~= "WAITING" then
			var1378 = ClientState_upvr_2
			print("[FishingRod Client] 🎣 Bite timer cancelled - state changed to:", var1378.state)
		else
			if not tbl_40_upvr.isActive then
				print("[FishingRod Client] 🎣 Bite timer cancelled - tool inactive")
				return
			end
			var1378 = '_'
			var1378 = "Bobber_"..LocalPlayer_upvr_2.UserId..var1378..getToolId_result1_upvr
			if not workspace:FindFirstChild(var1378) then
				var1378 = "[FishingRod Client] 🎣 Bite timer cancelled - bobber destroyed"
				print(var1378)
				return
			end
			var1378 = "[FishingRod Client] 🎣 BITE! Starting minigame (CLIENT-SIDE TIMER - ZERO DELAY!)"
			print(var1378)
			var1378 = "MINIGAME"
			setState_upvr(var1378)
			var1378 = true
			ClientState_upvr_2.minigameActive = var1378
			if getOrCreateBindable_result1_upvw_7 then
				getOrCreateBindable_result1_upvw_7:Fire("minigame")
			end
			if _G.AutoFishingActive ~= true then
				var1378 = false
			else
				var1378 = true
			end
			tbl_40_upvr.isAutoFishingActive = var1378
			stopPlayerIdleAnimations_upvr()
			if var1022_upvr then
				local FishingMobile_MinigameStart = ReplicatedStorage_upvr_2:FindFirstChild("FishingMobile_MinigameStart")
				if FishingMobile_MinigameStart then
					var1378 = FishingMobile_MinigameStart:Fire
					var1378()
				end
			end
			var1378 = AnimationManager_upvr
			var1378 = "REELING_POSE"
			var1378.play(var1378, true, Enum.AnimationPriority.Action4, 0.4, 1)
			ensureSFX_upvr()
			var1378 = tbl_59_upvr
			if var1378.MINIGAME_START then
				var1378 = tbl_59_upvr
				var1378.MINIGAME_START:Play()
			end
			var1378 = tbl_59_upvr
			if var1378.MINIGAME_LOOP then
				var1378 = tbl_59_upvr
				var1378.MINIGAME_LOOP:Play()
			end
			var1378 = 1
			var1378 = {}
			var1378.hardTimeout = 18
			local var1380 = ClientState_upvr_2.cachedRodLevel or 1
			print("[Client] 🎣 Starting minigame with Rod Level:", var1380, "(CACHED)")
			PlayFishingMinigame_upvr(math.random(var1378, 999999), var1378, getToolId_result1_upvr, var1380)
			if tbl_59_upvr.MINIGAME_LOOP then
				tbl_59_upvr.MINIGAME_LOOP:Stop()
			end
			AnimationManager_upvr.stop("REELING_POSE", 0.3)
			if 0 < #tbl_32_upvw then
				print("[FishingRod] Restored", #tbl_32_upvw, "idle animations")
				tbl_32_upvw = {}
			end
			ClientState_upvr_2.minigameActive = false
			ClientState_upvr_2.biteTimerTask = nil
			setState_upvr("IDLE")
			ClientState_upvr_2.lastCastTime = tick()
			startCooldownBroadcast_upvr()
			print("[FishingRod Client] 🎣 Minigame complete - state reset to IDLE")
			tbl_40_upvr.isAutoFishingActive = false
			if var1022_upvr then
				local FishingMobile_MinigameEnd_5 = ReplicatedStorage_upvr_2:FindFirstChild("FishingMobile_MinigameEnd")
				if FishingMobile_MinigameEnd_5 then
					FishingMobile_MinigameEnd_5:Fire()
				end
			end
		end
	end)
end
local function cancelClientBiteTimer_upvr() -- Line 3168, Named "cancelClientBiteTimer"
	--[[ Upvalues[1]:
		[1]: ClientState_upvr_2 (readonly)
	]]
	if ClientState_upvr_2.biteTimerTask then
		if ClientState_upvr_2.minigameActive then
			print("[FishingRod Client] 🎣 Bite timer NOT cancelled - minigame still active (cleanup pending)")
			return
		end
		pcall(function() -- Line 3177
			--[[ Upvalues[1]:
				[1]: ClientState_upvr_2 (copied, readonly)
			]]
			task.cancel(ClientState_upvr_2.biteTimerTask)
		end)
		ClientState_upvr_2.biteTimerTask = nil
		print("[FishingRod Client] 🎣 Bite timer cancelled")
	end
end
RemoteEvent_7.OnClientEvent:Connect(function(arg1, arg2, arg3, arg4) -- Line 3186
	--[[ Upvalues[15]:
		[1]: getToolId_result1_upvr (readonly)
		[2]: cancelClientBiteTimer_upvr (readonly)
		[3]: LocalPlayer_upvr_2 (readonly)
		[4]: var931_upvw (read and write)
		[5]: ClientState_upvr_2 (readonly)
		[6]: tbl_40_upvr (readonly)
		[7]: setState_upvr (readonly)
		[8]: getOrCreateBindable_result1_upvw_7 (read and write)
		[9]: getEquippedBobber_upvr (readonly)
		[10]: var975_upvw (read and write)
		[11]: startClientBiteTimer_upvr (readonly)
		[12]: var972_upvw (read and write)
		[13]: stopPlayerIdleAnimations_upvr (readonly)
		[14]: AnimationManager_upvr (readonly)
		[15]: tbl_32_upvw (read and write)
	]]
	print("[FishingRod Client] ?? REM_PARKED received | parked:", arg1, "| toolId:", arg2, "| myToolId:", getToolId_result1_upvr)
	local var1384
	if not arg1 then
		var1384 = "[FishingRod Client] ?? UNPARK - Restoring movement..."
		print(var1384)
		cancelClientBiteTimer_upvr()
		var1384 = LocalPlayer_upvr_2
		var1384 = var1384.Character
		if var1384 then
			var1384 = var1384.Character:FindFirstChildOfClass("Humanoid")
		end
		if var1384 then
			var1384.WalkSpeed = 16
			if var1384.UseJumpPower then
				var1384.JumpPower = 50
			else
				var1384.JumpHeight = 7.2
			end
			print("[FishingRod Client] ?? Movement controls ENABLED")
		end
		if var931_upvw then
			var931_upvw:Enable()
		end
		if _G.RefreshSprintSystem then
			task.defer(_G.RefreshSprintSystem)
		end
		if arg2 and arg2 ~= getToolId_result1_upvr then
			print("[FishingRod Client] ?? Skipping tool-specific logic (different tool)")
			do
				return
			end
			-- KONSTANTWARNING: GOTO [90] #69
		end
	elseif arg2 and arg2 ~= getToolId_result1_upvr then
		if ClientState_upvr_2.state == "IDLE" then
			print("[FishingRod Client] 🛡️ PARK from different tool accepted (was IDLE)")
		else
			print("[FishingRod Client] 🛡️ PARK rejected - toolId mismatch & already fishing")
			return
		end
	end
	if not tbl_40_upvr.isActive then
	else
		if LocalPlayer_upvr_2.Character then
		end
		if arg1 then
			local var1387
			if ToolInstance and ToolInstance.ClientState and ToolInstance.ClientState.throwRecoveryTask then
				task.cancel(ToolInstance.ClientState.throwRecoveryTask)
				ToolInstance.ClientState.throwRecoveryTask = nil
			end
			setState_upvr("WAITING")
			if getOrCreateBindable_result1_upvw_7 then
				var1387 = "parked"
				getOrCreateBindable_result1_upvw_7:Fire(var1387)
			end
			if arg3 then
				ClientState_upvr_2.potionBuff = arg3.potion
				ClientState_upvr_2.boostBuff = arg3.boost
				ClientState_upvr_2.bobberBuff = arg3.bobber
				print("[FishingRod Client] 🎣 Buff data cached from server")
			end
			task.spawn(function() -- Line 3261
				--[[ Upvalues[1]:
					[1]: getEquippedBobber_upvr (copied, readonly)
				]]
				getEquippedBobber_upvr(true)
				print("[FishingRod Client] 🚀 Bobber data pre-fetched for minigame")
			end)
			local var1389 = arg4
			local SOME_14 = workspace:FindFirstChild("Bobber_"..LocalPlayer_upvr_2.UserId..'_'..getToolId_result1_upvr)
			if SOME_14 then
				var1387 = SOME_14:IsA("BasePart")
				if var1387 then
					var1387 = SOME_14.Position
					var975_upvw = var1387
					var1387 = var1389
					if not var1387 then
						var1387 = SOME_14.Position
					end
					var1389 = var1387
					print("[FishingRod Client] ? Cached bobber position:", var975_upvw)
					-- KONSTANTWARNING: GOTO [223] #169
				end
			end
			if LocalPlayer_upvr_2.Character then
			end
			if LocalPlayer_upvr_2.Character:FindFirstChild("HumanoidRootPart") then
				-- KONSTANTERROR: Expression was reused, decompilation is incorrect (x2)
				var975_upvw = LocalPlayer_upvr_2.Character:FindFirstChild("HumanoidRootPart").Position + LocalPlayer_upvr_2.Character:FindFirstChild("HumanoidRootPart").CFrame.LookVector * 15 + Vector3.new(0, -2, 0)
				local var1391 = var1389
				if not var1391 then
					var1391 = var975_upvw
				end
				var1389 = var1391
				print("[FishingRod Client] ? Cached estimated bobber position")
			end
			ClientState_upvr_2.cachedBobberPosition = var1389
			startClientBiteTimer_upvr(var1389)
			var972_upvw = tick()
			print("[FishingRod Client] ? Retract cooldown started (2s)")
			stopPlayerIdleAnimations_upvr()
			if AnimationManager_upvr.tracks.RELEASE_ANIM then
				-- KONSTANTERROR: Expression was reused, decompilation is incorrect
				if AnimationManager_upvr.tracks.RELEASE_ANIM.IsPlaying then
					AnimationManager_upvr.tracks.RELEASE_ANIM:Stop(0)
				end
			end
			AnimationManager_upvr.play("WAITING_POSE", true, Enum.AnimationPriority.Action4, 0.12)
			local var1393 = LocalPlayer_upvr_2.Character
			if var1393 then
				var1393 = LocalPlayer_upvr_2.Character:FindFirstChildOfClass("Humanoid")
			end
			if var1393 then
				var1393.WalkSpeed = 0
				if var1393.UseJumpPower then
					var1393.JumpPower = 0
				else
					var1393.JumpHeight = 0
				end
			end
			if var931_upvw then
				var931_upvw:Disable()
			end
			print("[FishingRod Client] 🎮 Movement controls DISABLED (fishing)")
			return
		end
		if ClientState_upvr_2.state == "WAITING" then
			setState_upvr("IDLE")
		end
		AnimationManager_upvr.stop("WAITING_POSE", 0.3)
		AnimationManager_upvr.stop("REELING_POSE", 0.3)
		if 0 < #tbl_32_upvw then
			print("[FishingRod] Restored", #tbl_32_upvw, "idle animations")
			tbl_32_upvw = {}
		end
	end
end)
StartBite.OnClientEvent:Connect(function(arg1) -- Line 3343
	--[[ Upvalues[17]:
		[1]: getToolId_result1_upvr (readonly)
		[2]: tbl_40_upvr (readonly)
		[3]: ClientState_upvr_2 (readonly)
		[4]: cancelClientBiteTimer_upvr (readonly)
		[5]: setState_upvr (readonly)
		[6]: getOrCreateBindable_result1_upvw_7 (read and write)
		[7]: stopPlayerIdleAnimations_upvr (readonly)
		[8]: var1022_upvr (readonly)
		[9]: ReplicatedStorage_upvr_2 (readonly)
		[10]: AnimationManager_upvr (readonly)
		[11]: LocalPlayer_upvr_2 (readonly)
		[12]: TweenService_upvr (readonly)
		[13]: ensureSFX_upvr (readonly)
		[14]: tbl_59_upvr (readonly)
		[15]: PlayFishingMinigame_upvr (readonly)
		[16]: tbl_32_upvw (read and write)
		[17]: startCooldownBroadcast_upvr (readonly)
	]]
	if arg1 and arg1.toolId and arg1.toolId ~= getToolId_result1_upvr then
	else
		if not tbl_40_upvr.isActive then
			warn("[FishingRod Client] ⚠️ StartBite IGNORED - tool inactive")
			return
		end
		if ClientState_upvr_2.minigameActive then
			print("[FishingRod Client] 🎣 StartBite SKIPPED - minigame already active (client-side timer)")
			return
		end
		if ClientState_upvr_2.biteTimerTask then
			cancelClientBiteTimer_upvr()
			print("[FishingRod Client] 🎣 Client timer cancelled - using server StartBite (auto-fishing?)")
		end
		if ClientState_upvr_2.state ~= "WAITING" then
			warn("[FishingRod Client] ⚠️ StartBite received in unexpected state:", ClientState_upvr_2.state, "- FORCING to MINIGAME (server is source of truth)")
		end
		setState_upvr("MINIGAME")
		ClientState_upvr_2.minigameActive = true
		if getOrCreateBindable_result1_upvw_7 then
			getOrCreateBindable_result1_upvw_7:Fire("minigame")
		end
		if _G.AutoFishingActive ~= true then
		else
		end
		tbl_40_upvr.isAutoFishingActive = true
		if tbl_40_upvr.isAutoFishingActive then
			print("[FishingRod] ?? Auto mode detected - yellow will follow red")
		end
		stopPlayerIdleAnimations_upvr()
		if var1022_upvr then
			local FishingMobile_MinigameStart_3 = ReplicatedStorage_upvr_2:FindFirstChild("FishingMobile_MinigameStart")
			if FishingMobile_MinigameStart_3 then
				FishingMobile_MinigameStart_3:Fire()
			end
		end
		AnimationManager_upvr.play("REELING_POSE", true, Enum.AnimationPriority.Action4, 0.4, 1)
		task.spawn(function() -- Line 3408
			--[[ Upvalues[2]:
				[1]: LocalPlayer_upvr_2 (copied, readonly)
				[2]: TweenService_upvr (copied, readonly)
			]]
			local CurrentCamera_3 = workspace.CurrentCamera
			if not CurrentCamera_3 then
			else
				local FieldOfView_3 = CurrentCamera_3.FieldOfView
				local ImageLabel_2 = Instance.new("ImageLabel")
				ImageLabel_2.Name = "Vignette"
				ImageLabel_2.Size = UDim2.new(1, 0, 1, 0)
				ImageLabel_2.Position = UDim2.new(0.5, 0, 0.5, 0)
				ImageLabel_2.AnchorPoint = Vector2.new(0.5, 0.5)
				ImageLabel_2.BackgroundTransparency = 1
				ImageLabel_2.Image = "rbxasset://textures/ui/VignetteOverlay.png"
				ImageLabel_2.ImageColor3 = Color3.fromRGB(0, 0, 0)
				ImageLabel_2.ImageTransparency = 1
				ImageLabel_2.ZIndex = 10000
				local ScreenGui_upvr_2 = Instance.new("ScreenGui")
				ScreenGui_upvr_2.Name = "VignetteEffect"
				ScreenGui_upvr_2.ResetOnSpawn = false
				ScreenGui_upvr_2.DisplayOrder = 9999
				ScreenGui_upvr_2.IgnoreGuiInset = true
				ScreenGui_upvr_2.Parent = LocalPlayer_upvr_2.PlayerGui
				ImageLabel_2.Parent = ScreenGui_upvr_2
				local ColorCorrectionEffect_upvr_2 = Instance.new("ColorCorrectionEffect")
				ColorCorrectionEffect_upvr_2.Name = "MinigameColor"
				ColorCorrectionEffect_upvr_2.Brightness = 0
				ColorCorrectionEffect_upvr_2.Contrast = 0
				ColorCorrectionEffect_upvr_2.Saturation = 0
				ColorCorrectionEffect_upvr_2.TintColor = Color3.fromRGB(255, 255, 255)
				ColorCorrectionEffect_upvr_2.Parent = CurrentCamera_3
				local BlurEffect_upvr = Instance.new("BlurEffect")
				BlurEffect_upvr.Name = "MinigameBlur"
				BlurEffect_upvr.Size = 0
				BlurEffect_upvr.Parent = CurrentCamera_3
				TweenService_upvr:Create(CurrentCamera_3, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
					FieldOfView = 50;
				}):Play()
				TweenService_upvr:Create(ImageLabel_2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					ImageTransparency = 0.35;
				}):Play()
				TweenService_upvr:Create(ColorCorrectionEffect_upvr_2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Saturation = 0.4;
					Contrast = 0.15;
					Brightness = 0.08;
				}):Play()
				TweenService_upvr:Create(BlurEffect_upvr, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = 6;
				}):Play()
				task.wait(0.3)
				task.wait(0.2)
				TweenService_upvr:Create(CurrentCamera_3, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
					FieldOfView = FieldOfView_3;
				}):Play()
				TweenService_upvr:Create(ImageLabel_2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
					ImageTransparency = 1;
				}):Play()
				TweenService_upvr:Create(ColorCorrectionEffect_upvr_2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
					Saturation = 0;
					Contrast = 0;
					Brightness = 0;
				}):Play()
				TweenService_upvr:Create(BlurEffect_upvr, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
					Size = 0;
				}):Play()
				task.wait(0.4)
				CurrentCamera_3.FieldOfView = FieldOfView_3
				pcall(function() -- Line 3523
					--[[ Upvalues[1]:
						[1]: ScreenGui_upvr_2 (readonly)
					]]
					ScreenGui_upvr_2:Destroy()
				end)
				pcall(function() -- Line 3524
					--[[ Upvalues[1]:
						[1]: ColorCorrectionEffect_upvr_2 (readonly)
					]]
					ColorCorrectionEffect_upvr_2:Destroy()
				end)
				pcall(function() -- Line 3525
					--[[ Upvalues[1]:
						[1]: BlurEffect_upvr (readonly)
					]]
					BlurEffect_upvr:Destroy()
				end)
				print("[FishingRod] ? Cinematic zoom effect completed (no glitch)")
			end
		end)
		ensureSFX_upvr()
		if tbl_59_upvr.MINIGAME_START then
			tbl_59_upvr.MINIGAME_START:Play()
		end
		if tbl_59_upvr.MINIGAME_LOOP then
			tbl_59_upvr.MINIGAME_LOOP:Play()
		end
		if not arg1 or not arg1.seed then
		end
		if not arg1 or not arg1.tuning then
		end
		local var1414 = ClientState_upvr_2.cachedRodLevel or 1
		print("[Client] ?? Starting minigame with Rod Level:", var1414, "(CACHED - no delay!)")
		PlayFishingMinigame_upvr(12345, {}, getToolId_result1_upvr, var1414)
		if tbl_59_upvr.MINIGAME_LOOP then
			tbl_59_upvr.MINIGAME_LOOP:Stop()
		end
		AnimationManager_upvr.stop("REELING_POSE", 0.3)
		print("[FishingRod] REELING_POSE stopped after minigame")
		if 0 < #tbl_32_upvw then
			print("[FishingRod] Restored", #tbl_32_upvw, "idle animations")
			tbl_32_upvw = {}
		end
		ClientState_upvr_2.minigameActive = false
		ClientState_upvr_2.biteTimerTask = nil
		setState_upvr("IDLE")
		ClientState_upvr_2.lastCastTime = tick()
		startCooldownBroadcast_upvr()
		print("[FishingRod Client] 🎣 Minigame complete (server fallback) - state reset to IDLE")
		tbl_40_upvr.isAutoFishingActive = false
		if var1022_upvr then
			local FishingMobile_MinigameEnd_4 = ReplicatedStorage_upvr_2:FindFirstChild("FishingMobile_MinigameEnd")
			if FishingMobile_MinigameEnd_4 then
				FishingMobile_MinigameEnd_4:Fire()
			end
		end
	end
end)
-- KONSTANTERROR: Expression was reused, decompilation is incorrect
Instance.new("RemoteEvent").OnClientEvent:Connect(function(arg1) -- Line 3577
	--[[ Upvalues[15]:
		[1]: getToolId_result1_upvr (readonly)
		[2]: tbl_40_upvr (readonly)
		[3]: var975_upvw (read and write)
		[4]: LocalPlayer_upvr_2 (readonly)
		[5]: showCatchJump_upvr (readonly)
		[6]: ClientState_upvr_2 (readonly)
		[7]: setState_upvr (readonly)
		[8]: startCooldownBroadcast_upvr (readonly)
		[9]: var1268_upvw (read and write)
		[10]: AnimationManager_upvr (readonly)
		[11]: forceRestoreMovement_upvr (readonly)
		[12]: stopAllSounds_upvr (readonly)
		[13]: ensureSFX_upvr (readonly)
		[14]: tbl_59_upvr (readonly)
		[15]: animateBeamRetract_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 37 start (CF ANALYSIS FAILED)
	if arg1 and arg1.toolId and arg1.toolId ~= getToolId_result1_upvr then
	else
		if not tbl_40_upvr.isActive then return end
		if var975_upvw then
			print("[FishingRod] ? Using CACHED bobber position:", var975_upvw)
			-- KONSTANTWARNING: GOTO [62] #49
		end
		-- KONSTANTERROR: [0] 1. Error Block 37 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [27] 23. Error Block 38 start (CF ANALYSIS FAILED)
		if arg1 then
			if arg1.BobberPosition then
				print("[FishingRod] Using payload bobber position")
				-- KONSTANTWARNING: GOTO [62] #49
			end
		end
		local var1417_upvw
		local SOME_13 = workspace:FindFirstChild("Bobber_"..LocalPlayer_upvr_2.UserId..'_'..getToolId_result1_upvr)
		if SOME_13 and SOME_13:IsA("BasePart") then
			var1417_upvw = SOME_13.Position
			print("[FishingRod] Using workspace bobber position")
		end
		SOME_13 = arg1
		local var1419 = SOME_13
		if var1419 then
			var1419 = arg1.Tier
		end
		if var1419 == "EPIC" or var1419 == "SECRET" or var1419 == "LEGEND" then
			print("[FishingRod] ?? Skipping fish jump animation for", var1419, "fish (VFX only)")
		else
			task.spawn(function() -- Line 3611
				--[[ Upvalues[3]:
					[1]: var1417_upvw (read and write)
					[2]: arg1 (read and write)
					[3]: showCatchJump_upvr (copied, readonly)
				]]
				if var1417_upvw then
					if arg1 then
						arg1.BobberPosition = var1417_upvw
					else
						arg1 = {
							BobberPosition = var1417_upvw;
						}
					end
				end
				showCatchJump_upvr(arg1)
			end)
		end
		task.spawn(function() -- Line 3626
			--[[ Upvalues[1]:
				[1]: var975_upvw (copied, read and write)
			]]
			task.wait(0.2)
			var975_upvw = nil
		end)
		ClientState_upvr_2.lastCatchResult = "SUCCESS"
		ClientState_upvr_2.catchResultTime = tick()
		setState_upvr("IDLE")
		ClientState_upvr_2.pendingThrowPower = nil
		ClientState_upvr_2.meterActive = false
		ClientState_upvr_2.minigameActive = false
		ClientState_upvr_2.throwLocked = false
		ClientState_upvr_2.lastCastTime = tick()
		startCooldownBroadcast_upvr()
		var1268_upvw = false
		AnimationManager_upvr.transitionLock = false
		forceRestoreMovement_upvr()
		task.spawn(function() -- Line 3657
			--[[ Upvalues[5]:
				[1]: stopAllSounds_upvr (copied, readonly)
				[2]: ensureSFX_upvr (copied, readonly)
				[3]: tbl_59_upvr (copied, readonly)
				[4]: AnimationManager_upvr (copied, readonly)
				[5]: animateBeamRetract_upvr (copied, readonly)
			]]
			stopAllSounds_upvr()
			ensureSFX_upvr()
			if tbl_59_upvr.SUCCESS_LANDED then
				tbl_59_upvr.SUCCESS_LANDED:Play()
			end
			if tbl_59_upvr.SUCCESS_CELEBRATION then
				tbl_59_upvr.SUCCESS_CELEBRATION:Play()
			end
			AnimationManager_upvr.stopAll(0.1)
			AnimationManager_upvr.play("EQUIP_POSE", false, Enum.AnimationPriority.Action, 0.15)
			animateBeamRetract_upvr()
		end)
		print("[FishingRod Client] ?? INSTANT READY - Player can cast immediately!")
		-- KONSTANTERROR: [27] 23. Error Block 38 end (CF ANALYSIS FAILED)
	end
end)
-- KONSTANTERROR: Expression was reused, decompilation is incorrect
Instance.new("RemoteEvent").OnClientEvent:Connect(function(arg1) -- Line 3681
	--[[ Upvalues[2]:
		[1]: LocalPlayer_upvr_2 (readonly)
		[2]: showCatchJump_upvr (readonly)
	]]
	if not arg1 or arg1.CatcherUserId == LocalPlayer_upvr_2.UserId then
	else
		print("[FishingRod] 🐟 Received broadcast for", arg1.CatcherName, "catching", arg1.Species)
		local tbl_88_upvr = {
			Species = arg1.Species;
			BobberPosition = arg1.BobberPosition;
		}
		local tbl_65_upvr = {
			CatcherUserId = arg1.CatcherUserId;
			CatcherName = arg1.CatcherName;
			CatcherPosition = arg1.CatcherPosition;
			CatcherRightVector = arg1.CatcherRightVector;
			CatcherLookVector = arg1.CatcherLookVector;
		}
		task.spawn(function() -- Line 3705
			--[[ Upvalues[3]:
				[1]: showCatchJump_upvr (copied, readonly)
				[2]: tbl_88_upvr (readonly)
				[3]: tbl_65_upvr (readonly)
			]]
			task.wait(0.1)
			showCatchJump_upvr(tbl_88_upvr, tbl_65_upvr)
		end)
	end
end)
-- KONSTANTERROR: Expression was reused, decompilation is incorrect
Instance.new("RemoteEvent").OnClientEvent:Connect(function(arg1) -- Line 3711
	--[[ Upvalues[3]:
		[1]: getToolId_result1_upvr (readonly)
		[2]: tbl_40_upvr (readonly)
		[3]: ClientState_upvr_2 (readonly)
	]]
	if arg1 and arg1.toolId and arg1.toolId ~= getToolId_result1_upvr then
	else
		if not tbl_40_upvr.isActive then return end
		if ClientState_upvr_2.lastCatchResult == "SUCCESS" and tick() - ClientState_upvr_2.catchResultTime < 2 then return end
		ClientState_upvr_2.lastCatchResult = "FAIL"
		ClientState_upvr_2.catchResultTime = tick()
	end
end)
if ThrowRejected_2 then
	ThrowRejected_2.OnClientEvent:Connect(function(arg1, arg2) -- Line 3733
		--[[ Upvalues[3]:
			[1]: getToolId_result1_upvr (readonly)
			[2]: ClientState_upvr_2 (readonly)
			[3]: var931_upvw (read and write)
		]]
		-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [1] 2. Error Block 2 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [1] 2. Error Block 2 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [4] 4. Error Block 3 start (CF ANALYSIS FAILED)
		do
			return
		end
		-- KONSTANTERROR: [4] 4. Error Block 3 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [5] 5. Error Block 4 start (CF ANALYSIS FAILED)
		warn("[FishingRod Client] ?? Unexpected throw rejection (should be rare):", arg1)
		-- KONSTANTERROR: [5] 5. Error Block 4 end (CF ANALYSIS FAILED)
	end)
	print("[FishingRod Client] ?? ThrowRejected listener (legacy/safety)")
end
RemoteEvent_4.OnClientEvent:Connect(function(arg1) -- Line 3754
	--[[ Upvalues[16]:
		[1]: getToolId_result1_upvr (readonly)
		[2]: LocalPlayer_upvr_2 (readonly)
		[3]: var931_upvw (read and write)
		[4]: tbl_40_upvr (readonly)
		[5]: ClientState_upvr_2 (readonly)
		[6]: setState_upvr (readonly)
		[7]: var1268_upvw (read and write)
		[8]: var972_upvw (read and write)
		[9]: var973_upvw (read and write)
		[10]: var974_upvw (read and write)
		[11]: var975_upvw (read and write)
		[12]: showUI_upvr (readonly)
		[13]: AnimationManager_upvr (readonly)
		[14]: tbl_32_upvw (read and write)
		[15]: tbl_59_upvr (readonly)
		[16]: getOrCreateBindable_result1_upvw_7 (read and write)
	]]
	if arg1 and arg1 ~= getToolId_result1_upvr then
	else
		local var1432 = LocalPlayer_upvr_2.Character
		if var1432 then
			var1432 = LocalPlayer_upvr_2.Character:FindFirstChildOfClass("Humanoid")
		end
		if var1432 then
			var1432.WalkSpeed = 16
			if var1432.UseJumpPower then
				var1432.JumpPower = 50
			else
				var1432.JumpHeight = 7.2
			end
		end
		if var931_upvw then
			var931_upvw:Enable()
		end
		print("[FishingRod Client] ?? REM_RESET - Movement restored (BEFORE isActive check)")
		if not tbl_40_upvr.isActive then
			print("[FishingRod Client] ?? REM_RESET - Tool inactive, skipping state logic")
			return
		end
		local state_2 = ClientState_upvr_2.state
		print("[FishingRod Client] ?? REM_RESET - Checking state priority for:", state_2)
		if state_2 == "MINIGAME" then
			if ClientState_upvr_2.minigameActive then
				print("[FishingRod Client] ?? RESET received but minigame still active - ignoring state reset")
				return
			end
		end
		if state_2 == "MINIGAME" then
			print("[FishingRod Client] ?? RESET received - minigame finished, allowing state reset")
		end
		setState_upvr("IDLE")
		ClientState_upvr_2.meterActive = false
		ClientState_upvr_2.minigameActive = false
		ClientState_upvr_2.uiVisible = false
		ClientState_upvr_2.uiAnimating = false
		var1268_upvw = false
		ClientState_upvr_2.lastCatchResult = nil
		ClientState_upvr_2.catchResultTime = 0
		ClientState_upvr_2.pendingThrowPower = nil
		ClientState_upvr_2.currentThrowId = nil
		ClientState_upvr_2.throwLocked = false
		var972_upvw = 0
		var973_upvw = 0
		var974_upvw = 0
		var975_upvw = nil
		print("[FishingRod Client] ?? All client locks & cooldowns cleared by REMOTE RESET")
		showUI_upvr(false)
		AnimationManager_upvr.stop("REELING_POSE", 0.2)
		AnimationManager_upvr.stop("WAITING_POSE", 0.2)
		print("[FishingRod] Stopped all fishing animations on reset")
		if 0 < #tbl_32_upvw then
			print("[FishingRod] Restored", #tbl_32_upvw, "idle animations")
			tbl_32_upvw = {}
		end
		local var1435 = LocalPlayer_upvr_2.Character
		if var1435 then
			var1435 = LocalPlayer_upvr_2.Character:FindFirstChildOfClass("Humanoid")
		end
		if var1435 then
			var1435.WalkSpeed = 16
			if var1435.UseJumpPower then
				var1435.JumpPower = 50
			else
				var1435.JumpHeight = 7.2
			end
		end
		if var931_upvw then
			var931_upvw:Enable()
		end
		print("[FishingRod Client] ?? REM_RESET - PlayerControls restored")
		if _G.RefreshSprintSystem then
			task.defer(_G.RefreshSprintSystem)
		end
		AnimationManager_upvr.transitionLock = false
		task.spawn(function() -- Line 3860
			--[[ Upvalues[2]:
				[1]: ClientState_upvr_2 (copied, readonly)
				[2]: AnimationManager_upvr (copied, readonly)
			]]
			task.wait(0.1)
			if ClientState_upvr_2.state == "IDLE" then
				if ClientState_upvr_2.equipped then
					AnimationManager_upvr.play("EQUIP_POSE", false, Enum.AnimationPriority.Action, 0.3)
				end
			end
		end)
		if tbl_59_upvr.MINIGAME_LOOP and tbl_59_upvr.MINIGAME_LOOP.IsPlaying then
			tbl_59_upvr.MINIGAME_LOOP:Stop()
		end
		if getOrCreateBindable_result1_upvw_7 then
			getOrCreateBindable_result1_upvw_7:Fire("idle")
		end
	end
end)
local var1437_upvw
local function createHolsteredRod_upvr() -- Line 3880, Named "createHolsteredRod"
	--[[ Upvalues[6]:
		[1]: LocalPlayer_upvr_2 (readonly)
		[2]: var1437_upvw (read and write)
		[3]: Parent_upvr_2 (readonly)
		[4]: ReplicatedStorage_upvr_2 (readonly)
		[5]: var1077_upvw (read and write)
		[6]: getToolId_result1_upvr (readonly)
	]]
	local Character_41_upvr = LocalPlayer_upvr_2.Character
	if not Character_41_upvr then
	else
		if var1437_upvw then
			if var1437_upvw.Parent then
				var1437_upvw:Destroy()
			end
		end
		if not Parent_upvr_2:FindFirstChild("Handle") then return end
		local any_gsub_result1_4 = Parent_upvr_2.Name:gsub(" ROD$", "")
		local var1453_upvr = "ROD_"..any_gsub_result1_4
		print("[FishingRod] 🔍 Creating holstered rod for:", var1453_upvr)
		local RodSkin = ReplicatedStorage_upvr_2:WaitForChild("RodSkin", 3)
		local var1455
		if RodSkin then
			local ToServer_4 = RodSkin:FindFirstChild("ToServer")
			if ToServer_4 then
				local GetHolsteredRodSkinModel_upvr_3 = ToServer_4:FindFirstChild("GetHolsteredRodSkinModel")
				if GetHolsteredRodSkinModel_upvr_3 and GetHolsteredRodSkinModel_upvr_3:IsA("RemoteFunction") then
					local pcall_result1_11, pcall_result2_9 = pcall(function() -- Line 3909
						--[[ Upvalues[2]:
							[1]: GetHolsteredRodSkinModel_upvr_3 (readonly)
							[2]: var1453_upvr (readonly)
						]]
						return GetHolsteredRodSkinModel_upvr_3:InvokeServer(var1453_upvr)
					end)
					if pcall_result1_11 and pcall_result2_9 == true then
						local var1461_upvr = "HolsteredRodSkin_"..var1453_upvr
						var1455 = Character_41_upvr:WaitForChild(var1461_upvr, 3)
						if not var1455 then
							wait(0.5)
							var1455 = Character_41_upvr:FindFirstChild(var1461_upvr)
						end
						if var1455 then
							print("[FishingRod] ✅ Found skin Model in Character:", var1455.Name)
						else
							warn("[FishingRod] ⚠️ Timeout - falling back to default rod")
							task.spawn(function() -- Line 3932
								--[[ Upvalues[2]:
									[1]: Character_41_upvr (readonly)
									[2]: var1461_upvr (readonly)
								]]
								wait(2)
								local SOME_28 = Character_41_upvr:FindFirstChild(var1461_upvr)
								if SOME_28 then
									SOME_28:Destroy()
									print("[FishingRod] 🗑 Cleaned orphaned model:", var1461_upvr)
								end
							end)
						end
					else
						var1461_upvr = print
						var1461_upvr("[FishingRod] ℹ️ No skin equipped or error:", pcall_result2_9)
					end
				end
			end
		end
		if var1455 then
			var1437_upvw = var1455
			GetHolsteredRodSkinModel_upvr_3 = "[FishingRod] ✅ Holstered rod with SKIN attached to back (by server)!"
			print(GetHolsteredRodSkinModel_upvr_3)
			GetHolsteredRodSkinModel_upvr_3 = "[FishingRod] 🎨 Skin Model contains:"
			print(GetHolsteredRodSkinModel_upvr_3)
			GetHolsteredRodSkinModel_upvr_3 = var1437_upvw:GetChildren()
			local ipairs_result1_2, ipairs_result2_15, ipairs_result3_8 = ipairs(GetHolsteredRodSkinModel_upvr_3)
			for i_18, v_18 in ipairs_result1_2, ipairs_result2_15, ipairs_result3_8 do
				print(string.format("  - %s (%s)", v_18.Name, v_18.ClassName))
				if v_18:IsA("BasePart") then
					for _, v_19 in ipairs(v_18:GetDescendants()) do
						if v_19:IsA("Attachment") or v_19:IsA("ParticleEmitter") or v_19:IsA("Beam") then
							print(string.format("    → %s (%s)", v_19.Name, v_19.ClassName))
						end
					end
				end
			end
			return
		end
		if var1077_upvw then
			function ipairs_result2_15() -- Line 3970
				--[[ Upvalues[2]:
					[1]: var1077_upvw (copied, read and write)
					[2]: Parent_upvr_2 (copied, readonly)
				]]
				return var1077_upvw:InvokeServer(Parent_upvr_2.Name)
			end
			local pcall_result1_10, pcall_result2_8 = pcall(ipairs_result2_15)
			if pcall_result1_10 then
				if pcall_result2_8 == true then
					i_18 = "HolsteredRod_"
					v_18 = LocalPlayer_upvr_2.UserId
					i_18 = task.wait
					v_18 = 0.1
					i_18(v_18)
					i_18 = Character_41_upvr:FindFirstChild(i_18..v_18.."_ROD_"..any_gsub_result1_4)
					var1437_upvw = i_18
					i_18 = var1437_upvw
					if i_18 then
						i_18 = print
						v_18 = "[FishingRod] ?? Holstered rod created by SERVER (visible to all players)!"
						i_18(v_18)
					else
						i_18 = print
						v_18 = "[FishingRod] ?? Server created holstered rod but couldn't find reference"
						i_18(v_18)
					end
				end
				if pcall_result2_8 == "HAS_SKIN" then
					i_18 = "[FishingRod] ?? Player has skin - server will use RodSkinService"
					print(i_18)
				else
					i_18 = "[FishingRod] ?? Server failed to create holstered rod:"
					v_18 = pcall_result2_8
					warn(i_18, v_18)
				end
			end
			warn("[FishingRod] ?? Error calling CreateHolsteredRod:", pcall_result2_8)
			return
		end
		pcall_result2_8 = "[FishingRod] ?? Server remote not available - using client fallback (may not replicate)"
		warn(pcall_result2_8)
		local UpperTorso_2 = Character_41_upvr:FindFirstChild("UpperTorso")
		if not UpperTorso_2 then
			UpperTorso_2 = Character_41_upvr:FindFirstChild("Torso")
		end
		if not UpperTorso_2 then return end
		pcall_result2_8 = Parent_upvr_2:FindFirstChild("Handle"):Clone()
		var1437_upvw = pcall_result2_8
		pcall_result2_8 = var1437_upvw
		pcall_result2_8.Name = "HolsteredRod_"..getToolId_result1_upvr
		pcall_result2_8 = var1437_upvw
		pcall_result2_8.CanCollide = false
		pcall_result2_8 = var1437_upvw
		pcall_result2_8.Transparency = 0
		pcall_result2_8 = var1437_upvw
		pcall_result2_8.Massless = true
		pcall_result2_8 = Instance.new("Weld")
		local var1474 = pcall_result2_8
		var1474.Part0 = UpperTorso_2
		var1474.Part1 = var1437_upvw
		var1474.C0 = CFrame.new(-0.4, 0.3, 0.9) * CFrame.Angles(0, math.pi, -0.7853981633974483)
		var1474.C1 = CFrame.new(0, 0, 0)
		var1474.Parent = var1437_upvw
		var1437_upvw.Parent = Character_41_upvr
		for _, v_20 in ipairs(var1437_upvw:GetDescendants()) do
			if v_20:IsA("BasePart") or v_20:IsA("MeshPart") then
				v_20.Massless = true
				v_20.CanCollide = false
			end
		end
		print("[FishingRod] ?? Holstered rod (client fallback) attached to back")
	end
end
local function removeHolsteredRod_upvr() -- Line 4028, Named "removeHolsteredRod"
	--[[ Upvalues[3]:
		[1]: var1078_upvw (read and write)
		[2]: LocalPlayer_upvr_2 (readonly)
		[3]: var1437_upvw (read and write)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [2] 3. Error Block 2 start (CF ANALYSIS FAILED)
	pcall(function() -- Line 4031
		--[[ Upvalues[1]:
			[1]: var1078_upvw (copied, read and write)
		]]
		var1078_upvw:FireServer()
	end)
	print("[FishingRod] ?? Notified server to remove holstered rods")
	-- KONSTANTERROR: [2] 3. Error Block 2 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [11] 10. Error Block 3 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [11] 10. Error Block 3 end (CF ANALYSIS FAILED)
end
local function applySkinToEquippedRod_upvr() -- Line 4060, Named "applySkinToEquippedRod"
	--[[ Upvalues[3]:
		[1]: Parent_upvr_2 (readonly)
		[2]: LocalPlayer_upvr_2 (readonly)
		[3]: ReplicatedStorage_upvr_2 (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [2] 3. Error Block 93 start (CF ANALYSIS FAILED)
	if not Parent_upvr_2.Parent then
		-- KONSTANTERROR: [6] 6. Error Block 3 start (CF ANALYSIS FAILED)
		do
			return
		end
		-- KONSTANTERROR: [6] 6. Error Block 3 end (CF ANALYSIS FAILED)
	end
	local Character_22 = LocalPlayer_upvr_2.Character
	if not Character_22 or Parent_upvr_2.Parent ~= Character_22 then
		print("[FishingRod] ⚠️ Rod not equipped, skip skin apply")
	else
		local any_gsub_result1_2 = Parent_upvr_2.Name:gsub(" ROD$", "")
		local var1489_upvr = "ROD_"..any_gsub_result1_2
		print("[FishingRod] 🎨 Checking skin for equipped rod:", var1489_upvr)
		local RodSkin_3 = ReplicatedStorage_upvr_2:WaitForChild("RodSkin", 3)
		if not RodSkin_3 then return end
		local ToServer_3 = RodSkin_3:FindFirstChild("ToServer")
		if not ToServer_3 then return end
		local GetEquippedSkins_upvr = ToServer_3:FindFirstChild("GetEquippedSkins")
		if not GetEquippedSkins_upvr then return end
		local pcall_result1_12, pcall_result2_7 = pcall(function() -- Line 4086
			--[[ Upvalues[1]:
				[1]: GetEquippedSkins_upvr (readonly)
			]]
			return GetEquippedSkins_upvr:InvokeServer()
		end)
		if not pcall_result1_12 or not pcall_result2_7 then
			print("[FishingRod] ⚠️ Failed to get equipped skins")
			return
		end
		local var1496 = pcall_result2_7[var1489_upvr]
		local EquippedSkin_2 = Parent_upvr_2:GetAttribute("EquippedSkin")
		if EquippedSkin_2 and EquippedSkin_2 == var1496 then
			print("[FishingRod] ✅ Tool is already skinned server-side (", EquippedSkin_2, ") - Skipping visual override")
			return
		end
		if not var1496 then
			print("[FishingRod] ℹ️ No skin equipped for:", var1489_upvr)
			local DefaultHandle_2 = Parent_upvr_2:FindFirstChild("DefaultHandle")
			if DefaultHandle_2 then
				DefaultHandle_2.Name = "Handle"
				DefaultHandle_2.Transparency = 0
				print("[FishingRod] ✅ Restored default Handle")
			end
			return
		end
		print("[FishingRod] 🎨 Equipped skin found:", var1496)
		local GetHolsteredRodSkinModel_upvr_4 = ToServer_3:FindFirstChild("GetHolsteredRodSkinModel")
		if not GetHolsteredRodSkinModel_upvr_4 then return end
		local pcall_result1_9, pcall_result2_20 = pcall(function() -- Line 4125
			--[[ Upvalues[2]:
				[1]: GetHolsteredRodSkinModel_upvr_4 (readonly)
				[2]: var1489_upvr (readonly)
			]]
			return GetHolsteredRodSkinModel_upvr_4:InvokeServer(var1489_upvr, true)
		end)
		if pcall_result1_9 and pcall_result2_20 == true then
			local var1503 = "TempSkinVisual_"..var1489_upvr
			local SOME = Character_22:WaitForChild(var1503, 2)
			local var1505
			if SOME then
				var1505 = print
				var1505("[FishingRod] ✅ Got temporary skin Model:", var1503)
				var1505 = ipairs(SOME:GetDescendants())
				local ipairs_result1_16, ipairs_result2_11, ipairs_result3_36 = ipairs(SOME:GetDescendants())
				for i_21, v_21 in ipairs_result1_16, ipairs_result2_11, ipairs_result3_36 do
					if v_21:IsA("BasePart") then
						v_21.Anchored = false
						v_21.CanCollide = false
						v_21.Massless = true
					end
				end
				ipairs_result1_16 = print
				ipairs_result1_16("[FishingRod] 🔧 Temporary Model parts set non-collidable")
				ipairs_result1_16 = SOME:FindFirstChild("Handle")
				if not ipairs_result1_16 then
					i_21 = any_gsub_result1_2
					ipairs_result1_16 = SOME:FindFirstChild(i_21)
				end
				if not ipairs_result1_16 then
					local ipairs_result1_10, ipairs_result2_10, ipairs_result3_12 = ipairs(SOME:GetChildren())
					for i_22, v_22 in ipairs_result1_10, ipairs_result2_10, ipairs_result3_12 do
						if v_22:IsA("BasePart") and not v_22.Name:match("Beam") then
							if not v_22.Name:match("BOBBER") then
								ipairs_result1_16 = v_22
								break
							end
						end
					end
				end
				if ipairs_result1_16 then
					ipairs_result3_12 = ipairs_result1_16.Name
					print("[FishingRod] 🎨 Found skin Handle:", ipairs_result3_12)
					ipairs_result3_12 = "Handle"
					local SOME_7 = Parent_upvr_2:FindFirstChild(ipairs_result3_12)
					if SOME_7 then
						SOME_7.Transparency = 1
						i_22 = "SkinVisual"
						local SOME_10 = SOME_7:FindFirstChild(i_22)
						if SOME_10 then
							ipairs_result3_12 = SOME_10:Destroy
							ipairs_result3_12()
						end
						ipairs_result3_12 = ipairs_result1_16:Clone()
						i_22 = "SkinVisual"
						ipairs_result3_12.Name = i_22
						i_22 = false
						ipairs_result3_12.Anchored = i_22
						i_22 = false
						ipairs_result3_12.CanCollide = i_22
						i_22 = true
						ipairs_result3_12.Massless = i_22
						i_22 = SOME_7.CFrame
						ipairs_result3_12.CFrame = i_22
						ipairs_result3_12.Parent = SOME_7
						i_22 = Instance.new
						v_22 = "Weld"
						i_22 = i_22(v_22)
						i_22.Part0 = SOME_7
						i_22.Part1 = ipairs_result3_12
						v_22 = CFrame.new()
						i_22.C0 = v_22
						i_22.Parent = ipairs_result3_12
						v_22 = print
						v_22("[FishingRod] ✅ Applied skin visual to equipped rod (as child of Handle)!")
						v_22 = print
						v_22("[FishingRod] 🎨 Skin visual size:", ipairs_result3_12.Size)
					else
						ipairs_result3_12 = "[FishingRod] ⚠️ No Handle found in tool!"
						warn(ipairs_result3_12)
					end
				else
					warn("[FishingRod] ⚠️ Skin Handle not found in Model")
				end
				SOME:Destroy()
				print("[FishingRod] 🗑 Cleaned up temporary skin Model")
			else
				warn("[FishingRod] ⚠️ Timeout waiting for skin Model")
			end
		end
		print("[FishingRod] ℹ️ Server returned:", pcall_result2_20)
		-- KONSTANTERROR: [2] 3. Error Block 93 end (CF ANALYSIS FAILED)
	end
end
local getOrCreateBindable_result1_upvw_5 = getOrCreateBindable_upvr("MinigameStart")
local getOrCreateBindable_result1_upvw_4 = getOrCreateBindable_upvr("MinigameEnd")
Parent_upvr_2.Equipped:Connect(function() -- Line 4223
	--[[ Upvalues[24]:
		[1]: var931_upvw (read and write)
		[2]: LocalPlayer_upvr_2 (readonly)
		[3]: Parent_upvr_2 (readonly)
		[4]: removeHolsteredRod_upvr (readonly)
		[5]: broadcastToolId_upvr (readonly)
		[6]: getToolId_result1_upvr (readonly)
		[7]: ClientState_upvr_2 (readonly)
		[8]: tbl_40_upvr (readonly)
		[9]: getOrCreateBindable_result1_upvw_8 (read and write)
		[10]: getOrCreateBindable_upvr (readonly)
		[11]: getOrCreateBindable_result1_upvw_10 (read and write)
		[12]: getOrCreateBindable_result1_upvw_7 (read and write)
		[13]: getOrCreateBindable_result1_upvw_5 (read and write)
		[14]: getOrCreateBindable_result1_upvw_4 (read and write)
		[15]: setupMobileEventConnections_upvr (readonly)
		[16]: setState_upvr (readonly)
		[17]: var976_upvw (read and write)
		[18]: ReplicatedStorage_upvr_2 (readonly)
		[19]: buildUI_upvr (readonly)
		[20]: applySkinToEquippedRod_upvr (readonly)
		[21]: AnimationManager_upvr (readonly)
		[22]: stopPlayerIdleAnimations_upvr (readonly)
		[23]: RunService_upvr (readonly)
		[24]: createHolsteredRod_upvr (readonly)
	]]
	if var931_upvw then
		var931_upvw:Enable()
	end
	print("[FishingRod] 🎮 FORCE ENABLED movement controls on equip (safety restore)")
	local Character_30 = LocalPlayer_upvr_2.Character
	if Character_30 then
		local class_Humanoid_11 = Character_30:FindFirstChildOfClass("Humanoid")
		if class_Humanoid_11 and class_Humanoid_11.WalkSpeed == 0 then
			class_Humanoid_11.WalkSpeed = 16
			if class_Humanoid_11.UseJumpPower then
				class_Humanoid_11.JumpPower = 50
			else
				class_Humanoid_11.JumpHeight = 7.2
			end
			print("[FishingRod] 🔧 FORCE RESTORED Humanoid movement on equip (was stuck)")
		end
	end
	local PlayerGui = LocalPlayer_upvr_2:FindFirstChild("PlayerGui")
	if PlayerGui then
		local VignetteEffect_5 = PlayerGui:FindFirstChild("VignetteEffect")
		if VignetteEffect_5 then
			VignetteEffect_5:Destroy()
			print("[FishingRod] 🧹 Cleaned up orphaned VignetteEffect")
		end
		local FishingMinigameGUI_2 = PlayerGui:FindFirstChild("FishingMinigameGUI")
		if FishingMinigameGUI_2 then
			FishingMinigameGUI_2:Destroy()
			print("[FishingRod] 🧹 Cleaned up orphaned FishingMinigameGUI")
		end
	end
	local CurrentCamera_2 = workspace.CurrentCamera
	if CurrentCamera_2 then
		local MinigameColor_3 = CurrentCamera_2:FindFirstChild("MinigameColor")
		if MinigameColor_3 then
			MinigameColor_3:Destroy()
			print("[FishingRod] 🧹 Cleaned up orphaned MinigameColor effect")
		end
		local MinigameBlur_3 = CurrentCamera_2:FindFirstChild("MinigameBlur")
		if MinigameBlur_3 then
			MinigameBlur_3:Destroy()
			print("[FishingRod] 🧹 Cleaned up orphaned MinigameBlur effect")
		end
	end
	local Character_3 = LocalPlayer_upvr_2.Character
	if Character_3 then
		local HumanoidRootPart_8 = Character_3:FindFirstChild("HumanoidRootPart")
		if HumanoidRootPart_8 then
			local AssemblyLinearVelocity_3 = HumanoidRootPart_8.AssemblyLinearVelocity
			local Magnitude_3 = Vector3.new(AssemblyLinearVelocity_3.X, 0, AssemblyLinearVelocity_3.Z).Magnitude
			if 0.5 < Magnitude_3 then
				print("[FishingRod] ?? BLOCKED - Cannot equip while moving! Velocity:", math.floor(Magnitude_3 * 100) / 100)
				Parent_upvr_2.Parent = LocalPlayer_upvr_2.Backpack
				return
			end
		end
	end
	removeHolsteredRod_upvr()
	warn("------------------------------------")
	task.spawn(function() -- Line 4306
		--[[ Upvalues[1]:
			[1]: broadcastToolId_upvr (copied, readonly)
		]]
		task.wait(0.1)
		broadcastToolId_upvr()
	end)
	warn("?? [DEBUG] TOOL EQUIPPED!")
	warn("?? [DEBUG] Tool Name:", Parent_upvr_2.Name)
	warn("?? [DEBUG] Tool ID:", getToolId_result1_upvr)
	warn("?? [DEBUG] Player:", LocalPlayer_upvr_2.Name)
	warn("?? [DEBUG] Time:", os.date("%X"))
	warn("?? [DEBUG] Stack Trace:")
	warn(debug.traceback())
	warn("------------------------------------")
	local tick_result1_4 = tick()
	if tick_result1_4 - ClientState_upvr_2.lastEquipTime < 0.3 then
	else
		ClientState_upvr_2.lastEquipTime = tick_result1_4
		tbl_40_upvr.isActive = true
		print("[Client] ?? Ensuring events exist for tool:", getToolId_result1_upvr)
		getOrCreateBindable_result1_upvw_8 = getOrCreateBindable_upvr("StartMeter")
		getOrCreateBindable_result1_upvw_10 = getOrCreateBindable_upvr("StopMeter")
		getOrCreateBindable_result1_upvw_7 = getOrCreateBindable_upvr("ThrowState")
		getOrCreateBindable_result1_upvw_5 = getOrCreateBindable_upvr("MinigameStart")
		getOrCreateBindable_result1_upvw_4 = getOrCreateBindable_upvr("MinigameEnd")
		print("[Client] ? All events ready for mobile button")
		setupMobileEventConnections_upvr()
		print("[Client] ? Mobile event handlers reconnected")
		task.wait(0.05)
		setState_upvr("IDLE")
		ClientState_upvr_2.equipped = true
		if not var976_upvw then
			local var1533 = "FishingState_"..LocalPlayer_upvr_2.UserId
			var976_upvw = ReplicatedStorage_upvr_2:FindFirstChild(var1533)
			if not var976_upvw then
				var976_upvw = Instance.new("BindableEvent")
				var976_upvw.Name = var1533
				var976_upvw.Parent = ReplicatedStorage_upvr_2
			end
		end
		local var1534 = var976_upvw
		if var1534 then
			var1534:Fire({
				state = "IDLE";
				isActive = false;
				toolId = getToolId_result1_upvr;
			})
		end
		buildUI_upvr()
		task.spawn(function() -- Line 4359
			--[[ Upvalues[1]:
				[1]: applySkinToEquippedRod_upvr (copied, readonly)
			]]
			task.wait(0.1)
			applySkinToEquippedRod_upvr()
		end)
		task.spawn(function() -- Line 4366
			--[[ Upvalues[3]:
				[1]: Parent_upvr_2 (copied, readonly)
				[2]: ReplicatedStorage_upvr_2 (copied, readonly)
				[3]: ClientState_upvr_2 (copied, readonly)
			]]
			local RodShop_2 = ReplicatedStorage_upvr_2:FindFirstChild("RodShop")
			if RodShop_2 then
				local ToServer_5 = RodShop_2:FindFirstChild("ToServer")
				if ToServer_5 then
					local GetOwnedRods_upvr = ToServer_5:FindFirstChild("GetOwnedRods")
					if GetOwnedRods_upvr then
						local pcall_result1_6, pcall_result2_4 = pcall(function() -- Line 4374
							--[[ Upvalues[1]:
								[1]: GetOwnedRods_upvr (readonly)
							]]
							return GetOwnedRods_upvr:InvokeServer()
						end)
						if pcall_result1_6 and pcall_result2_4 then
							for _, v_23 in ipairs(pcall_result2_4) do
								if type(v_23) == "table" and v_23.rodId == "ROD_"..Parent_upvr_2.Name:gsub(" ROD$", "") then
									ClientState_upvr_2.cachedRodLevel = v_23.level or 1
									print("[FishingRod] ?? Rod level cached on equip:", ClientState_upvr_2.cachedRodLevel)
									return
								end
							end
						end
					end
				end
			end
		end)
		for i_24, v_24 in ipairs(Parent_upvr_2:GetDescendants()) do
			if v_24:IsA("BasePart") and v_24.Name ~= "BOBBER" then
				v_24.CanCollide = false
			end
		end
		if not ClientState_upvr_2.animationInitialized then
			task.spawn(function() -- Line 4400
				--[[ Upvalues[3]:
					[1]: AnimationManager_upvr (copied, readonly)
					[2]: ClientState_upvr_2 (copied, readonly)
					[3]: stopPlayerIdleAnimations_upvr (copied, readonly)
				]]
				AnimationManager_upvr.preload()
				ClientState_upvr_2.animationInitialized = true
				stopPlayerIdleAnimations_upvr()
				AnimationManager_upvr.play("EQUIP_POSE", false, Enum.AnimationPriority.Action, 0.3)
				print("[FishingRod] EQUIP_POSE played (first equip)")
			end)
		else
			stopPlayerIdleAnimations_upvr()
			i_24 = Enum.AnimationPriority.Action
			v_24 = 0.3
			AnimationManager_upvr.play("EQUIP_POSE", false, i_24, v_24)
			print("[FishingRod] EQUIP_POSE played (equip)")
		end
		local Character_19_upvr = LocalPlayer_upvr_2.Character
		if not Character_19_upvr then return end
		local HumanoidRootPart_7_upvr = Character_19_upvr:FindFirstChild("HumanoidRootPart")
		if not HumanoidRootPart_7_upvr then return end
		local var1556_upvw
		local var1557_upvw = 0
		local var1558_upvw = false
		local var1559_upvw = 0
		local var1560_upvw = false
		local var1561_upvw = false
		var1556_upvw = RunService_upvr.Heartbeat:Connect(function() -- Line 4435
			--[[ Upvalues[13]:
				[1]: Character_19_upvr (readonly)
				[2]: var1556_upvw (read and write)
				[3]: HumanoidRootPart_7_upvr (readonly)
				[4]: Parent_upvr_2 (copied, readonly)
				[5]: ClientState_upvr_2 (copied, readonly)
				[6]: var1557_upvw (read and write)
				[7]: var1558_upvw (read and write)
				[8]: var1559_upvw (read and write)
				[9]: var1560_upvw (read and write)
				[10]: createHolsteredRod_upvr (copied, readonly)
				[11]: LocalPlayer_upvr_2 (copied, readonly)
				[12]: var1561_upvw (read and write)
				[13]: removeHolsteredRod_upvr (copied, readonly)
			]]
			-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [2] 3. Error Block 89 start (CF ANALYSIS FAILED)
			local var1562
			if not var1562 then
				-- KONSTANTERROR: [6] 6. Error Block 70 start (CF ANALYSIS FAILED)
				var1562 = var1556_upvw
				if var1562 then
					var1562 = var1556_upvw:Disconnect
					var1562()
					var1562 = nil
					var1556_upvw = var1562
				end
				do
					return
				end
				-- KONSTANTERROR: [6] 6. Error Block 70 end (CF ANALYSIS FAILED)
			end
			var1562 = HumanoidRootPart_7_upvr
			local function INLINED_10() -- Internal function, doesn't exist in bytecode
				var1562 = HumanoidRootPart_7_upvr.Parent
				return var1562
			end
			if not var1562 or not INLINED_10() then
				var1562 = var1556_upvw
				if var1562 then
					var1562 = var1556_upvw:Disconnect
					var1562()
					var1562 = nil
					var1556_upvw = var1562
				end
			else
				var1562 = Parent_upvr_2
				local function INLINED_11() -- Internal function, doesn't exist in bytecode
					var1562 = Parent_upvr_2.Parent
					return var1562
				end
				if not var1562 or not INLINED_11() then
					var1562 = var1556_upvw
					if var1562 then
						var1562 = var1556_upvw:Disconnect
						var1562()
						var1562 = nil
						var1556_upvw = var1562
					end
					return
				end
				if Parent_upvr_2.Parent ~= Character_19_upvr then
					var1562 = false
				else
					var1562 = true
				end
				local var1563
				if ClientState_upvr_2.state ~= "IDLE" and var1562 then return end
				local tick_result1_3 = tick()
				if tick_result1_3 - var1557_upvw < 0.1 then return end
				var1557_upvw = tick_result1_3
				local AssemblyLinearVelocity_2 = HumanoidRootPart_7_upvr.AssemblyLinearVelocity
				var1563 = Vector3.new(AssemblyLinearVelocity_2.X, 0, AssemblyLinearVelocity_2.Z)
				local Magnitude_6 = var1563.Magnitude
				if 0.5 >= Magnitude_6 then
					var1563 = false
				else
					var1563 = true
				end
				if var1563 and not var1558_upvw then
					if var1562 and 0.3 <= tick_result1_3 - var1559_upvw then
						if not Parent_upvr_2 or not Parent_upvr_2.Parent then
							print("[FishingRod] ?? Tool destroyed during auto-unequip check")
							return
						end
						var1558_upvw = true
						var1560_upvw = true
						var1559_upvw = tick_result1_3
						print("[FishingRod] ? Player moving - AUTO UNEQUIP (velocity:", math.floor(Magnitude_6 * 100) / 100, ')')
						createHolsteredRod_upvr()
						Parent_upvr_2.Parent = LocalPlayer_upvr_2.Backpack
					end
				end
				if not var1563 and var1558_upvw and var1560_upvw and not var1561_upvw then
					print("[FishingRod] ?? RE-EQUIP CONDITIONS MET - Velocity:", math.floor(Magnitude_6 * 100) / 100)
					if 0.3 <= tick_result1_3 - var1559_upvw then
						if Parent_upvr_2.Parent == LocalPlayer_upvr_2.Backpack then
							print("[FishingRod] ? Player stopped - TRIGGERING AUTO RE-EQUIP")
							var1561_upvw = true
							var1559_upvw = tick_result1_3
							task.spawn(function() -- Line 4528
								--[[ Upvalues[7]:
									[1]: removeHolsteredRod_upvr (copied, readonly)
									[2]: Parent_upvr_2 (copied, readonly)
									[3]: LocalPlayer_upvr_2 (copied, readonly)
									[4]: Character_19_upvr (copied, readonly)
									[5]: var1558_upvw (copied, read and write)
									[6]: var1560_upvw (copied, read and write)
									[7]: var1561_upvw (copied, read and write)
								]]
								removeHolsteredRod_upvr()
								task.wait(0.05)
								if Parent_upvr_2 then
									if Parent_upvr_2.Parent == LocalPlayer_upvr_2.Backpack then
										Parent_upvr_2.Parent = Character_19_upvr
										print("[FishingRod] ? Auto re-equip completed")
										task.wait(0.1)
										var1558_upvw = false
										var1560_upvw = false
										var1561_upvw = false
										return
									end
								end
								print("[FishingRod] ?? Auto re-equip cancelled - tool moved")
								var1558_upvw = false
								var1560_upvw = false
								var1561_upvw = false
							end)
						else
							print("[FishingRod] ?? Cannot auto re-equip - rod not in backpack")
							var1558_upvw = false
							var1560_upvw = false
						end
					else
						print("[FishingRod] ?? Waiting for debounce:", math.floor(((0.3) - (tick_result1_3 - var1559_upvw)) * 100) / 100, "s remaining")
					end
				end
				if not var1563 and var1558_upvw and not var1560_upvw then
					var1558_upvw = false
					print("[FishingRod] ?? Reset isMoving (no re-equip needed)")
				end
				-- KONSTANTERROR: [2] 3. Error Block 89 end (CF ANALYSIS FAILED)
			end
		end)
		ClientState_upvr_2.autoUnequipConnection = var1556_upvw
	end
end)
Parent_upvr_2.Unequipped:Connect(function() -- Line 4577
	--[[ Upvalues[23]:
		[1]: getToolId_result1_upvr (readonly)
		[2]: cancelClientBiteTimer_upvr (readonly)
		[3]: var931_upvw (read and write)
		[4]: broadcastToolUnequipped_upvr (readonly)
		[5]: var1269_upvw (read and write)
		[6]: var1270_upvw (read and write)
		[7]: ClientState_upvr_2 (readonly)
		[8]: tbl_40_upvr (readonly)
		[9]: var1056_upvr (readonly)
		[10]: setState_upvr (readonly)
		[11]: var1268_upvw (read and write)
		[12]: var976_upvw (read and write)
		[13]: LocalPlayer_upvr_2 (readonly)
		[14]: ReplicatedStorage_upvr_2 (readonly)
		[15]: showUI_upvr (readonly)
		[16]: tbl_32_upvw (read and write)
		[17]: AnimationManager_upvr (readonly)
		[18]: stopAllSounds_upvr (readonly)
		[19]: cleanupUI_upvr (readonly)
		[20]: removeHolsteredRod_upvr (readonly)
		[21]: Parent_upvr_2 (readonly)
		[22]: createHolsteredRod_upvr (readonly)
		[23]: getOrCreateBindable_result1_upvw_7 (read and write)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	print("[Client] ?? Unequipping tool:", getToolId_result1_upvr)
	cancelClientBiteTimer_upvr()
	local var1573
	if var931_upvw then
		var931_upvw:Enable()
	end
	broadcastToolUnequipped_upvr()
	if var1269_upvw then
		function var1573() -- Line 4591
			--[[ Upvalues[1]:
				[1]: var1269_upvw (copied, read and write)
			]]
			var1269_upvw:Disconnect()
		end
		pcall(var1573)
		var1269_upvw = nil
		var1573 = "[Client] ?? StartMeter disconnected"
		print(var1573)
	end
	if var1270_upvw then
		function var1573() -- Line 4596
			--[[ Upvalues[1]:
				[1]: var1270_upvw (copied, read and write)
			]]
			var1270_upvw:Disconnect()
		end
		pcall(var1573)
		var1270_upvw = nil
		var1573 = "[Client] ?? StopMeter disconnected"
		print(var1573)
	end
	var1573 = ClientState_upvr_2
	if var1573.autoUnequipConnection then
		function var1573() -- Line 4603
			--[[ Upvalues[1]:
				[1]: ClientState_upvr_2 (copied, readonly)
			]]
			ClientState_upvr_2.autoUnequipConnection:Disconnect()
		end
		pcall(var1573)
		var1573 = nil
		ClientState_upvr_2.autoUnequipConnection = var1573
		var1573 = "[Client] ?? Auto unequip tracking disconnected"
		print(var1573)
	end
	var1573 = false
	tbl_40_upvr.isActive = var1573
	var1573 = ClientState_upvr_2
	if var1573.state ~= "IDLE" then
		var1573 = ClientState_upvr_2
		if var1573.state ~= "UNEQUIPPED" then
			var1573 = "[FishingRod] Force retract - tool unequipped during fishing"
			print(var1573)
			function var1573() -- Line 4614
				--[[ Upvalues[2]:
					[1]: var1056_upvr (copied, readonly)
					[2]: getToolId_result1_upvr (copied, readonly)
				]]
				var1056_upvr:FireServer(getToolId_result1_upvr)
			end
			pcall(var1573)
		end
	end
	var1573 = "UNEQUIPPED"
	setState_upvr(var1573)
	var1573 = "[Client] ? Events kept persistent for:"
	print(var1573, getToolId_result1_upvr)
	var1573 = false
	ClientState_upvr_2.equipped = var1573
	var1573 = false
	ClientState_upvr_2.meterActive = var1573
	var1573 = false
	ClientState_upvr_2.minigameActive = var1573
	var1268_upvw = false
	var1573 = nil
	ClientState_upvr_2.lastCatchResult = var1573
	var1573 = 0
	ClientState_upvr_2.catchResultTime = var1573
	var1573 = nil
	ClientState_upvr_2.pendingThrowPower = var1573
	var1573 = var976_upvw
	if not var1573 then
		var1573 = "FishingState_"..LocalPlayer_upvr_2.UserId
		var976_upvw = ReplicatedStorage_upvr_2:FindFirstChild(var1573)
		if not var976_upvw then
			var976_upvw = Instance.new("BindableEvent")
			var976_upvw.Name = var1573
			var976_upvw.Parent = ReplicatedStorage_upvr_2
		end
	end
	local var1574 = var976_upvw
	if var1574 then
		var1573 = var1574:Fire
		var1573({
			state = "UNEQUIPPED";
			isActive = false;
			toolId = getToolId_result1_upvr;
		})
	end
	var1573 = false
	showUI_upvr(var1573)
	var1573 = tbl_32_upvw
	var1573 = 0
	if var1573 < #var1573 then
		var1573 = "[FishingRod] Restored"
		print(var1573, #tbl_32_upvw, "idle animations")
		tbl_32_upvw = {}
	end
	var1573 = LocalPlayer_upvr_2
	local Character_43 = var1573.Character
	var1573 = Character_43
	if var1573 then
		var1573 = Character_43:FindFirstChildOfClass("Humanoid")
	end
	if Character_43 then
		local HumanoidRootPart_3 = Character_43:FindFirstChild("HumanoidRootPart")
	end
	if var1573 then
		var1573.WalkSpeed = 16
		if var1573.UseJumpPower then
			var1573.JumpPower = 50
		else
			var1573.JumpHeight = 7.2
		end
		var1573.AutoRotate = true
		var1573.PlatformStand = false
		var1573:SetStateEnabled(Enum.HumanoidStateType.Running, true)
		var1573:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics, true)
		var1573:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
		var1573:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
		var1573:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
		var1573:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
	end
	if HumanoidRootPart_3 and HumanoidRootPart_3.Anchored then
		HumanoidRootPart_3.Anchored = false
		print("[FishingRod] Unanchored HRP on unequip")
	end
	if _G.RefreshSprintSystem then
		task.defer(_G.RefreshSprintSystem)
	end
	AnimationManager_upvr.stopAll(0.2)
	stopAllSounds_upvr()
	cleanupUI_upvr()
	removeHolsteredRod_upvr()
	print("[FishingRod] ?? Cleaned up holstered rod on unequip")
	task.spawn(function() -- Line 4688
		--[[ Upvalues[3]:
			[1]: Parent_upvr_2 (copied, readonly)
			[2]: LocalPlayer_upvr_2 (copied, readonly)
			[3]: createHolsteredRod_upvr (copied, readonly)
		]]
		task.wait(0.15)
		if Parent_upvr_2 and Parent_upvr_2.Parent == LocalPlayer_upvr_2.Backpack then
			createHolsteredRod_upvr()
			print("[FishingRod] ? Created holstered rod (tool in backpack)")
		else
			print("[FishingRod] ?? Skipped holstered rod creation - tool destroyed or moved")
		end
	end)
	local FishingMinigameGUI_5_upvr = LocalPlayer_upvr_2:WaitForChild("PlayerGui"):FindFirstChild("FishingMinigameGUI")
	if FishingMinigameGUI_5_upvr then
		pcall(function() -- Line 4707
			--[[ Upvalues[1]:
				[1]: FishingMinigameGUI_5_upvr (readonly)
			]]
			FishingMinigameGUI_5_upvr:Destroy()
		end)
	end
	stopAllSounds_upvr()
	if getOrCreateBindable_result1_upvw_7 then
		getOrCreateBindable_result1_upvw_7:Fire("idle")
	end
end)
Parent_upvr_2.AncestryChanged:Connect(function(arg1, arg2) -- Line 4719
	--[[ Upvalues[2]:
		[1]: var931_upvw (read and write)
		[2]: LocalPlayer_upvr_2 (readonly)
	]]
	if arg2 == nil then
		print("[FishingRod] ?? AncestryChanged - Tool being destroyed, force-restoring movement!")
		if var931_upvw then
			var931_upvw:Enable()
		end
		local Character_18 = LocalPlayer_upvr_2.Character
		if Character_18 then
			local class_Humanoid_10 = Character_18:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart_6 = Character_18:FindFirstChild("HumanoidRootPart")
			if class_Humanoid_10 then
				class_Humanoid_10.WalkSpeed = 16
				if class_Humanoid_10.UseJumpPower then
					class_Humanoid_10.JumpPower = 50
				else
					class_Humanoid_10.JumpHeight = 7.2
				end
				class_Humanoid_10.AutoRotate = true
				class_Humanoid_10.PlatformStand = false
				class_Humanoid_10:SetStateEnabled(Enum.HumanoidStateType.Running, true)
				class_Humanoid_10:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics, true)
				class_Humanoid_10:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			end
			if HumanoidRootPart_6 then
				if HumanoidRootPart_6.Anchored then
					HumanoidRootPart_6.Anchored = false
				end
			end
		end
		if _G.RefreshSprintSystem then
			task.defer(_G.RefreshSprintSystem)
		end
		print("[FishingRod] ?? Movement force-restored via AncestryChanged safety")
	end
end)
LocalPlayer_upvr_2.CharacterAdded:Connect(function(arg1) -- Line 4772
	--[[ Upvalues[5]:
		[1]: forceRestoreMovement_upvr (readonly)
		[2]: var931_upvw (read and write)
		[3]: LocalPlayer_upvr_2 (readonly)
		[4]: Parent_upvr_2 (readonly)
		[5]: createHolsteredRod_upvr (readonly)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	local var1586
	if arg1:WaitForChild("Humanoid", 5) then
		forceRestoreMovement_upvr()
	elseif var931_upvw then
		var931_upvw:Enable()
	end
	print("[FishingRod] Controls FULLY restored on CharacterAdded (respawn fix)")
	var1586 = "PlayerGui"
	local SOME_22 = LocalPlayer_upvr_2:FindFirstChild(var1586)
	if SOME_22 then
		local VignetteEffect_2 = SOME_22:FindFirstChild("VignetteEffect")
		if VignetteEffect_2 then
			var1586 = VignetteEffect_2:Destroy
			var1586()
		end
		var1586 = SOME_22:FindFirstChild("FishingMinigameGUI")
		if var1586 then
			var1586:Destroy()
		end
	end
	var1586 = workspace
	local CurrentCamera = var1586.CurrentCamera
	if CurrentCamera then
		var1586 = CurrentCamera:FindFirstChild("MinigameColor")
		if var1586 then
			var1586:Destroy()
		end
		local MinigameBlur_2 = CurrentCamera:FindFirstChild("MinigameBlur")
		if MinigameBlur_2 then
			MinigameBlur_2:Destroy()
		end
	end
	var1586 = print
	var1586("[FishingRod] Cleaned up orphaned effects on CharacterAdded")
	var1586 = arg1:WaitForChild
	var1586("HumanoidRootPart")
	var1586 = task.wait
	var1586(0.5)
	if Parent_upvr_2.Parent ~= LocalPlayer_upvr_2.Backpack then
		var1586 = false
	else
		var1586 = true
	end
	if Parent_upvr_2.Parent ~= arg1 then
	else
	end
	if var1586 and not true then
		createHolsteredRod_upvr()
		print("[FishingRod] Character spawned with tool in backpack - created holstered rod")
	end
end)
task.spawn(function() -- Line 4819
	--[[ Upvalues[3]:
		[1]: LocalPlayer_upvr_2 (readonly)
		[2]: Parent_upvr_2 (readonly)
		[3]: createHolsteredRod_upvr (readonly)
	]]
	-- KONSTANTERROR: [67] 50. Error Block 15 start (CF ANALYSIS FAILED)
	task.wait(0.05)
	createHolsteredRod_upvr()
	print("[FishingRod] Initial check - tool in backpack, created holstered rod")
	-- KONSTANTERROR: [67] 50. Error Block 15 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [0] 1. Error Block 26 start (CF ANALYSIS FAILED)
	-- KONSTANTWARNING: Failed to evaluate expression, replaced with nil [76.0]
	if nil then
		-- KONSTANTERROR: Expression was reused, decompilation is incorrect
		-- KONSTANTWARNING: Failed to evaluate expression, replaced with nil [76.65666]
		if nil == print("[FishingRod] Initial check - tool in backpack, created holstered rod") then
			-- KONSTANTERROR: Expression was reused, decompilation is incorrect
			if nil then
				-- KONSTANTWARNING: Failed to evaluate expression, replaced with nil [76.7]
				if not nil then
					-- KONSTANTERROR: Expression was reused, decompilation is incorrect (x3)
					if nil or nil or nil then
					end
					-- KONSTANTERROR: Expression was reused, decompilation is incorrect
					-- KONSTANTWARNING: Failed to evaluate expression, replaced with nil [76.3]
					-- KONSTANTWARNING: Failed to evaluate expression, replaced with nil [76.4]
					-- KONSTANTWARNING: GOTO [28] #21
				end
				-- KONSTANTWARNING: GOTO [38] #29
			end
			-- KONSTANTWARNING: GOTO [67] #50
		end
		-- KONSTANTWARNING: GOTO [77] #58
	end
	-- KONSTANTERROR: [0] 1. Error Block 26 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [77] 58. Error Block 16 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [77] 58. Error Block 16 end (CF ANALYSIS FAILED)
end)
Parent_upvr_2.AncestryChanged:Connect(function(arg1, arg2) -- Line 4851
	--[[ Upvalues[4]:
		[1]: removeHolsteredRod_upvr (readonly)
		[2]: tbl_40_upvr (readonly)
		[3]: cleanupUI_upvr (readonly)
		[4]: AnimationManager_upvr (readonly)
	]]
	if not arg2 then
		print("[FishingRod] ?? Tool destroyed - emergency cleanup")
		removeHolsteredRod_upvr()
		tbl_40_upvr.isActive = false
		cleanupUI_upvr()
		AnimationManager_upvr.stopAll(0.1)
		print("[FishingRod] ? Emergency cleanup complete")
	end
end)
LocalPlayer_upvr_2.CharacterRemoving:Connect(function() -- Line 4873
	--[[ Upvalues[9]:
		[1]: removeHolsteredRod_upvr (readonly)
		[2]: ClientState_upvr_2 (readonly)
		[3]: var1056_upvr (readonly)
		[4]: getToolId_result1_upvr (readonly)
		[5]: var976_upvw (read and write)
		[6]: LocalPlayer_upvr_2 (readonly)
		[7]: ReplicatedStorage_upvr_2 (readonly)
		[8]: cleanupUI_upvr (readonly)
		[9]: AnimationManager_upvr (readonly)
	]]
	print("[Client] ?? Character removing - state cleanup only")
	removeHolsteredRod_upvr()
	if ClientState_upvr_2.state ~= "IDLE" and ClientState_upvr_2.state ~= "UNEQUIPPED" then
		print("[FishingRod] Force retract - character removing")
		pcall(function() -- Line 4882
			--[[ Upvalues[2]:
				[1]: var1056_upvr (copied, readonly)
				[2]: getToolId_result1_upvr (copied, readonly)
			]]
			var1056_upvr:FireServer(getToolId_result1_upvr)
		end)
	end
	if not var976_upvw then
		local var1595 = "FishingState_"..LocalPlayer_upvr_2.UserId
		var976_upvw = ReplicatedStorage_upvr_2:FindFirstChild(var1595)
		if not var976_upvw then
			var976_upvw = Instance.new("BindableEvent")
			var976_upvw.Name = var1595
			var976_upvw.Parent = ReplicatedStorage_upvr_2
		end
	end
	local var1596 = var976_upvw
	if var1596 then
		var1596:Fire({
			state = "UNEQUIPPED";
			isActive = false;
			toolId = getToolId_result1_upvr;
		})
	end
	if ClientState_upvr_2.autoUnequipConnection then
		pcall(function() -- Line 4890
			--[[ Upvalues[1]:
				[1]: ClientState_upvr_2 (copied, readonly)
			]]
			ClientState_upvr_2.autoUnequipConnection:Disconnect()
		end)
		ClientState_upvr_2.autoUnequipConnection = nil
		print("[Client] ?? Auto unequip tracking disconnected on respawn")
	end
	removeHolsteredRod_upvr()
	cleanupUI_upvr()
	ClientState_upvr_2.state = "UNEQUIPPED"
	ClientState_upvr_2.equipped = false
	ClientState_upvr_2.meterActive = false
	ClientState_upvr_2.minigameActive = false
	ClientState_upvr_2.animationInitialized = false
	ClientState_upvr_2.autoUnequipConnection = nil
	AnimationManager_upvr.preloaded = false
	AnimationManager_upvr.transitionLock = false
	print("[Client] ? Client state reset")
	print("[Client] ? Events kept persistent for fast re-equip after respawn")
end)
game:GetService("Players").PlayerRemoving:Connect(function(arg1) -- Line 4919
	--[[ Upvalues[3]:
		[1]: LocalPlayer_upvr_2 (readonly)
		[2]: ReplicatedStorage_upvr_2 (readonly)
		[3]: var976_upvw (read and write)
	]]
	if arg1 ~= LocalPlayer_upvr_2 then
	else
		print("[Client] ?? Player leaving game - destroying events")
		for _, v_25_upvr in ipairs(ReplicatedStorage_upvr_2:GetChildren()) do
			if v_25_upvr.Name:match("^FishingRod_"..LocalPlayer_upvr_2.UserId) and v_25_upvr:IsA("BindableEvent") then
				print("[Client] ??? Deleting:", v_25_upvr.Name)
				pcall(function() -- Line 4928
					--[[ Upvalues[1]:
						[1]: v_25_upvr (readonly)
					]]
					v_25_upvr:Destroy()
				end)
			end
		end
		if var976_upvw then
			pcall(function() -- Line 4934
				--[[ Upvalues[1]:
					[1]: var976_upvw (copied, read and write)
				]]
				var976_upvw:Destroy()
			end)
			var976_upvw = nil
		end
		print("[Client] ? Full cleanup on player leave")
	end
end)
task.spawn(function() -- Line 4942
	--[[ Upvalues[5]:
		[1]: ReplicatedStorage_upvr_2 (readonly)
		[2]: Parent_upvr_2 (readonly)
		[3]: LocalPlayer_upvr_2 (readonly)
		[4]: applySkinToEquippedRod_upvr (readonly)
		[5]: createHolsteredRod_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
	local RodSkin_4 = ReplicatedStorage_upvr_2:WaitForChild("RodSkin", 10)
	-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [7] 7. Error Block 2 start (CF ANALYSIS FAILED)
	warn("[FishingRod] RodSkin folder not found - skin update listener disabled")
	do
		return
	end
	-- KONSTANTERROR: [7] 7. Error Block 2 end (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [12] 11. Error Block 3 start (CF ANALYSIS FAILED)
	-- KONSTANTERROR: [12] 11. Error Block 3 end (CF ANALYSIS FAILED)
end)
print("[SimpleFishingRod] ? MULTI-TOOL FIXED - Fully Isolated + Responsive + Synced + Bobber System")
task.defer(function() -- Line 5025
	--[[ Upvalues[2]:
		[1]: var931_upvw (read and write)
		[2]: LocalPlayer_upvr_2 (readonly)
	]]
	if var931_upvw then
		var931_upvw:Enable()
	end
	local Character_14 = LocalPlayer_upvr_2.Character
	if Character_14 then
		local class_Humanoid_9 = Character_14:FindFirstChildOfClass("Humanoid")
		local HumanoidRootPart_10 = Character_14:FindFirstChild("HumanoidRootPart")
		print("[FishingRod] ========== STARTUP MOVEMENT CHECK ==========")
		if class_Humanoid_9 then
			print("[FishingRod]   WalkSpeed:", class_Humanoid_9.WalkSpeed)
			print("[FishingRod]   AutoRotate:", class_Humanoid_9.AutoRotate)
			print("[FishingRod]   PlatformStand:", class_Humanoid_9.PlatformStand)
			print("[FishingRod]   Running enabled:", class_Humanoid_9:GetStateEnabled(Enum.HumanoidStateType.Running))
		end
		if HumanoidRootPart_10 then
			print("[FishingRod]   HRP Anchored:", HumanoidRootPart_10.Anchored)
		end
		if class_Humanoid_9 then
			class_Humanoid_9.WalkSpeed = 16
			if class_Humanoid_9.UseJumpPower then
				class_Humanoid_9.JumpPower = 50
			else
				class_Humanoid_9.JumpHeight = 7.2
			end
			class_Humanoid_9.AutoRotate = true
			class_Humanoid_9.PlatformStand = false
			class_Humanoid_9:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			class_Humanoid_9:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics, true)
			class_Humanoid_9:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			class_Humanoid_9:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
			class_Humanoid_9:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
			class_Humanoid_9:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			print("[FishingRod] ✅ STARTUP: All humanoid properties restored")
		end
		if HumanoidRootPart_10 and HumanoidRootPart_10.Anchored then
			HumanoidRootPart_10.Anchored = false
			print("[FishingRod] ✅ STARTUP: HRP unanchored!")
		end
	end
	if _G.RefreshSprintSystem then
		task.defer(_G.RefreshSprintSystem)
	end
	print("[FishingRod] 🎮 STARTUP: Safety movement restore completed")
	print("[FishingRod] ==============================================")
	task.delay(1, function() -- Line 5086
		--[[ Upvalues[2]:
			[1]: LocalPlayer_upvr_2 (copied, readonly)
			[2]: var931_upvw (copied, read and write)
		]]
		-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
		local Character_13 = LocalPlayer_upvr_2.Character
		-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [4] 4. Error Block 2 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [4] 4. Error Block 2 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [115] 82. Error Block 17 start (CF ANALYSIS FAILED)
		print("[FishingRod] ==========================================")
		-- KONSTANTERROR: [115] 82. Error Block 17 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [119] 85. Error Block 18 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [119] 85. Error Block 18 end (CF ANALYSIS FAILED)
	end)
end)
--------------------
