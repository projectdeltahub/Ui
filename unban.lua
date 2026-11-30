local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

if PlayerGui:FindFirstChild("VodkaHubUI") then PlayerGui.VodkaHubUI:Destroy() end

-- Clean up old config to prevent bugs
if isfile and isfile("VodkaHub_Config.json") then
    pcall(function() delfile("VodkaHub_Config.json") end)
end

-- ===== THEME =====
local Theme = {
    Background = Color3.fromRGB(13, 13, 17),
    TopBar = Color3.fromRGB(19, 19, 25),
    Accent = Color3.fromRGB(255, 34, 64),
    AccentDark = Color3.fromRGB(185, 25, 50),
    Accent2 = Color3.fromRGB(255, 120, 150),
    Text = Color3.fromRGB(240, 240, 248),
    SubText = Color3.fromRGB(155, 155, 170),
    ElementBg = Color3.fromRGB(24, 24, 31),
    SectionBg = Color3.fromRGB(18, 18, 25),
    Outline = Color3.fromRGB(255, 255, 255)
}

-- ===== SETTINGS =====
local Settings = {
    -- Combat
    SilentAim = false,
    WallCheck = true, -- Wall Check: เล็งได้เฉพาะตัวที่มองเห็น (ไม่เล็งคนหลังกำแพง)
    FOV = 200,
    FOVMode = "Mobile", -- Mobile or PC
    NoRecoil = false,
    AutoReload = false, -- กระสุนหมด → กด R รีโหลดอัตโนมัติ (เปิดในแท็บ Combat)
    TargetGreen = false, -- ตัวที่ยิงได้ (เป้า) → Highlight สีเขียว (เปิดในแท็บ Combat)
    TeleportKey = "", -- กดปุ่มนี้ = วาปไปบนหัวเป้าที่อยู่ใน FOV (ตั้งปุ่มในแท็บ Combat)
    TeleportHeight = 4, -- ความสูงเหนือหัวเป้า (studs)
    TeleportIgnoreWalls = true, -- วาปได้ทุกตัวใน FOV แม้หลบหลังกำแพง (ข้าม Wall Check เฉพาะตอนวาป Silent Aim ยังเช็คกำแพงตามปกติ)
    FarShoot = true, -- ยิงได้แม้ไกลสุดแมพ: เป้าไกลเกิน 120 studs = ส่งกระสุนจากใกล้หัวเป้า (แก้ดาเมจไม่ขึ้น)
    TpAutoShoot = true, -- วาปถึง → รอเซิร์ฟรับตำแหน่งใหม่ 0.45 วิ แล้วยิงให้เอง 3 นัด (กดปุ่มเดียวจบ)

    -- TP Kill (วาร์ปขึ้นไปฆ่า: ยกระบบมาจากสคริปต์ swim hub — วาปลอยเหนือเป้าบนแพลตฟอร์มล่องหน ยิงเสร็จกลับจุดเดิมเอง)
    TpKillEnabled = false, -- ต้องเปิด checkbox นี้ก่อน ปุ่ม TP Kill จึงทำงาน (กันกดพลาด)
    TpKillKey = "T", -- กดปุ่ม = เริ่ม TP Kill / กดซ้ำระหว่างลอย = ยกเลิกกลับจุดเดิม
    TpKillHeight = 40, -- ความสูงที่ลอยเหนือเป้า (studs) — ต้นฉบับใช้ 200, slider ปรับได้ถึง 300
    TpKillUptime = 3, -- เวลาที่ค้างเหนือเป้า (วิ) ครบแล้วกลับจุดเดิมเอง
    TpKillCooldown = 6, -- คูลดาวน์หลังกลับ ก่อนกดรอบใหม่ได้ (วิ)
    TpKillTrack = true, -- เป้าขยับ = ลอยตาม (คงระยะเหนือหัวตลอด)
    TpKillFace = false, -- บังคับกล้องหันเข้าเป้าตลอดเวลาที่ลอย

    -- Player
    InfJump = false,
    JumpPower = 20, -- Adjusted default to fit the new 0-30 range
    SpeedHack = false,
    SpeedHackValue = 24, -- ปลอดภัย: ค่าปานกลาง (≤30 หลบแอนตี้ชีต; >30 เสี่ยง)
    SpeedHackKey = "", -- ปุ่ม toggle speed hack (ว่าง = ใช้ checkbox; ตั้งได้ในแท็บ Player)

    -- ESP
    ESP_Enabled = false,
    ESP_Box = false,
    ESP_Skeleton = false,
    ESP_Head = false,
    ESP_Name = false,
    ESP_Distance = false,
    ESP_Health = false,
    ESP_Highlight = false,
    ESP_Tracer = false,
    MaxESPDistance = 500,
    ESP_Rainbow = false,
    RainbowSpeed = 5,

    -- UI
    UIKeybind = "RightControl", -- ปุ่มกดย่อ/เปิดหน้าจอ (เปลี่ยนได้ในแท็บ Settings)
}

-- ===== AUTO CONFIG =====
local ConfigFile = "VodkaHub_Config.json"
local ConfigDirty = false
local function WriteConfig()
    if writefile then
        local ok = pcall(function()
            local saveData = {}
            for k, v in pairs(Settings) do
                if typeof(v) == "Color3" then saveData[k] = {v.R * 255, v.G * 255, v.B * 255}
                else saveData[k] = v end
            end
            writefile(ConfigFile, HttpService:JSONEncode(saveData))
        end)
        return ok
    end
    return false
end
local function SaveConfig()
    -- เขียนไฟล์ทุกครั้งที่กด = สะดุด (writefile เป็น I/O หนัก โดยเฉพาะบนมือถือ)
    -- เลยเลื่อนเขียนจริงไป 0.4 วิ แล้วรวมทุกครั้งที่กดรัว/ลากสไลเดอร์เป็นเขียนครั้งเดียว
    ConfigDirty = true
    task.delay(0.4, function()
        if ConfigDirty then
            ConfigDirty = false
            WriteConfig()
        end
    end)
end

local function LoadConfig()
    if isfile and isfile(ConfigFile) then
        pcall(function()
            local data = HttpService:JSONDecode(readfile(ConfigFile))
            for k, v in pairs(data) do
                if Settings[k] ~= nil then
                    if k == "AccentColor" and type(v) == "table" then
                        Settings[k] = Color3.fromRGB(v[1] or 135, v[2] or 120, v[3] or 255)
                    else
                        Settings[k] = v
                    end
                end
            end
        end)
    end
end
LoadConfig()

-- ===== MODULES & LOGIC =====
local ClientHitboxes
pcall(function()
    ClientHitboxes = require(game:GetService("ReplicatedStorage").Weapons.ClientHitboxes)
end)

local CS, CFG
pcall(function()
    local Weapons = ReplicatedStorage:WaitForChild("Weapons", 5)
    if Weapons then
        CS = require(Weapons:WaitForChild("ClientState", 10))
        CFG = require(Weapons:WaitForChild("Config", 10))
    end
end)

-- ===== SILENT AIM (WORKING VERSION) =====
local function GetFOVCenter()
    if Settings.FOVMode == "PC" then
        return UserInputService:GetMouseLocation()
    else
        return Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    end
end

-- ===== WALL CHECK =====
-- ยิง raycast จากกล้องไปหัวเป้าหมาย / กำแพงโปร่งใสหรือของที่เดินทะลุได้จะไม่นับเป็นกำแพง
local WCSeen = setmetatable({}, {__mode = "k"}) -- แคชผลเช็คทึบ: [character] = {t, v}
local WCParams = RaycastParams.new()
WCParams.FilterType = Enum.RaycastFilterType.Exclude
WCParams.IgnoreWater = true
local WCIgnore = {}
local WCIgnoreAt = 0
local WC_TTL = 0.15 -- เช็คคนเดิมซ้ำทุก 0.15 วิพอ (กันหน่วง)

local function IsTargetVisible(headPos, char)
    local now = tick()
    local c = char and WCSeen[char]
    if c and (now - c.t) < WC_TTL then return c.v end

    local origin = Camera.CFrame.Position
    local dir = headPos - origin
    if dir.Magnitude < 0.05 then
        if char then WCSeen[char] = {t = now, v = true} end
        return true
    end

    if now - WCIgnoreAt > 0.5 then
        WCIgnoreAt = now
        table.clear(WCIgnore)
        for _, p in pairs(Players:GetPlayers()) do
            if p.Character then table.insert(WCIgnore, p.Character) end
        end
        WCParams.FilterDescendantsInstances = WCIgnore
    end

    local visible = false
    local cur = origin
    for _ = 1, 8 do -- ฝ่ากระจก/วัสดุโปร่งได้หลายชั้นขึ้น (ยิงไกล)
        local delta = headPos - cur
        if delta.Magnitude < 0.05 then
            visible = true
            break
        end
        local hit = Workspace:Raycast(cur, delta, WCParams)
        if not hit then
            visible = true
            break
        end
        local inst = hit.Instance
        -- ตัวคน/ศพ/ragdoll ไม่นับเป็นกำแพง (กันบังผิดตอนยิงไกล)
        local model = inst and inst:FindFirstAncestorOfClass("Model")
        local isBody = false
        while model do
            if model:FindFirstChildOfClass("Humanoid") or Players:GetPlayerFromCharacter(model) then
                isBody = true
                break
            end
            model = model:FindFirstAncestorOfClass("Model")
        end
        if isBody or (inst:IsA("BasePart") and (inst.CanCollide == false or inst.Transparency >= 0.95)) then
            cur = hit.Position + delta.Unit * 0.1
        else
            break -- โดนกำแพงจริง
        end
    end

    if char then WCSeen[char] = {t = now, v = visible} end
    return visible
end

local GCResult, GCTime = nil, 0
local GC_TTL = 0.1 -- จำ "เป้า" ไว้ 0.1 วิ (ไม่ล็อกตำแหน่ง) กันคำนวณหนักทุกเฟรม

local function GetClosestTarget(force, ignoreWalls) -- force = หาเป้าได้แม้ปิด Silent Aim | ignoreWalls = ข้าม Wall Check (ใช้โดยฟีเจอร์ Teleport)
    local now = tick()
    if not force and now - GCTime < GC_TTL then return GCResult end -- force (TP) = สแกนใหม่เสมอ กันแคชค้าง nil ทำให้บางทีวาปไม่ทำงาน
    GCTime = now
    if not ClientHitboxes or (not force and not Settings.SilentAim) then GCResult = nil return nil end
    local center = GetFOVCenter()
    local bestHead, bestDist = nil, Settings.FOV

    for char, folder in pairs(ClientHitboxes.folders) do
        local head = folder.Parent and folder:FindFirstChild("Head")
        if not head and typeof(char) == "Instance" then head = char:FindFirstChild("Head") end -- บางตัวไม่มี hitbox Head = ใช้ Head จริงของตัวละครแทน (กันวาปได้บางตัว)
        local hum = typeof(char) == "Instance" and char ~= LocalPlayer.Character and char:FindFirstChildOfClass("Humanoid")

        if head and hum and hum.Health > 0 and char:GetAttribute("Downed") ~= true then
            local sp, onScreen = Camera:WorldToViewportPoint(head.Position)
            if onScreen then
                local dist = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                if dist < bestDist and (not Settings.WallCheck or ignoreWalls or IsTargetVisible(head.Position, char)) then
                    bestHead, bestDist = head, dist
                end
            end
        end
    end
    GCResult = bestHead
    return bestHead
end

-- ===== AUTO RELOAD (กระสุนหมด → กด R รีโหลดอัตโนมัติ) =====
-- (อ่าน ammo ใน ClientState: ถ้าค่า == 0 = กระสุนหมด → จำลองกด R ที่ input layer ไม่ block เดิน)
local LastReloadAt = 0
local function pressReloadKey()
    -- executor keypress/keyrelease = inject input จริง เกม bindings รับได้ ไม่ต้อง CaptureController
    if type(keypress) == "function" and type(keyrelease) == "function" then
        pcall(keypress, Enum.KeyCode.R)
        task.wait(0.06)
        pcall(keyrelease, Enum.KeyCode.R)
    elseif type(keyclick) == "function" then
        pcall(keyclick, Enum.KeyCode.R)
    else
        -- สำรอง VirtualInputManager (อาจต้อง elevated security)
        pcall(function()
            local vim = game:GetService("VirtualInputManager")
            vim:SendKeyEvent(true, Enum.KeyCode.R, false, Vector2.new())
            task.wait(0.06)
            vim:SendKeyEvent(false, Enum.KeyCode.R, false, Vector2.new())
        end)
    end
end
pcall(function() RunService:UnbindFromRenderStep("VodkaAutoReload") end) -- กันพังตอนรันสคริปซ้ำ
RunService:BindToRenderStep("VodkaAutoReload", Enum.RenderPriority.Camera.Value + 1, function()
    if not Settings.AutoReload then return end
    if not CS then -- เกมโหลด Weapons ช้า: ค่อยหาใหม่ทุกเฟรม (ไม่ค้าง)
        pcall(function()
            local Weapons = ReplicatedStorage:FindFirstChild("Weapons")
            if Weapons then
                local csMod = Weapons:FindFirstChild("ClientState")
                if csMod then CS = require(csMod) end
            end
        end)
        if not CS then return end
    end
    local now = tick()
    if now - LastReloadAt < 2 then return end -- debounce 2s กันกด R รัว
    local empty = false
    pcall(function()
        for k, v in pairs(CS) do
            if type(v) == "number" then
                local lk = tostring(k):lower()
                if (lk:find("ammo") or lk:find("mag") or lk:find("clip") or lk:find("bullet") or lk:find("round"))
                   and not (lk:find("max") or lk:find("reserve") or lk:find("total") or lk:find("size")) then
                    if v <= 0 then empty = true end
                end
            end
        end
    end)
    if empty then
        LastReloadAt = now
        task.spawn(pressReloadKey)
    end
end)
-- ===== TARGET COLOR ESP (ทั้งตัว: เขียว=ยิงได้/มองเห็น, แดง=ยิงไม่ได้/หลังกำแพง) =====
-- (วน ClientHitboxes.folders เหมือน GetClosestTarget; IsTargetVisible = ไม่มีกำแพงกั้น = ยิงได้)
local GREEN = Color3.fromRGB(0, 255, 0)
local RED = Color3.fromRGB(255, 0, 0)
local function ensureClientHitboxes()
    if ClientHitboxes then return true end
    pcall(function()
        local Weapons = ReplicatedStorage:FindFirstChild("Weapons")
        if Weapons and Weapons:FindFirstChild("ClientHitboxes") then
            ClientHitboxes = require(Weapons.ClientHitboxes)
        end
    end)
    return ClientHitboxes ~= nil
end
pcall(function() RunService:UnbindFromRenderStep("VodkaTargetGreen") end) -- กันพังตอนรันสคริปซ้ำ
RunService:BindToRenderStep("VodkaTargetGreen", Enum.RenderPriority.Camera.Value + 2, function()
    if not ensureClientHitboxes() then return end
    for char, folder in pairs(ClientHitboxes.folders) do
        local hl = (typeof(char) == "Instance") and char:FindFirstChild("VodkaTargetHL") or nil
        if Settings.TargetGreen then
            local hum = typeof(char) == "Instance" and char ~= LocalPlayer.Character and char:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 and char:GetAttribute("Downed") ~= true then
                local head = folder and folder:FindFirstChild("Head")
                -- ยิงได้ = มองเห็นหัว ไม่มีกำแพงกั้น (IsTargetVisible) → เขียว; หลังกำแพง/ไม่เห็น → แดง
                local canShoot = head and IsTargetVisible(head.Position, char) or false
                local color = canShoot and GREEN or RED
                if not hl then
                    hl = Instance.new("Highlight"); hl.Name = "VodkaTargetHL"; hl.Parent = char
                    hl.FillTransparency = 0.5; hl.OutlineTransparency = 0; hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                end
                hl.FillColor = color; hl.OutlineColor = color
            else
                if hl then hl:Destroy() end
            end
        else
            if hl then hl:Destroy() end
        end
    end
end)
-- ===== TELEPORT TO TARGET (กดปุ่ม = วาปไปบนหัวเป้าที่อยู่ใน FOV) =====
-- เลือกเป้าด้วย GetClosestTarget(true, Settings.TeleportIgnoreWalls): ตัวที่ใกล้จุดเล็งสุดใน FOV + ข้ามกำแพงได้ (TP Ignore Walls) + ข้ามคนตาย/Downed
local LastTpAt = 0
local AimingUntil = 0
local AimHead = nil
local AimUp = nil -- ทิศหันแนวราบที่จับไว้ตอนวาป (ใช้เป็นแกน up ตอนมองฉากลง กัน yaw กระตุก)
-- หลังวาป: กดจอลงไปที่หัวเป้า = บังคับกล้องเล็งหัวเป้าทันที (รันหลังกล้องเกมทุกเฟรม เกมดึงกล้องกลับไม่ทัน)
pcall(function() RunService:UnbindFromRenderStep("VodkaTpAim") end) -- กันพังตอนรันสคริปซ้ำ
RunService:BindToRenderStep("VodkaTpAim", Enum.RenderPriority.Camera.Value + 3, function()
    if AimHead and tick() < AimingUntil then
        if AimHead.Parent then
            local camPos = Camera.CFrame.Position
            local headPos = AimHead.Position
            local dir = headPos - camPos
            if dir.Magnitude > 0.05 then
                local dUnit = dir.Unit
                local up = Vector3.new(0, 1, 0)
                if math.abs(dUnit.Y) > 0.95 then
                    -- ยืนบนหัวเป้า = มองเกือบฉากลง แกน up เดิมขนานกับสายตา → ใช้ทิศหันที่จับไว้ตอนวาปเป็นแกน up
                    up = AimUp or Vector3.new(0, 0, -1)
                end
                Camera.CFrame = CFrame.lookAt(camPos, headPos, up)
            end
        else
            AimHead = nil
        end
    else
        AimHead = nil
    end
end)
-- ตัวแปรร่วม: MainFrame ประกาศไว้ก่อน (ค่าจริงสร้างใน UI section) เพื่อให้ auto shoot ซ่อน/เปิดหน้าต่าง UI ได้
local MainFrame
-- จำลองกดยิงที่กลางจอ 1 นัด (VirtualUser ต้องรับพิกัดเป็นตัวเลข x, y เท่านั้น)
local VirtualUser = game:GetService("VirtualUser")
local function tapShootCenter()
    local x = math.floor(Camera.ViewportSize.X / 2)
    local y = math.floor(Camera.ViewportSize.Y / 2)
    pcall(function() VirtualUser:CaptureController() end)
    local okDown = pcall(function() VirtualUser:Button1Down(x, y) end)
    task.wait(0.03)
    local okUp = pcall(function() VirtualUser:Button1Up(x, y) end)
    if not (okDown and okUp) then
        if type(mouse1press) == "function" and type(mouse1release) == "function" then
            pcall(mouse1press)
            task.wait(0.03)
            pcall(mouse1release)
        elseif type(mouse1click) == "function" then
            pcall(mouse1click)
        else
            pcall(function() VirtualUser:ClickButton1(x, y) end)
        end
    end
end
local function teleportToTarget()
    local now = tick()
    if now - LastTpAt < 0.15 then return end -- กันคีย์ค้าง/กดรัวจนวาปถี่เกิน
    LastTpAt = now
    if not ensureClientHitboxes() then return end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local head = GetClosestTarget(true, Settings.TeleportIgnoreWalls) -- ignoreWalls = วาปได้ทุกตัวแม้หลบหลังกำแพง
    if not head or not head.Parent then return end -- ไม่มีเป้าใน FOV = ไม่เกิดอะไร
    -- จุดวาป = หัวเป้า + ความสูงที่ตั้ง (TP Height) | (cf - cf.Position) = เอาเฉพาะทิศหัน คงการหันเดิมไว้
    local targetPos = head.Position + Vector3.new(0, Settings.TeleportHeight, 0)
    hrp.CFrame = CFrame.new(targetPos) * (hrp.CFrame - hrp.CFrame.Position)
    hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0) -- เคลียร์แรงเดิม กันกระเด็น/หลุดไกลตอนมาถึง
    -- กดจอลงไปที่หัวเป้า: เล็งกล้องลงหาหัวเป้าทันที (ค้างจนจบการยิงอัตโนมัติ)
    local look = Camera.CFrame.LookVector
    local flat = Vector3.new(look.X, 0, look.Z)
    AimUp = (flat.Magnitude > 0.01) and flat.Unit or (AimUp or Vector3.new(0, 0, -1))
    AimHead = head
    AimingUntil = tick() + (Settings.TpAutoShoot and 1.0 or 0.35)
    -- วาปไปยิง: รอ 0.45 วิให้เซิร์ฟเวอร์รับตำแหน่งใหม่ก่อน (ยิงทันที = เซิร์ฟยังเห็นเราที่เดิม → ตีดาเมจทิ้ง)
    if Settings.TpAutoShoot then
        task.spawn(function()
            task.wait(0.45)
            local uiWasVisible = MainFrame and MainFrame.Visible
            if uiWasVisible then MainFrame.Visible = false end -- กลางจอโดนหน้าต่าง UI บัง = คลิกไม่ถึงเกม ต้องซ่อนก่อนยิง
            for _ = 1, 3 do
                if not (AimHead and AimHead.Parent) then break end
                tapShootCenter()
                task.wait(0.12)
            end
            if uiWasVisible then MainFrame.Visible = true end
        end)
    end
end

-- ===== TP KILL (วาร์ปขึ้นไปฆ่า — เอาระบบมาจากสคริปต์ swim hub) =====
-- กดปุ่ม = วาปลอยเหนือเป้าบนแพลตฟอร์มล่องหน + เล็งหัวเป้า + ยิงเอง 3 นัด
-- หมดเวลา (Stay Above) หรือกดปุ่มซ้ำ = วาปกลับจุดเดิมเอง แล้วเริ่มคูลดาวน์ (กันวาปรัว)
local TpKillOn = false
local TpKillSaved = nil
local TpKillTarget = nil
local TpKillChar = nil
local TpKillPlatform = nil
local TpKillGoAt = 0
local TpKillRefindAt = 0
local TpKillCdUntil = 0
local TpKillSetState -- forward decl: ซิงก์ checkbox (assign ใน UI section)
local TpKillStatus -- forward decl: ป้ายสถานะ (assign ใน UI section)
local function TpKillUpdateStatus(text)
    if TpKillStatus then TpKillStatus.Text = text end
end
local function TpKillCleanup()
    if TpKillPlatform then
        pcall(function() TpKillPlatform:Destroy() end)
        TpKillPlatform = nil
    end
    TpKillTarget = nil
end
-- วาปกลับจุดเดิม + ล้างแพลตฟอร์ม (+2 studs กันวาปกลับแล้วติดดิน เหมือนต้นฉบับ)
local function TpKillReturn()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp and TpKillSaved then
        hrp.CFrame = TpKillSaved + Vector3.new(0, 2, 0)
        hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then pcall(function() hum:ChangeState(Enum.HumanoidStateType.Landed) end) end
    end
    TpKillSaved = nil
    AimHead = nil
    TpKillCleanup()
end
-- เล็งหัวเป้า + ยิงเอง: ใช้ระบบ AimHead / TpAutoShoot เดิมของ VodkaHub (รอเซิร์ฟ 0.45 วิก่อนยิง ดาเมจถึง)
local function TpKillShoot(head)
    local look = Camera.CFrame.LookVector
    local flat = Vector3.new(look.X, 0, look.Z)
    AimUp = (flat.Magnitude > 0.01) and flat.Unit or (AimUp or Vector3.new(0, 0, -1))
    AimHead = head
    AimingUntil = tick() + (Settings.TpAutoShoot and 1.0 or 0.35)
    if not Settings.TpAutoShoot then return end
    task.spawn(function()
        task.wait(0.45)
        local uiWasVisible = MainFrame and MainFrame.Visible
        if uiWasVisible then MainFrame.Visible = false end -- กลางจอโดนหน้าต่าง UI บัง = คลิกไม่ถึงเกม
        for _ = 1, 3 do
            if not (AimHead and AimHead.Parent) then break end
            tapShootCenter()
            task.wait(0.12)
        end
        if uiWasVisible then MainFrame.Visible = true end
    end)
end
-- เริ่มรอบ: จับจุดปัจจุบัน → สร้างแพลตฟอร์มล่องหน → วาปลอยเหนือเป้า → เล็ง + ยิงเอง
local function TpKillLaunch()
    if not ensureClientHitboxes() then return false end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end
    local head = GetClosestTarget(true, Settings.TeleportIgnoreWalls) -- เป้าใกล้จุดเล็งสุดใน FOV (ข้ามกำแพงตาม TP Ignore Walls)
    if not head or not head.Parent then
        TpKillUpdateStatus("TP Kill: ไม่มีเป้าใน FOV — เล็งให้ติดตัวคนก่อนแล้วกดใหม่")
        return false
    end
    TpKillSaved = hrp.CFrame
    TpKillTarget = head
    TpKillChar = char
    TpKillGoAt = tick()
    if TpKillPlatform then pcall(function() TpKillPlatform:Destroy() end) end
    TpKillPlatform = Instance.new("Part")
    TpKillPlatform.Name = "VodkaTpKillPlatform"
    TpKillPlatform.Size = Vector3.new(10, 1, 10)
    TpKillPlatform.Anchored = true
    TpKillPlatform.CanCollide = true
    TpKillPlatform.Transparency = 1
    TpKillPlatform.Parent = workspace
    local tpPos = head.Position + Vector3.new(0, Settings.TpKillHeight, 0)
    -- (ต้นฉบับลืมกำหนดตำแหน่งแพลตฟอร์ม = มันลอยที่ (0,0,0) ไม่มีประโยชน์ — ที่นี่วางใต้เท้าให้ถูก ยืนกลางอากาศได้จริง)
    TpKillPlatform.CFrame = CFrame.new(tpPos - Vector3.new(0, 3.5, 0))
    hrp.CFrame = CFrame.new(tpPos) * (hrp.CFrame - hrp.CFrame.Position)
    hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
    TpKillShoot(head)
    TpKillUpdateStatus("TP Kill: ON — ลอยเหนือเป้า " .. Settings.TpKillHeight .. " studs ยิงแล้ว 3 นัด")
    return true
end
-- เปิด/ปิด TP Kill (ปิด = วาปกลับ + เริ่มนับคูลดาวน์ เหมือนต้นฉบับ)
local function TpKillSet(state)
    if state == TpKillOn then return end
    if state then
        if tick() < TpKillCdUntil then
            TpKillUpdateStatus(string.format("TP Kill: คูลดาวน์อีก %.1f วิ", TpKillCdUntil - tick()))
            return
        end
        if TpKillLaunch() then
            TpKillOn = true
            if TpKillSetState then TpKillSetState(true) end
        end
    else
        TpKillOn = false
        TpKillCdUntil = tick() + Settings.TpKillCooldown
        TpKillReturn()
        if TpKillSetState then TpKillSetState(false) end
        TpKillUpdateStatus(string.format("TP Kill: กลับจุดเดิมแล้ว — คูลดาวน์ %g วิ", Settings.TpKillCooldown))
    end
end
-- วนทุกเฟรมขณะ TP Kill ทำงาน: หมดเวลา = กลับเอง / Track = ลอยตามเป้า / Face = บังคับกล้องเข้าเป้า
pcall(function() RunService:UnbindFromRenderStep("VodkaTpKill") end) -- กันพังตอนรันสคริปซ้ำ
pcall(function()
    local oldPlat = workspace:FindFirstChild("VodkaTpKillPlatform")
    if oldPlat then oldPlat:Destroy() end
end)
RunService:BindToRenderStep("VodkaTpKill", Enum.RenderPriority.Camera.Value + 2, function()
    if not TpKillOn then return end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    -- ตาย/เกิดใหม่กลางคัน = ยกเลิกเฉย ๆ (ห้ามวาปกลับ กันวาปไปที่จุดตายของตัวเก่า)
    if TpKillChar ~= char or not hrp or not hum or hum.Health <= 0 then
        TpKillOn = false
        TpKillCdUntil = tick() + Settings.TpKillCooldown
        TpKillCleanup()
        if TpKillSetState then TpKillSetState(false) end
        TpKillUpdateStatus("TP Kill: ยกเลิก (ตาย/เกิดใหม่)")
        return
    end
    if not (TpKillTarget and TpKillTarget.Parent) then
        -- เป้าตาย/หายไป: หาใหม่ทุก 0.5 วิ (เหมือนต้นฉบับ) แต่รอเกิน 2 วิ = กลับเอง ไม่ลอยค้างกลางอากาศ
        if tick() - TpKillGoAt > 2 then
            TpKillSet(false)
            return
        end
        if tick() - TpKillRefindAt > 0.5 then
            TpKillRefindAt = tick()
            if ensureClientHitboxes() then
                local head = GetClosestTarget(true, Settings.TeleportIgnoreWalls)
                if head and head.Parent then
                    TpKillTarget = head
                    TpKillShoot(head) -- เล็ง + ยิงชุดใหม่ที่เป้าใหม่
                end
            end
        end
        return
    end
    -- หมดเวลาค้างเหนือเป้า (Stay Above) = กลับจุดเดิมเอง + คูลดาวน์
    if tick() - TpKillGoAt > Settings.TpKillUptime then
        TpKillSet(false)
        return
    end
    if Settings.TpKillTrack then
        local tpPos = TpKillTarget.Position + Vector3.new(0, Settings.TpKillHeight, 0)
        hrp.CFrame = CFrame.new(tpPos) * (hrp.CFrame - hrp.CFrame.Position)
        hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        if TpKillPlatform then TpKillPlatform.CFrame = CFrame.new(tpPos - Vector3.new(0, 3.5, 0)) end
    else
        hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0) -- ยืนนิ่งบนแพลตฟอร์ม กันเคลื่อน/หลุด
    end
    if Settings.TpKillFace then
        Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, TpKillTarget.Position)
    end
end)

local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
    local method = getnamecallmethod()
    if not checkcaller() and method == "ViewportPointToRay" and rawequal(self, Camera) then
        local ray = oldNamecall(self, ...)
        if Settings.SilentAim then
            local targetHead = GetClosestTarget()
            -- อ่านตำแหน่งหัว "สด ๆ" ทุกครั้งที่ยิง ไม่ใช้ตำแหน่งเก่าจากแคช
            -- (ยิงไกลจะไม่เฉียดหัวเพราะเป้าขยับตอนแคชยังไม่หมดอายุ)
            if targetHead and targetHead.Parent then
                local toTarget = targetHead.Position - ray.Origin
                local dist = toTarget.Magnitude
                if dist < 0.1 then return ray end -- กล้องทับหัวเป้าเกือบสนิท: กันหารศูนย์ได้ NaN ทำให้ยิงไม่ติดดาเมจ
                local bdir = toTarget.Unit
                -- FarShoot: เป้าไกลเกิน 120 studs = ย้ายจุดเริ่มกระสุนไป 3 สตัดก่อนหัวเป้า
                -- ดาเมจเกมคิดจากระยะเดินทางของกระสุน → ยิงจากใกล้เป้า = ดาเมจเต็ม ไม่หายตามทาง ยิงข้ามแมพได้
                if Settings.FarShoot and dist > 120 then
                    return Ray.new(targetHead.Position - bdir * 3, bdir)
                end
                return Ray.new(ray.Origin, bdir)
            end
        end
        return ray
    end
    return oldNamecall(self, ...)
end))

-- ===== NO RECOIL =====
pcall(function() RunService:UnbindFromRenderStep("VodkaNoRecoil") end) -- กันพังตอนรันสคริปซ้ำ
RunService:BindToRenderStep("VodkaNoRecoil", Enum.RenderPriority.Camera.Value - 1, function()
    if not Settings.NoRecoil then return end
    -- เกมบางทีโหลด Weapons ช้า: ถ้ายังไม่ได้ก็ค่อยหาใหม่ทุกเฟรม (ไม่ค้าง)
    if not CS then
        pcall(function()
            local Weapons = ReplicatedStorage:FindFirstChild("Weapons")
            if Weapons then
                local csMod = Weapons:FindFirstChild("ClientState")
                local cfgMod = Weapons:FindFirstChild("Config")
                if csMod then CS = require(csMod) end
                if cfgMod then CFG = require(cfgMod) end
            end
        end)
        if not CS then return end
    end
    pcall(function()
        CS.RecoilPitch = 0
        CS.RecoilYaw = 0
        CS.Spread = 0
        CS.SpreadRest = 0
        CS.SpreadMultiplier = 0
        -- ★ scan field เพิ่ม: เกมบางที่ชื่อ field recoil/spread ไม่ตรง = zero ตามชื่อ (เฉพาะ number)
        for k, v in pairs(CS) do
            if type(v) == "number" then
                local lk = tostring(k):lower()
                if lk:find("recoil") or lk:find("spread") or lk:find("bloom") or lk:find("kick") or lk:find("punch") then
                    CS[k] = 0
                end
            end
        end
        if CFG and CFG.Global then
            CFG.Global.BloomScale = 0
            for k, v in pairs(CFG.Global) do
                if type(v) == "number" then
                    local lk = tostring(k):lower()
                    if lk:find("recoil") or lk:find("spread") or lk:find("bloom") or lk:find("kick") or lk:find("punch") then
                        CFG.Global[k] = 0
                    end
                end
            end
        end
    end)
end)

-- ===== PLAYER MODS =====
UserInputService.JumpRequest:Connect(function()
    if Settings.InfJump and LocalPlayer.Character then
        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            -- Velocity method bypasses server resync
            hrp.AssemblyLinearVelocity = Vector3.new(hrp.AssemblyLinearVelocity.X, Settings.JumpPower, hrp.AssemblyLinearVelocity.Z)
        end
    end
end)

-- ===== SPEED HACK (ปลอดภัย: WalkSpeed + CFrame boost ชดเชย) =====
-- ★ ถ้าเกมล็อก WalkSpeed (server คืน 16) = ตั้งค่าเฉยๆ ไม่เร็ว
--   → วัดความเร็วจริง (AssemblyLinearVelocity) ถ้าขาดเท่าไหร่ = เติมด้วย CFrame ตามทิศเดิน
--   WalkSpeed ใช้ได้ = ความเร็วจริง ≈ เป้า = ขาด 0 = ไม่ boost (ไม่นับซ้อน)
--   WalkSpeed ถูกล็อก = ความเร็วจริง 16 = ขาด = boost จนถึงเป้า
local NORMAL_SPEED = 16
local SpeedWasOn = false
local lastSpeedTick = tick()
pcall(function() RunService:UnbindFromRenderStep("VodkaSpeed") end) -- กันพังตอนรันสคริปซ้ำ
RunService:BindToRenderStep("VodkaSpeed", Enum.RenderPriority.Camera.Value, function()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp then return end
    if Settings.SpeedHack then
        if hum.WalkSpeed ~= Settings.SpeedHackValue then hum.WalkSpeed = Settings.SpeedHackValue end
        -- CFrame boost: ถ้ากำลังเดิน (MoveDirection != 0) และความเร็วจริงยังไม่ถึงเป้า
        local md = hum.MoveDirection
        if md.Magnitude > 0.1 then
            local now = tick()
            local dt = math.min(now - lastSpeedTick, 0.1) -- clamp กัน spike ตอน lag
            lastSpeedTick = now
            local v = hrp.AssemblyLinearVelocity
            local actual = Vector3.new(v.X, 0, v.Z).Magnitude
            local deficit = Settings.SpeedHackValue - actual
            if deficit > 0.5 then
                hrp.CFrame = hrp.CFrame + md.Unit * (deficit * dt)
            end
        else
            lastSpeedTick = tick() -- ยืนนิ่ง = รีเซ็ต dt กัน spike ตอนเริ่มเดินใหม่
        end
        SpeedWasOn = true
    elseif SpeedWasOn then
        if hum.WalkSpeed ~= NORMAL_SPEED then hum.WalkSpeed = NORMAL_SPEED end -- คืนค่าปกติครั้งเดียว
        SpeedWasOn = false
    end
end)

-- ===== ESP SETUP =====
local r15Bones = {{"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"}, {"UpperTorso", "LeftUpperArm"}, {"LeftUpperArm", "LeftLowerArm"}, {"UpperTorso", "RightUpperArm"}, {"RightUpperArm", "RightLowerArm"}, {"LowerTorso", "LeftUpperLeg"}, {"LeftUpperLeg", "LeftLowerLeg"}, {"LowerTorso", "RightUpperLeg"}, {"RightUpperLeg", "RightLowerLeg"}}
local r6Bones = {{"Head", "Torso"}, {"Torso", "Left Arm"}, {"Torso", "Right Arm"}, {"Torso", "Left Leg"}, {"Torso", "Right Leg"}}
local espCache = {}

local function createESP(plr)
    if plr == LocalPlayer then return end
    local data = {}

    data.Box = {}
    for i = 1, 4 do table.insert(data.Box, Drawing.new("Line")) end

    data.Skeleton = {}
    for i = 1, 15 do table.insert(data.Skeleton, Drawing.new("Line")) end

    data.HBg = Drawing.new("Line"); data.HBg.Thickness = 2; data.HBg.Color = Color3.new(0,0,0)
    data.HBar = Drawing.new("Line"); data.HBar.Thickness = 2

    data.Tracker = Drawing.new("Line"); data.Tracker.Thickness = 1.5
    data.Dot = Drawing.new("Circle"); data.Dot.Thickness = 1; data.Dot.Filled = true
    data.Name = Drawing.new("Text"); data.Name.Size = 14; data.Name.Center = true; data.Name.Outline = true
    data.Dist = Drawing.new("Text"); data.Dist.Size = 12; data.Dist.Center = true; data.Dist.Outline = true

    espCache[plr] = data
end

for _, p in pairs(Players:GetPlayers()) do createESP(p) end
Players.PlayerAdded:Connect(createESP)
Players.PlayerRemoving:Connect(function(p)
    if espCache[p] then
        for _, l in pairs(espCache[p].Box) do l:Remove() end
        for _, l in pairs(espCache[p].Skeleton) do l:Remove() end
        espCache[p].HBg:Remove(); espCache[p].HBar:Remove()
        espCache[p].Tracker:Remove(); espCache[p].Dot:Remove()
        espCache[p].Name:Remove(); espCache[p].Dist:Remove()
        espCache[p] = nil
    end
end)

-- ===== UI BUILD =====
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "VodkaHubUI"
ScreenGui.Parent = PlayerGui
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999

MainFrame = Instance.new("Frame") -- ตัวแปรประกาศไว้ก่อนแล้วใน teleport section (ให้ auto shoot ซ่อน UI ตอนยิงได้)
MainFrame.Parent = ScreenGui
MainFrame.Size = UDim2.new(0, 660, 0, 560) -- สูงขึ้นเพื่อโหลดหน้า TP Kill ทั้งหน้าในแท็บ Combat
MainFrame.Position = UDim2.new(0.5, -330, 0.5, -280)
MainFrame.BackgroundColor3 = Theme.Background
MainFrame.BackgroundTransparency = 0.04
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Visible = true
local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = MainFrame
local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(255, 255, 255)
mainStroke.Transparency = 0.92
mainStroke.Parent = MainFrame

-- แถบนีออนบนขอบหน้าต่าง
local neonBar = Instance.new("Frame")
neonBar.Size = UDim2.new(1, -24, 0, 2)
neonBar.Position = UDim2.new(0, 12, 0, 0)
neonBar.BackgroundColor3 = Theme.Accent
neonBar.BorderSizePixel = 0
neonBar.ZIndex = 3
neonBar.Parent = MainFrame
local neonGrad = Instance.new("UIGradient")
neonGrad.Color = ColorSequence.new(Theme.Accent, Theme.Accent2)
neonGrad.Parent = neonBar

local TopBar = Instance.new("Frame")
TopBar.Parent = MainFrame
TopBar.Size = UDim2.new(1, 0, 0, 40)
TopBar.BackgroundColor3 = Theme.TopBar
TopBar.BorderSizePixel = 0
local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 12)
topCorner.Parent = TopBar

local Title = Instance.new("TextLabel")
Title.Parent = TopBar
Title.Size = UDim2.new(0, 300, 1, 0)
Title.Position = UDim2.new(0, 14, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "VODKA HUB"
Title.TextColor3 = Theme.Text
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left

local SubTitle = Instance.new("TextLabel")
SubTitle.Parent = TopBar
SubTitle.Size = UDim2.new(0, 220, 1, 0)
SubTitle.Position = UDim2.new(1, -224, 0, 0)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "made by a femboy :3"
SubTitle.TextColor3 = Theme.Accent2
SubTitle.Font = Enum.Font.GothamBold
SubTitle.TextSize = 12
SubTitle.TextXAlignment = Enum.TextXAlignment.Right

local dragging, dragInput, dragStart, startPos
TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local isOpen = true -- เปิด/ปิดด้วยคีย์บอร์ด (RightControl เปลี่ยนได้ในแท็บ Settings)

-- กดปุ่มบนคีย์บอร์ด (ตั้งได้ในแท็บ Settings) เพื่อย่อ/เปิด UI แทนการกดปุ่ม
local SpeedHackSetState -- forward decl (assign ใน UI section) เพื่อ sync checkbox ตอนกดปุ่ม toggle
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.UserInputType == Enum.UserInputType.Keyboard then
        if input.KeyCode.Name == Settings.UIKeybind then
            isOpen = not isOpen
            MainFrame.Visible = isOpen
        elseif Settings.SpeedHackKey ~= "" and input.KeyCode.Name == Settings.SpeedHackKey then
            Settings.SpeedHack = not Settings.SpeedHack
            SaveConfig()
            if SpeedHackSetState then SpeedHackSetState(Settings.SpeedHack) end
        elseif Settings.TeleportKey ~= "" and input.KeyCode.Name == Settings.TeleportKey then
            teleportToTarget() -- กดปุ่ม = วาปไปบนหัวเป้าที่อยู่ใน FOV ทันที
        elseif Settings.TpKillKey ~= "" and input.KeyCode.Name == Settings.TpKillKey then
            if Settings.TpKillEnabled then
                TpKillSet(not TpKillOn) -- กด = เริ่ม TP Kill / กดซ้ำระหว่างลอย = ยกเลิกกลับจุดเดิม
            end
        end
    end
end)

local TabContainer = Instance.new("Frame")
TabContainer.Parent = MainFrame
TabContainer.Size = UDim2.new(1, -20, 0, 28)
TabContainer.Position = UDim2.new(0, 10, 0, 46)
TabContainer.BackgroundTransparency = 1
local TabLayout = Instance.new("UIListLayout", TabContainer)
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim.new(0, 4)

local function CreateTab(name, isActive)
    local btn = Instance.new("TextButton")
    btn.Parent = TabContainer
    btn.Size = UDim2.new(0, 88, 1, 0)
    btn.BackgroundColor3 = isActive and Theme.Accent or Theme.ElementBg
    btn.TextColor3 = isActive and Color3.fromRGB(255, 255, 255) or Theme.SubText
    btn.Text = name
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = false
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = btn
    local stroke = Instance.new("UIStroke", btn)
    stroke.Color = isActive and Theme.Accent2 or Color3.fromRGB(255, 255, 255)
    stroke.Transparency = isActive and 0.35 or 0.92
    return btn
end

local TabCombat = CreateTab("Combat", true)
local TabPlayer = CreateTab("Player", false)
local TabVisuals = CreateTab("Visuals", false)
local TabSettings = CreateTab("Settings", false)

local ContentFrame = Instance.new("Frame")
ContentFrame.Parent = MainFrame
ContentFrame.Size = UDim2.new(1, -20, 1, -92)
ContentFrame.Position = UDim2.new(0, 10, 0, 80)
ContentFrame.BackgroundTransparency = 1
ContentFrame.BorderSizePixel = 0

local function CreatePage()
    local page = Instance.new("Frame")
    page.Parent = ContentFrame
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.Visible = false
    return page
end

local PageCombat = CreatePage()
local PagePlayer = CreatePage()
local PageVisuals = CreatePage()
local PageSettings = CreatePage()

local function SwitchTab(clickedTab, page)
    for _, p in pairs({PageCombat, PagePlayer, PageVisuals, PageSettings}) do p.Visible = false end
    for _, t in pairs({TabCombat, TabPlayer, TabVisuals, TabSettings}) do
        t.TextColor3 = Theme.SubText
        t.BackgroundColor3 = Theme.ElementBg
        t.UIStroke.Color = Color3.fromRGB(255, 255, 255)
        t.UIStroke.Transparency = 0.92
    end
    page.Visible = true
    clickedTab.TextColor3 = Color3.fromRGB(255, 255, 255)
    clickedTab.BackgroundColor3 = Theme.Accent
    clickedTab.UIStroke.Color = Theme.Accent2
    clickedTab.UIStroke.Transparency = 0.35
end

TabCombat.MouseButton1Click:Connect(function() SwitchTab(TabCombat, PageCombat) end)
TabPlayer.MouseButton1Click:Connect(function() SwitchTab(TabPlayer, PagePlayer) end)
TabVisuals.MouseButton1Click:Connect(function() SwitchTab(TabVisuals, PageVisuals) end)
TabSettings.MouseButton1Click:Connect(function() SwitchTab(TabSettings, PageSettings) end)
SwitchTab(TabCombat, PageCombat)

local function CreateColumn(parent, xPos)
    local frame = Instance.new("Frame")
    frame.Parent = parent
    frame.Size = UDim2.new(0.5, -5, 1, -10)
    frame.Position = UDim2.new(0, xPos, 0, 5)
    frame.BackgroundTransparency = 1
    local layout = Instance.new("UIListLayout", frame)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0, 3)
    return frame
end

local function CreateSectionLabel(parent, text)
    local container = Instance.new("Frame")
    container.Parent = parent
    container.Size = UDim2.new(1, 0, 0, 24)
    container.BackgroundTransparency = 1
    container.BorderSizePixel = 0
    local lbl = Instance.new("TextLabel")
    lbl.Parent = container
    lbl.Size = UDim2.new(1, -20, 0, 14)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Theme.Accent2
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    local line = Instance.new("Frame")
    line.Parent = container
    line.Size = UDim2.new(1, -20, 0, 1)
    line.Position = UDim2.new(0, 10, 0, 20)
    line.BackgroundColor3 = Theme.Accent
    line.BackgroundTransparency = 0.75
    line.BorderSizePixel = 0
    return container
end

local function CreateCheckbox(parent, text, default, callback)
    local row = Instance.new("TextButton")
    row.Parent = parent
    row.Size = UDim2.new(1, 0, 0, 26)
    row.BackgroundColor3 = Theme.ElementBg
    row.BorderSizePixel = 0
    row.Text = ""
    row.AutoButtonColor = false
    local rowCorner = Instance.new("UICorner")
    rowCorner.CornerRadius = UDim.new(0, 6)
    rowCorner.Parent = row
    local rowStroke = Instance.new("UIStroke")
    rowStroke.Color = Color3.fromRGB(255, 255, 255)
    rowStroke.Transparency = 0.92
    rowStroke.Parent = row
    local label = Instance.new("TextLabel")
    label.Parent = row
    label.Size = UDim2.new(1, -56, 1, 0)
    label.Position = UDim2.new(0, 9, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Theme.Text
    label.Font = Enum.Font.Gotham
    label.TextSize = 11
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextTruncate = Enum.TextTruncate.AtEnd
    local switch = Instance.new("Frame")
    switch.Parent = row
    switch.Size = UDim2.new(0, 30, 0, 16)
    switch.AnchorPoint = Vector2.new(1, 0.5)
    switch.Position = UDim2.new(1, -8, 0.5, 0)
    switch.BackgroundColor3 = default and Theme.Accent or Theme.SectionBg
    switch.BorderSizePixel = 0
    local switchCorner = Instance.new("UICorner")
    switchCorner.CornerRadius = UDim.new(1, 0)
    switchCorner.Parent = switch
    local knob = Instance.new("Frame")
    knob.Parent = switch
    knob.Size = UDim2.new(0, 12, 0, 12)
    knob.AnchorPoint = Vector2.new(0, 0.5)
    knob.Position = default and UDim2.new(1, -14, 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.BorderSizePixel = 0
    local knobCorner = Instance.new("UICorner")
    knobCorner.CornerRadius = UDim.new(1, 0)
    knobCorner.Parent = knob

    local state = default
    row.MouseButton1Click:Connect(function()
        state = not state
        switch.BackgroundColor3 = state and Theme.Accent or Theme.SectionBg
        knob:TweenPosition(
            state and UDim2.new(1, -14, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
            Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.1, true
        )
        if callback then callback(state) end
        SaveConfig()
    end)
    local function setStateVisual(newState)
        state = newState
        switch.BackgroundColor3 = state and Theme.Accent or Theme.SectionBg
        knob.Position = state and UDim2.new(1, -14, 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
    end
    return row, setStateVisual
end

local function CreateSlider(parent, text, min, max, default, suffix, callback)
    local frame = Instance.new("Frame")
    frame.Parent = parent
    frame.Size = UDim2.new(1, 0, 0, 40)
    frame.BackgroundColor3 = Theme.ElementBg
    frame.BorderSizePixel = 0
    local frameCorner = Instance.new("UICorner")
    frameCorner.CornerRadius = UDim.new(0, 6)
    frameCorner.Parent = frame
    local frameStroke = Instance.new("UIStroke")
    frameStroke.Color = Color3.fromRGB(255, 255, 255)
    frameStroke.Transparency = 0.92
    frameStroke.Parent = frame
    local label = Instance.new("TextLabel")
    label.Parent = frame
    label.Size = UDim2.new(1, -90, 0, 14)
    label.Position = UDim2.new(0, 9, 0, 3)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Theme.Text
    label.Font = Enum.Font.Gotham
    label.TextSize = 11
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextTruncate = Enum.TextTruncate.AtEnd
    local valText = Instance.new("TextLabel")
    valText.Parent = frame
    valText.Size = UDim2.new(0, 80, 0, 14)
    valText.Position = UDim2.new(1, -85, 0, 3)
    valText.BackgroundTransparency = 1
    valText.Text = tostring(default) .. (suffix or "")
    valText.TextColor3 = Theme.Accent2
    valText.Font = Enum.Font.GothamBold
    valText.TextSize = 11
    valText.TextXAlignment = Enum.TextXAlignment.Right
    local track = Instance.new("Frame")
    track.Parent = frame
    track.Size = UDim2.new(1, -18, 0, 8)
    track.Position = UDim2.new(0, 9, 0, 26)
    track.BackgroundColor3 = Theme.SectionBg
    track.BorderSizePixel = 0
    local trackCorner = Instance.new("UICorner")
    trackCorner.CornerRadius = UDim.new(1, 0)
    trackCorner.Parent = track
    local fill = Instance.new("Frame")
    fill.Parent = track
    fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Theme.Accent
    fill.BorderSizePixel = 0
    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(1, 0)
    fillCorner.Parent = fill
    local knob = Instance.new("Frame")
    knob.Parent = track
    knob.Size = UDim2.new(0, 12, 0, 12)
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.Position = UDim2.new((default - min) / (max - min), 0, 0.5, 0)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.BorderSizePixel = 0
    knob.ZIndex = 3
    local knobCorner = Instance.new("UICorner")
    knobCorner.CornerRadius = UDim.new(1, 0)
    knobCorner.Parent = knob

    local dragging = false
    local function update(input)
        local pos = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
        local val = math.floor(min + ((max - min) * pos))
        fill.Size = UDim2.new(pos, 0, 1, 0)
        knob.Position = UDim2.new(pos, 0, 0.5, 0)
        valText.Text = tostring(val) .. (suffix or "")
        if callback then callback(val) end
        SaveConfig()
    end
    track.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = true; update(input) end end)
    UserInputService.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end end)
    UserInputService.InputChanged:Connect(function(input) if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then update(input) end end)
    return frame
end

local function CreateButton(parent, text, callback)
    local btn = Instance.new("TextButton")
    btn.Parent = parent
    btn.Size = UDim2.new(1, 0, 0, 26)
    btn.BackgroundColor3 = Theme.ElementBg
    btn.TextColor3 = Theme.Accent2
    btn.Text = text
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = true
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = btn
    local btnStroke = Instance.new("UIStroke")
    btnStroke.Color = Theme.Accent
    btnStroke.Transparency = 0.6
    btnStroke.Parent = btn
    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- ===== POPULATE UI =====
local CombatCol1 = CreateColumn(PageCombat, 5)
local CombatCol2 = CreateColumn(PageCombat, 335)

CreateSectionLabel(CombatCol1, "Silent Aim")
CreateCheckbox(CombatCol1, "Enable Silent Aim", Settings.SilentAim, function(v) Settings.SilentAim = v end)
CreateCheckbox(CombatCol1, "Wall Check", Settings.WallCheck, function(v) Settings.WallCheck = v end)
CreateSlider(CombatCol1, "FOV Radius", 50, 800, Settings.FOV, " px", function(v) Settings.FOV = v end)

CreateSectionLabel(CombatCol1, "Teleport To Target")
local TpKeyBtn
TpKeyBtn = CreateButton(CombatCol1, "TP Key: " .. (Settings.TeleportKey == "" and "None" or Settings.TeleportKey) .. " (click to set)", function()
    TpKeyBtn.Text = "Press any key... (ESC=none)"
    local conn
    conn = UserInputService.InputBegan:Connect(function(input, gp)
        if gp then return end
        if input.UserInputType == Enum.UserInputType.Keyboard then
            if input.KeyCode == Enum.KeyCode.Escape then
                Settings.TeleportKey = ""
            else
                Settings.TeleportKey = input.KeyCode.Name
            end
            SaveConfig()
            TpKeyBtn.Text = "TP Key: " .. (Settings.TeleportKey == "" and "None" or Settings.TeleportKey)
            conn:Disconnect()
        elseif input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2 then
            TpKeyBtn.Text = "TP Key: " .. (Settings.TeleportKey == "" and "None" or Settings.TeleportKey)
            conn:Disconnect()
        end
    end)
end)
CreateSlider(CombatCol1, "TP Height", 2, 15, Settings.TeleportHeight, " studs", function(v) Settings.TeleportHeight = v end)
CreateCheckbox(CombatCol1, "TP Ignore Walls (วาปทะลุกำแพงได้)", Settings.TeleportIgnoreWalls, function(v) Settings.TeleportIgnoreWalls = v end)
CreateCheckbox(CombatCol1, "Auto Shoot After TP (วาปแล้วยิงเอง)", Settings.TpAutoShoot, function(v) Settings.TpAutoShoot = v end)
local TpWarn = Instance.new("TextLabel")
TpWarn.Parent = CombatCol1
TpWarn.Size = UDim2.new(1, 0, 0, 26)
TpWarn.BackgroundTransparency = 1
TpWarn.TextColor3 = Color3.fromRGB(200, 150, 150)
TpWarn.Font = Enum.Font.Gotham
TpWarn.TextSize = 10
TpWarn.TextWrapped = true
TpWarn.TextXAlignment = Enum.TextXAlignment.Left
TpWarn.Text = "กดปุ่ม = วาปไปบนหัวเป้า + เล็งหัว + ยิงให้เอง (รอเซิร์ฟ 0.45 วิก่อนยิง ดาเมจถึงขึ้น)"

local FOVModeBtn
FOVModeBtn = CreateButton(CombatCol2, "FOV Mode: " .. Settings.FOVMode, function()
    if Settings.FOVMode == "Mobile" then Settings.FOVMode = "PC" else Settings.FOVMode = "Mobile" end
    FOVModeBtn.Text = "FOV Mode: " .. Settings.FOVMode
    SaveConfig()
end)

CreateSectionLabel(CombatCol2, "Weapon Mods")
CreateCheckbox(CombatCol2, "No Recoil & No Spread", Settings.NoRecoil, function(v)
    Settings.NoRecoil = v
    if v then
        print("[VodkaHub] NoRecoil ON | ClientState: " .. (CS and "loaded" or "NOT FOUND (เกมยังโหลดไม่เสร็จ ลองปิด-เปิดอีกที)"))
    end
end)
CreateCheckbox(CombatCol2, "Auto Reload", Settings.AutoReload, function(v) Settings.AutoReload = v end)
CreateCheckbox(CombatCol2, "Target Color (Green/Red)", Settings.TargetGreen, function(v) Settings.TargetGreen = v end)
CreateCheckbox(CombatCol2, "Far Shoot (ยิงข้ามแมพได้)", Settings.FarShoot, function(v) Settings.FarShoot = v end)

CreateSectionLabel(CombatCol2, "TP Kill (วาร์ปขึ้นไปฆ่า)")
local _tkRow, _tkSetUI = CreateCheckbox(CombatCol2, "Enable TP Kill (เปิดก่อนใช้)", Settings.TpKillEnabled, function(v)
    Settings.TpKillEnabled = v
    if not v and TpKillOn then TpKillSet(false) end -- ปิดกลางคัน = วาปกลับทันที
end)
TpKillSetState = _tkSetUI
local TpKillKeyBtn
TpKillKeyBtn = CreateButton(CombatCol2, "TP Kill Key: " .. (Settings.TpKillKey == "" and "None" or Settings.TpKillKey) .. " (click to set)", function()
    TpKillKeyBtn.Text = "Press any key... (ESC=none)"
    local conn
    conn = UserInputService.InputBegan:Connect(function(input, gp)
        if gp then return end
        if input.UserInputType == Enum.UserInputType.Keyboard then
            if input.KeyCode == Enum.KeyCode.Escape then
                Settings.TpKillKey = ""
            else
                Settings.TpKillKey = input.KeyCode.Name
            end
            SaveConfig()
            TpKillKeyBtn.Text = "TP Kill Key: " .. (Settings.TpKillKey == "" and "None" or Settings.TpKillKey)
            conn:Disconnect()
        elseif input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2 then
            TpKillKeyBtn.Text = "TP Kill Key: " .. (Settings.TpKillKey == "" and "None" or Settings.TpKillKey)
            conn:Disconnect()
        end
    end)
end)
CreateSlider(CombatCol2, "Kill Height", 5, 300, Settings.TpKillHeight, " studs", function(v) Settings.TpKillHeight = v end)
CreateSlider(CombatCol2, "Stay Above", 1, 15, Settings.TpKillUptime, " s", function(v) Settings.TpKillUptime = v end)
CreateSlider(CombatCol2, "TP Kill Cooldown", 0, 30, Settings.TpKillCooldown, " s", function(v) Settings.TpKillCooldown = v end)
CreateCheckbox(CombatCol2, "Track Target (ลอยตามเป้า)", Settings.TpKillTrack, function(v) Settings.TpKillTrack = v end)
CreateCheckbox(CombatCol2, "Face Target (บังคับกล้องเข้าเป้า)", Settings.TpKillFace, function(v) Settings.TpKillFace = v end)
TpKillStatus = Instance.new("TextLabel")
TpKillStatus.Parent = CombatCol2
TpKillStatus.Size = UDim2.new(1, 0, 0, 14)
TpKillStatus.BackgroundTransparency = 1
TpKillStatus.TextColor3 = Color3.fromRGB(140, 200, 140)
TpKillStatus.Font = Enum.Font.GothamBold
TpKillStatus.TextSize = 10
TpKillStatus.TextXAlignment = Enum.TextXAlignment.Left
TpKillStatus.Text = "TP Kill: OFF"
local TpKillWarn = Instance.new("TextLabel")
TpKillWarn.Parent = CombatCol2
TpKillWarn.Size = UDim2.new(1, 0, 0, 26)
TpKillWarn.BackgroundTransparency = 1
TpKillWarn.TextColor3 = Color3.fromRGB(200, 150, 150)
TpKillWarn.Font = Enum.Font.Gotham
TpKillWarn.TextSize = 10
TpKillWarn.TextWrapped = true
TpKillWarn.TextXAlignment = Enum.TextXAlignment.Left
TpKillWarn.Text = "เปิด Enable แล้วกดปุ่ม = วาปลอยเหนือเป้า + ยิงเอง / กดปุ่มซ้ำหรือหมดเวลา = กลับจุดเดิมเอง (แพลตฟอร์มล่องหนใต้เท้า แก้บั๊กต้นฉบับให้แล้ว)"

local PlayerCol1 = CreateColumn(PagePlayer, 5)
CreateSectionLabel(PlayerCol1, "Exploits")
CreateCheckbox(PlayerCol1, "Infinite Jump", Settings.InfJump, function(v) Settings.InfJump = v end)
CreateSlider(PlayerCol1, "Jump Power", 0, 30, Settings.JumpPower, "", function(v) Settings.JumpPower = v end)

CreateSectionLabel(PlayerCol1, "Speed Hack (Safe)")
local _shRow
_shRow, SpeedHackSetState = CreateCheckbox(PlayerCol1, "Speed Hack", Settings.SpeedHack, function(v) Settings.SpeedHack = v end)
CreateSlider(PlayerCol1, "Speed Value", 16, 50, Settings.SpeedHackValue, "", function(v) Settings.SpeedHackValue = v end)
local SpeedKeyBtn
SpeedKeyBtn = CreateButton(PlayerCol1, "Speed Key: " .. (Settings.SpeedHackKey == "" and "None" or Settings.SpeedHackKey) .. " (click)", function()
    SpeedKeyBtn.Text = "Press any key... (ESC=none)"
    local conn
    conn = UserInputService.InputBegan:Connect(function(input, gp)
        if gp then return end
        if input.UserInputType == Enum.UserInputType.Keyboard then
            if input.KeyCode == Enum.KeyCode.Escape then
                Settings.SpeedHackKey = ""
            else
                Settings.SpeedHackKey = input.KeyCode.Name
            end
            SaveConfig()
            SpeedKeyBtn.Text = "Speed Key: " .. (Settings.SpeedHackKey == "" and "None" or Settings.SpeedHackKey)
            conn:Disconnect()
        elseif input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2 then
            SpeedKeyBtn.Text = "Speed Key: " .. (Settings.SpeedHackKey == "" and "None" or Settings.SpeedHackKey)
            conn:Disconnect()
        end
    end)
end)
local SpeedWarn = Instance.new("TextLabel")
SpeedWarn.Parent = PlayerCol1
SpeedWarn.Size = UDim2.new(1, 0, 0, 30)
SpeedWarn.BackgroundTransparency = 1
SpeedWarn.TextColor3 = Color3.fromRGB(200, 150, 150)
SpeedWarn.Font = Enum.Font.Gotham
SpeedWarn.TextSize = 10
SpeedWarn.TextWrapped = true
SpeedWarn.TextXAlignment = Enum.TextXAlignment.Left
SpeedWarn.Text = "ปลอดภัย <=30 | >30 เสี่ยงโดนแอนตี้ชีต"

local JumpWarning = Instance.new("TextLabel")
JumpWarning.Parent = PlayerCol1
JumpWarning.Size = UDim2.new(1, 0, 0, 30)
JumpWarning.BackgroundTransparency = 1
JumpWarning.TextColor3 = Color3.fromRGB(200, 150, 150)
JumpWarning.Font = Enum.Font.Gotham
JumpWarning.TextSize = 10
JumpWarning.TextWrapped = true
JumpWarning.TextXAlignment = Enum.TextXAlignment.Left
JumpWarning.Text = "⚠️ If you spam it too much you will hit a resync, but it technically does work."

local VisCol1 = CreateColumn(PageVisuals, 5)
local VisCol2 = CreateColumn(PageVisuals, 335)

CreateSectionLabel(VisCol1, "ESP Toggles")
CreateCheckbox(VisCol1, "Enable ESP", Settings.ESP_Enabled, function(v) Settings.ESP_Enabled = v end)
CreateCheckbox(VisCol1, "Box ESP", Settings.ESP_Box, function(v) Settings.ESP_Box = v end)
CreateCheckbox(VisCol1, "Skeleton ESP", Settings.ESP_Skeleton, function(v) Settings.ESP_Skeleton = v end)
CreateCheckbox(VisCol1, "Head ESP (Dot)", Settings.ESP_Head, function(v) Settings.ESP_Head = v end)
CreateCheckbox(VisCol1, "Name ESP", Settings.ESP_Name, function(v) Settings.ESP_Name = v end)
CreateCheckbox(VisCol1, "Distance ESP", Settings.ESP_Distance, function(v) Settings.ESP_Distance = v end)
CreateCheckbox(VisCol1, "Health Bar", Settings.ESP_Health, function(v) Settings.ESP_Health = v end)
CreateCheckbox(VisCol1, "Chams (Highlight)", Settings.ESP_Highlight, function(v) Settings.ESP_Highlight = v end)
CreateCheckbox(VisCol1, "Tracer Lines", Settings.ESP_Tracer, function(v) Settings.ESP_Tracer = v end)

CreateSectionLabel(VisCol2, "ESP Settings")
CreateCheckbox(VisCol2, "Rainbow ESP", Settings.ESP_Rainbow, function(v) Settings.ESP_Rainbow = v end)
CreateSlider(VisCol2, "Max ESP Dist", 50, 2000, Settings.MaxESPDistance, "m", function(v) Settings.MaxESPDistance = v end)
CreateSlider(VisCol2, "Rainbow Speed", 1, 10, Settings.RainbowSpeed, "", function(v) Settings.RainbowSpeed = v end)

local SettingsCol1 = CreateColumn(PageSettings, 5)
CreateSectionLabel(SettingsCol1, "UI")
local KeybindBtn
KeybindBtn = CreateButton(SettingsCol1, "Keybind: " .. Settings.UIKeybind .. " (click to change)", function()
    KeybindBtn.Text = "Press any key..."
    local conn
    conn = UserInputService.InputBegan:Connect(function(input, gp)
        if gp then return end
        if input.UserInputType == Enum.UserInputType.Keyboard then
            Settings.UIKeybind = input.KeyCode.Name
            SaveConfig()
            KeybindBtn.Text = "Keybind: " .. Settings.UIKeybind
            conn:Disconnect()
        elseif input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2 then
            KeybindBtn.Text = "Keybind: " .. Settings.UIKeybind
            conn:Disconnect()
        end
    end)
end)
CreateSectionLabel(SettingsCol1, "Socials")
CreateButton(SettingsCol1, "📋 Copy Discord Link", function()
    if setclipboard then
        setclipboard("https://discord.gg/dvUGaZDDaJ")
        print("Discord copied!")
    end
end)
CreateSectionLabel(SettingsCol1, "Config")
local SaveSettingsBtn
SaveSettingsBtn = CreateButton(SettingsCol1, "Save Settings (เซฟค่าทันที)", function()
    local ok = WriteConfig()
    SaveSettingsBtn.Text = ok and "Saved! (เซฟเรียบร้อย)" or "Save failed (executor ไม่มี writefile)"
    print(ok and "[VodkaHub] Settings saved" or "[VodkaHub] Save failed: writefile unavailable")
    task.delay(1.5, function()
        SaveSettingsBtn.Text = "Save Settings (เซฟค่าทันที)"
    end)
end)
CreateSectionLabel(SettingsCol1, "Client")
CreateButton(SettingsCol1, "Unload Hub", function()
    pcall(function()
        if TpKillOn then TpKillReturn() else TpKillCleanup() end -- เก็บแพลตฟอร์มล่องหนทิ้งตอนปิดฮับ
        RunService:UnbindFromRenderStep("VodkaTpKill")
    end)
    ScreenGui:Destroy()
end)

-- ===== RENDER LOOP =====
local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness = 1; FOVCircle.Filled = false; FOVCircle.Transparency = 0.5; FOVCircle.NumSides = 64

RunService.RenderStepped:Connect(function()
    local rainbowColor = Color3.fromHSV((tick() * (Settings.RainbowSpeed / 10)) % 1, 1, 1)
    local currentColor = Settings.ESP_Rainbow and rainbowColor or Theme.Accent

    FOVCircle.Position = GetFOVCenter()
    FOVCircle.Radius = Settings.FOV
    FOVCircle.Visible = Settings.SilentAim
    FOVCircle.Color = currentColor

    for plr, data in pairs(espCache) do
        local char = plr.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local hrp = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso"))
        local head = char and char:FindFirstChild("Head")

        local dist = 0
        if hrp and Camera.CFrame.Position then
            dist = (Camera.CFrame.Position - hrp.Position).Magnitude
        end

        if not Settings.ESP_Enabled or not char or not hum or hum.Health <= 0 or not hrp or not head or dist > Settings.MaxESPDistance then
            for _, l in pairs(data.Box) do l.Visible = false end
            for _, l in pairs(data.Skeleton) do l.Visible = false end
            data.HBg.Visible = false; data.HBar.Visible = false; data.Tracker.Visible = false; data.Dot.Visible = false
            data.Name.Visible = false; data.Dist.Visible = false
            if char and char:FindFirstChild("VodkaHighlight") then char.VodkaHighlight:Destroy() end
            continue
        end

        local hPos, onScreen = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))
        local fPos = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))

        if onScreen then
            local height = math.abs(hPos.Y - fPos.Y)
            local width = height / 2

            local tl = Vector2.new(hPos.X - width/2, hPos.Y)
            local tr = Vector2.new(hPos.X + width/2, hPos.Y)
            local bl = Vector2.new(hPos.X - width/2, fPos.Y)
            local br = Vector2.new(hPos.X + width/2, fPos.Y)

            if Settings.ESP_Box then
                data.Box[1].From = tl; data.Box[1].To = tr; data.Box[1].Visible = true; data.Box[1].Color = currentColor
                data.Box[2].From = tr; data.Box[2].To = br; data.Box[2].Visible = true; data.Box[2].Color = currentColor
                data.Box[3].From = br; data.Box[3].To = bl; data.Box[3].Visible = true; data.Box[3].Color = currentColor
                data.Box[4].From = bl; data.Box[4].To = tl; data.Box[4].Visible = true; data.Box[4].Color = currentColor
            else
                for _, l in pairs(data.Box) do l.Visible = false end
            end

            if Settings.ESP_Skeleton then
                local bones = (char:FindFirstChild("Torso") and not char:FindFirstChild("UpperTorso")) and r6Bones or r15Bones
                for i, bone in ipairs(bones) do
                    local p1 = char:FindFirstChild(bone[1])
                    local p2 = char:FindFirstChild(bone[2])
                    if p1 and p2 and data.Skeleton[i] then
                        local s1, o1 = Camera:WorldToViewportPoint(p1.Position)
                        local s2, o2 = Camera:WorldToViewportPoint(p2.Position)
                        if o1 and o2 then
                            data.Skeleton[i].From = Vector2.new(s1.X, s1.Y); data.Skeleton[i].To = Vector2.new(s2.X, s2.Y)
                            data.Skeleton[i].Color = currentColor; data.Skeleton[i].Visible = true
                        else data.Skeleton[i].Visible = false end
                    elseif data.Skeleton[i] then data.Skeleton[i].Visible = false end
                end
                for i = #bones + 1, #data.Skeleton do if data.Skeleton[i] then data.Skeleton[i].Visible = false end end
            else
                for _, l in pairs(data.Skeleton) do l.Visible = false end
            end

            if Settings.ESP_Head then
                data.Dot.Position = Vector2.new(hPos.X, hPos.Y); data.Dot.Radius = 4; data.Dot.Color = currentColor; data.Dot.Visible = true
            else data.Dot.Visible = false end

            if Settings.ESP_Name then
                data.Name.Text = plr.Name; data.Name.Position = Vector2.new(hPos.X, hPos.Y - 20); data.Name.Color = currentColor; data.Name.Visible = true
            else data.Name.Visible = false end

            if Settings.ESP_Distance then
                data.Dist.Text = math.floor(dist) .. "m"; data.Dist.Position = Vector2.new(hPos.X, fPos.Y + 10); data.Dist.Color = currentColor; data.Dist.Visible = true
            else data.Dist.Visible = false end

            if Settings.ESP_Health then
                local pct = hum.Health / hum.MaxHealth
                local bx = hPos.X - (width/2) - 5
                data.HBg.From = Vector2.new(bx, hPos.Y); data.HBg.To = Vector2.new(bx, fPos.Y); data.HBg.Visible = true
                data.HBar.From = Vector2.new(bx, fPos.Y - (height * pct)); data.HBar.To = Vector2.new(bx, fPos.Y); data.HBar.Visible = true
                data.HBar.Color = Color3.fromRGB(255 * (1-pct), 255 * pct, 0)
            else data.HBg.Visible = false; data.HBar.Visible = false end

            if Settings.ESP_Tracer then
                data.Tracker.From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
                data.Tracker.To = Vector2.new(hPos.X, hPos.Y); data.Tracker.Color = currentColor; data.Tracker.Visible = true
            else data.Tracker.Visible = false end
        else
            for _, l in pairs(data.Box) do l.Visible = false end
            for _, l in pairs(data.Skeleton) do l.Visible = false end
            data.HBg.Visible = false; data.HBar.Visible = false; data.Tracker.Visible = false; data.Dot.Visible = false
            data.Name.Visible = false; data.Dist.Visible = false
        end

        if Settings.ESP_Highlight then
            local hl = char:FindFirstChild("VodkaHighlight")
            if not hl then
                hl = Instance.new("Highlight"); hl.Name = "VodkaHighlight"; hl.Parent = char
                hl.FillTransparency = 0.5; hl.OutlineTransparency = 0; hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            end
            hl.FillColor = currentColor; hl.OutlineColor = currentColor
        else
            local hl = char:FindFirstChild("VodkaHighlight")
            if hl then hl:Destroy() end
        end
    end
end)
