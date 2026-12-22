-- Saimai Auto SPACE (K = ซ่อน/แสดง UI, End หรือ Unload = เลิกใช้)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local VIM = game:GetService("VirtualInputManager")
local pg = Players.LocalPlayer:WaitForChild("PlayerGui")

local env = (getgenv and getgenv()) or _G
if env.SaimaiUnload then env.SaimaiUnload() end -- รันซ้ำ = ปิดตัวเก่าก่อน

local enabled = true
local LEAD = 0.02 -- กดล่วงหน้า (วินาที) ทำงานเบื้องหลัง: กดช้าไปให้เพิ่ม, กดเร็วไปให้ลด
local conns = {}
local toggleKey = env.SaimaiKey -- จำปุ่มที่เลือกไว้เมื่อรันซ้ำ
local binding = false
local lastRot, lastSigned, lastPress, dir = nil, nil, 0, 1

local gui = Instance.new("ScreenGui")
gui.Name = "SaimaiAuto"
gui.ResetOnSpawn = false
gui.Parent = pg

local panel = Instance.new("Frame")
panel.Position = UDim2.fromOffset(20, 140)
panel.Size = UDim2.fromOffset(240, 194)
panel.BackgroundColor3 = Color3.fromRGB(24, 24, 37)
panel.BorderSizePixel = 0
panel.Parent = gui
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", panel)
stroke.Color = Color3.fromRGB(90, 90, 120)
stroke.Thickness = 1.5

local function make(class, y, text)
	local o = Instance.new(class)
	o.Position = UDim2.fromOffset(10, y)
	o.Size = UDim2.new(1, -20, 0, 30)
	o.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
	o.BorderSizePixel = 0
	o.TextColor3 = Color3.new(1, 1, 1)
	o.TextSize = 14
	o.Text = text
	o.Parent = panel
	Instance.new("UICorner", o).CornerRadius = UDim.new(0, 6)
	return o
end

local title = make("TextLabel", 6, "Saimai Auto SPACE  [K]")
title.BackgroundTransparency = 1
local toggle = make("TextButton", 42, "Auto SPACE: เปิด")
local bindBtn = make("TextButton", 78, "")
local status = make("TextLabel", 114, "รอวงกลม...")
local unloadBtn = make("TextButton", 150, "Unload (End)")

local function showBind()
	bindBtn.Text = "ปุ่มเปิด/ปิด: " .. (toggleKey and toggleKey.Name or "ยังไม่ตั้ง")
end
showBind()

local function flip()
	enabled = not enabled
	toggle.Text = "Auto SPACE: " .. (enabled and "เปิด" or "ปิด")
	status.Text = enabled and "รอวงกลม..." or "หยุดอยู่"
end

local function unload()
	enabled = false
	for _, c in ipairs(conns) do c:Disconnect() end
	table.clear(conns)
	gui:Destroy()
	env.SaimaiUnload = nil
end
env.SaimaiUnload = unload

local function wrap(a) -- ให้มุมอยู่ในช่วง -180 ถึง 180
	return (a + 180) % 360 - 180
end

local function shown(o)
	while o and o ~= pg do
		if o:IsA("GuiObject") and not o.Visible then return false end
		if o:IsA("ScreenGui") and not o.Enabled then return false end
		o = o.Parent
	end
	return o == pg
end

-- จำเข็มกับจุดขาวไว้ สแกนใหม่เฉพาะตอนจำเป็น (ช่วยลดภาระ FPS)
local cache = {}

local function scan(dial)
	local needle, dots = nil, {}
	for _, o in ipairs(dial:GetDescendants()) do
		if o:IsA("Frame") and o.Visible and o.BackgroundTransparency < 0.5 then
			local c, s = o.BackgroundColor3, o.AbsoluteSize
			if c.R > 0.8 and c.G < 0.4 and c.B < 0.4 and s.Y > s.X * 4 then
				needle = o
			elseif c.R > 0.9 and c.G > 0.9 and c.B > 0.9 and s.X < 20 and math.abs(s.X - s.Y) < 1 then
				table.insert(dots, o)
			end
		end
	end
	cache = {dial = dial, time = os.clock(), needle = needle, dots = dots}
	if not needle or #dots == 0 then return end

	local center = dial.AbsolutePosition + dial.AbsoluteSize / 2
	local angles, sx, sy = {}, 0, 0
	for _, o in ipairs(dots) do
		local d = o.AbsolutePosition + o.AbsoluteSize / 2 - center
		local a = math.atan2(d.X, -d.Y) -- 0 = บนสุด หมุนตามเข็มเป็นบวก
		table.insert(angles, math.deg(a))
		sx, sy = sx + math.cos(a), sy + math.sin(a)
	end
	local mid = math.deg(math.atan2(sy, sx))
	local half = 0
	for _, a in ipairs(angles) do half = math.max(half, math.abs(wrap(a - mid))) end
	cache.mid, cache.half = mid, half
	cache.first, cache.last = dots[1].AbsolutePosition, dots[#dots].AbsolutePosition
end

local function stale(dial)
	if cache.dial ~= dial then return true end
	local age = os.clock() - cache.time
	if not cache.mid then return age > 0.1 end
	local a, b = cache.dots[1], cache.dots[#cache.dots]
	return age > 0.5
		or not cache.needle:IsDescendantOf(dial)
		or not a:IsDescendantOf(dial) or not b:IsDescendantOf(dial)
		or not a.Visible or not b.Visible
		or a.AbsolutePosition ~= cache.first or b.AbsolutePosition ~= cache.last
end

local function read(dial)
	if stale(dial) then
		local oldMid = cache.mid
		scan(dial)
		if cache.mid ~= oldMid then lastSigned = nil end -- ขีดขาวย้ายที่
	end
	if not cache.mid then return end
	return cache.needle.AbsoluteRotation, cache.mid, cache.half
end

local function pressSpace()
	VIM:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
	task.delay(0.03, function()
		VIM:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
	end)
end

local function setStatus(text) -- เขียน UI เฉพาะตอนข้อความเปลี่ยน
	if status.Text ~= text then status.Text = text end
end

table.insert(conns, RunService.Heartbeat:Connect(function(dt)
	if not enabled then -- ปิดอยู่ = ไม่ทำงานอะไรเลย
		lastRot, lastSigned = nil, nil
		return
	end
	local game_ = pg:FindFirstChild("SaimaiCementGame")
	local dial = game_ and game_:FindFirstChild("Dial")
	local rot, mid, half
	if dial and shown(dial) then rot, mid, half = read(dial) end
	if not rot then
		lastRot, lastSigned = nil, nil
		setStatus("รอวงกลม...")
		return
	end

	local speed = 0 -- องศาต่อวินาที
	if lastRot and dt > 0 then speed = wrap(rot - lastRot) / dt end
	lastRot = rot
	if math.abs(speed) < 1 then
		lastSigned = nil
		setStatus("เข็มยังไม่หมุน")
		return
	end
	local newDir = speed > 0 and 1 or -1
	if newDir ~= dir then dir, lastSigned = newDir, nil end

	-- ติดลบ = ยังไม่ถึงกลางขีดขาว, บวก = เลยแล้ว
	local signed = wrap(rot + speed * LEAD - mid) * dir
	local crossed = lastSigned and lastSigned < 0 and signed >= 0 and signed - lastSigned < 120
	lastSigned = signed
	setStatus("กำลังทำงาน")

	if crossed and os.clock() - lastPress > 0.15 then
		lastPress = os.clock()
		pressSpace()
	end
end))

table.insert(conns, toggle.MouseButton1Click:Connect(flip))
table.insert(conns, bindBtn.MouseButton1Click:Connect(function()
	binding = true
	bindBtn.Text = "กดปุ่มที่ต้องการ... (Esc ยกเลิก)"
end))
table.insert(conns, unloadBtn.MouseButton1Click:Connect(unload))
table.insert(conns, UIS.InputBegan:Connect(function(input)
	if UIS:GetFocusedTextBox() then return end -- กำลังพิมพ์แชทอยู่
	local key = input.KeyCode
	if binding then
		if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
		if key == Enum.KeyCode.K or key == Enum.KeyCode.End or key == Enum.KeyCode.Space then
			bindBtn.Text = key.Name .. " ใช้ไม่ได้ ลองปุ่มอื่น"
			return
		end
		if key ~= Enum.KeyCode.Escape then
			toggleKey, env.SaimaiKey = key, key
		end
		binding = false
		showBind()
		return
	end
	if toggleKey and key == toggleKey then
		flip()
	elseif input.KeyCode == Enum.KeyCode.K then
		panel.Visible = not panel.Visible -- ซ่อนแล้ว Auto ยังทำงานต่อ
	elseif input.KeyCode == Enum.KeyCode.End then
		unload()
	end
end))
