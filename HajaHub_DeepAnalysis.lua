-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2026-01-29 22:04:46
-- Luau version 6, Types version 3
-- Time taken: 0.805726 seconds

-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
print("?? [SimpleFishingRodClient] VERSION: V4-OPTIMIZED loaded!")
local Players_upvr_2 = game:GetService("Players")
local UserInputService_upvr_2 = game:GetService("UserInputService")
local ReplicatedStorage_upvr_2 = game:GetService("ReplicatedStorage")
local RunService_upvr = game:GetService("RunService")
local TweenService_upvr_2 = game:GetService("TweenService")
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
		local Humanoid_9 = Character_35:FindFirstChild("Humanoid")
		local HumanoidRootPart_3 = Character_35:FindFirstChild("HumanoidRootPart")
		if Humanoid_9 then
			Humanoid_9.WalkSpeed = 16
			if Humanoid_9.UseJumpPower then
				Humanoid_9.JumpPower = 50
			else
				Humanoid_9.JumpHeight = 7.2
			end
			Humanoid_9.AutoRotate = true
			Humanoid_9.PlatformStand = false
			Humanoid_9:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid_9:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics, true)
			Humanoid_9:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid_9:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
			Humanoid_9:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
			Humanoid_9:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
		end
		if HumanoidRootPart_3 and HumanoidRootPart_3.Anchored then
			HumanoidRootPart_3.Anchored = false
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
local tbl_32_upvr = {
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
			local class_Humanoid_4 = Character_39:FindFirstChildOfClass("Humanoid")
			if class_Humanoid_4 then
				if class_Humanoid_4.WalkSpeed == 0 then
					class_Humanoid_4.WalkSpeed = 16
					if class_Humanoid_4.UseJumpPower then
						class_Humanoid_4.JumpPower = 50
					else
						class_Humanoid_4.JumpHeight = 7.2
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
		local tbl_71 = {}
		tbl_71.state = arg1
		tbl_71.isActive = arg2
		tbl_71.toolId = getToolId_result1_upvr
		var986:Fire(tbl_71)
	end
end
print("[FishingRod Client] Tool ID:", getToolId_result1_upvr)
print("[FishingRod Client] Unique Prefix:", var961_upvr)
tbl_32_upvr.ClientState = {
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
local ClientState_upvr_2 = tbl_32_upvr.ClientState
local var990_upvw = false
local var992_upvw = false
task.spawn(function() -- Line 477
	--[[ Upvalues[3]:
		[1]: ReplicatedStorage_upvr_2 (readonly)
		[2]: var990_upvw (read and write)
		[3]: var992_upvw (read and write)
	]]
	local pcall_result1_16, pcall_result2_2 = pcall(function() -- Line 478
		--[[ Upvalues[3]:
			[1]: ReplicatedStorage_upvr_2 (copied, readonly)
			[2]: var990_upvw (copied, read and write)
			[3]: var992_upvw (copied, read and write)
		]]
		local FishUI_2 = ReplicatedStorage_upvr_2:WaitForChild("FishUI", 10)
		if not FishUI_2 then
			warn("[FishingRod] FishUI not found - Sell UI integration unavailable")
		else
			local Bridge_2 = FishUI_2:WaitForChild("Bridge", 5)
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
	if not pcall_result1_16 then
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
	local tbl_73 = {}
	var1003 = true
	tbl_73.CHARGING = var1003
	var1003 = true
	tbl_73.THROWING = var1003
	var1003 = true
	tbl_73.WAITING = var1003
	var1003 = true
	tbl_73.MINIGAME = var1003
	var1003 = true
	tbl_73.REELING = var1003
	if tbl_73[arg1] ~= true then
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
		local tbl_55 = {}
		tbl_55.state = arg1
		tbl_55.isActive = var1003
		tbl_55.toolId = getToolId_result1_upvr
		var1007:Fire(tbl_55)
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
	local TouchEnabled_2 = UserInputService_upvr_2.TouchEnabled
	if TouchEnabled_2 and not UserInputService_upvr_2.KeyboardEnabled then
		return true
	end
	local ViewportSize_9 = workspace.CurrentCamera.ViewportSize
	if TouchEnabled_2 and (ViewportSize_9.X < 800 or ViewportSize_9.Y < 600) then
		return true
	end
	return false
end
local TouchEnabled = UserInputService_upvr_2.TouchEnabled
if TouchEnabled and not UserInputService_upvr_2.KeyboardEnabled then
	-- KONSTANTWARNING: GOTO [325] #248
end
local var1022_upvr
local ViewportSize_8 = workspace.CurrentCamera.ViewportSize
if TouchEnabled and (ViewportSize_8.X < 800 or ViewportSize_8.Y < 600) then
	var1022_upvr = true
else
	var1022_upvr = false
end
local tbl_68_upvr = {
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
local tbl_67_upvr = {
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
	local ViewportSize_10 = workspace.CurrentCamera.ViewportSize
end
local clamped_5_upvr = math.clamp(math.min(ViewportSize_10.X, ViewportSize_10.Y) / 550, 0.75, 1.25)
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
local getOrCreateBindable_upvr_result1_upvw = getOrCreateBindable_upvr("StopMeter")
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
	local RemoteEvent_5 = Instance.new("RemoteEvent")
	RemoteEvent_5.Name = "Fishing_RemoteReset"
	RemoteEvent_5.Parent = ReplicatedStorage_upvr_2
	warn("[FishingRod Client] Created missing remote:", "Fishing_RemoteReset")
end
if not ReplicatedStorage_upvr_2:FindFirstChild("Fishing_RemoteParked") then
	local RemoteEvent_7 = Instance.new("RemoteEvent")
	RemoteEvent_7.Name = "Fishing_RemoteParked"
	RemoteEvent_7.Parent = ReplicatedStorage_upvr_2
	warn("[FishingRod Client] Created missing remote:", "Fishing_RemoteParked")
end
local Fishing_2 = ReplicatedStorage_upvr_2:WaitForChild("Fishing", 10)
if not Fishing_2 then
	error("[FishingRod Client] CRITICAL: Fishing folder not found - cannot continue!")
end
local ToClient_2 = Fishing_2:WaitForChild("ToClient", 10)
local ToServer_8 = Fishing_2:WaitForChild("ToServer", 10)
if not ToClient_2 then
	error("[FishingRod Client] CRITICAL: ToClient folder not found - cannot continue!")
end
if not ToServer_8 then
	error("[FishingRod Client] CRITICAL: ToServer folder not found - cannot continue!")
end
local StartBite = ToClient_2:WaitForChild("StartBite", 10)
local ThrowRejected_2 = ToClient_2:WaitForChild("ThrowRejected", 10)
local CancelPendingBite_upvr = ToServer_8:WaitForChild("CancelPendingBite", 10)
local ReelFinished_upvr_2 = ToServer_8:WaitForChild("ReelFinished", 10)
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
	local RemoteEvent_6 = Instance.new("RemoteEvent")
	RemoteEvent_6.Name = "GroundHit"
	RemoteEvent_6.Parent = ToClient_2
	warn("[FishingRod Client] Created missing GroundHit event")
end
RemoteEvent_6.OnClientEvent:Connect(function(arg1) -- Line 829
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
				local Character_7 = LocalPlayer_upvr_2.Character
				if not Character_7 then return end
				local ipairs_result1_25, ipairs_result2_3, ipairs_result3_21 = ipairs(Character_7:GetChildren())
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
	local ToServer_2 = RodShop:FindFirstChild("ToServer")
	if ToServer_2 then
		var1077_upvw = ToServer_2:FindFirstChild("CreateHolsteredRod")
		var1078_upvw = ToServer_2:FindFirstChild("RemoveHolsteredRod")
		if var1077_upvw and var1078_upvw then
			print("[FishingRod Client] ?? Server-side holstered rod remotes found")
		end
	end
end
local RodSkin_5 = ReplicatedStorage_upvr_2:FindFirstChild("RodSkin")
if RodSkin_5 then
	local ToClient_3 = RodSkin_5:FindFirstChild("ToClient")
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
				local Character_28 = LocalPlayer_upvr_2.Character
				if Character_28 then
					local class_Humanoid_12 = Character_28:FindFirstChildOfClass("Humanoid")
					if class_Humanoid_12 then
						class_Humanoid_12.WalkSpeed = 16
						if class_Humanoid_12.UseJumpPower then
							class_Humanoid_12.JumpPower = 50
						else
							class_Humanoid_12.JumpHeight = 7.2
						end
						print("[FishingRod Client] ?? Movement restored via server signal")
					end
				end
			end)
			print("[FishingRod Client] ? RestoreMovement listener registered")
		end
	end
end
tbl_32_upvr.AnimationManager = {}
local AnimationManager_upvr = tbl_32_upvr.AnimationManager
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
		local class_Humanoid_3 = Character_40:FindFirstChildOfClass("Humanoid")
		if not class_Humanoid_3 then return end
		local class_Animator_5_upvr = class_Humanoid_3:FindFirstChildOfClass("Animator")
		if not class_Animator_5_upvr then return end
		for _, v_9 in pairs(AnimationManager_upvr.ids) do
			local Animation_upvr = Instance.new("Animation")
			Animation_upvr.AnimationId = v_9
			pcall(function() -- Line 979
				--[[ Upvalues[2]:
					[1]: class_Animator_5_upvr (readonly)
					[2]: Animation_upvr (readonly)
				]]
				local any_LoadAnimation_result1_2 = class_Animator_5_upvr:LoadAnimation(Animation_upvr)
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
	local class_Humanoid_7 = Character_38:FindFirstChildOfClass("Humanoid")
	if not class_Humanoid_7 then
		AnimationManager_upvr.transitionLock = false
		return nil
	end
	local class_Animator_2_upvr = class_Humanoid_7:FindFirstChildOfClass("Animator")
	if not class_Animator_2_upvr then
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
			[3]: class_Animator_2_upvr (readonly)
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
		local any_LoadAnimation_result1 = class_Animator_2_upvr:LoadAnimation(Animation_2)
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
	local tbl_59_upvr = {}
	task.delay((arg1 or 0.3) + 0.1, function() -- Line 1102
		--[[ Upvalues[1]:
			[1]: tbl_59_upvr (readonly)
		]]
		for _, v_4_upvr in ipairs(tbl_59_upvr) do
			pcall(function() -- Line 1104
				--[[ Upvalues[1]:
					[1]: v_4_upvr (readonly)
				]]
				v_4_upvr:Destroy()
			end)
		end
	end)
end
local tbl_48_upvr = {
	MINIGAME_START = "rbxassetid://112483945212843";
	MINIGAME_LOOP = "rbxassetid://112385654874940";
	FAIL_AFTER_MG = "rbxassetid://136120281824734";
	CAST_RELEASE = "rbxassetid://118343461058079";
	SUCCESS_LANDED = "rbxassetid://127236290342006";
	SUCCESS_CELEBRATION = "rbxassetid://103663988568936";
}
local tbl_64_upvr = {}
local var1139_upvw = false
local SoundService_upvr_2 = game:GetService("SoundService")
local function ensureSFX_upvr() -- Line 1122, Named "ensureSFX"
	--[[ Upvalues[6]:
		[1]: var1139_upvw (read and write)
		[2]: LocalPlayer_upvr_2 (readonly)
		[3]: getToolId_result1_upvr (readonly)
		[4]: SoundService_upvr_2 (readonly)
		[5]: tbl_64_upvr (readonly)
		[6]: tbl_48_upvr (readonly)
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
				[2]: tbl_64_upvr (copied, readonly)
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
			tbl_64_upvr[arg1] = SOME_24
		end
		local MINIGAME_START = SOME_25_upvr:FindFirstChild("MINIGAME_START")
		if not MINIGAME_START then
			MINIGAME_START = Instance.new("Sound")
		end
		MINIGAME_START.Name = "MINIGAME_START"
		MINIGAME_START.SoundId = tbl_48_upvr.MINIGAME_START
		MINIGAME_START.Looped = false
		MINIGAME_START.Volume = 0.2
		MINIGAME_START.Parent = SOME_25_upvr
		tbl_64_upvr.MINIGAME_START = MINIGAME_START
		local MINIGAME_LOOP_2 = SOME_25_upvr:FindFirstChild("MINIGAME_LOOP")
		if not MINIGAME_LOOP_2 then
			MINIGAME_LOOP_2 = Instance.new("Sound")
		end
		MINIGAME_LOOP_2.Name = "MINIGAME_LOOP"
		MINIGAME_LOOP_2.SoundId = tbl_48_upvr.MINIGAME_LOOP
		MINIGAME_LOOP_2.Looped = true
		MINIGAME_LOOP_2.Volume = 0.2
		MINIGAME_LOOP_2.Parent = SOME_25_upvr
		tbl_64_upvr.MINIGAME_LOOP = MINIGAME_LOOP_2
		local FAIL_AFTER_MG = SOME_25_upvr:FindFirstChild("FAIL_AFTER_MG")
		if not FAIL_AFTER_MG then
			FAIL_AFTER_MG = Instance.new("Sound")
		end
		FAIL_AFTER_MG.Name = "FAIL_AFTER_MG"
		FAIL_AFTER_MG.SoundId = tbl_48_upvr.FAIL_AFTER_MG
		FAIL_AFTER_MG.Looped = false
		FAIL_AFTER_MG.Volume = 0.2
		FAIL_AFTER_MG.Parent = SOME_25_upvr
		tbl_64_upvr.FAIL_AFTER_MG = FAIL_AFTER_MG
		local CAST_RELEASE_2 = SOME_25_upvr:FindFirstChild("CAST_RELEASE")
		if not CAST_RELEASE_2 then
			CAST_RELEASE_2 = Instance.new("Sound")
		end
		CAST_RELEASE_2.Name = "CAST_RELEASE"
		CAST_RELEASE_2.SoundId = tbl_48_upvr.CAST_RELEASE
		CAST_RELEASE_2.Looped = false
		CAST_RELEASE_2.Volume = 0.2
		CAST_RELEASE_2.Parent = SOME_25_upvr
		tbl_64_upvr.CAST_RELEASE = CAST_RELEASE_2
		local SUCCESS_LANDED_2 = SOME_25_upvr:FindFirstChild("SUCCESS_LANDED")
		if not SUCCESS_LANDED_2 then
			SUCCESS_LANDED_2 = Instance.new("Sound")
		end
		SUCCESS_LANDED_2.Name = "SUCCESS_LANDED"
		SUCCESS_LANDED_2.SoundId = tbl_48_upvr.SUCCESS_LANDED
		SUCCESS_LANDED_2.Looped = false
		SUCCESS_LANDED_2.Volume = 0.2
		SUCCESS_LANDED_2.Parent = SOME_25_upvr
		tbl_64_upvr.SUCCESS_LANDED = SUCCESS_LANDED_2
		local SUCCESS_CELEBRATION = SOME_25_upvr:FindFirstChild("SUCCESS_CELEBRATION")
		if not SUCCESS_CELEBRATION then
			SUCCESS_CELEBRATION = Instance.new("Sound")
		end
		SUCCESS_CELEBRATION.Name = "SUCCESS_CELEBRATION"
		SUCCESS_CELEBRATION.SoundId = tbl_48_upvr.SUCCESS_CELEBRATION
		SUCCESS_CELEBRATION.Looped = false
		SUCCESS_CELEBRATION.Volume = 0.2
		SUCCESS_CELEBRATION.Parent = SOME_25_upvr
		tbl_64_upvr.SUCCESS_CELEBRATION = SUCCESS_CELEBRATION
		var1139_upvw = true
	end
end
local function stopAllSounds_upvr() -- Line 1150, Named "stopAllSounds"
	--[[ Upvalues[2]:
		[1]: var1139_upvw (read and write)
		[2]: tbl_64_upvr (readonly)
	]]
	if not var1139_upvw then
	else
		for _, v_10 in pairs(tbl_64_upvr) do
			if v_10 and v_10:IsA("Sound") and v_10.IsPlaying then
				v_10:Stop()
			end
		end
	end
end
tbl_32_upvr.ui = {
	gui = nil;
	fill = nil;
	root = nil;
	glowFrame = nil;
	uiBuilt = false;
	uiTweens = {};
}
local function _() -- Line 1171, Named "getUI"
	--[[ Upvalues[1]:
		[1]: tbl_32_upvr (readonly)
	]]
	return tbl_32_upvr.ui
end
local function cleanupUI_upvr() -- Line 1175, Named "cleanupUI"
	--[[ Upvalues[3]:
		[1]: getToolId_result1_upvr (readonly)
		[2]: tbl_32_upvr (readonly)
		[3]: LocalPlayer_upvr_2 (readonly)
	]]
	print("[Client] ??? Cleaning UI for tool:", getToolId_result1_upvr)
	local ui_3_upvr = tbl_32_upvr.ui
	for i_5, v_5_upvr in ipairs(ui_3_upvr.uiTweens) do
		if v_5_upvr then
			pcall(function() -- Line 1183
				--[[ Upvalues[1]:
					[1]: v_5_upvr (readonly)
				]]
				v_5_upvr:Cancel()
				v_5_upvr:Destroy()
			end)
			ui_3_upvr.uiTweens[i_5] = nil
		end
	end
	ui_3_upvr.uiTweens = {}
	table.clear(ui_3_upvr.uiTweens)
	if ui_3_upvr.gui and ui_3_upvr.gui.Parent then
		pcall(function() -- Line 1197
			--[[ Upvalues[1]:
				[1]: ui_3_upvr (readonly)
			]]
			ui_3_upvr.gui:Destroy()
		end)
		ui_3_upvr.gui = nil
		ui_3_upvr.fill = nil
		ui_3_upvr.root = nil
		ui_3_upvr.glowFrame = nil
		ui_3_upvr.uiBuilt = false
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
	if 0 < #ui_3_upvr.uiTweens then
		i_6 = ui_3_upvr.uiTweens
		i_6 = "active tweens"
		print("[Client] Cleared", #i_6, i_6)
	end
end
local function buildUI_upvr() -- Line 1221, Named "buildUI"
	--[[ Upvalues[11]:
		[1]: cleanupUI_upvr (readonly)
		[2]: tbl_32_upvr (readonly)
		[3]: tbl_68_upvr (readonly)
		[4]: const_string_2_upvr (readonly)
		[5]: LocalPlayer_upvr_2 (readonly)
		[6]: getToolId_result1_upvr (readonly)
		[7]: tbl_67_upvr (readonly)
		[8]: tbl_31_upvr (readonly)
		[9]: setupResponsiveScale_upvr (readonly)
		[10]: var1022_upvr (readonly)
		[11]: TweenService_upvr_2 (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 104 start (CF ANALYSIS FAILED)
	cleanupUI_upvr()
	local ui_5 = tbl_32_upvr.ui
	local var1171 = tbl_68_upvr.POWER_METER[const_string_2_upvr]
	ui_5.gui = Instance.new("ScreenGui")
	ui_5.gui.Name = "FishingRod_UI_"..LocalPlayer_upvr_2.UserId..'_'..getToolId_result1_upvr
	ui_5.gui.ResetOnSpawn = false
	ui_5.gui.IgnoreGuiInset = true
	ui_5.gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ui_5.gui.Parent = LocalPlayer_upvr_2:WaitForChild("PlayerGui")
	ui_5.root = Instance.new("Frame")
	ui_5.root.Name = "Root"
	ui_5.root.Parent = ui_5.gui
	ui_5.root.AnchorPoint = Vector2.new(0.5, 1)
	ui_5.root.Position = UDim2.new(0.5, 0, 1, tbl_67_upvr.POWER_METER_BOTTOM)
	local height = var1171.height
	ui_5.root.Size = UDim2.fromOffset(var1171.width, height)
	ui_5.root.BackgroundColor3 = tbl_31_upvr.DARK_BLUE
	ui_5.root.BackgroundTransparency = 0.3
	ui_5.root.BorderSizePixel = 0
	ui_5.root.ZIndex = 1
	setupResponsiveScale_upvr(ui_5.root)
	if var1022_upvr then
		height = 16
	else
		height = 10
	end
	Instance.new("UICorner", ui_5.root).CornerRadius = UDim.new(0, height)
	local Frame_2 = Instance.new("Frame")
	Frame_2.Name = "BlurOverlay"
	Frame_2.Size = UDim2.new(1, 0, 1, 0)
	Frame_2.BackgroundColor3 = tbl_31_upvr.MEDIUM_BLUE
	Frame_2.BackgroundTransparency = 0.9
	Frame_2.BorderSizePixel = 0
	Frame_2.ZIndex = 1
	Frame_2.Parent = ui_5.root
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
		[1]: tbl_32_upvr (readonly)
		[2]: buildUI_upvr (readonly)
		[3]: TweenService_upvr_2 (readonly)
		[4]: tbl_67_upvr (readonly)
		[5]: ClientState_upvr_2 (readonly)
	]]
	local ui_upvr_3 = tbl_32_upvr.ui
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
			local any_Create_result1_2 = TweenService_upvr_2:Create(ui_upvr_3.root, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
				Position = UDim2.new(0.5, 0, 1, tbl_67_upvr.POWER_METER_BOTTOM);
				BackgroundTransparency = 0.3;
			})
			table.insert(ui_upvr_3.uiTweens, any_Create_result1_2)
			any_Create_result1_2:Play()
			ClientState_upvr_2.uiVisible = true
			return
		end
		local any_Create_result1 = TweenService_upvr_2:Create(ui_upvr_3.root, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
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
		[2]: tbl_32_upvr (readonly)
		[3]: TweenService_upvr_2 (readonly)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	ClientState_upvr_2.meter = math.clamp(arg1, 0, 1)
	local ui_2 = tbl_32_upvr.ui
	local var1181
	if not ui_2.fill then
	else
		local any_Create_result1_10 = TweenService_upvr_2:Create(ui_2.fill, TweenInfo.new(0.08, Enum.EasingStyle.Sine), {
			Size = UDim2.new(ClientState_upvr_2.meter, 0, 1, 0);
		})
		var1181 = table.insert
		var1181(ui_2.uiTweens, any_Create_result1_10)
		var1181 = any_Create_result1_10:Play
		var1181()
		var1181 = nil
		if ClientState_upvr_2.meter < 0.3 then
			var1181 = Color3.fromRGB(244, 67, 54)
		elseif ClientState_upvr_2.meter < 0.7 then
			var1181 = Color3.fromRGB(255, 193, 7)
		else
			var1181 = Color3.fromRGB(76, 175, 80)
		end
		local any_Create_result1_5 = TweenService_upvr_2:Create(ui_2.fill, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
			BackgroundColor3 = var1181;
			BackgroundTransparency = 0.1;
		})
		table.insert(ui_2.uiTweens, any_Create_result1_5)
		any_Create_result1_5:Play()
		local Shimmer_2 = ui_2.fill:FindFirstChild("Shimmer")
		if Shimmer_2 and 0.1 < ClientState_upvr_2.meter then
			Shimmer_2.Position = UDim2.new(-0.3, 0, 0, 0)
			local any_Create_result1_4 = TweenService_upvr_2:Create(Shimmer_2, TweenInfo.new(0.8, Enum.EasingStyle.Linear), {
				Position = UDim2.new(1.1, 0, 0, 0);
			})
			table.insert(ui_2.uiTweens, any_Create_result1_4)
			any_Create_result1_4:Play()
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
local tbl_42_upvr = {}
local Debris_upvr = game:GetService("Debris")
local function showCatchJump_upvr(arg1, arg2) -- Line 1531, Named "showCatchJump"
	--[[ Upvalues[7]:
		[1]: LocalPlayer_upvr_2 (readonly)
		[2]: tbl_42_upvr (readonly)
		[3]: getToolId_result1_upvr (readonly)
		[4]: ReplicatedStorage_upvr_2 (readonly)
		[5]: Debris_upvr (readonly)
		[6]: TweenService_upvr_2 (readonly)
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
	if tick_result1 - (tbl_42_upvr[CatcherUserId_2] or 0) < 1.5 then
		warn("[FishingRod] Animation for", var1200, "too soon, ignoring")
	else
		tbl_42_upvr[CatcherUserId_2] = tick_result1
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
		local SOME_21_upvr = workspace:FindFirstChild(var1204)
		if SOME_21_upvr then
			pcall(function() -- Line 1565
				--[[ Upvalues[1]:
					[1]: SOME_21_upvr (readonly)
				]]
				SOME_21_upvr:Destroy()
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
			local Character_34 = LocalPlayer_upvr_2.Character
			if Character_34 then
				Character_34 = LocalPlayer_upvr_2.Character:FindFirstChild("HumanoidRootPart")
			end
			if not Character_34 then
				Debris_upvr:AddItem(var1209_upvw, 3)
				return
			end
			local _ = Character_34.Position
			local _ = Character_34.CFrame.LookVector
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
		local SOME_20 = workspace:FindFirstChild("Bobber_"..CatcherUserId_2..'_'..getToolId_result1_upvr)
		if SOME_20 and SOME_20:IsA("BasePart") then
			var1216_upvw = SOME_20.Position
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
			local clamped_7 = math.clamp(4 / var1224, 0.3, 5)
			var1209_upvw:ScaleTo(clamped_7)
			print("[FishingRod] Scaled fish uniformly:", clamped_7, "x (target:", 4, "studs)")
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
		local Part_5 = Instance.new("Part")
		Part_5.Size = Vector3.new(1.20000, 0.10000, 1.20000)
		Part_5.Position = var1216_upvw
		Part_5.Anchored = true
		Part_5.CanCollide = false
		Part_5.Transparency = 0.5
		Part_5.Color = Color3.fromRGB(100, 181, 246)
		Part_5.Material = Enum.Material.Neon
		Part_5.Parent = workspace
		Instance.new("CylinderMesh", Part_5)
		TweenService_upvr_2:Create(Part_5, TweenInfo.new(0.3), {
			Size = Vector3.new(2.5, 0.10000, 2.5);
			Transparency = 1;
		}):Play()
		Debris_upvr:AddItem(Part_5, 0.4)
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
				[7]: TweenService_upvr_2 (copied, readonly)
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
			local clamped_6 = math.clamp((os.clock() - os_clock_result1_3_upvr) / 1.2, 0, 1)
			local var1242
			if clamped_6 < 0.6 then
				var1242 = math.sin(clamped_6 / 0.6 * (math.pi/2)) * 4
			else
				local var1243 = (clamped_6 - 0.6) / 0.4
				var1242 = (1 - var1243 * var1243) * 4
			end
			if var1209_upvw:IsA("Model") then
				var1209_upvw:PivotTo(CFrame.new(var1216_upvw:Lerp(vector3_upvw_2, 1 - math.pow(1 - clamped_6, 3)) + Vector3.new(0, var1242, 0)) * CFrame.Angles(math.rad(clamped_6 * 360 * 1.5), math.rad(clamped_6 * 90 + 45), math.rad(math.sin(clamped_6 * math.pi * 2) * 15)))
			else
				-- KONSTANTERROR: Expression was reused, decompilation is incorrect
				var1209_upvw.CFrame = CFrame.new(var1216_upvw:Lerp(vector3_upvw_2, 1 - math.pow(1 - clamped_6, 3)) + Vector3.new(0, var1242, 0)) * CFrame.Angles(math.rad(clamped_6 * 360 * 1.5), math.rad(clamped_6 * 90 + 45), math.rad(math.sin(clamped_6 * math.pi * 2) * 15))
			end
			if 0.95 <= clamped_6 and not var1209_upvw:GetAttribute("SplashCreated") then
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
				TweenService_upvr_2:Create(Part_3, TweenInfo.new(0.25), {
					Size = Vector3.new(2, 0.10000, 2);
					Transparency = 1;
				}):Play()
				Debris_upvr:AddItem(Part_3, 0.3)
			end
			if 1 <= clamped_6 then
				if var1234_upvw then
					var1234_upvw:Disconnect()
				end
				task.wait(3)
				for _, v_12 in ipairs(var1209_upvw:GetDescendants()) do
					if v_12:IsA("BasePart") then
						TweenService_upvr_2:Create(v_12, TweenInfo.new(1), {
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
	local pcall_result1_13, pcall_result2_6 = pcall(function() -- Line 1868
		--[[ Upvalues[1]:
			[1]: var955_upvr (copied, readonly)
		]]
		return var955_upvr:InvokeServer()
	end)
	if pcall_result1_13 then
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
		[3]: tbl_68_upvr (readonly)
		[4]: const_string_2_upvr (readonly)
		[5]: tbl_67_upvr (readonly)
		[6]: tbl_31_upvr (readonly)
		[7]: setupResponsiveScale_upvr (readonly)
		[8]: var1022_upvr (readonly)
		[9]: TweenService_upvr_2 (readonly)
		[10]: UserInputService_upvr_2 (readonly)
		[11]: RunService_upvr (readonly)
		[12]: ClientState_upvr_2 (readonly)
		[13]: tbl_64_upvr (readonly)
		[14]: ensureSFX_upvr (readonly)
		[15]: ReelFinished_upvr_2 (readonly)
	]]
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
	-- KONSTANTERROR: [95] 81. Error Block 230 start (CF ANALYSIS FAILED)
	if getEquippedBobber_upvr_result1 == "BOBBER_VORTEX" then
		-- KONSTANTWARNING: GOTO [104] #88
	end
	-- KONSTANTERROR: [95] 81. Error Block 230 end (CF ANALYSIS FAILED)
end
local function _() -- Line 2353, Named "isPlayerSwimming"
	--[[ Upvalues[1]:
		[1]: LocalPlayer_upvr_2 (readonly)
	]]
	local Character_32 = LocalPlayer_upvr_2.Character
	if not Character_32 then
		return false
	end
	local Humanoid_5 = Character_32:FindFirstChild("Humanoid")
	if not Humanoid_5 then
		return false
	end
	if Humanoid_5:GetState() == Enum.HumanoidStateType.Swimming then
		return true
	end
	return false
end
local var1267_upvw = false
local var1268_upvw
local var1269_upvw
local function setupMobileEventConnections_upvr() -- Line 2375, Named "setupMobileEventConnections"
	--[[ Upvalues[20]:
		[1]: var1268_upvw (read and write)
		[2]: var1269_upvw (read and write)
		[3]: getOrCreateBindable_result1_upvw_8 (read and write)
		[4]: LocalPlayer_upvr_2 (readonly)
		[5]: ReplicatedStorage_upvr_2 (readonly)
		[6]: ClientState_upvr_2 (readonly)
		[7]: var973_upvw (read and write)
		[8]: var990_upvw (read and write)
		[9]: var1267_upvw (read and write)
		[10]: startMeter_upvr (readonly)
		[11]: getOrCreateBindable_upvr_result1_upvw (read and write)
		[12]: showUI_upvr (readonly)
		[13]: setState_upvr (readonly)
		[14]: ensureSFX_upvr (readonly)
		[15]: tbl_64_upvr (readonly)
		[16]: AnimationManager_upvr (readonly)
		[17]: var1054_upvr (readonly)
		[18]: getToolId_result1_upvr (readonly)
		[19]: var974_upvw (read and write)
		[20]: getOrCreateBindable_result1_upvw_7 (read and write)
	]]
	if var1268_upvw then
		pcall(function() -- Line 2378
			--[[ Upvalues[1]:
				[1]: var1268_upvw (copied, read and write)
			]]
			var1268_upvw:Disconnect()
		end)
		var1268_upvw = nil
		print("[FishingRod Client] ?? Disconnected old StartMeter")
	end
	if var1269_upvw then
		pcall(function() -- Line 2383
			--[[ Upvalues[1]:
				[1]: var1269_upvw (copied, read and write)
			]]
			var1269_upvw:Disconnect()
		end)
		var1269_upvw = nil
		print("[FishingRod Client] ?? Disconnected old StopMeter")
	end
	print("[FishingRod Client] ?? Setting up mobile event connections...")
	var1268_upvw = getOrCreateBindable_result1_upvw_8.Event:Connect(function() -- Line 2391
		--[[ Upvalues[7]:
			[1]: LocalPlayer_upvr_2 (copied, readonly)
			[2]: ReplicatedStorage_upvr_2 (copied, readonly)
			[3]: ClientState_upvr_2 (copied, readonly)
			[4]: var973_upvw (copied, read and write)
			[5]: var990_upvw (copied, read and write)
			[6]: var1267_upvw (copied, read and write)
			[7]: startMeter_upvr (copied, readonly)
		]]
		-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
		print("[FishingRod Client] ?? StartMeter event received")
		local var1274
		if LocalPlayer_upvr_2.Character then
			var1274 = LocalPlayer_upvr_2.Character:FindFirstChildOfClass("Humanoid")
			if var1274 and var1274.SeatPart and var1274.SeatPart:IsA("VehicleSeat") then
				print("[FishingRod Client] ? Cannot fish while riding vehicle!")
				local Fishing = ReplicatedStorage_upvr_2:FindFirstChild("Fishing")
				if Fishing then
					local ToClient_8 = Fishing:FindFirstChild("ToClient")
					if ToClient_8 then
						local Toast_6 = ToClient_8:FindFirstChild("Toast")
						if Toast_6 and Toast_6:IsA("RemoteEvent") then
							Toast_6:FireServer("? Tidak bisa mancing saat mengendarai kendaraan!", "warning")
						end
					end
				end
				return
			end
		end
		var1274 = _G.FishInventoryState
		if var1274 then
			var1274 = _G.FishInventoryState
			if var1274.isFull and not var1274.autoSellEnabled then
				print("[FishingRod Client] Inventory full! Enable Auto Sell or sell fish first.")
				local StarterGui_upvr = game:GetService("StarterGui")
				pcall(function() -- Line 2426
					--[[ Upvalues[1]:
						[1]: StarterGui_upvr (readonly)
					]]
					StarterGui_upvr:SetCore("SendNotification", {
						Title = "Inventory Full!";
						Text = "Enable Auto Sell or sell fish first";
						Duration = 3;
					})
				end)
				return
			end
		end
		StarterGui_upvr = _G.AutoFishingActive
		if StarterGui_upvr ~= true then
			var1274 = false
		else
			var1274 = true
		end
		if var1274 then
			StarterGui_upvr = print
			StarterGui_upvr("[FishingRod Client] ?? AUTO MODE - FORCING START")
			StarterGui_upvr = ClientState_upvr_2
			StarterGui_upvr.state = "IDLE"
			StarterGui_upvr = ClientState_upvr_2
			StarterGui_upvr.meterActive = false
			StarterGui_upvr = ClientState_upvr_2
			StarterGui_upvr.throwLocked = false
			StarterGui_upvr = print
			StarterGui_upvr("[FishingRod Client] ? State reset for auto mode")
		else
			StarterGui_upvr = ClientState_upvr_2.state
			if StarterGui_upvr ~= "IDLE" then
				StarterGui_upvr = print
				StarterGui_upvr("[FishingRod Client] ? Charging rejected - State not IDLE:", ClientState_upvr_2.state)
				StarterGui_upvr = tick() - ClientState_upvr_2.lastStateChange
				print("[FishingRod Client]    State age:", math.floor(StarterGui_upvr * 1000), "ms")
				return
			end
			StarterGui_upvr = tick() - var973_upvw
			local var1281 = StarterGui_upvr
			if var1281 < 0.15 then
				print("[FishingRod Client] ? Debounce - wait", math.floor((0.15 - var1281) * 1000), "ms")
				return
			end
			local Character_23 = LocalPlayer_upvr_2.Character
			if not Character_23 then
				-- KONSTANTWARNING: GOTO [188] #142
			end
			local Humanoid_2 = Character_23:FindFirstChild("Humanoid")
			if not Humanoid_2 then
			elseif Humanoid_2:GetState() == Enum.HumanoidStateType.Swimming then
			else
			end
			if false then return end
			if var990_upvw then return end
			local var1284 = tick() - (ClientState_upvr_2.lastCastTime or 0)
			if var1284 < 0.5 then
				print(string.format("[FishingRod Client] ⏱️ Mobile input blocked - cooldown active (%.2fs remaining)", 0.5 - var1284))
				return
			end
		end
		var1281 = true
		var1267_upvw = var1281
		var1281 = print
		var1281("[FishingRod Client] ? Starting meter animation")
		var1281 = startMeter_upvr
		var1281()
	end)
	var1269_upvw = getOrCreateBindable_upvr_result1_upvw.Event:Connect(function() -- Line 2480
		--[[ Upvalues[13]:
			[1]: LocalPlayer_upvr_2 (copied, readonly)
			[2]: ClientState_upvr_2 (copied, readonly)
			[3]: showUI_upvr (copied, readonly)
			[4]: setState_upvr (copied, readonly)
			[5]: var1267_upvw (copied, read and write)
			[6]: ensureSFX_upvr (copied, readonly)
			[7]: tbl_64_upvr (copied, readonly)
			[8]: AnimationManager_upvr (copied, readonly)
			[9]: var1054_upvr (copied, readonly)
			[10]: getToolId_result1_upvr (copied, readonly)
			[11]: var973_upvw (copied, read and write)
			[12]: var974_upvw (copied, read and write)
			[13]: getOrCreateBindable_result1_upvw_7 (copied, read and write)
		]]
		-- KONSTANTERROR: [0] 1. Error Block 64 start (CF ANALYSIS FAILED)
		print("[FishingRod Client] ?? StopMeter event - releasing throw")
		local var1287
		if LocalPlayer_upvr_2.Character then
			var1287 = LocalPlayer_upvr_2.Character:FindFirstChildOfClass("Humanoid")
			if var1287 and var1287.SeatPart and var1287.SeatPart:IsA("VehicleSeat") then
				print("[FishingRod Client] ? Cannot fish while riding vehicle!")
				return
			end
		end
		if _G.AutoFishingActive ~= true then
			var1287 = false
		else
			var1287 = true
		end
		-- KONSTANTERROR: [0] 1. Error Block 64 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [37] 28. Error Block 60 start (CF ANALYSIS FAILED)
		print("[FishingRod Client] ?? AUTO MODE - FORCING RELEASE")
		if ClientState_upvr_2.state ~= "CHARGING" then
			print("[FishingRod Client] ?? State:", ClientState_upvr_2.state, "- Force to CHARGING")
			ClientState_upvr_2.state = "CHARGING"
			ClientState_upvr_2.meter = 0.65
			-- KONSTANTWARNING: GOTO [130] #98
		end
		-- KONSTANTERROR: [37] 28. Error Block 60 end (CF ANALYSIS FAILED)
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
			[5]: var1267_upvw (read and write)
			[6]: startMeter_upvr (readonly)
		]]
		-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
		if arg2 then
		else
			local var1289
			local function INLINED_9() -- Internal function, doesn't exist in bytecode
				var1289 = Enum.UserInputType.Touch
				return arg1.UserInputType == var1289
			end
			if arg1.UserInputType == var1289 or INLINED_9() then
				var1289 = _G
				if var1289.AutoFishingActive then
					var1289 = "[FishingRod Client] ?? Manual fishing blocked - Auto fishing active"
					print(var1289)
					if ReplicatedStorage_upvr_2:FindFirstChild("Fishing") then
						var1289 = ReplicatedStorage_upvr_2:FindFirstChild("Fishing"):FindFirstChild("ToClient")
						local var1291 = var1289
						if var1291 then
							local Toast_5 = var1291:FindFirstChild("Toast")
							if Toast_5 and Toast_5:IsA("RemoteEvent") then
								Toast_5:FireServer("?? Auto fishing aktif! Manual fishing diblokir.")
							end
						end
					end
					return
				end
				var1291 = LocalPlayer_upvr_2
				if var1291.Character then
					var1291 = var1291.Character:FindFirstChildOfClass("Humanoid")
					local var1294 = var1291
					if var1294 then
						if var1294.SeatPart and var1294.SeatPart:IsA("VehicleSeat") then
							print("[FishingRod Client] ? Cannot fish while riding vehicle!")
							local Fishing_5 = ReplicatedStorage_upvr_2:FindFirstChild("Fishing")
							if Fishing_5 then
								local ToClient_4 = Fishing_5:FindFirstChild("ToClient")
								if ToClient_4 then
									local Toast_2 = ToClient_4:FindFirstChild("Toast")
									if Toast_2 and Toast_2:IsA("RemoteEvent") then
										Toast_2:FireServer("? Tidak bisa mancing saat mengendarai kendaraan!", "warning")
									end
								end
							end
							return
						end
					end
				end
				local Character_30 = LocalPlayer_upvr_2.Character
				if not Character_30 then
					var1294 = false
				else
					local Humanoid_7 = Character_30:FindFirstChild("Humanoid")
					if not Humanoid_7 then
						var1294 = false
					elseif Humanoid_7:GetState() == Enum.HumanoidStateType.Swimming then
						var1294 = true
					else
						var1294 = false
					end
				end
				if var1294 then return end
				var1294 = var990_upvw
				if var1294 then return end
				var1294 = _G.FishInventoryState
				if var1294 then
					var1294 = _G.FishInventoryState
					local var1300 = var1294
					if var1300.isFull and not var1300.autoSellEnabled then
						print("[FishingRod Client] Inventory full! Enable Auto Sell or sell fish first.")
						local StarterGui_upvr_3 = game:GetService("StarterGui")
						pcall(function() -- Line 2674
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
				var1300 = tick()
				StarterGui_upvr_3 = var1300 - (ClientState_upvr_2.lastCastTime or 0)
				local var1304 = StarterGui_upvr_3
				if var1304 < 0.5 then
					print(string.format("[FishingRod Client] ⏱️ PC input blocked - cooldown active (%.2fs remaining)", 0.5 - var1304))
					return
				end
				var1267_upvw = true
				if ClientState_upvr_2.state == "IDLE" then
					startMeter_upvr()
				end
			end
		end
	end)
	UserInputService_upvr_2.InputEnded:Connect(function(arg1, arg2) -- Line 2701
		--[[ Upvalues[17]:
			[1]: var1267_upvw (read and write)
			[2]: LocalPlayer_upvr_2 (readonly)
			[3]: ClientState_upvr_2 (readonly)
			[4]: showUI_upvr (readonly)
			[5]: setState_upvr (readonly)
			[6]: var973_upvw (read and write)
			[7]: ensureSFX_upvr (readonly)
			[8]: tbl_64_upvr (readonly)
			[9]: var1054_upvr (readonly)
			[10]: getToolId_result1_upvr (readonly)
			[11]: startThrowRecovery_upvr (readonly)
			[12]: AnimationManager_upvr (readonly)
			[13]: var972_upvw (read and write)
			[14]: TweenService_upvr_2 (readonly)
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
		local var1308 = ClientState_upvr_2.meter + ClientState_upvr_2.meterDirection * 1.25 * (os_clock_result1 - ClientState_upvr_2.lastMeterTime)
		if 1 <= var1308 then
			var1308 = 1
			ClientState_upvr_2.meterDirection = -1
		elseif var1308 <= 0 then
			var1308 = 0
			ClientState_upvr_2.meterDirection = 1
		end
		setMeter_upvr(var1308)
	end
end)
local function animateBeamRetract_upvr() -- Line 2863, Named "animateBeamRetract"
	--[[ Upvalues[4]:
		[1]: LocalPlayer_upvr_2 (readonly)
		[2]: getToolId_result1_upvr (readonly)
		[3]: RunService_upvr (readonly)
		[4]: TweenService_upvr_2 (readonly)
	]]
	local SOME_29_upvr = workspace:FindFirstChild("BeamHolder_"..LocalPlayer_upvr_2.UserId..'_'..getToolId_result1_upvr)
	if not SOME_29_upvr then
	else
		local tbl_50_upvr = {}
		for _, v_13 in pairs(SOME_29_upvr:GetChildren()) do
			if v_13:IsA("Beam") then
				table.insert(tbl_50_upvr, v_13)
			end
		end
		if #tbl_50_upvr == 0 then return end
		for _, v_14 in ipairs(tbl_50_upvr) do
			({})[v_14] = {
				w0 = v_14.Width0;
				w1 = v_14.Width1;
				speed = v_14.TextureSpeed or 0;
			}
			local var1326_upvr
		end
		local Attachment0 = tbl_50_upvr[1].Attachment0
		local Attachment1_upvr = tbl_50_upvr[1].Attachment1
		if not Attachment0 or not Attachment1_upvr then return end
		local tick_result1_upvr = tick()
		local WorldPosition_upvr = Attachment1_upvr.WorldPosition
		local WorldPosition_upvr_3 = Attachment0.WorldPosition
		local var1333_upvw
		var1333_upvw = RunService_upvr.RenderStepped:Connect(function() -- Line 2897
			--[[ Upvalues[9]:
				[1]: tick_result1_upvr (readonly)
				[2]: WorldPosition_upvr (readonly)
				[3]: WorldPosition_upvr_3 (readonly)
				[4]: Attachment1_upvr (readonly)
				[5]: tbl_50_upvr (readonly)
				[6]: var1326_upvr (readonly)
				[7]: var1333_upvw (read and write)
				[8]: TweenService_upvr_2 (copied, readonly)
				[9]: SOME_29_upvr (readonly)
			]]
			local clamped_8 = math.clamp((tick() - tick_result1_upvr) / 0.6, 0, 1)
			local var1343 = 1 - math.pow(1 - clamped_8, 3)
			Attachment1_upvr.WorldPosition = WorldPosition_upvr:Lerp(WorldPosition_upvr_3, var1343)
			local var1344 = var1343 * 0.7
			for _, v_15 in ipairs(tbl_50_upvr) do
				local var1348 = var1326_upvr[v_15]
				v_15.Width0 = var1348.w0 * (1 - var1343 * 0.3)
				v_15.Width1 = var1348.w1 * (1 - var1343 * 0.8)
				v_15.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, var1344 + 0.1), NumberSequenceKeypoint.new(0.5, var1344 * 0.5 + 0.05), NumberSequenceKeypoint.new(1, var1344 + 0.15)})
				v_15.TextureSpeed = var1348.speed + clamped_8 * (var1343 * 3 + 1)
			end
			if 1 <= clamped_8 then
				if var1333_upvw then
					var1333_upvw:Disconnect()
					var1333_upvw = nil
				end
				for _, v_16 in ipairs(tbl_50_upvr) do
					TweenService_upvr_2:Create(v_16, TweenInfo.new(0.15), {
						Width0 = 0;
						Width1 = 0;
					}):Play()
				end
				task.wait(0.2)
				pcall(function() -- Line 2944
					--[[ Upvalues[1]:
						[1]: SOME_29_upvr (copied, readonly)
					]]
					if SOME_29_upvr then
						if SOME_29_upvr.Parent then
							SOME_29_upvr:Destroy()
						end
					end
				end)
			end
		end)
	end
end
local tbl_46_upvw = {}
local function stopPlayerIdleAnimations_upvr() -- Line 2956, Named "stopPlayerIdleAnimations"
	--[[ Upvalues[3]:
		[1]: LocalPlayer_upvr_2 (readonly)
		[2]: AnimationManager_upvr (readonly)
		[3]: tbl_46_upvw (read and write)
	]]
	local Character_17 = LocalPlayer_upvr_2.Character
	if not Character_17 then
	else
		local class_Humanoid = Character_17:FindFirstChildOfClass("Humanoid")
		if not class_Humanoid then return end
		local class_Animator = class_Humanoid:FindFirstChildOfClass("Animator")
		if not class_Animator then return end
		for i_17, v_17 in ipairs(class_Animator:GetPlayingAnimationTracks()) do
			if v_17 ~= AnimationManager_upvr.currentTrack then
				if v_17.Priority == Enum.AnimationPriority.Idle then
					table.insert(tbl_46_upvw, {
						animation = v_17.Animation;
						priority = v_17.Priority;
						looped = v_17.Looped;
					})
					v_17:Stop(0.2)
				end
			end
		end
		if 0 < #tbl_46_upvw then
			i_17 = tbl_46_upvw
			i_17 = "idle animations"
			print("[FishingRod] Stopped", #i_17, i_17)
		end
	end
end
local function _() -- Line 2990, Named "restorePlayerIdleAnimations"
	--[[ Upvalues[1]:
		[1]: tbl_46_upvw (read and write)
	]]
	if 0 < #tbl_46_upvw then
		print("[FishingRod] Restored", #tbl_46_upvw, "idle animations")
		tbl_46_upvw = {}
	end
end
local function isInBonusZone_upvr(arg1) -- Line 3002, Named "isInBonusZone"
	if not arg1 then
		return false
	end
	for _, v_7 in ipairs(workspace:GetChildren()) do
		if v_7.Name:match("^BONUS_PART") and v_7:IsA("BasePart") and v_7.Transparency < 0.5 then
			local var1370 = v_7.Size / 2
			local any_PointToObjectSpace_result1_3 = v_7.CFrame:PointToObjectSpace(arg1)
			if math.abs(any_PointToObjectSpace_result1_3.X) <= var1370.X and math.abs(any_PointToObjectSpace_result1_3.Y) <= var1370.Y and math.abs(any_PointToObjectSpace_result1_3.Z) <= var1370.Z then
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
		[3]: tbl_32_upvr (readonly)
		[4]: LocalPlayer_upvr_2 (readonly)
		[5]: getToolId_result1_upvr (readonly)
		[6]: setState_upvr (readonly)
		[7]: getOrCreateBindable_result1_upvw_7 (read and write)
		[8]: stopPlayerIdleAnimations_upvr (readonly)
		[9]: var1022_upvr (readonly)
		[10]: ReplicatedStorage_upvr_2 (readonly)
		[11]: AnimationManager_upvr (readonly)
		[12]: ensureSFX_upvr (readonly)
		[13]: tbl_64_upvr (readonly)
		[14]: PlayFishingMinigame_upvr (readonly)
		[15]: tbl_46_upvw (read and write)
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
			[2]: tbl_32_upvr (copied, readonly)
			[3]: LocalPlayer_upvr_2 (copied, readonly)
			[4]: getToolId_result1_upvr (copied, readonly)
			[5]: setState_upvr (copied, readonly)
			[6]: getOrCreateBindable_result1_upvw_7 (copied, read and write)
			[7]: stopPlayerIdleAnimations_upvr (copied, readonly)
			[8]: var1022_upvr (copied, readonly)
			[9]: ReplicatedStorage_upvr_2 (copied, readonly)
			[10]: AnimationManager_upvr (copied, readonly)
			[11]: ensureSFX_upvr (copied, readonly)
			[12]: tbl_64_upvr (copied, readonly)
			[13]: PlayFishingMinigame_upvr (copied, readonly)
			[14]: tbl_46_upvw (copied, read and write)
			[15]: startCooldownBroadcast_upvr (copied, readonly)
		]]
		local var1375
		if ClientState_upvr_2.state ~= "WAITING" then
			var1375 = ClientState_upvr_2
			print("[FishingRod Client] 🎣 Bite timer cancelled - state changed to:", var1375.state)
		else
			if not tbl_32_upvr.isActive then
				print("[FishingRod Client] 🎣 Bite timer cancelled - tool inactive")
				return
			end
			var1375 = '_'
			var1375 = "Bobber_"..LocalPlayer_upvr_2.UserId..var1375..getToolId_result1_upvr
			if not workspace:FindFirstChild(var1375) then
				var1375 = "[FishingRod Client] 🎣 Bite timer cancelled - bobber destroyed"
				print(var1375)
				return
			end
			var1375 = "[FishingRod Client] 🎣 BITE! Starting minigame (CLIENT-SIDE TIMER - ZERO DELAY!)"
			print(var1375)
			var1375 = "MINIGAME"
			setState_upvr(var1375)
			var1375 = true
			ClientState_upvr_2.minigameActive = var1375
			if getOrCreateBindable_result1_upvw_7 then
				getOrCreateBindable_result1_upvw_7:Fire("minigame")
			end
			if _G.AutoFishingActive ~= true then
				var1375 = false
			else
				var1375 = true
			end
			tbl_32_upvr.isAutoFishingActive = var1375
			stopPlayerIdleAnimations_upvr()
			if var1022_upvr then
				local FishingMobile_MinigameStart_3 = ReplicatedStorage_upvr_2:FindFirstChild("FishingMobile_MinigameStart")
				if FishingMobile_MinigameStart_3 then
					var1375 = FishingMobile_MinigameStart_3:Fire
					var1375()
				end
			end
			var1375 = AnimationManager_upvr
			var1375 = "REELING_POSE"
			var1375.play(var1375, true, Enum.AnimationPriority.Action4, 0.4, 1)
			ensureSFX_upvr()
			var1375 = tbl_64_upvr
			if var1375.MINIGAME_START then
				var1375 = tbl_64_upvr
				var1375.MINIGAME_START:Play()
			end
			var1375 = tbl_64_upvr
			if var1375.MINIGAME_LOOP then
				var1375 = tbl_64_upvr
				var1375.MINIGAME_LOOP:Play()
			end
			var1375 = 1
			var1375 = {}
			var1375.hardTimeout = 18
			local var1377 = ClientState_upvr_2.cachedRodLevel or 1
			print("[Client] 🎣 Starting minigame with Rod Level:", var1377, "(CACHED)")
			PlayFishingMinigame_upvr(math.random(var1375, 999999), var1375, getToolId_result1_upvr, var1377)
			if tbl_64_upvr.MINIGAME_LOOP then
				tbl_64_upvr.MINIGAME_LOOP:Stop()
			end
			AnimationManager_upvr.stop("REELING_POSE", 0.3)
			if 0 < #tbl_46_upvw then
				print("[FishingRod] Restored", #tbl_46_upvw, "idle animations")
				tbl_46_upvw = {}
			end
			ClientState_upvr_2.minigameActive = false
			ClientState_upvr_2.biteTimerTask = nil
			setState_upvr("IDLE")
			ClientState_upvr_2.lastCastTime = tick()
			startCooldownBroadcast_upvr()
			print("[FishingRod Client] 🎣 Minigame complete - state reset to IDLE")
			tbl_32_upvr.isAutoFishingActive = false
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
		[6]: tbl_32_upvr (readonly)
		[7]: setState_upvr (readonly)
		[8]: getOrCreateBindable_result1_upvw_7 (read and write)
		[9]: getEquippedBobber_upvr (readonly)
		[10]: var975_upvw (read and write)
		[11]: startClientBiteTimer_upvr (readonly)
		[12]: var972_upvw (read and write)
		[13]: stopPlayerIdleAnimations_upvr (readonly)
		[14]: AnimationManager_upvr (readonly)
		[15]: tbl_46_upvw (read and write)
	]]
	print("[FishingRod Client] ?? REM_PARKED received | parked:", arg1, "| toolId:", arg2, "| myToolId:", getToolId_result1_upvr)
	local var1381
	if not arg1 then
		var1381 = "[FishingRod Client] ?? UNPARK - Restoring movement..."
		print(var1381)
		cancelClientBiteTimer_upvr()
		var1381 = LocalPlayer_upvr_2
		var1381 = var1381.Character
		if var1381 then
			var1381 = var1381.Character:FindFirstChildOfClass("Humanoid")
		end
		if var1381 then
			var1381.WalkSpeed = 16
			if var1381.UseJumpPower then
				var1381.JumpPower = 50
			else
				var1381.JumpHeight = 7.2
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
	if not tbl_32_upvr.isActive then
	else
		if LocalPlayer_upvr_2.Character then
		end
		if arg1 then
			local var1384
			if ToolInstance and ToolInstance.ClientState and ToolInstance.ClientState.throwRecoveryTask then
				task.cancel(ToolInstance.ClientState.throwRecoveryTask)
				ToolInstance.ClientState.throwRecoveryTask = nil
			end
			setState_upvr("WAITING")
			if getOrCreateBindable_result1_upvw_7 then
				var1384 = "parked"
				getOrCreateBindable_result1_upvw_7:Fire(var1384)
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
			local var1386 = arg4
			local SOME_16 = workspace:FindFirstChild("Bobber_"..LocalPlayer_upvr_2.UserId..'_'..getToolId_result1_upvr)
			if SOME_16 then
				var1384 = SOME_16:IsA("BasePart")
				if var1384 then
					var1384 = SOME_16.Position
					var975_upvw = var1384
					var1384 = var1386
					if not var1384 then
						var1384 = SOME_16.Position
					end
					var1386 = var1384
					print("[FishingRod Client] ? Cached bobber position:", var975_upvw)
					-- KONSTANTWARNING: GOTO [223] #169
				end
			end
			if LocalPlayer_upvr_2.Character then
			end
			if LocalPlayer_upvr_2.Character:FindFirstChild("HumanoidRootPart") then
				-- KONSTANTERROR: Expression was reused, decompilation is incorrect (x2)
				var975_upvw = LocalPlayer_upvr_2.Character:FindFirstChild("HumanoidRootPart").Position + LocalPlayer_upvr_2.Character:FindFirstChild("HumanoidRootPart").CFrame.LookVector * 15 + Vector3.new(0, -2, 0)
				local var1388 = var1386
				if not var1388 then
					var1388 = var975_upvw
				end
				var1386 = var1388
				print("[FishingRod Client] ? Cached estimated bobber position")
			end
			ClientState_upvr_2.cachedBobberPosition = var1386
			startClientBiteTimer_upvr(var1386)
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
			local var1390 = LocalPlayer_upvr_2.Character
			if var1390 then
				var1390 = LocalPlayer_upvr_2.Character:FindFirstChildOfClass("Humanoid")
			end
			if var1390 then
				var1390.WalkSpeed = 0
				if var1390.UseJumpPower then
					var1390.JumpPower = 0
				else
					var1390.JumpHeight = 0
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
		if 0 < #tbl_46_upvw then
			print("[FishingRod] Restored", #tbl_46_upvw, "idle animations")
			tbl_46_upvw = {}
		end
	end
end)
StartBite.OnClientEvent:Connect(function(arg1) -- Line 3343
	--[[ Upvalues[17]:
		[1]: getToolId_result1_upvr (readonly)
		[2]: tbl_32_upvr (readonly)
		[3]: ClientState_upvr_2 (readonly)
		[4]: cancelClientBiteTimer_upvr (readonly)
		[5]: setState_upvr (readonly)
		[6]: getOrCreateBindable_result1_upvw_7 (read and write)
		[7]: stopPlayerIdleAnimations_upvr (readonly)
		[8]: var1022_upvr (readonly)
		[9]: ReplicatedStorage_upvr_2 (readonly)
		[10]: AnimationManager_upvr (readonly)
		[11]: LocalPlayer_upvr_2 (readonly)
		[12]: TweenService_upvr_2 (readonly)
		[13]: ensureSFX_upvr (readonly)
		[14]: tbl_64_upvr (readonly)
		[15]: PlayFishingMinigame_upvr (readonly)
		[16]: tbl_46_upvw (read and write)
		[17]: startCooldownBroadcast_upvr (readonly)
	]]
	if arg1 and arg1.toolId and arg1.toolId ~= getToolId_result1_upvr then
	else
		if not tbl_32_upvr.isActive then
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
		tbl_32_upvr.isAutoFishingActive = true
		if tbl_32_upvr.isAutoFishingActive then
			print("[FishingRod] ?? Auto mode detected - yellow will follow red")
		end
		stopPlayerIdleAnimations_upvr()
		if var1022_upvr then
			local FishingMobile_MinigameStart_2 = ReplicatedStorage_upvr_2:FindFirstChild("FishingMobile_MinigameStart")
			if FishingMobile_MinigameStart_2 then
				FishingMobile_MinigameStart_2:Fire()
			end
		end
		AnimationManager_upvr.play("REELING_POSE", true, Enum.AnimationPriority.Action4, 0.4, 1)
		task.spawn(function() -- Line 3408
			--[[ Upvalues[2]:
				[1]: LocalPlayer_upvr_2 (copied, readonly)
				[2]: TweenService_upvr_2 (copied, readonly)
			]]
			local CurrentCamera = workspace.CurrentCamera
			if not CurrentCamera then
			else
				local FieldOfView_3 = CurrentCamera.FieldOfView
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
				ColorCorrectionEffect_upvr_2.Parent = CurrentCamera
				local BlurEffect_upvr = Instance.new("BlurEffect")
				BlurEffect_upvr.Name = "MinigameBlur"
				BlurEffect_upvr.Size = 0
				BlurEffect_upvr.Parent = CurrentCamera
				TweenService_upvr_2:Create(CurrentCamera, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
					FieldOfView = 50;
				}):Play()
				TweenService_upvr_2:Create(ImageLabel_2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					ImageTransparency = 0.35;
				}):Play()
				TweenService_upvr_2:Create(ColorCorrectionEffect_upvr_2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Saturation = 0.4;
					Contrast = 0.15;
					Brightness = 0.08;
				}):Play()
				TweenService_upvr_2:Create(BlurEffect_upvr, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = 6;
				}):Play()
				task.wait(0.3)
				task.wait(0.2)
				TweenService_upvr_2:Create(CurrentCamera, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
					FieldOfView = FieldOfView_3;
				}):Play()
				TweenService_upvr_2:Create(ImageLabel_2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
					ImageTransparency = 1;
				}):Play()
				TweenService_upvr_2:Create(ColorCorrectionEffect_upvr_2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
					Saturation = 0;
					Contrast = 0;
					Brightness = 0;
				}):Play()
				TweenService_upvr_2:Create(BlurEffect_upvr, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
					Size = 0;
				}):Play()
				task.wait(0.4)
				CurrentCamera.FieldOfView = FieldOfView_3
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
		if tbl_64_upvr.MINIGAME_START then
			tbl_64_upvr.MINIGAME_START:Play()
		end
		if tbl_64_upvr.MINIGAME_LOOP then
			tbl_64_upvr.MINIGAME_LOOP:Play()
		end
		if not arg1 or not arg1.seed then
		end
		if not arg1 or not arg1.tuning then
		end
		local var1411 = ClientState_upvr_2.cachedRodLevel or 1
		print("[Client] ?? Starting minigame with Rod Level:", var1411, "(CACHED - no delay!)")
		PlayFishingMinigame_upvr(12345, {}, getToolId_result1_upvr, var1411)
		if tbl_64_upvr.MINIGAME_LOOP then
			tbl_64_upvr.MINIGAME_LOOP:Stop()
		end
		AnimationManager_upvr.stop("REELING_POSE", 0.3)
		print("[FishingRod] REELING_POSE stopped after minigame")
		if 0 < #tbl_46_upvw then
			print("[FishingRod] Restored", #tbl_46_upvw, "idle animations")
			tbl_46_upvw = {}
		end
		ClientState_upvr_2.minigameActive = false
		ClientState_upvr_2.biteTimerTask = nil
		setState_upvr("IDLE")
		ClientState_upvr_2.lastCastTime = tick()
		startCooldownBroadcast_upvr()
		print("[FishingRod Client] 🎣 Minigame complete (server fallback) - state reset to IDLE")
		tbl_32_upvr.isAutoFishingActive = false
		if var1022_upvr then
			local FishingMobile_MinigameEnd_2 = ReplicatedStorage_upvr_2:FindFirstChild("FishingMobile_MinigameEnd")
			if FishingMobile_MinigameEnd_2 then
				FishingMobile_MinigameEnd_2:Fire()
			end
		end
	end
end)
-- KONSTANTERROR: Expression was reused, decompilation is incorrect
Instance.new("RemoteEvent").OnClientEvent:Connect(function(arg1) -- Line 3577
	--[[ Upvalues[15]:
		[1]: getToolId_result1_upvr (readonly)
		[2]: tbl_32_upvr (readonly)
		[3]: var975_upvw (read and write)
		[4]: LocalPlayer_upvr_2 (readonly)
		[5]: showCatchJump_upvr (readonly)
		[6]: ClientState_upvr_2 (readonly)
		[7]: setState_upvr (readonly)
		[8]: startCooldownBroadcast_upvr (readonly)
		[9]: var1267_upvw (read and write)
		[10]: AnimationManager_upvr (readonly)
		[11]: forceRestoreMovement_upvr (readonly)
		[12]: stopAllSounds_upvr (readonly)
		[13]: ensureSFX_upvr (readonly)
		[14]: tbl_64_upvr (readonly)
		[15]: animateBeamRetract_upvr (readonly)
	]]
	-- KONSTANTERROR: [0] 1. Error Block 37 start (CF ANALYSIS FAILED)
	if arg1 and arg1.toolId and arg1.toolId ~= getToolId_result1_upvr then
	else
		if not tbl_32_upvr.isActive then return end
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
		local var1414_upvw
		local SOME_15 = workspace:FindFirstChild("Bobber_"..LocalPlayer_upvr_2.UserId..'_'..getToolId_result1_upvr)
		if SOME_15 and SOME_15:IsA("BasePart") then
			var1414_upvw = SOME_15.Position
			print("[FishingRod] Using workspace bobber position")
		end
		SOME_15 = arg1
		local var1416 = SOME_15
		if var1416 then
			var1416 = arg1.Tier
		end
		if var1416 == "EPIC" or var1416 == "SECRET" or var1416 == "LEGEND" then
			print("[FishingRod] ?? Skipping fish jump animation for", var1416, "fish (VFX only)")
		else
			task.spawn(function() -- Line 3611
				--[[ Upvalues[3]:
					[1]: var1414_upvw (read and write)
					[2]: arg1 (read and write)
					[3]: showCatchJump_upvr (copied, readonly)
				]]
				if var1414_upvw then
					if arg1 then
						arg1.BobberPosition = var1414_upvw
					else
						arg1 = {
							BobberPosition = var1414_upvw;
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
		var1267_upvw = false
		AnimationManager_upvr.transitionLock = false
		forceRestoreMovement_upvr()
		task.spawn(function() -- Line 3657
			--[[ Upvalues[5]:
				[1]: stopAllSounds_upvr (copied, readonly)
				[2]: ensureSFX_upvr (copied, readonly)
				[3]: tbl_64_upvr (copied, readonly)
				[4]: AnimationManager_upvr (copied, readonly)
				[5]: animateBeamRetract_upvr (copied, readonly)
			]]
			stopAllSounds_upvr()
			ensureSFX_upvr()
			if tbl_64_upvr.SUCCESS_LANDED then
				tbl_64_upvr.SUCCESS_LANDED:Play()
			end
			if tbl_64_upvr.SUCCESS_CELEBRATION then
				tbl_64_upvr.SUCCESS_CELEBRATION:Play()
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
		local tbl_41_upvr = {
			Species = arg1.Species;
			BobberPosition = arg1.BobberPosition;
		}
		local tbl_40_upvr = {
			CatcherUserId = arg1.CatcherUserId;
			CatcherName = arg1.CatcherName;
			CatcherPosition = arg1.CatcherPosition;
			CatcherRightVector = arg1.CatcherRightVector;
			CatcherLookVector = arg1.CatcherLookVector;
		}
		task.spawn(function() -- Line 3705
			--[[ Upvalues[3]:
				[1]: showCatchJump_upvr (copied, readonly)
				[2]: tbl_41_upvr (readonly)
				[3]: tbl_40_upvr (readonly)
			]]
			task.wait(0.1)
			showCatchJump_upvr(tbl_41_upvr, tbl_40_upvr)
		end)
	end
end)
-- KONSTANTERROR: Expression was reused, decompilation is incorrect
Instance.new("RemoteEvent").OnClientEvent:Connect(function(arg1) -- Line 3711
	--[[ Upvalues[3]:
		[1]: getToolId_result1_upvr (readonly)
		[2]: tbl_32_upvr (readonly)
		[3]: ClientState_upvr_2 (readonly)
	]]
	if arg1 and arg1.toolId and arg1.toolId ~= getToolId_result1_upvr then
	else
		if not tbl_32_upvr.isActive then return end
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
RemoteEvent_5.OnClientEvent:Connect(function(arg1) -- Line 3754
	--[[ Upvalues[16]:
		[1]: getToolId_result1_upvr (readonly)
		[2]: LocalPlayer_upvr_2 (readonly)
		[3]: var931_upvw (read and write)
		[4]: tbl_32_upvr (readonly)
		[5]: ClientState_upvr_2 (readonly)
		[6]: setState_upvr (readonly)
		[7]: var1267_upvw (read and write)
		[8]: var972_upvw (read and write)
		[9]: var973_upvw (read and write)
		[10]: var974_upvw (read and write)
		[11]: var975_upvw (read and write)
		[12]: showUI_upvr (readonly)
		[13]: AnimationManager_upvr (readonly)
		[14]: tbl_46_upvw (read and write)
		[15]: tbl_64_upvr (readonly)
		[16]: getOrCreateBindable_result1_upvw_7 (read and write)
	]]
	if arg1 and arg1 ~= getToolId_result1_upvr then
	else
		local var1429 = LocalPlayer_upvr_2.Character
		if var1429 then
			var1429 = LocalPlayer_upvr_2.Character:FindFirstChildOfClass("Humanoid")
		end
		if var1429 then
			var1429.WalkSpeed = 16
			if var1429.UseJumpPower then
				var1429.JumpPower = 50
			else
				var1429.JumpHeight = 7.2
			end
		end
		if var931_upvw then
			var931_upvw:Enable()
		end
		print("[FishingRod Client] ?? REM_RESET - Movement restored (BEFORE isActive check)")
		if not tbl_32_upvr.isActive then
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
		var1267_upvw = false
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
		if 0 < #tbl_46_upvw then
			print("[FishingRod] Restored", #tbl_46_upvw, "idle animations")
			tbl_46_upvw = {}
		end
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
		if tbl_64_upvr.MINIGAME_LOOP and tbl_64_upvr.MINIGAME_LOOP.IsPlaying then
			tbl_64_upvr.MINIGAME_LOOP:Stop()
		end
		if getOrCreateBindable_result1_upvw_7 then
			getOrCreateBindable_result1_upvw_7:Fire("idle")
		end
	end
end)
local var1434_upvw
local function createHolsteredRod_upvr() -- Line 3880, Named "createHolsteredRod"
	--[[ Upvalues[6]:
		[1]: LocalPlayer_upvr_2 (readonly)
		[2]: var1434_upvw (read and write)
		[3]: Parent_upvr_2 (readonly)
		[4]: ReplicatedStorage_upvr_2 (readonly)
		[5]: var1077_upvw (read and write)
		[6]: getToolId_result1_upvr (readonly)
	]]
	local Character_24_upvr = LocalPlayer_upvr_2.Character
	if not Character_24_upvr then
	else
		if var1434_upvw then
			if var1434_upvw.Parent then
				var1434_upvw:Destroy()
			end
		end
		if not Parent_upvr_2:FindFirstChild("Handle") then return end
		local any_gsub_result1_2 = Parent_upvr_2.Name:gsub(" ROD$", "")
		local var1450_upvr = "ROD_"..any_gsub_result1_2
		print("[FishingRod] 🔍 Creating holstered rod for:", var1450_upvr)
		local RodSkin_3 = ReplicatedStorage_upvr_2:WaitForChild("RodSkin", 3)
		local var1452
		if RodSkin_3 then
			local ToServer = RodSkin_3:FindFirstChild("ToServer")
			if ToServer then
				local GetHolsteredRodSkinModel_upvr = ToServer:FindFirstChild("GetHolsteredRodSkinModel")
				if GetHolsteredRodSkinModel_upvr and GetHolsteredRodSkinModel_upvr:IsA("RemoteFunction") then
					local pcall_result1_11, pcall_result2_7 = pcall(function() -- Line 3909
						--[[ Upvalues[2]:
							[1]: GetHolsteredRodSkinModel_upvr (readonly)
							[2]: var1450_upvr (readonly)
						]]
						return GetHolsteredRodSkinModel_upvr:InvokeServer(var1450_upvr)
					end)
					if pcall_result1_11 and pcall_result2_7 == true then
						local var1458_upvr = "HolsteredRodSkin_"..var1450_upvr
						var1452 = Character_24_upvr:WaitForChild(var1458_upvr, 3)
						if not var1452 then
							wait(0.5)
							var1452 = Character_24_upvr:FindFirstChild(var1458_upvr)
						end
						if var1452 then
							print("[FishingRod] ✅ Found skin Model in Character:", var1452.Name)
						else
							warn("[FishingRod] ⚠️ Timeout - falling back to default rod")
							task.spawn(function() -- Line 3932
								--[[ Upvalues[2]:
									[1]: Character_24_upvr (readonly)
									[2]: var1458_upvr (readonly)
								]]
								wait(2)
								local SOME_13 = Character_24_upvr:FindFirstChild(var1458_upvr)
								if SOME_13 then
									SOME_13:Destroy()
									print("[FishingRod] 🗑 Cleaned orphaned model:", var1458_upvr)
								end
							end)
						end
					else
						var1458_upvr = print
						var1458_upvr("[FishingRod] ℹ️ No skin equipped or error:", pcall_result2_7)
					end
				end
			end
		end
		if var1452 then
			var1434_upvw = var1452
			GetHolsteredRodSkinModel_upvr = "[FishingRod] ✅ Holstered rod with SKIN attached to back (by server)!"
			print(GetHolsteredRodSkinModel_upvr)
			GetHolsteredRodSkinModel_upvr = "[FishingRod] 🎨 Skin Model contains:"
			print(GetHolsteredRodSkinModel_upvr)
			GetHolsteredRodSkinModel_upvr = var1434_upvw:GetChildren()
			local ipairs_result1_19, ipairs_result2_2, ipairs_result3_32 = ipairs(GetHolsteredRodSkinModel_upvr)
			for i_18, v_18 in ipairs_result1_19, ipairs_result2_2, ipairs_result3_32 do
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
			function ipairs_result2_2() -- Line 3970
				--[[ Upvalues[2]:
					[1]: var1077_upvw (copied, read and write)
					[2]: Parent_upvr_2 (copied, readonly)
				]]
				return var1077_upvw:InvokeServer(Parent_upvr_2.Name)
			end
			local pcall_result1_6, pcall_result2_15 = pcall(ipairs_result2_2)
			if pcall_result1_6 then
				if pcall_result2_15 == true then
					i_18 = "HolsteredRod_"
					v_18 = LocalPlayer_upvr_2.UserId
					i_18 = task.wait
					v_18 = 0.1
					i_18(v_18)
					i_18 = Character_24_upvr:FindFirstChild(i_18..v_18.."_ROD_"..any_gsub_result1_2)
					var1434_upvw = i_18
					i_18 = var1434_upvw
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
				if pcall_result2_15 == "HAS_SKIN" then
					i_18 = "[FishingRod] ?? Player has skin - server will use RodSkinService"
					print(i_18)
				else
					i_18 = "[FishingRod] ?? Server failed to create holstered rod:"
					v_18 = pcall_result2_15
					warn(i_18, v_18)
				end
			end
			warn("[FishingRod] ?? Error calling CreateHolsteredRod:", pcall_result2_15)
			return
		end
		pcall_result2_15 = "[FishingRod] ?? Server remote not available - using client fallback (may not replicate)"
		warn(pcall_result2_15)
		local UpperTorso_2 = Character_24_upvr:FindFirstChild("UpperTorso")
		if not UpperTorso_2 then
			UpperTorso_2 = Character_24_upvr:FindFirstChild("Torso")
		end
		if not UpperTorso_2 then return end
		pcall_result2_15 = Parent_upvr_2:FindFirstChild("Handle"):Clone()
		var1434_upvw = pcall_result2_15
		pcall_result2_15 = var1434_upvw
		pcall_result2_15.Name = "HolsteredRod_"..getToolId_result1_upvr
		pcall_result2_15 = var1434_upvw
		pcall_result2_15.CanCollide = false
		pcall_result2_15 = var1434_upvw
		pcall_result2_15.Transparency = 0
		pcall_result2_15 = var1434_upvw
		pcall_result2_15.Massless = true
		pcall_result2_15 = Instance.new("Weld")
		local var1471 = pcall_result2_15
		var1471.Part0 = UpperTorso_2
		var1471.Part1 = var1434_upvw
		var1471.C0 = CFrame.new(-0.4, 0.3, 0.9) * CFrame.Angles(0, math.pi, -0.7853981633974483)
		var1471.C1 = CFrame.new(0, 0, 0)
		var1471.Parent = var1434_upvw
		var1434_upvw.Parent = Character_24_upvr
		for _, v_20 in ipairs(var1434_upvw:GetDescendants()) do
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
		[3]: var1434_upvw (read and write)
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
		local any_gsub_result1_4 = Parent_upvr_2.Name:gsub(" ROD$", "")
		local var1486_upvr = "ROD_"..any_gsub_result1_4
		print("[FishingRod] 🎨 Checking skin for equipped rod:", var1486_upvr)
		local RodSkin_2 = ReplicatedStorage_upvr_2:WaitForChild("RodSkin", 3)
		if not RodSkin_2 then return end
		local ToServer_3 = RodSkin_2:FindFirstChild("ToServer")
		if not ToServer_3 then return end
		local GetEquippedSkins_upvr_2 = ToServer_3:FindFirstChild("GetEquippedSkins")
		if not GetEquippedSkins_upvr_2 then return end
		local pcall_result1_10, pcall_result2_10 = pcall(function() -- Line 4086
			--[[ Upvalues[1]:
				[1]: GetEquippedSkins_upvr_2 (readonly)
			]]
			return GetEquippedSkins_upvr_2:InvokeServer()
		end)
		if not pcall_result1_10 or not pcall_result2_10 then
			print("[FishingRod] ⚠️ Failed to get equipped skins")
			return
		end
		local var1493 = pcall_result2_10[var1486_upvr]
		local EquippedSkin_2 = Parent_upvr_2:GetAttribute("EquippedSkin")
		if EquippedSkin_2 and EquippedSkin_2 == var1493 then
			print("[FishingRod] ✅ Tool is already skinned server-side (", EquippedSkin_2, ") - Skipping visual override")
			return
		end
		if not var1493 then
			print("[FishingRod] ℹ️ No skin equipped for:", var1486_upvr)
			local DefaultHandle_2 = Parent_upvr_2:FindFirstChild("DefaultHandle")
			if DefaultHandle_2 then
				DefaultHandle_2.Name = "Handle"
				DefaultHandle_2.Transparency = 0
				print("[FishingRod] ✅ Restored default Handle")
			end
			return
		end
		print("[FishingRod] 🎨 Equipped skin found:", var1493)
		local GetHolsteredRodSkinModel_upvr_3 = ToServer_3:FindFirstChild("GetHolsteredRodSkinModel")
		if not GetHolsteredRodSkinModel_upvr_3 then return end
		local pcall_result1_9, pcall_result2_14 = pcall(function() -- Line 4125
			--[[ Upvalues[2]:
				[1]: GetHolsteredRodSkinModel_upvr_3 (readonly)
				[2]: var1486_upvr (readonly)
			]]
			return GetHolsteredRodSkinModel_upvr_3:InvokeServer(var1486_upvr, true)
		end)
		if pcall_result1_9 and pcall_result2_14 == true then
			local var1500 = "TempSkinVisual_"..var1486_upvr
			local SOME_12 = Character_22:WaitForChild(var1500, 2)
			local var1502
			if SOME_12 then
				var1502 = print
				var1502("[FishingRod] ✅ Got temporary skin Model:", var1500)
				var1502 = ipairs(SOME_12:GetDescendants())
				local ipairs_result1_15, ipairs_result2, ipairs_result3_14 = ipairs(SOME_12:GetDescendants())
				for i_21, v_21 in ipairs_result1_15, ipairs_result2, ipairs_result3_14 do
					if v_21:IsA("BasePart") then
						v_21.Anchored = false
						v_21.CanCollide = false
						v_21.Massless = true
					end
				end
				ipairs_result1_15 = print
				ipairs_result1_15("[FishingRod] 🔧 Temporary Model parts set non-collidable")
				ipairs_result1_15 = SOME_12:FindFirstChild("Handle")
				if not ipairs_result1_15 then
					i_21 = any_gsub_result1_4
					ipairs_result1_15 = SOME_12:FindFirstChild(i_21)
				end
				if not ipairs_result1_15 then
					local ipairs_result1_14, ipairs_result2_11, ipairs_result3_37 = ipairs(SOME_12:GetChildren())
					for i_22, v_22 in ipairs_result1_14, ipairs_result2_11, ipairs_result3_37 do
						if v_22:IsA("BasePart") and not v_22.Name:match("Beam") then
							if not v_22.Name:match("BOBBER") then
								ipairs_result1_15 = v_22
								break
							end
						end
					end
				end
				if ipairs_result1_15 then
					ipairs_result3_37 = ipairs_result1_15.Name
					print("[FishingRod] 🎨 Found skin Handle:", ipairs_result3_37)
					ipairs_result3_37 = "Handle"
					local SOME_7 = Parent_upvr_2:FindFirstChild(ipairs_result3_37)
					if SOME_7 then
						SOME_7.Transparency = 1
						i_22 = "SkinVisual"
						local SOME_10 = SOME_7:FindFirstChild(i_22)
						if SOME_10 then
							ipairs_result3_37 = SOME_10:Destroy
							ipairs_result3_37()
						end
						ipairs_result3_37 = ipairs_result1_15:Clone()
						i_22 = "SkinVisual"
						ipairs_result3_37.Name = i_22
						i_22 = false
						ipairs_result3_37.Anchored = i_22
						i_22 = false
						ipairs_result3_37.CanCollide = i_22
						i_22 = true
						ipairs_result3_37.Massless = i_22
						i_22 = SOME_7.CFrame
						ipairs_result3_37.CFrame = i_22
						ipairs_result3_37.Parent = SOME_7
						i_22 = Instance.new
						v_22 = "Weld"
						i_22 = i_22(v_22)
						i_22.Part0 = SOME_7
						i_22.Part1 = ipairs_result3_37
						v_22 = CFrame.new()
						i_22.C0 = v_22
						i_22.Parent = ipairs_result3_37
						v_22 = print
						v_22("[FishingRod] ✅ Applied skin visual to equipped rod (as child of Handle)!")
						v_22 = print
						v_22("[FishingRod] 🎨 Skin visual size:", ipairs_result3_37.Size)
					else
						ipairs_result3_37 = "[FishingRod] ⚠️ No Handle found in tool!"
						warn(ipairs_result3_37)
					end
				else
					warn("[FishingRod] ⚠️ Skin Handle not found in Model")
				end
				SOME_12:Destroy()
				print("[FishingRod] 🗑 Cleaned up temporary skin Model")
			else
				warn("[FishingRod] ⚠️ Timeout waiting for skin Model")
			end
		end
		print("[FishingRod] ℹ️ Server returned:", pcall_result2_14)
		-- KONSTANTERROR: [2] 3. Error Block 93 end (CF ANALYSIS FAILED)
	end
end
local getOrCreateBindable_result1_upvw_4 = getOrCreateBindable_upvr("MinigameStart")
local getOrCreateBindable_result1_upvw_5 = getOrCreateBindable_upvr("MinigameEnd")
Parent_upvr_2.Equipped:Connect(function() -- Line 4223
	--[[ Upvalues[24]:
		[1]: var931_upvw (read and write)
		[2]: LocalPlayer_upvr_2 (readonly)
		[3]: Parent_upvr_2 (readonly)
		[4]: removeHolsteredRod_upvr (readonly)
		[5]: broadcastToolId_upvr (readonly)
		[6]: getToolId_result1_upvr (readonly)
		[7]: ClientState_upvr_2 (readonly)
		[8]: tbl_32_upvr (readonly)
		[9]: getOrCreateBindable_result1_upvw_8 (read and write)
		[10]: getOrCreateBindable_upvr (readonly)
		[11]: getOrCreateBindable_upvr_result1_upvw (read and write)
		[12]: getOrCreateBindable_result1_upvw_7 (read and write)
		[13]: getOrCreateBindable_result1_upvw_4 (read and write)
		[14]: getOrCreateBindable_result1_upvw_5 (read and write)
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
	local Character_19 = LocalPlayer_upvr_2.Character
	if Character_19 then
		local class_Humanoid_8 = Character_19:FindFirstChildOfClass("Humanoid")
		if class_Humanoid_8 and class_Humanoid_8.WalkSpeed == 0 then
			class_Humanoid_8.WalkSpeed = 16
			if class_Humanoid_8.UseJumpPower then
				class_Humanoid_8.JumpPower = 50
			else
				class_Humanoid_8.JumpHeight = 7.2
			end
			print("[FishingRod] 🔧 FORCE RESTORED Humanoid movement on equip (was stuck)")
		end
	end
	local PlayerGui_2 = LocalPlayer_upvr_2:FindFirstChild("PlayerGui")
	if PlayerGui_2 then
		local VignetteEffect_4 = PlayerGui_2:FindFirstChild("VignetteEffect")
		if VignetteEffect_4 then
			VignetteEffect_4:Destroy()
			print("[FishingRod] 🧹 Cleaned up orphaned VignetteEffect")
		end
		local FishingMinigameGUI_2 = PlayerGui_2:FindFirstChild("FishingMinigameGUI")
		if FishingMinigameGUI_2 then
			FishingMinigameGUI_2:Destroy()
			print("[FishingRod] 🧹 Cleaned up orphaned FishingMinigameGUI")
		end
	end
	local CurrentCamera_3 = workspace.CurrentCamera
	if CurrentCamera_3 then
		local MinigameColor_3 = CurrentCamera_3:FindFirstChild("MinigameColor")
		if MinigameColor_3 then
			MinigameColor_3:Destroy()
			print("[FishingRod] 🧹 Cleaned up orphaned MinigameColor effect")
		end
		local MinigameBlur_2 = CurrentCamera_3:FindFirstChild("MinigameBlur")
		if MinigameBlur_2 then
			MinigameBlur_2:Destroy()
			print("[FishingRod] 🧹 Cleaned up orphaned MinigameBlur effect")
		end
	end
	local Character_25 = LocalPlayer_upvr_2.Character
	if Character_25 then
		local HumanoidRootPart_16 = Character_25:FindFirstChild("HumanoidRootPart")
		if HumanoidRootPart_16 then
			local AssemblyLinearVelocity_3 = HumanoidRootPart_16.AssemblyLinearVelocity
			local Magnitude = Vector3.new(AssemblyLinearVelocity_3.X, 0, AssemblyLinearVelocity_3.Z).Magnitude
			if 0.5 < Magnitude then
				print("[FishingRod] ?? BLOCKED - Cannot equip while moving! Velocity:", math.floor(Magnitude * 100) / 100)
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
		tbl_32_upvr.isActive = true
		print("[Client] ?? Ensuring events exist for tool:", getToolId_result1_upvr)
		getOrCreateBindable_result1_upvw_8 = getOrCreateBindable_upvr("StartMeter")
		getOrCreateBindable_upvr_result1_upvw = getOrCreateBindable_upvr("StopMeter")
		getOrCreateBindable_result1_upvw_7 = getOrCreateBindable_upvr("ThrowState")
		getOrCreateBindable_result1_upvw_4 = getOrCreateBindable_upvr("MinigameStart")
		getOrCreateBindable_result1_upvw_5 = getOrCreateBindable_upvr("MinigameEnd")
		print("[Client] ? All events ready for mobile button")
		setupMobileEventConnections_upvr()
		print("[Client] ? Mobile event handlers reconnected")
		task.wait(0.05)
		setState_upvr("IDLE")
		ClientState_upvr_2.equipped = true
		if not var976_upvw then
			local var1530 = "FishingState_"..LocalPlayer_upvr_2.UserId
			var976_upvw = ReplicatedStorage_upvr_2:FindFirstChild(var1530)
			if not var976_upvw then
				var976_upvw = Instance.new("BindableEvent")
				var976_upvw.Name = var1530
				var976_upvw.Parent = ReplicatedStorage_upvr_2
			end
		end
		local var1531 = var976_upvw
		if var1531 then
			var1531:Fire({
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
					local GetOwnedRods_upvr_2 = ToServer_5:FindFirstChild("GetOwnedRods")
					if GetOwnedRods_upvr_2 then
						local pcall_result1_14, pcall_result2_4 = pcall(function() -- Line 4374
							--[[ Upvalues[1]:
								[1]: GetOwnedRods_upvr_2 (readonly)
							]]
							return GetOwnedRods_upvr_2:InvokeServer()
						end)
						if pcall_result1_14 and pcall_result2_4 then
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
		local Character_18_upvr = LocalPlayer_upvr_2.Character
		if not Character_18_upvr then return end
		local HumanoidRootPart_13_upvr = Character_18_upvr:FindFirstChild("HumanoidRootPart")
		if not HumanoidRootPart_13_upvr then return end
		local var1553_upvw
		local var1554_upvw = 0
		local var1555_upvw = false
		local var1556_upvw = 0
		local var1557_upvw = false
		local var1558_upvw = false
		var1553_upvw = RunService_upvr.Heartbeat:Connect(function() -- Line 4435
			--[[ Upvalues[13]:
				[1]: Character_18_upvr (readonly)
				[2]: var1553_upvw (read and write)
				[3]: HumanoidRootPart_13_upvr (readonly)
				[4]: Parent_upvr_2 (copied, readonly)
				[5]: ClientState_upvr_2 (copied, readonly)
				[6]: var1554_upvw (read and write)
				[7]: var1555_upvw (read and write)
				[8]: var1556_upvw (read and write)
				[9]: var1557_upvw (read and write)
				[10]: createHolsteredRod_upvr (copied, readonly)
				[11]: LocalPlayer_upvr_2 (copied, readonly)
				[12]: var1558_upvw (read and write)
				[13]: removeHolsteredRod_upvr (copied, readonly)
			]]
			-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
			-- KONSTANTERROR: [2] 3. Error Block 89 start (CF ANALYSIS FAILED)
			local var1559
			if not var1559 then
				-- KONSTANTERROR: [6] 6. Error Block 70 start (CF ANALYSIS FAILED)
				var1559 = var1553_upvw
				if var1559 then
					var1559 = var1553_upvw:Disconnect
					var1559()
					var1559 = nil
					var1553_upvw = var1559
				end
				do
					return
				end
				-- KONSTANTERROR: [6] 6. Error Block 70 end (CF ANALYSIS FAILED)
			end
			var1559 = HumanoidRootPart_13_upvr
			local function INLINED_10() -- Internal function, doesn't exist in bytecode
				var1559 = HumanoidRootPart_13_upvr.Parent
				return var1559
			end
			if not var1559 or not INLINED_10() then
				var1559 = var1553_upvw
				if var1559 then
					var1559 = var1553_upvw:Disconnect
					var1559()
					var1559 = nil
					var1553_upvw = var1559
				end
			else
				var1559 = Parent_upvr_2
				local function INLINED_11() -- Internal function, doesn't exist in bytecode
					var1559 = Parent_upvr_2.Parent
					return var1559
				end
				if not var1559 or not INLINED_11() then
					var1559 = var1553_upvw
					if var1559 then
						var1559 = var1553_upvw:Disconnect
						var1559()
						var1559 = nil
						var1553_upvw = var1559
					end
					return
				end
				if Parent_upvr_2.Parent ~= Character_18_upvr then
					var1559 = false
				else
					var1559 = true
				end
				local var1560
				if ClientState_upvr_2.state ~= "IDLE" and var1559 then return end
				local tick_result1_2 = tick()
				if tick_result1_2 - var1554_upvw < 0.1 then return end
				var1554_upvw = tick_result1_2
				local AssemblyLinearVelocity_2 = HumanoidRootPart_13_upvr.AssemblyLinearVelocity
				var1560 = Vector3.new(AssemblyLinearVelocity_2.X, 0, AssemblyLinearVelocity_2.Z)
				local Magnitude_4 = var1560.Magnitude
				if 0.5 >= Magnitude_4 then
					var1560 = false
				else
					var1560 = true
				end
				if var1560 and not var1555_upvw then
					if var1559 and 0.3 <= tick_result1_2 - var1556_upvw then
						if not Parent_upvr_2 or not Parent_upvr_2.Parent then
							print("[FishingRod] ?? Tool destroyed during auto-unequip check")
							return
						end
						var1555_upvw = true
						var1557_upvw = true
						var1556_upvw = tick_result1_2
						print("[FishingRod] ? Player moving - AUTO UNEQUIP (velocity:", math.floor(Magnitude_4 * 100) / 100, ')')
						createHolsteredRod_upvr()
						Parent_upvr_2.Parent = LocalPlayer_upvr_2.Backpack
					end
				end
				if not var1560 and var1555_upvw and var1557_upvw and not var1558_upvw then
					print("[FishingRod] ?? RE-EQUIP CONDITIONS MET - Velocity:", math.floor(Magnitude_4 * 100) / 100)
					if 0.3 <= tick_result1_2 - var1556_upvw then
						if Parent_upvr_2.Parent == LocalPlayer_upvr_2.Backpack then
							print("[FishingRod] ? Player stopped - TRIGGERING AUTO RE-EQUIP")
							var1558_upvw = true
							var1556_upvw = tick_result1_2
							task.spawn(function() -- Line 4528
								--[[ Upvalues[7]:
									[1]: removeHolsteredRod_upvr (copied, readonly)
									[2]: Parent_upvr_2 (copied, readonly)
									[3]: LocalPlayer_upvr_2 (copied, readonly)
									[4]: Character_18_upvr (copied, readonly)
									[5]: var1555_upvw (copied, read and write)
									[6]: var1557_upvw (copied, read and write)
									[7]: var1558_upvw (copied, read and write)
								]]
								removeHolsteredRod_upvr()
								task.wait(0.05)
								if Parent_upvr_2 then
									if Parent_upvr_2.Parent == LocalPlayer_upvr_2.Backpack then
										Parent_upvr_2.Parent = Character_18_upvr
										print("[FishingRod] ? Auto re-equip completed")
										task.wait(0.1)
										var1555_upvw = false
										var1557_upvw = false
										var1558_upvw = false
										return
									end
								end
								print("[FishingRod] ?? Auto re-equip cancelled - tool moved")
								var1555_upvw = false
								var1557_upvw = false
								var1558_upvw = false
							end)
						else
							print("[FishingRod] ?? Cannot auto re-equip - rod not in backpack")
							var1555_upvw = false
							var1557_upvw = false
						end
					else
						print("[FishingRod] ?? Waiting for debounce:", math.floor(((0.3) - (tick_result1_2 - var1556_upvw)) * 100) / 100, "s remaining")
					end
				end
				if not var1560 and var1555_upvw and not var1557_upvw then
					var1555_upvw = false
					print("[FishingRod] ?? Reset isMoving (no re-equip needed)")
				end
				-- KONSTANTERROR: [2] 3. Error Block 89 end (CF ANALYSIS FAILED)
			end
		end)
		ClientState_upvr_2.autoUnequipConnection = var1553_upvw
	end
end)
Parent_upvr_2.Unequipped:Connect(function() -- Line 4577
	--[[ Upvalues[23]:
		[1]: getToolId_result1_upvr (readonly)
		[2]: cancelClientBiteTimer_upvr (readonly)
		[3]: var931_upvw (read and write)
		[4]: broadcastToolUnequipped_upvr (readonly)
		[5]: var1268_upvw (read and write)
		[6]: var1269_upvw (read and write)
		[7]: ClientState_upvr_2 (readonly)
		[8]: tbl_32_upvr (readonly)
		[9]: var1056_upvr (readonly)
		[10]: setState_upvr (readonly)
		[11]: var1267_upvw (read and write)
		[12]: var976_upvw (read and write)
		[13]: LocalPlayer_upvr_2 (readonly)
		[14]: ReplicatedStorage_upvr_2 (readonly)
		[15]: showUI_upvr (readonly)
		[16]: tbl_46_upvw (read and write)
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
	local var1570
	if var931_upvw then
		var931_upvw:Enable()
	end
	broadcastToolUnequipped_upvr()
	if var1268_upvw then
		function var1570() -- Line 4591
			--[[ Upvalues[1]:
				[1]: var1268_upvw (copied, read and write)
			]]
			var1268_upvw:Disconnect()
		end
		pcall(var1570)
		var1268_upvw = nil
		var1570 = "[Client] ?? StartMeter disconnected"
		print(var1570)
	end
	if var1269_upvw then
		function var1570() -- Line 4596
			--[[ Upvalues[1]:
				[1]: var1269_upvw (copied, read and write)
			]]
			var1269_upvw:Disconnect()
		end
		pcall(var1570)
		var1269_upvw = nil
		var1570 = "[Client] ?? StopMeter disconnected"
		print(var1570)
	end
	var1570 = ClientState_upvr_2
	if var1570.autoUnequipConnection then
		function var1570() -- Line 4603
			--[[ Upvalues[1]:
				[1]: ClientState_upvr_2 (copied, readonly)
			]]
			ClientState_upvr_2.autoUnequipConnection:Disconnect()
		end
		pcall(var1570)
		var1570 = nil
		ClientState_upvr_2.autoUnequipConnection = var1570
		var1570 = "[Client] ?? Auto unequip tracking disconnected"
		print(var1570)
	end
	var1570 = false
	tbl_32_upvr.isActive = var1570
	var1570 = ClientState_upvr_2
	if var1570.state ~= "IDLE" then
		var1570 = ClientState_upvr_2
		if var1570.state ~= "UNEQUIPPED" then
			var1570 = "[FishingRod] Force retract - tool unequipped during fishing"
			print(var1570)
			function var1570() -- Line 4614
				--[[ Upvalues[2]:
					[1]: var1056_upvr (copied, readonly)
					[2]: getToolId_result1_upvr (copied, readonly)
				]]
				var1056_upvr:FireServer(getToolId_result1_upvr)
			end
			pcall(var1570)
		end
	end
	var1570 = "UNEQUIPPED"
	setState_upvr(var1570)
	var1570 = "[Client] ? Events kept persistent for:"
	print(var1570, getToolId_result1_upvr)
	var1570 = false
	ClientState_upvr_2.equipped = var1570
	var1570 = false
	ClientState_upvr_2.meterActive = var1570
	var1570 = false
	ClientState_upvr_2.minigameActive = var1570
	var1267_upvw = false
	var1570 = nil
	ClientState_upvr_2.lastCatchResult = var1570
	var1570 = 0
	ClientState_upvr_2.catchResultTime = var1570
	var1570 = nil
	ClientState_upvr_2.pendingThrowPower = var1570
	var1570 = var976_upvw
	if not var1570 then
		var1570 = "FishingState_"..LocalPlayer_upvr_2.UserId
		var976_upvw = ReplicatedStorage_upvr_2:FindFirstChild(var1570)
		if not var976_upvw then
			var976_upvw = Instance.new("BindableEvent")
			var976_upvw.Name = var1570
			var976_upvw.Parent = ReplicatedStorage_upvr_2
		end
	end
	local var1571 = var976_upvw
	if var1571 then
		var1570 = var1571:Fire
		var1570({
			state = "UNEQUIPPED";
			isActive = false;
			toolId = getToolId_result1_upvr;
		})
	end
	var1570 = false
	showUI_upvr(var1570)
	var1570 = tbl_46_upvw
	var1570 = 0
	if var1570 < #var1570 then
		var1570 = "[FishingRod] Restored"
		print(var1570, #tbl_46_upvw, "idle animations")
		tbl_46_upvw = {}
	end
	var1570 = LocalPlayer_upvr_2
	local Character_16 = var1570.Character
	var1570 = Character_16
	if var1570 then
		var1570 = Character_16:FindFirstChildOfClass("Humanoid")
	end
	if Character_16 then
		local HumanoidRootPart_6 = Character_16:FindFirstChild("HumanoidRootPart")
	end
	if var1570 then
		var1570.WalkSpeed = 16
		if var1570.UseJumpPower then
			var1570.JumpPower = 50
		else
			var1570.JumpHeight = 7.2
		end
		var1570.AutoRotate = true
		var1570.PlatformStand = false
		var1570:SetStateEnabled(Enum.HumanoidStateType.Running, true)
		var1570:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics, true)
		var1570:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
		var1570:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
		var1570:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
		var1570:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
	end
	if HumanoidRootPart_6 and HumanoidRootPart_6.Anchored then
		HumanoidRootPart_6.Anchored = false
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
	local FishingMinigameGUI_4_upvr = LocalPlayer_upvr_2:WaitForChild("PlayerGui"):FindFirstChild("FishingMinigameGUI")
	if FishingMinigameGUI_4_upvr then
		pcall(function() -- Line 4707
			--[[ Upvalues[1]:
				[1]: FishingMinigameGUI_4_upvr (readonly)
			]]
			FishingMinigameGUI_4_upvr:Destroy()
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
		local Character_46 = LocalPlayer_upvr_2.Character
		if Character_46 then
			local class_Humanoid_16 = Character_46:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart_5 = Character_46:FindFirstChild("HumanoidRootPart")
			if class_Humanoid_16 then
				class_Humanoid_16.WalkSpeed = 16
				if class_Humanoid_16.UseJumpPower then
					class_Humanoid_16.JumpPower = 50
				else
					class_Humanoid_16.JumpHeight = 7.2
				end
				class_Humanoid_16.AutoRotate = true
				class_Humanoid_16.PlatformStand = false
				class_Humanoid_16:SetStateEnabled(Enum.HumanoidStateType.Running, true)
				class_Humanoid_16:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics, true)
				class_Humanoid_16:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			end
			if HumanoidRootPart_5 then
				if HumanoidRootPart_5.Anchored then
					HumanoidRootPart_5.Anchored = false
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
	local var1583
	if arg1:WaitForChild("Humanoid", 5) then
		forceRestoreMovement_upvr()
	elseif var931_upvw then
		var931_upvw:Enable()
	end
	print("[FishingRod] Controls FULLY restored on CharacterAdded (respawn fix)")
	var1583 = "PlayerGui"
	local SOME_8 = LocalPlayer_upvr_2:FindFirstChild(var1583)
	if SOME_8 then
		local VignetteEffect_3 = SOME_8:FindFirstChild("VignetteEffect")
		if VignetteEffect_3 then
			var1583 = VignetteEffect_3:Destroy
			var1583()
		end
		var1583 = SOME_8:FindFirstChild("FishingMinigameGUI")
		if var1583 then
			var1583:Destroy()
		end
	end
	var1583 = workspace
	local CurrentCamera_2 = var1583.CurrentCamera
	if CurrentCamera_2 then
		var1583 = CurrentCamera_2:FindFirstChild("MinigameColor")
		if var1583 then
			var1583:Destroy()
		end
		local MinigameBlur_3 = CurrentCamera_2:FindFirstChild("MinigameBlur")
		if MinigameBlur_3 then
			MinigameBlur_3:Destroy()
		end
	end
	var1583 = print
	var1583("[FishingRod] Cleaned up orphaned effects on CharacterAdded")
	var1583 = arg1:WaitForChild
	var1583("HumanoidRootPart")
	var1583 = task.wait
	var1583(0.5)
	if Parent_upvr_2.Parent ~= LocalPlayer_upvr_2.Backpack then
		var1583 = false
	else
		var1583 = true
	end
	if Parent_upvr_2.Parent ~= arg1 then
	else
	end
	if var1583 and not true then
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
		[2]: tbl_32_upvr (readonly)
		[3]: cleanupUI_upvr (readonly)
		[4]: AnimationManager_upvr (readonly)
	]]
	if not arg2 then
		print("[FishingRod] ?? Tool destroyed - emergency cleanup")
		removeHolsteredRod_upvr()
		tbl_32_upvr.isActive = false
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
		local var1592 = "FishingState_"..LocalPlayer_upvr_2.UserId
		var976_upvw = ReplicatedStorage_upvr_2:FindFirstChild(var1592)
		if not var976_upvw then
			var976_upvw = Instance.new("BindableEvent")
			var976_upvw.Name = var1592
			var976_upvw.Parent = ReplicatedStorage_upvr_2
		end
	end
	local var1593 = var976_upvw
	if var1593 then
		var1593:Fire({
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
	local Character_12 = LocalPlayer_upvr_2.Character
	if Character_12 then
		local class_Humanoid_11 = Character_12:FindFirstChildOfClass("Humanoid")
		local HumanoidRootPart_11 = Character_12:FindFirstChild("HumanoidRootPart")
		print("[FishingRod] ========== STARTUP MOVEMENT CHECK ==========")
		if class_Humanoid_11 then
			print("[FishingRod]   WalkSpeed:", class_Humanoid_11.WalkSpeed)
			print("[FishingRod]   AutoRotate:", class_Humanoid_11.AutoRotate)
			print("[FishingRod]   PlatformStand:", class_Humanoid_11.PlatformStand)
			print("[FishingRod]   Running enabled:", class_Humanoid_11:GetStateEnabled(Enum.HumanoidStateType.Running))
		end
		if HumanoidRootPart_11 then
			print("[FishingRod]   HRP Anchored:", HumanoidRootPart_11.Anchored)
		end
		if class_Humanoid_11 then
			class_Humanoid_11.WalkSpeed = 16
			if class_Humanoid_11.UseJumpPower then
				class_Humanoid_11.JumpPower = 50
			else
				class_Humanoid_11.JumpHeight = 7.2
			end
			class_Humanoid_11.AutoRotate = true
			class_Humanoid_11.PlatformStand = false
			class_Humanoid_11:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			class_Humanoid_11:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics, true)
			class_Humanoid_11:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			class_Humanoid_11:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
			class_Humanoid_11:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
			class_Humanoid_11:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			print("[FishingRod] ✅ STARTUP: All humanoid properties restored")
		end
		if HumanoidRootPart_11 and HumanoidRootPart_11.Anchored then
			HumanoidRootPart_11.Anchored = false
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
		local Character_11 = LocalPlayer_upvr_2.Character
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
