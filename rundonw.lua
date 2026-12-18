local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local VirtualInputManager = game:GetService("VirtualInputManager")
local GuiService = game:GetService("GuiService")

repeat task.wait() until Players.LocalPlayer
local LocalPlayer = Players.LocalPlayer

local currentCam = Workspace.CurrentCamera
Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
	currentCam = Workspace.CurrentCamera
end)

-- ==========================================
-- ค่าเริ่มต้น
-- ==========================================
local ESP_ENABLED = false
local VISIBLE_COLOR = Color3.fromRGB(60, 235, 120)
local HIDDEN_COLOR = Color3.fromRGB(255, 80, 80)
local TEAM_COLOR = Color3.fromRGB(80, 160, 255)
local SHOW_TEAMMATES = false

local EXPAND_HITBOX = false
local HITBOX_PART = "Head"
local HITBOX_SIZE = Vector3.new(2.3, 2.3, 2.3)
local HITBOX_TRANSPARENCY = 0.7

local NO_RECOIL_VALUE = false
local RECOIL_COMPENSATION = 1.0   -- 0-1 ความแรงในการตัดแรงดีดกล้อง
local RECOIL_NAMES = {"recoil", "kick", "shake", "spread", "climb", "bounce"}

local BULLET_TRACER = false
local TRACER_COLOR = Color3.fromRGB(0, 255, 255)
local TRACER_THICKNESS = 0.12
local TRACER_FADE_TIME = 0.35
local TRACER_FIRE_RATE = 0.1

local Settings = {
	Enabled = false,
	AimMode = "360",
	FOV_Radius = 200,
	Range = 800,
	Show_FOV = false,
	TargetPart = "Head",
	WallCheck = false,
	SpoofMode = "Rotate",
}
local TEAM_CHECK = false

-- Aimbot (ลากกล้องเข้าหาเป้าแบบสมูท)
local AIMBOT_ENABLED = false
local AIMBOT_SMOOTHNESS = 0.6     -- 0 = ล็อกทันที, 0.95 = ช้า/นุ่มมาก
local AIMBOT_ACTIVATION = "RMB"   -- "RMB" = กดค้างคลิกขวา, "Always" = ทำงานตลอด
local aimbotKeyDown = false
local aimbotEngaged = false      -- true ขณะที่ Aimbot กำลังล็อกเป้า
local AIMBOT_REDIRECT_BULLET = true  -- ให้กระสุนพุ่งเข้าเป้าที่ล็อกอยู่ด้วย

local AUTO_SHOOT_ENABLED = false
local HOLD_GRACE = 0.12
local WALLCHECK_INTERVAL = 0.06   -- รอบการเช็คกำแพง (วินาที)
local MAX_CANDIDATES = 12         -- เช็คกำแพงสูงสุดกี่คนต่อรอบ

local SPEED_ENABLED = false
local SPEED_VALUE = 50

local enemyHighlights = {}
local espHighlights = {}
local hitboxChars = {}

local function makeExcludeFilter()
	local filter = {}
	local myChar = LocalPlayer.Character
	if myChar then table.insert(filter, myChar) end
	if currentCam then table.insert(filter, currentCam) end
	return filter
end

local FOVCircle = nil
pcall(function()
	FOVCircle = Drawing.new("Circle")
	FOVCircle.Thickness = 1.5
	FOVCircle.NumSides = 64
	FOVCircle.Radius = 9
	FOVCircle.Filled = false
	FOVCircle.Visible = false
	FOVCircle.Color = Color3.fromRGB(255, 255, 255)
end)

-- ==========================================
-- ESP + Hitbox
-- ==========================================
local function handleCharacter(player, character)
	task.wait(0.2)
	if not character or not character.Parent then return end
	local isTeammate = (player.Team ~= nil and player.Team == LocalPlayer.Team)
	if isTeammate and not SHOW_TEAMMATES then return end

	local old = character:FindFirstChild("UniversalESP")
	if old then old:Destroy() end

	if ESP_ENABLED then
		local highlight = Instance.new("Highlight")
		highlight.Name = "UniversalESP"
		highlight.Adornee = character
		highlight.FillColor = isTeammate and TEAM_COLOR or HIDDEN_COLOR
		highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
		highlight.FillTransparency = 0.5
		highlight.OutlineTransparency = 0
		highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		highlight.Enabled = true
		highlight.Parent = character

		espHighlights[character] = highlight
		if not isTeammate then enemyHighlights[character] = highlight end
	end

	character.AncestryChanged:Connect(function(_, parent)
		if not parent then
			espHighlights[character] = nil
			enemyHighlights[character] = nil
			hitboxChars[character] = nil
		end
	end)

	if not isTeammate then
		local head = character:FindFirstChild(HITBOX_PART)
		if head and head:IsA("BasePart") and not hitboxChars[character] then
			hitboxChars[character] = {
				head = head,
				orig = {Size = head.Size, Transparency = head.Transparency, CanCollide = head.CanCollide, Massless = head.Massless},
			}
			if EXPAND_HITBOX then
				head.Size = HITBOX_SIZE
				head.Transparency = HITBOX_TRANSPARENCY
				head.CanCollide = false
				head.Massless = true
			end
		end
	end
end

local function applyESPAndHitbox(player)
	if player == LocalPlayer then return end
	if player.Character then task.spawn(handleCharacter, player, player.Character) end
	player.CharacterAdded:Connect(function(character)
		handleCharacter(player, character)
	end)
end

for _, player in ipairs(Players:GetPlayers()) do applyESPAndHitbox(player) end
Players.PlayerAdded:Connect(applyESPAndHitbox)

-- ==========================================
-- เช็คกำแพง (ยิงจากหัวเรา)
-- ==========================================
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.IgnoreWater = true

local function isCharacterVisible(character)
	local targetPart = character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart")
	if not targetPart then return false end
	local myChar = LocalPlayer.Character
	local originPart = myChar and (myChar:FindFirstChild("Head") or myChar:FindFirstChild("HumanoidRootPart"))
	if not originPart then
		if not currentCam then return false end
		originPart = currentCam
	end
	local origin = originPart.Position or originPart.CFrame.Position
	rayParams.FilterDescendantsInstances = makeExcludeFilter()
	local result = Workspace:Raycast(origin, targetPart.Position - origin, rayParams)
	if not result then return true end
	return result.Instance:IsDescendantOf(character)
end

-- ESP อัปเดตสี (รอบ 0.1 วิ)
task.spawn(function()
	while task.wait(0.1) do
		for character, highlight in pairs(enemyHighlights) do
			if character and character.Parent and highlight and highlight.Parent then
				highlight.FillColor = isCharacterVisible(character) and VISIBLE_COLOR or HIDDEN_COLOR
			else
				enemyHighlights[character] = nil
				hitboxChars[character] = nil
			end
		end
	end
end)

-- ==========================================
-- No Recoil
-- ==========================================
local function isRecoilKey(keyName)
	local lowerKey = string.lower(tostring(keyName))
	for _, word in ipairs(RECOIL_NAMES) do
		if string.find(lowerKey, word) then return true end
	end
	return false
end

local function cleanTableRecoil(tbl, visited)
	visited = visited or {}
	if visited[tbl] then return end
	visited[tbl] = true
	if setreadonly then pcall(setreadonly, tbl, false) end
	for k, v in pairs(tbl) do
		if isRecoilKey(k) then
			if type(v) == "number" then pcall(function() tbl[k] = 0 end)
			elseif typeof(v) == "Vector3" then pcall(function() tbl[k] = Vector3.zero end)
			elseif typeof(v) == "Vector2" then pcall(function() tbl[k] = Vector2.zero end) end
		elseif type(v) == "table" then
			cleanTableRecoil(v, visited)
		end
	end
end

local function removeToolRecoil(tool)
	if not NO_RECOIL_VALUE or not tool or not tool:IsA("Tool") then return end
	for attrName, attrVal in pairs(tool:GetAttributes()) do
		if type(attrVal) == "number" and isRecoilKey(attrName) then tool:SetAttribute(attrName, 0) end
	end
	for _, descendant in ipairs(tool:GetDescendants()) do
		if (descendant:IsA("NumberValue") or descendant:IsA("IntValue")) and isRecoilKey(descendant.Name) then
			descendant.Value = 0
		elseif descendant:IsA("ModuleScript") then
			local success, moduleData = pcall(require, descendant)
			if success and type(moduleData) == "table" then cleanTableRecoil(moduleData) end
		end
	end
end

local function setupLocalCharacter(character)
	for _, child in ipairs(character:GetChildren()) do
		if child:IsA("Tool") then removeToolRecoil(child) end
	end
	character.ChildAdded:Connect(function(child)
		if child:IsA("Tool") then removeToolRecoil(child) end
	end)
end

if LocalPlayer.Character then setupLocalCharacter(LocalPlayer.Character) end
LocalPlayer.CharacterAdded:Connect(setupLocalCharacter)

-- ==========================================
-- Bullet Tracer
-- ==========================================
local function getMuzzlePosition()
	local character = LocalPlayer.Character
	if character then
		local tool = character:FindFirstChildOfClass("Tool")
		if tool then
			local muzzle = tool:FindFirstChild("Muzzle", true)
				or tool:FindFirstChild("Barrel", true)
				or tool:FindFirstChild("FirePoint", true)
			if muzzle then
				if muzzle:IsA("Attachment") then return muzzle.WorldPosition
				elseif muzzle:IsA("BasePart") then return muzzle.Position end
			end
			local handle = tool:FindFirstChild("Handle")
			if handle and handle:IsA("BasePart") then return handle.Position end
		end
	end
	if not currentCam then return nil end
	return (currentCam.CFrame * CFrame.new(0.5, -0.4, -1.5)).Position
end

-- ==========================================
-- ตัวช่วยเปิด/ปิด
-- ==========================================
local function refreshAllESP()
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer and p.Character and p.Character.Parent then
			task.spawn(handleCharacter, p, p.Character)
		end
	end
end

local function setESPEnabled(on)
	ESP_ENABLED = on
	if not on then
		for _, h in pairs(espHighlights) do pcall(function() h:Destroy() end) end
		for k in pairs(espHighlights) do espHighlights[k] = nil end
		for k in pairs(enemyHighlights) do enemyHighlights[k] = nil end
	else
		refreshAllESP()
	end
end

local function setHitboxAll(on)
	for _, entry in pairs(hitboxChars) do
		if entry.head and entry.head.Parent then
			if on then
				entry.head.Size = HITBOX_SIZE
				entry.head.Transparency = HITBOX_TRANSPARENCY
				entry.head.CanCollide = false
				entry.head.Massless = true
			else
				entry.head.Size = entry.orig.Size
				entry.head.Transparency = entry.orig.Transparency
				entry.head.CanCollide = entry.orig.CanCollide
				entry.head.Massless = entry.orig.Massless
			end
		end
	end
end

local function cleanCurrentTools()
	local char = LocalPlayer.Character
	if char then
		for _, child in ipairs(char:GetChildren()) do
			if child:IsA("Tool") then removeToolRecoil(child) end
		end
	end
	local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
	if bp then
		for _, child in ipairs(bp:GetChildren()) do
			if child:IsA("Tool") then removeToolRecoil(child) end
		end
	end
end

-- เกมบางเกมรีเซ็ตค่ากลับ จึงไล่ตั้งค่าซ้ำเป็นรอบ (ทำงานเฉพาะตอนเปิด No Recoil)
task.spawn(function()
	while true do
		if NO_RECOIL_VALUE then pcall(cleanCurrentTools) end
		task.wait(0.5)
	end
end)

local function resetSpeed()
	local char = LocalPlayer.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then hum.WalkSpeed = 16 end
end

-- ==========================================
-- หาเป้า (เรียงตามระยะ + หยุดเมื่อเจอมุมโล่ง)
-- ==========================================
local function GetClosestTarget()
	local myChar = LocalPlayer.Character
	if not myChar then return nil end
	local originPart = myChar:FindFirstChild("Head") or myChar:FindFirstChild("HumanoidRootPart")
	if not originPart then return nil end

	local fovMode = (Settings.AimMode == "FOV")
	if fovMode and not currentCam then return nil end

	local myPos = originPart.Position
	local center = fovMode and Vector2.new(currentCam.ViewportSize.X / 2, currentCam.ViewportSize.Y / 2) or nil
	local limit = fovMode and Settings.FOV_Radius or Settings.Range

	-- 1) รวบรวมผู้สมัครพร้อมคะแนน
	local candidates = {}
	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and player.Character then
			local isTeammate = (player.Team ~= nil and player.Team == LocalPlayer.Team)
			if not (TEAM_CHECK and isTeammate) then
				local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
				if humanoid and humanoid.Health > 0 then
					local targetPart = player.Character:FindFirstChild(Settings.TargetPart)
					if targetPart then
						local score
						if fovMode then
							local sp, onScreen = currentCam:WorldToViewportPoint(targetPart.Position)
							if onScreen then score = (Vector2.new(sp.X, sp.Y) - center).Magnitude end
						else
							score = (targetPart.Position - myPos).Magnitude
						end
						if score and score < limit then
							table.insert(candidates, {part = targetPart, char = player.Character, score = score})
						end
					end
				end
			end
		end
	end

	if #candidates == 0 then return nil end

	-- 2) เรียงใกล้สุดก่อน
	table.sort(candidates, function(a, b) return a.score < b.score end)

	-- 3) ไม่เช็คกำแพง = คืนตัวแรกเลย
	if not Settings.WallCheck then
		return candidates[1].part
	end

	-- 4) เช็คกำแพงเฉพาะ N ตัวแรก แล้วหยุดทันทีที่เจอ
	local checked = 0
	for _, cand in ipairs(candidates) do
		checked += 1
		if isCharacterVisible(cand.char) then
			return cand.part
		end
		if checked >= MAX_CANDIDATES then break end
	end
	return nil
end

-- แคชเป้า อัปเดตเป็นรอบ ไม่ให้ hook เรียกซ้ำ
local targetCache = nil
local targetCacheTime = 0
local rayBusy = false

task.spawn(function()
	while true do
		if Settings.Enabled or AUTO_SHOOT_ENABLED or AIMBOT_ENABLED then
			rayBusy = true
			targetCache = GetClosestTarget()
			rayBusy = false
			targetCacheTime = tick()
		end
		task.wait(WALLCHECK_INTERVAL)
	end
end)

-- ==========================================
-- กดค้าง
-- ==========================================
local physicalDown = false
local holdingSynth = false
local lastTargetSeen = 0
local lastTracerTime = 0
local activeTarget = nil
local spoofCF = nil

local function screenCenter()
	if not currentCam then return 0, 0 end
	local inset = GuiService:GetGuiInset()
	return currentCam.ViewportSize.X / 2 + inset.X, currentCam.ViewportSize.Y / 2 + inset.Y
end

local function sendDown()
	local x, y = screenCenter()
	pcall(function() VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 0) end)
end

local function sendUp()
	local x, y = screenCenter()
	pcall(function() VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 0) end)
end

local function startHold()
	if holdingSynth or physicalDown then return end
	sendDown()
	holdingSynth = true
end

local function stopHold()
	if not holdingSynth then return end
	sendUp()
	holdingSynth = false
	spoofCF = nil
end

local function spawnBulletTracer()
	local startPos = getMuzzlePosition()
	if not startPos then return end
	local cam = currentCam
	if not cam then return end

	local endPos
	if activeTarget then
		endPos = activeTarget.Position
	else
		local camOrigin = cam.CFrame.Position
		local camDir = cam.CFrame.LookVector * 1000
		rayParams.FilterDescendantsInstances = makeExcludeFilter()
		local result = Workspace:Raycast(camOrigin, camDir, rayParams)
		endPos = result and result.Position or (camOrigin + camDir)
	end

	local distance = (endPos - startPos).Magnitude
	if distance < 1 then return end

	local beam = Instance.new("Part")
	beam.Name = "BulletTracer"
	beam.Anchored = true
	beam.CanCollide = false
	beam.CanQuery = false
	beam.CanTouch = false
	beam.Material = Enum.Material.Neon
	beam.Color = TRACER_COLOR
	beam.Transparency = 0.2
	beam.Size = Vector3.new(TRACER_THICKNESS, TRACER_THICKNESS, distance)
	beam.CFrame = CFrame.lookAt(startPos, endPos) * CFrame.new(0, 0, -distance / 2)
	beam.Parent = Workspace

	local tween = TweenService:Create(beam, TweenInfo.new(TRACER_FADE_TIME, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Transparency = 1,
		Size = Vector3.new(0.01, 0.01, distance)
	})
	tween:Play()
	tween.Completed:Connect(function() beam:Destroy() end)
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		stopHold()
		physicalDown = true
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		physicalDown = false
	end
end)

UserInputService.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton2 then aimbotKeyDown = true end
end)
UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton2 then aimbotKeyDown = false end
end)

-- ==========================================
-- Hook
-- ==========================================
local oldNamecall, oldIndex

if hookmetamethod and newcclosure and getnamecallmethod and checkcaller then
	oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
		local method = getnamecallmethod()
		local silent = Settings.Enabled
		local aimLock = AIMBOT_REDIRECT_BULLET and aimbotEngaged
		if (silent or aimLock) and not rayBusy and not checkcaller() and self == Workspace then
			local target = targetCache
			if target and target.Parent then
				if method == "Raycast" then
					local args = {...}
					local origin, direction = args[1], args[2]
					if typeof(origin) == "Vector3" and typeof(direction) == "Vector3" then
						args[2] = (target.Position - origin).Unit * direction.Magnitude
						return oldNamecall(self, unpack(args))
					end
				elseif method == "FindPartOnRay" or method == "FindPartOnRayWithIgnoreList" or method == "FindPartOnRayWithWhitelist" then
					local args = {...}
					local ray = args[1]
					if typeof(ray) == "Ray" then
						args[1] = Ray.new(ray.Origin, (target.Position - ray.Origin).Unit * ray.Direction.Magnitude)
						return oldNamecall(self, unpack(args))
					end
				end
			end
		end
		return oldNamecall(self, ...)
	end))

	oldIndex = hookmetamethod(game, "__index", newcclosure(function(self, key)
		if spoofCF and key == "CFrame" and self == currentCam and not checkcaller() then
			return spoofCF
		end
		return oldIndex(self, key)
	end))
else
	warn("[Combo] Executor ไม่รองรับ hookmetamethod - Silent Aim ปิดใช้งาน")
end

-- ==========================================
-- ลูปหลัก (อ่านจากแคช ไม่คำนวณเอง)
-- ==========================================
RunService.RenderStepped:Connect(function(dt)
	local cam = currentCam

	if FOVCircle and cam then
		FOVCircle.Position = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
		FOVCircle.Visible = Settings.Show_FOV
		FOVCircle.Radius = (Settings.AimMode == "FOV") and Settings.FOV_Radius or 9
	end

	activeTarget = nil
	if AUTO_SHOOT_ENABLED and cam and not physicalDown then
		local target = targetCache
		if target then
			activeTarget = target
			lastTargetSeen = tick()
			if not holdingSynth then startHold() end
		elseif holdingSynth and (tick() - lastTargetSeen > HOLD_GRACE) then
			stopHold()
		end
	elseif not AUTO_SHOOT_ENABLED then
		stopHold()
	end

	if (physicalDown or holdingSynth) and cam then
		if BULLET_TRACER and (tick() - lastTracerTime >= TRACER_FIRE_RATE) then
			spawnBulletTracer()
			lastTracerTime = tick()
		end
	end

	if holdingSynth and activeTarget and Settings.SpoofMode ~= "None" and cam then
		local look = CFrame.lookAt(cam.CFrame.Position, activeTarget.Position)
		if Settings.SpoofMode == "Rotate" then
			cam.CFrame = look
			spoofCF = nil
		else
			spoofCF = look
		end
	else
		spoofCF = nil
	end

	-- Aimbot: หมุนกล้องเข้าหาเป้าแบบสมูท (ไม่ทำงานซ้อนกับโหมดหันกล้องของ Auto Shoot)
	if AIMBOT_ENABLED and cam and not (holdingSynth and activeTarget and Settings.SpoofMode == "Rotate") then
		local active = (AIMBOT_ACTIVATION == "Always") or aimbotKeyDown
		local target = targetCache
		aimbotEngaged = (active and target and target.Parent) and true or false
		if aimbotEngaged then
			local look = CFrame.lookAt(cam.CFrame.Position, target.Position)
			if not spoofCF then spoofCF = look end  -- สคริปต์เกมที่อ่านทิศกล้องตอนยิงจะได้ทิศตรงเป้า
			-- ปรับตามเฟรมเรต: ค่า smoothness เท่าเดิมไม่ว่า FPS เท่าไร
			local s = math.clamp(AIMBOT_SMOOTHNESS, 0, 0.98)
			local alpha = 1 - s ^ (math.clamp(dt, 0, 0.1) * 60)
			cam.CFrame = cam.CFrame:Lerp(look, alpha)
		end
	else
		aimbotEngaged = false
	end
end)

local lastX, lastY, lastZ = nil, nil, nil
local mouseDX, mouseDY = 0, 0
UserInputService.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement then
		mouseDX += math.abs(input.Delta.X)
		mouseDY += math.abs(input.Delta.Y)
	end
end)

local function angleDiff(a, b)
	return (a - b + math.pi) % (2 * math.pi) - math.pi
end

-- ทำงานหลังสคริปต์เกม/กล้องทุกตัว: ตอนยิงถ้าเมาส์ไม่ได้ขยับ กล้องจะถูกล็อกให้นิ่งเท่าเฟรมก่อน
pcall(function() RunService:UnbindFromRenderStep("ComboNoRecoil") end)
RunService:BindToRenderStep("ComboNoRecoil", Enum.RenderPriority.Last.Value, function()
	local cam = currentCam
	if not cam then return end
	local x, y, z = cam.CFrame:ToEulerAnglesYXZ()
	local firing = physicalDown or holdingSynth
	local aimLocked = holdingSynth and activeTarget and Settings.SpoofMode == "Rotate"
	if NO_RECOIL_VALUE and firing and not aimLocked and lastX then
		local k = math.clamp(RECOIL_COMPENSATION, 0, 1)
		local nx, ny, nz = x, y, z
		if mouseDY < 0.5 then nx = x - (x - lastX) * k end
		if mouseDX < 0.5 then ny = y - angleDiff(y, lastY) * k end
		nz = z - (z - lastZ) * k
		if nx ~= x or ny ~= y or nz ~= z then
			cam.CFrame = CFrame.new(cam.CFrame.Position) * CFrame.fromEulerAnglesYXZ(nx, ny, nz)
			x, y, z = nx, ny, nz
		end
	end
	lastX, lastY, lastZ = x, y, z
	mouseDX, mouseDY = 0, 0
end)

RunService.Heartbeat:Connect(function()
	if not SPEED_ENABLED then return end
	local char = LocalPlayer.Character
	if not char then return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if hum and hum.WalkSpeed ~= SPEED_VALUE then hum.WalkSpeed = SPEED_VALUE end
end)

-- ==========================================
-- UI
-- ==========================================
local function mk(class, props, parent)
	local obj = Instance.new(class)
	for k, v in pairs(props) do obj[k] = v end
	if parent then obj.Parent = parent end
	return obj
end

local C_BG, C_SIDE, C_CARD = Color3.fromRGB(12,12,17), Color3.fromRGB(18,18,24), Color3.fromRGB(24,24,31)
local C_ROW, C_ROW_H = Color3.fromRGB(31,31,40), Color3.fromRGB(40,40,52)
local C_TEXT, C_SUB, C_LINE = Color3.fromRGB(235,238,245), Color3.fromRGB(130,135,150), Color3.fromRGB(46,46,58)
local C_ACC1, C_ACC2, C_OFF = Color3.fromRGB(96,140,255), Color3.fromRGB(168,92,255), Color3.fromRGB(62,62,76)
local FONT, FONT_B, FONT_M = Enum.Font.Gotham, Enum.Font.GothamBold, Enum.Font.GothamMedium

local function grad(parent)
	local g = Instance.new("UIGradient")
	g.Color = ColorSequence.new(C_ACC1, C_ACC2)
	g.Parent = parent
	return g
end

local gui = mk("ScreenGui", {
	Name = "ComboHub",
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = 999,
})
local placed = false
if type(gethui) == "function" then
	placed = pcall(function() gui.Parent = gethui() end) and gui.Parent ~= nil
end
if not placed then
	placed = pcall(function() gui.Parent = game:GetService("CoreGui") end) and gui.Parent ~= nil
end
if not placed then gui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

local W, H = 590, 460

local win = mk("Frame", {
	Size = UDim2.fromOffset(W, H),
	Position = UDim2.new(0, 40, 0.5, -H / 2),
	BackgroundColor3 = C_BG,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	Active = true,
}, gui)
mk("UICorner", {CornerRadius = UDim.new(0, 14)}, win)
mk("UIStroke", {Color = C_LINE, Thickness = 1, Transparency = 0.3}, win)

local topLine = mk("Frame", {Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = C_ACC1, BorderSizePixel = 0}, win)
grad(topLine)

local side = mk("Frame", {
	Size = UDim2.fromOffset(158, H - 2),
	Position = UDim2.fromOffset(0, 2),
	BackgroundColor3 = C_SIDE,
	BorderSizePixel = 0,
}, win)

local brand = mk("Frame", {Size = UDim2.new(1, 0, 0, 62), BackgroundTransparency = 1}, side)
mk("TextLabel", {
	Size = UDim2.new(1, -24, 0, 26), Position = UDim2.fromOffset(16, 16),
	BackgroundTransparency = 1, Text = "COMBO", Font = FONT_B, TextSize = 19,
	TextColor3 = C_TEXT, TextXAlignment = Enum.TextXAlignment.Left,
}, brand)
mk("TextLabel", {
	Size = UDim2.new(1, -24, 0, 16), Position = UDim2.fromOffset(16, 40),
	BackgroundTransparency = 1, Text = "HUB  v6", Font = FONT, TextSize = 11,
	TextColor3 = C_ACC1, TextXAlignment = Enum.TextXAlignment.Left,
}, brand)
mk("Frame", {Size = UDim2.new(1, -32, 0, 1), Position = UDim2.fromOffset(16, 62), BackgroundColor3 = C_LINE, BorderSizePixel = 0}, side)

local tabHolder = mk("Frame", {Size = UDim2.new(1, 0, 1, -140), Position = UDim2.fromOffset(0, 70), BackgroundTransparency = 1}, side)
mk("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, tabHolder)
mk("UIPadding", {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)}, tabHolder)

local footer = mk("Frame", {
	Size = UDim2.new(1, -20, 0, 60), Position = UDim2.new(0, 10, 1, -66),
	BackgroundColor3 = C_CARD, BorderSizePixel = 0,
}, side)
mk("UICorner", {CornerRadius = UDim.new(0, 8)}, footer)
mk("TextLabel", {
	Size = UDim2.new(1, -16, 1, -8), Position = UDim2.fromOffset(8, 4),
	BackgroundTransparency = 1, Text = "RightShift = ซ่อน/โชว์", Font = FONT,
	TextSize = 10, TextColor3 = C_SUB, TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center,
}, footer)

local header = mk("Frame", {Size = UDim2.new(1, -158, 0, 54), Position = UDim2.fromOffset(158, 2), BackgroundTransparency = 1}, win)
local pageTitle = mk("TextLabel", {
	Size = UDim2.new(1, -120, 0, 22), Position = UDim2.fromOffset(18, 16),
	BackgroundTransparency = 1, Text = "Combat", Font = FONT_B, TextSize = 16,
	TextColor3 = C_TEXT, TextXAlignment = Enum.TextXAlignment.Left,
}, header)
local pageSub = mk("TextLabel", {
	Size = UDim2.new(1, -120, 0, 16), Position = UDim2.fromOffset(18, 36),
	BackgroundTransparency = 1, Text = "ตั้งค่าการเล็งและการยิง", Font = FONT, TextSize = 11,
	TextColor3 = C_SUB, TextXAlignment = Enum.TextXAlignment.Left,
}, header)

local function ctrlButton(text, xOff)
	local b = mk("TextButton", {
		Size = UDim2.fromOffset(26, 24), Position = UDim2.new(1, xOff, 0, 16),
		BackgroundColor3 = C_ROW, Text = text, TextColor3 = C_TEXT, Font = FONT_B,
		TextSize = 12, AutoButtonColor = false, BorderSizePixel = 0,
	}, header)
	mk("UICorner", {CornerRadius = UDim.new(0, 6)}, b)
	b.MouseEnter:Connect(function() TweenService:Create(b, TweenInfo.new(0.12), {BackgroundColor3 = C_ROW_H}):Play() end)
	b.MouseLeave:Connect(function() TweenService:Create(b, TweenInfo.new(0.12), {BackgroundColor3 = C_ROW}):Play() end)
	return b
end
local minBtn = ctrlButton("-", -62)
local closeBtn = ctrlButton("X", -32)
closeBtn.TextColor3 = Color3.fromRGB(255, 120, 120)

local content = mk("Frame", {
	Size = UDim2.new(1, -178, 1, -68), Position = UDim2.fromOffset(168, 56), BackgroundTransparency = 1,
}, win)

local tabFrames, tabButtons, tabMeta = {}, {}, {}

local function selectTab(i)
	for idx, btn in ipairs(tabButtons) do
		local bar = btn:FindFirstChild("Bar")
		if idx == i then
			TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = C_ROW}):Play()
			btn.TextColor3 = C_TEXT
			if bar then TweenService:Create(bar, TweenInfo.new(0.15), {Size = UDim2.new(0, 3, 1, -14), BackgroundTransparency = 0}):Play() end
		else
			TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = C_CARD}):Play()
			btn.TextColor3 = C_SUB
			if bar then TweenService:Create(bar, TweenInfo.new(0.15), {Size = UDim2.new(0, 3, 0, 0), BackgroundTransparency = 1}):Play() end
		end
	end
	for idx, fr in ipairs(tabFrames) do
		fr.Visible = (idx == i)
		if idx == i then
			fr.Position = UDim2.fromOffset(6, 0)
			TweenService:Create(fr, TweenInfo.new(0.18), {Position = UDim2.fromOffset(0, 0)}):Play()
		end
	end
	pageTitle.Text = tabMeta[i].title
	pageSub.Text = tabMeta[i].sub
end

local function makeTab(name, icon, title, sub)
	local sf = mk("ScrollingFrame", {
		Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0,
		ScrollBarThickness = 3, ScrollBarImageColor3 = C_ACC1,
		CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false,
	}, content)
	mk("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, sf)
	mk("UIPadding", {PaddingRight = UDim.new(0, 6), PaddingBottom = UDim.new(0, 8)}, sf)
	table.insert(tabFrames, sf)
	table.insert(tabMeta, {title = title, sub = sub})
	local idx = #tabFrames

	local btn = mk("TextButton", {
		Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = C_CARD,
		Text = "  " .. icon .. "   " .. name, TextColor3 = C_SUB, Font = FONT_M,
		TextSize = 12, AutoButtonColor = false, BorderSizePixel = 0,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, tabHolder)
	mk("UICorner", {CornerRadius = UDim.new(0, 8)}, btn)
	local bar = mk("Frame", {
		Size = UDim2.new(0, 3, 0, 0), Position = UDim2.fromOffset(6, 7),
		BackgroundColor3 = C_ACC1, BorderSizePixel = 0, BackgroundTransparency = 1,
	}, btn)
	bar.Name = "Bar"
	grad(bar)
	btn.MouseButton1Click:Connect(function() selectTab(idx) end)
	table.insert(tabButtons, btn)
	return sf
end

local registry = {}

local function addRow(parent, h)
	local row = mk("Frame", {Size = UDim2.new(1, 0, 0, h), BackgroundColor3 = C_ROW, BorderSizePixel = 0}, parent)
	mk("UICorner", {CornerRadius = UDim.new(0, 8)}, row)
	return row
end

local function addLabel(row, text, offset)
	return mk("TextLabel", {
		Size = UDim2.new(1, offset, 1, 0), Position = UDim2.fromOffset(12, 0),
		BackgroundTransparency = 1, Text = text, TextColor3 = C_TEXT, Font = FONT,
		TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
	}, row)
end

local function addToggle(parent, text, initial, callback, key)
	local row = addRow(parent, 38)
	addLabel(row, text, -70)
	local track = mk("Frame", {
		Size = UDim2.fromOffset(40, 20), Position = UDim2.new(1, -52, 0.5, -10),
		BackgroundColor3 = C_OFF, BorderSizePixel = 0,
	}, row)
	mk("UICorner", {CornerRadius = UDim.new(1, 0)}, track)
	local fill = mk("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = C_ACC1, BorderSizePixel = 0, BackgroundTransparency = 1}, track)
	mk("UICorner", {CornerRadius = UDim.new(1, 0)}, fill)
	grad(fill)
	local knob = mk("Frame", {
		Size = UDim2.fromOffset(14, 14), Position = UDim2.new(0, 3, 0.5, -7),
		BackgroundColor3 = C_TEXT, BorderSizePixel = 0,
	}, track)
	mk("UICorner", {CornerRadius = UDim.new(1, 0)}, knob)
	local hit = mk("TextButton", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false}, track)

	local state = initial and true or false
	local function render()
		TweenService:Create(track, TweenInfo.new(0.15), {BackgroundColor3 = state and C_ACC1 or C_OFF}):Play()
		TweenService:Create(fill, TweenInfo.new(0.15), {BackgroundTransparency = state and 0 or 1}):Play()
		TweenService:Create(knob, TweenInfo.new(0.15), {Position = state and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)}):Play()
	end
	render()
	hit.MouseButton1Click:Connect(function()
		state = not state
		render()
		callback(state)
	end)
	if key then
		registry[key] = {
			get = function() return state end,
			set = function(v) state = v and true or false; render(); callback(state) end,
		}
	end
	return row
end

local function addSlider(parent, text, minv, maxv, initial, decimals, suffix, callback, key)
	local row = addRow(parent, 54)
	mk("TextLabel", {
		Size = UDim2.new(1, -110, 0, 20), Position = UDim2.fromOffset(12, 8),
		BackgroundTransparency = 1, Text = text, TextColor3 = C_TEXT, Font = FONT,
		TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
	}, row)
	local valLabel = mk("TextLabel", {
		Size = UDim2.new(0, 90, 0, 20), Position = UDim2.new(1, -102, 0, 8),
		BackgroundTransparency = 1, Text = "", TextColor3 = C_ACC1, Font = FONT_B,
		TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right,
	}, row)
	local bar = mk("TextButton", {
		Size = UDim2.new(1, -24, 0, 8), Position = UDim2.fromOffset(12, 36),
		BackgroundColor3 = Color3.fromRGB(45, 45, 57), Text = "", AutoButtonColor = false, BorderSizePixel = 0,
	}, row)
	mk("UICorner", {CornerRadius = UDim.new(1, 0)}, bar)
	local fill = mk("Frame", {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = C_ACC1, BorderSizePixel = 0}, bar)
	mk("UICorner", {CornerRadius = UDim.new(1, 0)}, fill)
	grad(fill)

	local value = initial
	local function fmt(v)
		if decimals <= 0 then return tostring(math.floor(v + 0.5)) .. (suffix or "") end
		return string.format("%." .. decimals .. "f", v) .. (suffix or "")
	end
	local function render()
		fill.Size = UDim2.new((value - minv) / (maxv - minv), 0, 1, 0)
		valLabel.Text = fmt(value)
	end
	local function updateFromX(x)
		local rel = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
		local v = minv + (maxv - minv) * rel
		local mult = 10 ^ decimals
		v = math.floor(v * mult + 0.5) / mult
		if v ~= value then
			value = v
			render()
			callback(v)
		end
	end
	render()
	if key then
		registry[key] = {
			get = function() return value end,
			set = function(v)
				v = tonumber(v)
				if not v then return end
				local mult = 10 ^ decimals
				v = math.floor(math.clamp(v, minv, maxv) * mult + 0.5) / mult
				value = v
				render()
				callback(v)
			end,
		}
	end

	local sliding = false
	bar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			sliding = true
			updateFromX(input.Position.X)
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then sliding = false end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if sliding and input.UserInputType == Enum.UserInputType.MouseMovement then updateFromX(input.Position.X) end
	end)
	return row
end

local function addCycle(parent, text, options, initial, callback, key)
	local row = addRow(parent, 38)
	addLabel(row, text, -150)
	local idx = 1
	for i, opt in ipairs(options) do
		if opt.value == initial then idx = i end
	end
	local btn = mk("TextButton", {
		Size = UDim2.fromOffset(128, 24), Position = UDim2.new(1, -140, 0.5, -12),
		BackgroundColor3 = C_ROW_H, Text = options[idx].label, TextColor3 = C_ACC1,
		Font = FONT_B, TextSize = 11, AutoButtonColor = false, BorderSizePixel = 0,
	}, row)
	mk("UICorner", {CornerRadius = UDim.new(0, 6)}, btn)
	if key then
		registry[key] = {
			get = function() return options[idx].value end,
			set = function(v)
				for i, opt in ipairs(options) do
					if opt.value == v then
						idx = i
						btn.Text = opt.label
						callback(opt.value)
						return
					end
				end
			end,
		}
	end
	btn.MouseButton1Click:Connect(function()
		idx = idx % #options + 1
		btn.Text = options[idx].label
		callback(options[idx].value)
	end)
	return row
end

local function addInfo(parent, text)
	local row = addRow(parent, 48)
	mk("TextLabel", {
		Size = UDim2.new(1, -16, 1, -8), Position = UDim2.fromOffset(8, 4),
		BackgroundTransparency = 1, Text = text, TextColor3 = C_SUB, Font = FONT,
		TextSize = 10, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
	}, row)
	return row
end

local tCombat = makeTab("Combat", "◆", "Combat", "ตั้งค่าการเล็งและการยิง")
local tVisual = makeTab("Visual", "◈", "Visual", "ESP และเอฟเฟกต์")
local tMisc   = makeTab("Misc", "⚙", "Misc", "การเคลื่อนที่และอื่น ๆ")
local tConfig = makeTab("Config", "☰", "Config", "บันทึก/โหลดการตั้งค่า")
selectTab(1)

addToggle(tCombat, "Aimbot (ลากกล้องเข้าหาเป้า)", AIMBOT_ENABLED, function(v) AIMBOT_ENABLED = v end, "aimbot")
addSlider(tCombat, "ความสมูท Aimbot (0 = ทันที)", 0, 0.95, AIMBOT_SMOOTHNESS, 2, "", function(v) AIMBOT_SMOOTHNESS = v end, "aimbotSmooth")
addToggle(tCombat, "กระสุนพุ่งเข้าเป้าที่ Aimbot ล็อก", AIMBOT_REDIRECT_BULLET, function(v) AIMBOT_REDIRECT_BULLET = v end, "aimbotBullet")
addCycle(tCombat, "Aimbot ทำงานเมื่อ", {
	{label = "กดค้างคลิกขวา", value = "RMB"},
	{label = "ตลอดเวลา", value = "Always"},
}, AIMBOT_ACTIVATION, function(v) AIMBOT_ACTIVATION = v end, "aimbotActivation")
addToggle(tCombat, "Silent Aim", Settings.Enabled, function(v) Settings.Enabled = v end, "silentAim")
addCycle(tCombat, "โหมดเล็ง", {
	{label = "360 องศา", value = "360"},
	{label = "FOV ปกติ", value = "FOV"},
}, Settings.AimMode, function(v) Settings.AimMode = v end, "aimMode")
addCycle(tCombat, "การหลอกกล้อง", {
	{label = "หันกล้องจริง", value = "Rotate"},
	{label = "หลอกเงียบ", value = "Hook"},
	{label = "ไม่หลอก", value = "None"},
}, Settings.SpoofMode, function(v) Settings.SpoofMode = v end, "spoofMode")

addSlider(tCombat, "ระยะตรวจจับ 360 (studs)", 50, 2000, Settings.Range, 0, " st", function(v) Settings.Range = v end, "range")
addSlider(tCombat, "รัศมี FOV (โหมดปกติ)", 50, 600, Settings.FOV_Radius, 0, " px", function(v) Settings.FOV_Radius = v end, "fovRadius")
addToggle(tCombat, "ต้องมีมุมยิงโล่ง (เช็คกำแพง)", Settings.WallCheck, function(v) Settings.WallCheck = v end, "wallCheck")
addSlider(tCombat, "ความถี่เช็คกำแพง", 0.02, 0.4, WALLCHECK_INTERVAL, 2, " วิ", function(v) WALLCHECK_INTERVAL = v end, "wallInterval")
addSlider(tCombat, "จำนวนคนที่เช็คต่อรอบ", 2, 30, MAX_CANDIDATES, 0, " คน", function(v) MAX_CANDIDATES = v end, "maxCandidates")
addCycle(tCombat, "จุดที่จะเล็งเข้า", {
	{label = "หัว", value = "Head"},
	{label = "ลำตัว", value = "HumanoidRootPart"},
	{label = "ทรวดอก", value = "Torso"},
}, Settings.TargetPart, function(v) Settings.TargetPart = v end, "targetPart")
addToggle(tCombat, "เช็คทีม", TEAM_CHECK, function(v) TEAM_CHECK = v end, "teamCheck")
addToggle(tCombat, "แสดงจุดเล็งกลางจอ", Settings.Show_FOV, function(v) Settings.Show_FOV = v end, "showFov")

addToggle(tCombat, "Auto Shoot (กดค้างให้เอง)", AUTO_SHOOT_ENABLED, function(v)
	AUTO_SHOOT_ENABLED = v
	if not v then stopHold() end
end, "autoShoot")
addSlider(tCombat, "หน่วงก่อนปล่อยเมื่อหลุดเป้า", 0.05, 1.0, HOLD_GRACE, 2, " วิ", function(v) HOLD_GRACE = v end, "holdGrace")

addToggle(tCombat, "ขยาย Hitbox หัว", EXPAND_HITBOX, function(v)
	EXPAND_HITBOX = v
	setHitboxAll(v)
end, "hitbox")
addSlider(tCombat, "ขนาด Hitbox", 1, 8, HITBOX_SIZE.X, 1, " st", function(v)
	HITBOX_SIZE = Vector3.new(v, v, v)
	if EXPAND_HITBOX then setHitboxAll(true) end
end, "hitboxSize")
addToggle(tCombat, "No Recoil (ยิงแล้วกล้องนิ่ง)", NO_RECOIL_VALUE, function(v)
	NO_RECOIL_VALUE = v
	if v then cleanCurrentTools() end
end, "noRecoil")
addSlider(tCombat, "ความแรงล็อกกล้องนิ่ง", 0, 1, RECOIL_COMPENSATION, 2, "", function(v) RECOIL_COMPENSATION = v end, "recoilStrength")

addToggle(tVisual, "ESP เห็นทะลุกำแพง", ESP_ENABLED, function(v) setESPEnabled(v) end, "esp")
addToggle(tVisual, "แสดงเพื่อนร่วมทีม", SHOW_TEAMMATES, function(v)
	SHOW_TEAMMATES = v
	refreshAllESP()
end, "showTeam")
addToggle(tVisual, "Bullet Tracer", BULLET_TRACER, function(v) BULLET_TRACER = v end, "tracer")
addSlider(tVisual, "ความหนาเส้นแสง", 0.02, 0.5, TRACER_THICKNESS, 2, "", function(v) TRACER_THICKNESS = v end, "tracerThick")
addSlider(tVisual, "ความถี่เส้นแสงตอนกดค้าง", 0.05, 0.5, TRACER_FIRE_RATE, 2, " วิ", function(v) TRACER_FIRE_RATE = v end, "tracerRate")

addToggle(tMisc, "Speed Boost", SPEED_ENABLED, function(v)
	SPEED_ENABLED = v
	if not v then resetSpeed() end
end, "speed")
addSlider(tMisc, "WalkSpeed", 16, 200, SPEED_VALUE, 0, "", function(v) SPEED_VALUE = v end, "walkSpeed")
addInfo(tMisc, "ถ้ายังหน่วง ให้เพิ่ม 'ความถี่เช็คกำแพง' เป็น 0.1-0.2 วิ หรือลด 'จำนวนคนที่เช็คต่อรอบ'")
addInfo(tMisc, "โหมด 360 + Auto Shoot แนะนำหลอกกล้องแบบหันกล้องจริง เพื่อให้ดาเมจขึ้น")

-- ==========================================
-- Config (บันทึก / โหลด)
-- ==========================================
local HttpService = game:GetService("HttpService")
local CONFIG_DIR = "ComboHub"
local canFile = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"

local function sanitize(name)
	local s = tostring(name or ""):gsub("[^%w%-_ ]", "")
	s = s:gsub("^%s+", ""):gsub("%s+$", "")
	return s
end
local function cfgPath(name) return CONFIG_DIR .. "/" .. name .. ".json" end

local nameRow = addRow(tConfig, 38)
addLabel(nameRow, "ชื่อ config", -150)
local nameBox = mk("TextBox", {
	Size = UDim2.fromOffset(128, 24), Position = UDim2.new(1, -140, 0.5, -12),
	BackgroundColor3 = C_ROW_H, Text = "default", PlaceholderText = "ชื่อ", TextColor3 = C_TEXT,
	Font = FONT, TextSize = 11, ClearTextOnFocus = false, BorderSizePixel = 0,
}, nameRow)
mk("UICorner", {CornerRadius = UDim.new(0, 6)}, nameBox)

local selRow = addRow(tConfig, 38)
addLabel(selRow, "config ที่บันทึกไว้", -150)
local selBtn = mk("TextButton", {
	Size = UDim2.fromOffset(128, 24), Position = UDim2.new(1, -140, 0.5, -12),
	BackgroundColor3 = C_ROW_H, Text = "-", TextColor3 = C_ACC1, Font = FONT_B,
	TextSize = 11, AutoButtonColor = false, BorderSizePixel = 0,
}, selRow)
mk("UICorner", {CornerRadius = UDim.new(0, 6)}, selBtn)

local statusRow = addRow(tConfig, 34)
local statusLabel = mk("TextLabel", {
	Size = UDim2.new(1, -16, 1, -8), Position = UDim2.fromOffset(8, 4),
	BackgroundTransparency = 1, Text = canFile and "พร้อมใช้งาน" or "executor นี้ไม่รองรับ writefile/readfile",
	TextColor3 = canFile and C_SUB or Color3.fromRGB(255, 120, 120), Font = FONT, TextSize = 11,
	TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
}, statusRow)

local function setStatus(text, ok)
	statusLabel.Text = text
	statusLabel.TextColor3 = ok and Color3.fromRGB(60, 235, 120) or Color3.fromRGB(255, 120, 120)
end

local savedNames, savedIdx = {}, 0
local function refreshList(keep)
	savedNames = {}
	if canFile and type(listfiles) == "function" then
		local ok, files = pcall(listfiles, CONFIG_DIR)
		if ok and type(files) == "table" then
			for _, f in ipairs(files) do
				local n = tostring(f):match("([^/\\]+)%.json$")
				if n then table.insert(savedNames, n) end
			end
			table.sort(savedNames)
		end
	end
	savedIdx = 0
	if keep then
		for i, n in ipairs(savedNames) do if n == keep then savedIdx = i end end
	end
	if savedIdx > 0 then
		selBtn.Text = savedNames[savedIdx]
	else
		selBtn.Text = #savedNames > 0 and ("เลือก (" .. #savedNames .. ")") or "ไม่มี config"
	end
end

selBtn.MouseButton1Click:Connect(function()
	if #savedNames == 0 then refreshList() end
	if #savedNames == 0 then return end
	savedIdx = savedIdx % #savedNames + 1
	selBtn.Text = savedNames[savedIdx]
	nameBox.Text = savedNames[savedIdx]
end)

local function saveConfig()
	if not canFile then setStatus("executor ไม่รองรับ writefile", false) return end
	local name = sanitize(nameBox.Text)
	if name == "" then setStatus("ใส่ชื่อ config ก่อน", false) return end
	local data = {}
	for k, e in pairs(registry) do data[k] = e.get() end
	pcall(function()
		if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(CONFIG_DIR) then
			makefolder(CONFIG_DIR)
		end
	end)
	local ok, err = pcall(function() writefile(cfgPath(name), HttpService:JSONEncode(data)) end)
	if ok then
		nameBox.Text = name
		refreshList(name)
		setStatus("บันทึกแล้ว: " .. name, true)
	else
		setStatus("บันทึกไม่สำเร็จ: " .. tostring(err), false)
	end
end

local function loadConfig()
	if not canFile then setStatus("executor ไม่รองรับ readfile", false) return end
	local name = sanitize(nameBox.Text)
	if name == "" then setStatus("ใส่ชื่อ config ก่อน", false) return end
	local path = cfgPath(name)
	if not isfile(path) then setStatus("ไม่พบ config: " .. name, false) return end
	local ok, data = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
	if not ok or type(data) ~= "table" then setStatus("ไฟล์ config เสีย", false) return end
	for k, v in pairs(data) do
		local e = registry[k]
		if e then pcall(e.set, v) end
	end
	refreshList(name)
	setStatus("โหลดแล้ว: " .. name, true)
end

local function deleteConfig()
	if type(delfile) ~= "function" then setStatus("executor ไม่รองรับ delfile", false) return end
	local name = sanitize(nameBox.Text)
	local path = cfgPath(name)
	if name == "" or not isfile(path) then setStatus("ไม่พบ config: " .. name, false) return end
	local ok = pcall(delfile, path)
	refreshList()
	setStatus(ok and ("ลบแล้ว: " .. name) or "ลบไม่สำเร็จ", ok)
end

local btnRow = addRow(tConfig, 38)
local btnDefs = {
	{text = "บันทึก", fn = saveConfig},
	{text = "โหลด", fn = loadConfig},
	{text = "ลบ", fn = deleteConfig, color = Color3.fromRGB(255, 120, 120)},
}
for i, d in ipairs(btnDefs) do
	local b = mk("TextButton", {
		Size = UDim2.new(1 / #btnDefs, -10, 0, 26), Position = UDim2.new((i - 1) / #btnDefs, 6, 0.5, -13),
		BackgroundColor3 = C_ROW_H, Text = d.text, TextColor3 = d.color or C_ACC1, Font = FONT_B,
		TextSize = 12, AutoButtonColor = false, BorderSizePixel = 0,
	}, btnRow)
	mk("UICorner", {CornerRadius = UDim.new(0, 6)}, b)
	b.MouseButton1Click:Connect(d.fn)
end
addInfo(tConfig, "ไฟล์เก็บที่โฟลเดอร์ workspace/ComboHub (ชื่อ.json) กดชื่อที่บันทึกไว้เพื่อสลับเลือก แล้วกด โหลด")
refreshList()

local dragging, dragStart, startPos
header.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = win.Position
	end
end)
header.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)
UserInputService.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local d = input.Position - dragStart
		win.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
	end
end)

local collapsed = false
minBtn.MouseButton1Click:Connect(function()
	collapsed = not collapsed
	header.Visible = not collapsed
	content.Visible = not collapsed
	side.Visible = not collapsed
	TweenService:Create(win, TweenInfo.new(0.18), {Size = UDim2.fromOffset(W, collapsed and 54 or H)}):Play()
end)

local reopen = mk("TextButton", {
	Size = UDim2.fromOffset(42, 42), Position = UDim2.new(0, 24, 0, 24),
	BackgroundColor3 = C_BG, Text = "C", TextColor3 = C_TEXT, Font = FONT_B,
	TextSize = 17, AutoButtonColor = false, Visible = false,
}, gui)
mk("UICorner", {CornerRadius = UDim.new(1, 0)}, reopen)
mk("UIStroke", {Color = C_LINE, Thickness = 1}, reopen)
reopen.MouseButton1Click:Connect(function()
	win.Visible = true
	reopen.Visible = false
end)

closeBtn.MouseButton1Click:Connect(function()
	stopHold()
	win.Visible = false
	reopen.Visible = true
end)

UserInputService.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.KeyCode == Enum.KeyCode.RightShift then
		win.Visible = not win.Visible
		reopen.Visible = not win.Visible
		if not win.Visible then stopHold() end
	end
end)

print("[Combo v6] โหลดสำเร็จ")
