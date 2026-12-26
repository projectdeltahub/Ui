-- Saimai (ตั้งปุ่มลัดได้ในหน้า UI, End หรือ Unload = เลิกใช้)
if not game:IsLoaded() then game.Loaded:Wait() end -- ตอนรันเองหลังย้ายเซิฟ รอเกมโหลดก่อน
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local VIM = game:GetService("VirtualInputManager")
local pg = Players.LocalPlayer:WaitForChild("PlayerGui")

local env = (getgenv and getgenv()) or _G
if env.SaimaiUnload then env.SaimaiUnload() end -- รันซ้ำ = ปิดตัวเก่าก่อน
if env.SaimaiEspUnload then env.SaimaiEspUnload() end -- ปิดสคริปต์ ESP แบบแยกไฟล์ (ถ้ารันค้างอยู่)

-- ===== รันเองใหม่หลัง rejoin / ย้ายเซิฟ =====
local SCRIPT_FILE = "saimaiv2.lua" -- ต้องวางไฟล์นี้ไว้ในโฟลเดอร์ workspace ของตัวรัน
for _, old in ipairs({"saimai_rejoin.txt", "saimai_join.json"}) do -- ลบไฟล์ที่เวอร์ชันเก่าเคยเซฟไว้
        if isfile and delfile and isfile(old) then pcall(delfile, old) end
end

-- แยกฟังก์ชันตามแมพ
local ONLY_JOIN = game.PlaceId == 94073499984480 -- มีแค่ลงเซิฟ Saimai Roleplay
local NO_JOIN = game.PlaceId == 92008398898600 -- ไม่มีลงเซิฟ และเปิดมาทุกฟังก์ชันปิดไว้
local enabled = not (ONLY_JOIN or NO_JOIN)
local scooping = false -- Auto จกปูน
local LEAD = 0.015 -- กดล่วงหน้า (วินาที) ทำงานเบื้องหลัง: กดช้าไปให้เพิ่ม, กดเร็วไปให้ลด
local PRESS_GAP = 0.05 -- ระยะห่างขั้นต่ำระหว่างการกดสเปซ (เดิม 0.15 = อุดตัน)
local conns = {}
local lastRot, lastSigned, lastPress, dir = nil, nil, 0, 1

-- ===== UI: Prism (ย้าย UI มาจากสคริปต์ 2: 2K | Combat & ESP Hub) =====
env.SaimaiCamStart = workspace.CurrentCamera.CameraType -- โหมดกล้องของเกม ก่อนโหลด UI
local UI = loadstring(game:HttpGet("https://ai.zeinstore.xyz/prism.luau"))()
UI:SetTitle("Saimai | จกปูน • ลงเซิฟ • ESP • TP")

local running = true -- true = สคริปต์ทำงานอยู่ (false หลัง Unload = หยุดลูปเบื้องหลัง)
local function uiMsg(text) -- ข้อความสถานะ แสดงที่แถบด้านล่างของหน้าต่าง
        pcall(function() UI:SetStatus(text) end)
end

-- หา ScreenGui ของ Prism ไว้ใช้ 2 อย่าง: ตัดออกจากการสแกน UI ของเกม + ซ่อนชั่วคราวตอนคลิกปุ่มของเกม
local prismGui
do
        local candidates = {}
        pcall(function() candidates[#candidates + 1] = game:GetService("CoreGui") end)
        if gethui then pcall(function() candidates[#candidates + 1] = gethui() end) end
        candidates[#candidates + 1] = pg
        for _, root in ipairs(candidates) do
                local found = root and root:FindFirstChild("TwoKPrism")
                if found then prismGui = found break end
        end
end
if not prismGui then
        prismGui = Instance.new("ScreenGui") -- หาไม่เจอ = สร้างปลอมกัน nil (ฟังก์ชันอื่นยังทำงานปกติ)
end

-- สถานะลงเซิฟ (ย้ายมาประกาศก่อนสร้างสวิตช์ เพราะ Callback อ้างถึง)
env.SaimaiRooms = env.SaimaiRooms or {[env.SaimaiRoom or 1] = true}
local rooms = env.SaimaiRooms -- ห้องที่เลือกไว้ (เลือกได้หลายห้อง)
local joining, nextTry, tries = false, 0, 0
local autoPolice = not NO_JOIN -- เลือกห้องตามตำรวจอัตโนมัติ
local autoRefresh = ONLY_JOIN -- มีเฉพาะแมพลงเซิฟ

-- ===== แท็บ (สร้างตามเงื่อนไขแมพ เหมือนเดิมที่ซ่อนแท็บที่ใช้ไม่ได้) =====
local mainTab = UI:Tab("MAIN")
local espTab = not ONLY_JOIN and UI:Tab("ESP") or nil
local tpTab = not ONLY_JOIN and UI:Tab("TP") or nil
-- แมพลงเซิฟ: ใช้ตัวหลอก ไม่สร้างแท็บ/วิดเจ็ตจริง (โค้ดโหลดคอนฟิกยังทำงานเหมือนเดิม)
local function noUI()
	return setmetatable({}, {__index = function() return function() return noUI() end end})
end
local cfgTab = ONLY_JOIN and noUI() or UI:Tab("CONFIG")

-- แท็บ MAIN: ส่วน Auto จก (ซ่อนบนแมพลงเซิฟ)
local wireToggle, scoopToggle
if not ONLY_JOIN then
        local autoSec = mainTab:Section("AUTO - จกอัตโนมัติ")
        wireToggle = autoSec:Toggle({Name = "Auto จกสายไฟ", Default = enabled, Desc = "กดสเปซอัตโนมัติตอนเข็มวงกลมผ่านขีดขาว",
                Callback = function(v) enabled = v end})
        scoopToggle = autoSec:Toggle({Name = "Auto จกปูน", Default = scooping, Desc = "กด E อัตโนมัติเมื่ออยู่ใกล้จุดจกปูน",
                Callback = function(v) scooping = v end})
end

-- แท็บ MAIN: ส่วนลงเซิฟ (ซ่อนบนแมพที่ไม่มีหน้าลงเซิฟ)
local joinToggle, policeToggle, refreshToggle
local roomToggles = {}
if not NO_JOIN then
        local serverSec = mainTab:Section("SERVER - SAIMAI ROLEPLAY")
        joinToggle = serverSec:Toggle({Name = "Auto ลงเซิฟ", Default = false, Desc = "หาห้องที่เลือกด้านล่างแล้วกดเข้าร่วมเอง",
                Callback = function(v)
                        joining = v
                        if v then nextTry, tries = 0, 0 end
                        uiMsg(v and "กำลังหาห้อง..." or "หยุดลงเซิฟแล้ว")
                end})
        policeToggle = serverSec:Toggle({Name = "เลือกห้องตามตำรวจอัตโนมัติ", Default = autoPolice, Count = false,
                Desc = "สแกนทุกห้อง เลือกเฉพาะห้องที่มีตำรวจ 2 คนขึ้นไป",
                Callback = function(v) autoPolice = v end})
        if ONLY_JOIN then
                refreshToggle = serverSec:Toggle({Name = "รีเฟรชห้องทุก 2 วิ", Default = autoRefresh, Count = false,
                        Desc = "สลับไปหน้าเทรนนิ่งแล้วกลับมา เพื่ออัปเดตจำนวนคนในห้อง",
                        Callback = function(v) autoRefresh = v end})
        end

        local roomsSec = mainTab:Section("ROOMS - เลือกห้อง (ติ๊กได้หลายห้อง)")
        for i = 1, 10 do
                roomToggles[i] = roomsSec:Toggle({Name = "ห้อง " .. i, Default = rooms[i] == true, Count = false, Crack = false,
                        Callback = function(v)
                                rooms[i] = v or nil
                                autoPolice = false -- เลือกเอง = ปิดการเลือกอัตโนมัติ
                                if policeToggle then policeToggle:Set(false, true) end
                                nextTry, tries = 0, 0
                        end})
        end
end

local function flip()
        if ONLY_JOIN then return end
        if wireToggle then wireToggle:Set(not enabled) end
end

local espCleanup -- กำหนดในส่วน ESP ด้านล่าง
local campCleanup -- กำหนดในส่วนวาปด้านล่าง (unload = หยุดการค้างใต้ตู้)

local function unload()
        if not running then return end
        running = false
        enabled, scooping = false, false
        if espCleanup then espCleanup() end
        if campCleanup then campCleanup(false) end
        for _, c in ipairs(conns) do c:Disconnect() end
        table.clear(conns)
        pcall(function() UI:Destroy() end) -- ปิดหน้าต่าง Prism ทั้งหมด
        env.SaimaiUnload = nil
end
env.SaimaiUnload = unload
prismGui.Destroying:Connect(function() unload() end) -- กด DESTROY UI ในแท็บ SETTINGS = ปิดสคริปต์ทั้งตัว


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

local function setStatus(_text) end -- (ข้อความมินิเกม ไม่แสดงบน UI เหมือนเดิม)

table.insert(conns, RunService.Heartbeat:Connect(function(dt)
        if not (enabled or scooping) then -- ปิดทั้งคู่ = ไม่ทำงานอะไรเลย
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

        if crossed and os.clock() - lastPress > PRESS_GAP then
                lastPress = os.clock()
                pressSpace()
        end
end))

-- ===== Auto ลงเซิฟ Saimai Roleplay ห้อง 1-10 =====
local GuiService = game:GetService("GuiService")
local JOIN_EVERY = 1 -- ลองกดเข้าร่วมซ้ำทุกกี่วินาที



local function roomList()
        local list = {}
        for i = 1, 10 do
                if rooms[i] then table.insert(list, i) end
        end
        return list
end
local function showJoin() -- เซ็ตสวิตช์บน UI ให้ตรงกับห้อง/สถานะที่เลือกไว้
        for i = 1, 10 do
                local t = roomToggles[i]
                if t then t:Set(rooms[i] == true, true) end
        end
        if policeToggle then policeToggle:Set(autoPolice, true) end
end
showJoin()

local function plain(o) -- ข้อความบน UI แบบตัดแท็ก RichText และช่องว่างหัวท้าย
        if not (o:IsA("TextLabel") or o:IsA("TextButton")) then return "" end
        return (o.Text:gsub("<[^>]->", ""):match("^%s*(.-)%s*$"))
end

local function buttonOf(o) -- หาปุ่มจริงของข้อความ "เข้าร่วม"
        local p = o
        for _ = 1, 3 do
                if not p or p == pg then break end
                if p:IsA("GuiButton") then return p end
                p = p.Parent
        end
        return o.Parent and o.Parent:FindFirstChildWhichIsA("GuiButton")
end

local function roomOf(o) -- เลขห้องจากป้าย "RP #03"
        return tonumber(plain(o):match("^RP%s*#%s*(%d+)$"))
end

-- ค้นเฉพาะในการ์ดของห้องที่เลือก คืนค่า: ปุ่ม, การ์ด, สถานะ
local function findJoin(number)
        for _, o in ipairs(pg:GetDescendants()) do
                if roomOf(o) == number and not o:IsDescendantOf(prismGui) and shown(o) then
                        local card = o.Parent
                        while card and card ~= pg do
                                local join, count, max
                                for _, d in ipairs(card:GetDescendants()) do
                                        local other = roomOf(d)
                                        -- เจอป้ายห้องอื่น = เลยการ์ดแล้ว ห้ามกดอะไรทั้งนั้น
                                        if other and other ~= number then return nil, nil, "full" end
                                        if shown(d) then
                                                local text = plain(d)
                                                if text == "เข้าร่วม" then join = d end
                                                count = tonumber(text:match("^%d+$")) and math.max(count or 0, tonumber(text)) or count
                                                max = tonumber(text:match("^จาก%s*(%d+)")) or max
                                        end
                                end
                                if join then
                                        if count and max and count >= max then return nil, nil, "full" end
                                        return buttonOf(join), card
                                end
                                card = card.Parent
                        end
                        return nil, nil, "full"
                end
        end
        return nil, nil, "missing"
end

-- ซ่อนแผงชั่วคราวถ้าบังจุดที่จะคลิก
local function mouseClick(x, y, checkPos, allowed)
        local wasOpen = UI.Visible
        local covered = wasOpen -- เมนูเปิดอยู่ = ซ่อนหน้าต่างชั่วคราว กันบังจุดที่จะคลิก
        if covered then prismGui.Enabled = false task.wait(0.05) end
        local hit = pg:GetGuiObjectsAtPosition(checkPos.X, checkPos.Y)[1]
        local ok = not (allowed and hit and hit ~= allowed and not hit:IsDescendantOf(allowed))
        if ok then
                VIM:SendMouseButtonEvent(x, y, 0, true, game, 0)
                task.wait(0.05)
                VIM:SendMouseButtonEvent(x, y, 0, false, game, 0)
                task.wait(0.05)
        end
        if covered then prismGui.Enabled = true end
        return ok
end

local function click(btn, card, number)
        -- วิธีที่ 1: ยิงสัญญาณของปุ่มตรงๆ (ถ้าตัวรันรองรับ)
        if firesignal and getconnections then
                for _, name in ipairs({"Activated", "MouseButton1Click", "MouseButton1Down", "MouseButton1Up"}) do
                        if #getconnections(btn[name]) > 0 then
                                firesignal(btn[name])
                                return
                        end
                end
        end
        -- วิธีที่ 2: เลื่อนให้เห็นปุ่ม แล้วคลิกเมาส์จำลอง
        local list = btn:FindFirstAncestorWhichIsA("ScrollingFrame")
        if list then
                local top = btn.AbsolutePosition.Y - list.AbsolutePosition.Y
                if top < 0 or top + btn.AbsoluteSize.Y > list.AbsoluteSize.Y then
                        list.CanvasPosition += Vector2.new(0, top - list.AbsoluteSize.Y / 2)
                end
        end
        task.delay(0.1, function()
                if not joining or findJoin(number) ~= btn then return end -- ตรวจซ้ำก่อนกด
                local pos = btn.AbsolutePosition + btn.AbsoluteSize / 2
                local check = pos
                local screen = btn:FindFirstAncestorWhichIsA("ScreenGui")
                if screen and not screen.IgnoreGuiInset then pos += GuiService:GetGuiInset() end
                if not mouseClick(pos.X, pos.Y, check, card) then
                        uiMsg("มีอย่างอื่นบังปุ่มอยู่ ยังไม่กด")
                end
        end)
end

local function flipJoin()
        if NO_JOIN then return end
        if joinToggle then joinToggle:Set(not joining) end
end

local scanned = false -- ต้องสแกนตำรวจได้ก่อน ค่อยเริ่มเข้าห้อง
local refreshing = false -- กำลังสลับหน้า พักการสแกนและการกดเข้าห้อง
local lastJoinClick, teleportUntil = 0, 0

local function onRP()
        for _, o in ipairs(pg:GetDescendants()) do
                if roomOf(o) and not o:IsDescendantOf(prismGui) and shown(o) then return true end
        end
        return false
end

local function openPage(title) -- กดแท็บในหน้าลงเซิฟตามชื่อ คืน true ถ้าเจอ
        for _, o in ipairs(pg:GetDescendants()) do
                if plain(o) == title and not o:IsDescendantOf(prismGui) and shown(o) then
                        local p, btn = o, nil
                        while p and p ~= pg and not btn do
                                if p:IsA("GuiButton") then
                                        btn = p
                                else
                                        btn = p ~= o and p:FindFirstChildWhichIsA("GuiButton") or nil
                                end
                                if not btn then p = p.Parent end
                                if p and p:IsA("ScreenGui") then break end
                        end
                        local target = btn or o
                        if btn and firesignal and getconnections then
                                for _, name in ipairs({"Activated", "MouseButton1Click", "MouseButton1Down", "MouseButton1Up"}) do
                                        if #getconnections(btn[name]) > 0 then
                                                firesignal(btn[name])
                                                return true
                                        end
                                end
                        end
                        local pos = target.AbsolutePosition + target.AbsoluteSize / 2
                        local screen = target:FindFirstAncestorWhichIsA("ScreenGui")
                        local real = pos
                        if screen and not screen.IgnoreGuiInset then real = pos + GuiService:GetGuiInset() end
                        task.spawn(mouseClick, real.X, real.Y, pos)
                        return true
                end
        end
        return false
end

table.insert(conns, RunService.Heartbeat:Connect(function()
        if refreshing or not joining or os.clock() < nextTry then return end
        nextTry = os.clock() + JOIN_EVERY
        if not onRP() then -- เกมเปิดมาที่เทรนนิ่ง ให้กดแท็บ Saimai Roleplay ก่อน
                uiMsg("กำลังเลือก Saimai Roleplay...")
                openPage("Saimai Roleplay")
                return
        end
        if autoPolice and not scanned then
                uiMsg("กำลังสแกนตำรวจ...")
                return
        end
        local list = roomList()
        if #list == 0 then
                uiMsg("ยังไม่มีห้องที่เลือก")
                return
        end
        local anyFull = false
        for _, number in ipairs(list) do -- เรียงจากเลขน้อย เข้าห้องแรกที่ว่าง
                local btn, card, why = findJoin(number)
                if btn then
                        tries += 1
                        uiMsg("ลองเข้า RP #" .. string.format("%02d", number) .. " ครั้งที่ " .. tries)
                        lastJoinClick = os.clock()
                        click(btn, card, number)
                        return
                end
                anyFull = anyFull or why == "full"
        end
        uiMsg(anyFull and "ห้องที่เลือกเต็ม รอห้องว่าง..." or "ไม่เจอห้อง เปิดหน้า RP ค้างไว้")
end))

-- ===== สแกนตำรวจ: เลือกห้องที่มีตำรวจ 2 คนขึ้นไป =====
local POLICE_OVER = 1 -- เลือกเมื่อมากกว่าค่านี้ (1 = ตั้งแต่ 2 คน)

local function policeIn(label, number)
        local card, p = nil, label.Parent
        while p and p ~= pg do -- ขยายขึ้นไปจนกว่าจะเจอป้ายห้องอื่น = ขอบการ์ด
                local other = false
                for _, d in ipairs(p:GetDescendants()) do
                        local n = roomOf(d)
                        if n and n ~= number then other = true break end
                end
                if other then break end
                card, p = p, p.Parent
        end
        if not card then return end
        local numbers = {}
        for _, d in ipairs(card:GetDescendants()) do
                if shown(d) and plain(d):match("^%d+$") then table.insert(numbers, d) end
        end
        for _, a in ipairs(numbers) do -- หาแถวที่มีเลข 3 ช่อง: พยาบาล ตำรวจ รัฐ
                local row = {}
                for _, b in ipairs(numbers) do
                        if math.abs(a.AbsolutePosition.Y - b.AbsolutePosition.Y) < 8 then table.insert(row, b) end
                end
                if #row == 3 then
                        table.sort(row, function(x, y) return x.AbsolutePosition.X < y.AbsolutePosition.X end)
                        return tonumber(plain(row[2])) -- ช่องกลาง = ตำรวจ
                end
        end
end

local function scanPolice()
        local found, read = {}, 0
        for _, o in ipairs(pg:GetDescendants()) do
                local number = roomOf(o)
                if number and number >= 1 and number <= 10 and not o:IsDescendantOf(prismGui) and shown(o) then
                        local police = policeIn(o, number)
                        if police then
                                read += 1
                                if police > POLICE_OVER then found[number] = true end
                        end
                end
        end
        if read == 0 then return end -- ไม่ได้อยู่หน้าลงเซิฟ คงค่าเดิมไว้
        scanned = true
        table.clear(rooms)
        for n in pairs(found) do rooms[n] = true end
        showJoin()
        if not joining then
                local list = roomList()
                uiMsg(#list > 0 and ("ตำรวจ 2+: ห้อง " .. table.concat(list, ",")) or "ยังไม่มีห้องที่ตำรวจ 2+")
        end
end



task.spawn(function()
        while running do
                if autoPolice and not refreshing then
                        local ok, err = pcall(scanPolice)
                        if not ok then warn("[Saimai] สแกนตำรวจ:", err) end
                end
                task.wait(1)
        end
end)

local queue = queue_on_teleport or queueonteleport or (syn and syn.queue_on_teleport)
        or (fluxus and fluxus.queue_on_teleport)
local queued = false
table.insert(conns, Players.LocalPlayer.OnTeleport:Connect(function()
        -- รันเองหลังย้ายเซิฟ: ตั้งคิวตอนจะย้ายจริง กด Unload แล้วจะไม่ตั้ง (ไม่ต้องเซฟไฟล์สถานะ)
        if queue and not queued and isfile and isfile(SCRIPT_FILE) then
                queued = true
                queue(string.format('loadstring(readfile("%s"))()', SCRIPT_FILE))
        end
        nextTry = os.clock() + 15 -- กำลังย้ายเซิฟ พักการกดไว้ก่อน
        teleportUntil = nextTry
end))

-- ย้ายเซิฟไม่สำเร็จ (เช่น ห้องเต็ม) = วนลองใหม่ต่อ
table.insert(conns, game:GetService("TeleportService").TeleportInitFailed:Connect(function(player)
        if player ~= Players.LocalPlayer or not joining then return end
        nextTry = os.clock() + JOIN_EVERY
        uiMsg("เข้าไม่ได้ กำลังลองใหม่...")
end))

-- ===== รีเฟรชจำนวนคนในห้อง: สลับไปเทรนนิ่งแล้วกลับมา Saimai Roleplay =====
local REFRESH_EVERY = 2 -- วินาที



local function refreshRooms()
        if openPage("เทรนนิ่ง") then
                task.wait(0.3)
                if not running then return end
                openPage("Saimai Roleplay")
        else -- หาแท็บเทรนนิ่งไม่เจอ ขอข้อมูลห้องจากเกมตรงๆ
                local remote = game:GetService("ReplicatedStorage"):FindFirstChild("SaimaiRoomRemote")
                if remote then
                        remote:FireServer("getRooms", {open = true, force = false})
                        remote:FireServer("rpRooms")
                end
        end
        task.wait(0.5) -- รอรายชื่อห้องขึ้นครบก่อนสแกนต่อ
end

if ONLY_JOIN then
        task.spawn(function()
                local nextRefresh = os.clock() + REFRESH_EVERY
                while running do
                        local now = os.clock()
                        if autoRefresh and now >= nextRefresh and now >= teleportUntil
                                and now - lastJoinClick > 0.4 -- ไม่สลับหน้าตอนกำลังกดเข้าห้อง
                                and not UIS:GetFocusedTextBox() and onRP() then
                                nextRefresh = now + REFRESH_EVERY
                                refreshing = true
                                local ok, err = pcall(refreshRooms)
                                refreshing = false
                                if not ok then warn("[Saimai] รีเฟรชห้อง:", err) end
                        end
                        task.wait(0.1)
                end
        end)
end

-- ===== Auto จกปูน =====
local function flipScoop()
        if ONLY_JOIN then return end
        if scoopToggle then scoopToggle:Set(not scooping) end
end

-- ===== กด E: ยิงรัวทุกเฟรม ไม่มีการหน่วงคั่น =====
local PPS = game:GetService("ProximityPromptService")

local E_PER_TICK = 2 -- กด E กี่ครั้งต่อเฟรม ยิ่งมากยิ่งรัว (ถ้าจกค้างให้ลดเหลือ 2-3)
local cementPrompts, wirePrompts = {}, {} -- ปุ่มที่กำลังขึ้นบนจอ

local function dialOpen() -- วงกลมมินิเกมขึ้นอยู่ไหม
        local game_ = pg:FindFirstChild("SaimaiCementGame")
        local dial = game_ and game_:FindFirstChild("Dial")
        return dial ~= nil and shown(dial)
end

local function tapE() -- ยิงคู่ทันทีในเฟรมเดียว ไม่มี task.wait คั่น
        VIM:SendKeyEvent(true, Enum.KeyCode.E, false, game)
        VIM:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end

-- สั่งปุ่มจกโดยตรง (เร็วกว่ากดคีย์บอร์ดจำลอง) ถ้าตัวรันรองรับ fireproximityprompt
local function firePrompt(prompt)
        if fireproximityprompt and prompt and prompt:IsDescendantOf(workspace) then
                pcall(fireproximityprompt, prompt)
        end
end

local function ready(set)
        for prompt in pairs(set) do
                if not prompt:IsDescendantOf(workspace) then
                        set[prompt] = nil
                elseif prompt.Enabled then
                        -- เริ่มนับคูลดาวใหม่แล้ว (เหลือเกิน 2 วิ) ไม่ต้องกด
                        local at = prompt.Parent and prompt.Parent:GetAttribute("SaimaiStealReadyAt")
                        if not at or at - workspace:GetServerTimeNow() <= 2 then return true, prompt end
                end
        end
        return false
end

table.insert(conns, PPS.PromptShown:Connect(function(prompt)
        local action = prompt.ActionText
        if action == "จกปูน" then
                cementPrompts[prompt] = true -- จำไว้แม้ยังไม่เปิดฟังก์ชัน จะได้เปิดตอนยืนอยู่แล้วได้
        elseif action == "จกสายไฟ" then
                wirePrompts[prompt] = true
        else
                return
        end
        -- กดทันทีตอนปุ่มขึ้น ไม่รอ 0.05 วิ แล้วยิงซ้ำอีกชุดให้ทันคนอื่น
        task.spawn(function()
                if (action == "จกปูน" and scooping) or (action == "จกสายไฟ" and enabled) then
                        if not dialOpen() and not UIS:GetFocusedTextBox() then firePrompt(prompt) end
                end
                for _ = 1, 4 do
                        if not (enabled or scooping) or dialOpen() or UIS:GetFocusedTextBox() then return end
                        tapE()
                end
        end)
end))
table.insert(conns, PPS.PromptHidden:Connect(function(prompt)
        cementPrompts[prompt] = nil
        wirePrompts[prompt] = nil
end))

task.spawn(function()
        while running do
                if (enabled or scooping) and not dialOpen() and not UIS:GetFocusedTextBox() then
                        local okW, pw = false, nil
                        local okC, pc = false, nil
                        if enabled then okW, pw = ready(wirePrompts) end
                        if scooping then okC, pc = ready(cementPrompts) end
                        if okW or okC then
                                firePrompt(okW and pw or pc) -- สั่งปุ่มตรงๆ ก่อน แล้วค่อยกด E ซ้ำ
                                for _ = 1, E_PER_TICK do tapE() end -- ยิงหลายครั้งต่อเฟรม
                        end
                end
                -- มีปุ่มจกขึ้นบนจอ (อยู่ใกล้) ถึงจะวนทุกเฟรม ไม่งั้นพักไว้
                task.wait((next(cementPrompts) or next(wirePrompts)) and 0 or 0.03)
        end
end)

-- ===== ESP: จุดจกสายไฟ / จกปูน =====
local esp = {on = not (ONLY_JOIN or NO_JOIN), range = 2000}
esp.name, esp.dist, esp.cd = esp.on, esp.on, esp.on

do
        local MIN_RANGE, MAX_RANGE = 1, 2000
        local lp = Players.LocalPlayer
        local spots = {} -- เก็บตามตำแหน่ง จุดที่ไกลจนหายจากแมพยังนับเวลาต่อได้
        esp.spots = spots -- ให้ลิสต์ในแท็บ TP ใช้ด้วย

        local espGui = Instance.new("ScreenGui") -- แยกจากหน้าต่าง จะได้ไม่โดนธีมเปลี่ยนสี
        espGui.Name = "SaimaiEsp"
        espGui.ResetOnSpawn = false
        if not (gethui and pcall(function() espGui.Parent = gethui() end)) then
                espGui.Parent = pg
        end

        local function update(spot)
                local part = spot.part
                local loaded = part:IsDescendantOf(workspace)
                local busy = false
                if loaded then -- อ่านค่าใหม่เฉพาะตอนจุดนั้นโหลดอยู่
                        local prompt = part:FindFirstChildWhichIsA("ProximityPrompt")
                        spot.action = part:GetAttribute("SaimaiStealAction") or (prompt and prompt.ActionText) or spot.action
                        spot.readyAt = part:GetAttribute("SaimaiStealReadyAt")
                        busy = prompt == nil
                end

                if not esp.on then
                        spot.board.Enabled = false
                        return
                end

                local char = lp.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                local from = root and root.Position or workspace.CurrentCamera.CFrame.Position
                local dist = math.floor((spot.pos - from).Magnitude)

                local head, lines = {}, {}
                if esp.name then table.insert(head, spot.action or "จุดจก") end
                if esp.dist then table.insert(head, "[" .. dist .. "m]") end
                if #head > 0 then table.insert(lines, table.concat(head, " ")) end

                local color = Color3.new(1, 1, 1)
                if esp.cd then
                        local left = spot.readyAt and math.ceil(spot.readyAt - workspace:GetServerTimeNow()) or 0
                        if left > 0 then
                                table.insert(lines, string.format("คูลดาว %02d:%02d", left // 60, left % 60))
                                -- เหลือต่ำกว่า 40 วิ = เหลือง, มากกว่านั้น = แดง
                                color = left < 40 and Color3.fromRGB(255, 255, 0) or Color3.fromRGB(255, 80, 80)
                        elseif busy then
                                table.insert(lines, "มีคนกำลังจก")
                                color = Color3.fromRGB(255, 130, 0) -- ส้ม
                        elseif loaded then
                                table.insert(lines, "พร้อมจก")
                                color = Color3.fromRGB(80, 255, 80)
                        else
                                table.insert(lines, "ไกล (ยังไม่รู้สถานะ)")
                                color = Color3.fromRGB(180, 180, 180)
                        end
                end

                spot.label.Text = table.concat(lines, "\n")
                spot.label.TextColor3 = color
                spot.board.Enabled = dist <= esp.range and #lines > 0
        end

        local function refresh()
                for _, spot in pairs(spots) do
                        local ok, err = pcall(update, spot)
                        if not ok then warn("[Saimai ESP]", err) end
                end
        end

        local function add(part)
                if not (part:IsA("BasePart") and (part.Name == "CementPromptPart" or part:GetAttribute("SaimaiStealAction"))) then return end
                local pos = part.Position
                local key = string.format("%d,%d,%d", math.round(pos.X), math.round(pos.Y), math.round(pos.Z))
                if spots[key] then
                        spots[key].part = part
                        return
                end

                local anchor = Instance.new("Attachment")
                anchor.Name = "SaimaiEspPoint"
                anchor.Parent = workspace.Terrain
                anchor.WorldPosition = pos

                local board = Instance.new("BillboardGui")
                board.Adornee = anchor
                board.AlwaysOnTop = true
                board.Size = UDim2.fromOffset(170, 40)
                board.StudsOffset = Vector3.new(0, 3, 0)
                board.Enabled = false
                board.Parent = espGui

                local label = Instance.new("TextLabel")
                label.Size = UDim2.fromScale(1, 1)
                label.BackgroundTransparency = 1
                label.Font = Enum.Font.Code
                label.TextSize = 14
                label.TextStrokeTransparency = 0
                label.Parent = board

                spots[key] = {part = part, pos = pos, anchor = anchor, board = board, label = label}
        end

        -- ===== สวิตช์ ESP อยู่ในแท็บ ESP (Prism) =====
        local espWidgets = {}
        if espTab then
                local espSec = espTab:Section("ESP - จุดจกสายไฟ / จกปูน")
                espWidgets.on = espSec:Toggle({Name = "เปิด ESP", Default = esp.on, Count = false, Desc = "ป้ายบอกจุดจกบนจอ (ชื่อ/ระยะ/คูลดาว)",
                        Callback = function(v)
                                esp.on = v
                                -- เปิด ESP ตอนที่ยังไม่ได้เลือกอะไรเลย = เลือกให้ครบ
                                if esp.on and not (esp.name or esp.dist or esp.cd) then
                                        esp.name, esp.dist, esp.cd = true, true, true
                                end
                                esp.show()
                        end})
                espWidgets.name = espSec:Toggle({Name = "ชื่อ", Default = esp.name, Count = false, Crack = false,
                        Callback = function(v)
                                esp.name = v
                                esp.show()
                        end})
                espWidgets.dist = espSec:Toggle({Name = "ระยะ", Default = esp.dist, Count = false, Crack = false,
                        Callback = function(v)
                                esp.dist = v
                                esp.show()
                        end})
                espWidgets.cd = espSec:Toggle({Name = "คูลดาว", Default = esp.cd, Count = false, Crack = false,
                        Callback = function(v)
                                esp.cd = v
                                esp.show()
                        end})
                espWidgets.range = espSec:Slider({Name = "ระยะมองเห็น", Min = MIN_RANGE, Max = MAX_RANGE, Step = 1, Default = esp.range, Suffix = " m",
                        Callback = function(v) esp.setRange(v) end})
        end

        function esp.show() -- อัปเดตสวิตช์บน UI และป้ายบนจอให้ตรงกับค่า
                if espWidgets.on then
                        espWidgets.on:Set(esp.on, true)
                        espWidgets.name:Set(esp.name, true)
                        espWidgets.dist:Set(esp.dist, true)
                        espWidgets.cd:Set(esp.cd, true)
                        espWidgets.range:Set(esp.range, true)
                end
                refresh()
        end

        function esp.setRange(value)
                esp.range = math.clamp(math.round(value), MIN_RANGE, MAX_RANGE)
                esp.show()
        end

        function esp.flip()
                if ONLY_JOIN then return end
                esp.on = not esp.on
                -- เปิด ESP ตอนที่ยังไม่ได้เลือกอะไรเลย = เลือกให้ครบ
                if esp.on and not (esp.name or esp.dist or esp.cd) then
                        esp.name, esp.dist, esp.cd = true, true, true
                end
                esp.show()
        end
        espCleanup = function()
                for _, spot in pairs(spots) do spot.anchor:Destroy() end
                table.clear(spots)
                espGui:Destroy()
        end

        -- ===== จกดักคูลดาว: อยู่ในระยะ + เหลือ 2 วิ = กด E รัวจนมินิเกมขึ้น =====
        local EARLY = 2 -- เริ่มกดตอนคูลดาวเหลือกี่วิ
        local DEFAULT_REACH = 10 -- ใช้ตอนยังไม่เคยเห็นระยะจกของจุดนั้น
        local GRACE = 0.5 -- หมดคูลดาวแล้ว รอปุ่มโหลดได้กี่วิ ก่อนถือว่ามีคนจกอยู่

        local function shouldSpam(spot, from)
                -- เช็กระยะก่อน จุดที่อยู่ไกลจะไม่ถูกอ่านค่าอะไรต่อเลย
                if (spot.pos - from).Magnitude > (spot.reach or DEFAULT_REACH) then return false end
                local part = spot.part
                if not part:IsDescendantOf(workspace) then return false end
                local prompt = part:FindFirstChildWhichIsA("ProximityPrompt")
                if prompt then spot.reach = prompt.MaxActivationDistance end
                if (part.Position - from).Magnitude > (spot.reach or DEFAULT_REACH) then return false end

                local action = part:GetAttribute("SaimaiStealAction") or (prompt and prompt.ActionText) or spot.action
                local wire = action == "จกสายไฟ"
                local cement = not wire and (action == "จกปูน" or part.Name == "CementPromptPart")
                if not ((enabled and wire) or (scooping and cement)) then return false end

                local readyAt = part:GetAttribute("SaimaiStealReadyAt")
                if not readyAt then return false end
                local left = readyAt - workspace:GetServerTimeNow()
                if left > EARLY then return false end -- ยังไม่ถึงเวลา หรือเริ่มนับใหม่
                if left <= 0 then
                        if prompt then
                                spot.seenReady = readyAt
                        elseif spot.seenReady == readyAt or left < -GRACE then
                                return false -- มีคนกำลังจก
                        end
                end
                return true
        end

        local IDLE_WAIT = 0.03 -- ตอนไม่มีจุดเข้าเงื่อนไข เช็กทุกกี่วิ (น้อยลง = เริ่มจกทันคนอื่นมากขึ้น)

        task.spawn(function()
                local target -- จุดที่อยู่ใกล้และเหลือไม่เกิน 2 วิ
                while espGui.Parent do
                        local char = lp.Character
                        local root = char and char:FindFirstChild("HumanoidRootPart")
                        if not (root and (enabled or scooping)) or dialOpen() then
                                target = nil
                        else
                                local from = root.Position
                                if not (target and shouldSpam(target, from)) then
                                        target = nil
                                        for _, spot in pairs(spots) do
                                                if shouldSpam(spot, from) then
                                                        target = spot
                                                        break
                                                end
                                        end
                                end
                        end

                        if target then
                                -- ถ้าลูปเดิมกำลังกดอยู่แล้ว ไม่ต้องกดซ้อน
                                if not UIS:GetFocusedTextBox()
                                        and not ((enabled and ready(wirePrompts)) or (scooping and ready(cementPrompts))) then
                                        firePrompt(target.part:FindFirstChildWhichIsA("ProximityPrompt"))
                                        for _ = 1, E_PER_TICK do tapE() end
                                end
                                task.wait() -- ลูปทุกเฟรมเฉพาะตอนนี้
                        else
                                task.wait(IDLE_WAIT)
                        end
                end
        end)

        for _, o in ipairs(workspace:GetDescendants()) do add(o) end
        table.insert(conns, workspace.DescendantAdded:Connect(add))
        esp.show()

        task.spawn(function()
                while espGui.Parent do
                        refresh()
                        task.wait(0.25)
                end
        end)
end

-- ===== ปุ่มลัดเปิด/ปิดแต่ละฟังก์ชัน =====
env.SaimaiKeys = {} -- เริ่มใหม่ทุกครั้งที่รัน (ปุ่มใน auto load ยังโหลดตามปกติ)
local keys = env.SaimaiKeys
local bindApis = {} -- Keybind widget ของแต่ละฟังก์ชัน (ใช้ sync ตอนโหลดคอนฟิก)
local loadingKeys, lastBound = false, 0 -- กำลังโหลดปุ่มจากคอนฟิก / เวลาตั้งปุ่มล่าสุด
local binds = {
        {id = "join", name = "Auto join", run = flipJoin},
        {id = "esp", name = "ESP", run = esp.flip},
}
-- ===== วาป: จมใต้ดิน → มุดใต้ดินไปจุด → ค้างใต้ตู้ (อยู่ใต้ดินตลอด, กันแอนตี้ชีท) =====
local warping = false -- กำลังวาปอยู่ (กันกดวาปซ้อนกัน)
local extra = {eating = false} -- ค่ากลางของฟังก์ชันเสริม
local campSpot = nil -- จุดจกที่กำลังวาปไป/ค้างอยู่
local warpCancel = false -- ปิดสวิตช์ระหว่างวาป = ยกเลิก
local warpSafe = true -- true = ขยับด้วยความเร็วสม่ำเสมอ (เนียนกว่า), false = วาปฉับพลัน
local WARP_SPEED = 60 -- ความเร็ววาป (studs/วินาที) ตั้ง WalkSpeed ตามค่านี้ด้วย ให้สตามินาเนียน (เดิม 500 = โดนจับ)
local MAX_STEP = 2.5 -- ขยับได้สูงสุดกี่ studs ต่อเฟรม (กันความเร็วพุ่งเป็น spike)
local SINK_DEPTH = 10 -- จม/เดินทางลึกกี่ studs ใต้พื้น (เส้นทางใต้ดิน คนอื่นมองไม่เห็น)
local HOLD_DEPTH = 3 -- จุดค้างห่างใต้จุดจก (ใต้ตู้) กี่ studs
local BOB = 1.2 -- ระยะจมตัวเป็นจังหวะ (studs) กันแอนตี้ชีทมองว่า "Fly = ลอยนิ่ง"
local BOB_PERIOD = 0.22 -- จมตัวครบรอบทุกกี่วินาที
local WARP_COOLDOWN = 2 -- วาปติดกันห่างกันขั้นต่ำกี่วิ (กันนับ "เคลื่อนที่ผิดปกติหลายครั้ง")
local CAMP_ON = true -- ถึงแล้วล็อกตัวค้างใต้ตู้ไว้ กันโดนดึงกลับ
local SWIM_ON = true -- ถึงจุดค้างแล้วกดท่า "ว่ายน้ำ" ของเกมให้เอง (เมนู F3) ไม่บังคับสถานะ Humanoid แล้ว
local TP_ON = false -- สวิตช์หลักของ TP: ปิด = วาปไม่ทำงาน (ปุ่ม/ปุ่มลัด/รายการ) และถ้าค้างอยู่จะเด้งออก
local CEMENT_GAP = 4 -- จกปูน: ยืนห่างจากจุดด้านข้างกี่ studs
local MAX_CAMP_DEPTH = 4 -- ลึกสุดใต้จุดจกปูน (studs) เวลากันหัวโผล่ ลึกเกินนี้เซิร์ฟเวอร์อาจไม่นับของตอนวงกลมจบ

local function getRoot()
        local char = Players.LocalPlayer.Character
        return char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso"))
end

local function stopMotion(root) -- ดับความเร็วก่อน/หลังขยับ ไม่ให้ตัวลอยหรือตกในสายตาแอนตี้ชีท
        pcall(function()
                root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                root.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
        end)
end

local function setStand(char, on) -- ปิด/เปิดตัว Humanoid ชั่วคราว ไม่ให้มันดิ้นสู้กับการวาป
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        pcall(function()
                hum.PlatformStand = on
                hum:ChangeState(on and Enum.HumanoidStateType.Physics or Enum.HumanoidStateType.GettingUp)
        end)
end

local function setCollide(char, on) -- ปิด/เปิดการชนของตัวละคร ระหว่างวาปให้ทะลุพื้นไปใต้ตู้ได้
        if not char then return end
        for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = on end
        end
end

-- ===== ความสูงของจุดจก: ตัดปูนบนตึกออก + คำนวณความลึกกันหัวโผล่พื้น =====
local MAX_SPOT_HEIGHT = 12 -- ปูนที่สูงจากพื้นล่างสุดเกินค่านี้ (studs) = อยู่บนตึก ไม่ไป และไม่ขึ้นรายการ
local HEAD_MARGIN = 0.8 -- เผื่อหัว/หมวกให้ต่ำกว่าผิวพื้นอีกเท่านี้ (studs)
local FLOOR_GAP = 70 -- ช่องว่างใต้จุดที่กว้างเกินนี้ = ไม่ใช่ชั้นของตึกแล้ว (เป็นพื้นลึกใต้แมพ) ไม่นับเป็นพื้น
local spotInfo = setmetatable({}, {__mode = "k"})

local function isSpotPart(o)
        return o:IsA("BasePart") and (o.Name == "CementPromptPart" or o:GetAttribute("SaimaiStealAction")) and true or false
end

local function spotAction(o)
        local action = o:GetAttribute("SaimaiStealAction")
        if not action then
                local pr = o:FindFirstChildWhichIsA("ProximityPrompt")
                action = pr and pr.ActionText
        end
        return action
end

-- ยิงเรย์ลงใต้จุดจก: first = ผิวพื้นแรกใต้จุด, low = พื้นล่างสุดของกองชั้นใต้จุด (พื้นดินจริงของจุดนั้น)
local function spotGround(part)
        local pos = part.Position
        local info = spotInfo[part]
        if info and (pos - info.pos).Magnitude < 2 and os.clock() - info.t < 20 then return info end
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.IgnoreWater = true
        local char = Players.LocalPlayer.Character
        params.FilterDescendantsInstances = char and {char} or {}
        pcall(function() params.RespectCanCollide = true end) -- ข้ามของที่ทะลุได้ (โซนล่องหน ฯลฯ)
        local origin, first, low = pos, nil, nil
        for _ = 1, 30 do
                local hit = workspace:Raycast(origin, Vector3.new(0, -1000, 0), params)
                if not hit then break end
                local y = hit.Position.Y
                if low and low - y > FLOOR_GAP then break end
                first = first or y
                low = y
                origin = Vector3.new(pos.X, y - 0.25, pos.Z)
        end
        info = {pos = pos, t = os.clock(), first = first, low = low}
        spotInfo[part] = info
        return info
end

local function isHighSpot(part) -- true = อยู่บนตึก/ที่สูง
        local info = spotGround(part)
        return info.low ~= nil and (part.Position.Y - info.low) > MAX_SPOT_HEIGHT
end

-- หาจุดจกที่ดีที่สุด: จุดที่คูลดาวหมดแล้วได้เปรียบก่อน แล้วค่อยเลือกใกล้ตัวที่สุด
-- จุดจกปูนที่อยู่บนตึกจะถูกข้าม  คืนค่า: จุด, ระยะ, จำนวนปูนบนตึกที่ข้าม
local function findSpot(wantWire) -- wantWire: true = จกสายไฟ, false = จกปูน
        local root = getRoot()
        if not root then return nil, 0, 0 end
        local from, now = root.Position, workspace:GetServerTimeNow()
        local best, bestScore, skipped = nil, nil, 0
        for _, o in ipairs(workspace:GetDescendants()) do
                if isSpotPart(o) then
                        local action = spotAction(o)
                        if (action == "จกสายไฟ") == wantWire then
                                local readyAt = o:GetAttribute("SaimaiStealReadyAt")
                                local left = readyAt and (readyAt - now) or 0
                                local dist = (o.Position - from).Magnitude
                                local score = (left > 0 and 1e7 or 0) + dist -- จุดที่ยังคูลดาวอยู่ = เอาไว้ท้ายสุด
                                if not bestScore or score < bestScore then
                                        if not wantWire and isHighSpot(o) then
                                                skipped = skipped + 1
                                        else
                                                best, bestScore = o, score
                                        end
                                end
                        end
                end
        end
        return best, best and math.floor((best.Position - from).Magnitude) or 0, skipped
end

local tpLabel = setmetatable({}, {__newindex = function(_, _, v) uiMsg(v) end}) -- tpLabel.Text = X → แสดงข้อความที่แถบสถานะของ UI

-- ===== ท่าว่ายน้ำของเกม (การ์ด "ว่ายน้ำ" ในเมนูท่า) =====
-- ครั้งแรก: เปิดเมนู กดการ์ดให้เอง แล้วจำรหัสท่าที่เกมส่ง ครั้งต่อไปยิงรหัสนั้นตรง ๆ
local Emote = {}
do
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local GuiService = game:GetService("GuiService")
        local SWIM_NAME = "ว่ายน้ำ"
        local MENU_KEY = Enum.KeyCode.F3
        local busy, started, lastStart = false, false, 0
        local lastError = nil

        local function remoteEvent()
                return ReplicatedStorage:FindFirstChild("SaimaiEmoteRemote")
        end

        -- ดักรหัสท่าตอนเกมยิง remote เอง (ติดตั้งครั้งเดียว รันซ้ำก็ไม่ซ้อน)
        env.SaimaiCapture = env.SaimaiCapture or {}
        local capture = env.SaimaiCapture
        if not capture.hooked and hookmetamethod and getnamecallmethod then
                capture.hooked = pcall(function()
                        local old
                        local fn = function(self, ...)
                                if capture.on and getnamecallmethod() == "FireServer" and self.Name == "SaimaiEmoteRemote" then
                                        local action, id = ...
                                        if action == "startEmote" then capture.id = id end
                                end
                                return old(self, ...)
                        end
                        if newcclosure then fn = newcclosure(fn) end
                        old = hookmetamethod(game, "__namecall", fn)
                end)
        end

        local swimTracks = {} -- animation ที่เล่นอยู่ตอนกดท่าติด

        local function loopedTracks()
                local char = Players.LocalPlayer.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                local animator = hum and hum:FindFirstChildOfClass("Animator")
                local animate = char and char:FindFirstChild("Animate")
                local ids = {}
                for _, t in ipairs(animator and animator:GetPlayingAnimationTracks() or {}) do
                        local anim = t.Animation
                        if anim and t.Looped and not (animate and anim:IsDescendantOf(animate)) then ids[anim.AnimationId] = true end
                end
                return ids
        end

        -- ท่าว่ายน้ำคือนอนราบ: ดูว่าหัวลงมาใกล้ระดับกลางตัวไหม (ใช้ได้ไม่ว่าเกมทำท่าแบบไหน)
        function Emote.active()
                local char = Players.LocalPlayer.Character
                local head = char and char:FindFirstChild("Head")
                local root = char and char:FindFirstChild("HumanoidRootPart")
                if not (head and root) then return false end
                if head.Position.Y - root.Position.Y >= 0.8 then return false end -- ไม่ได้นอนราบ = ท่าหลุด
                if next(swimTracks) == nil then return true end
                local now = loopedTracks()
                for id in pairs(swimTracks) do
                        if now[id] then return true end
                end
                return false -- เปลี่ยนเป็นท่าอื่น
        end

        local function findCard()
                for _, o in ipairs(pg:GetDescendants()) do
                        if (o:IsA("TextLabel") or o:IsA("TextButton")) and o.Text:match("^%s*(.-)%s*$") == SWIM_NAME and shown(o) then
                                local btn = o
                                while btn and btn ~= pg and not btn:IsA("GuiButton") do btn = btn.Parent end
                                if btn and btn ~= pg then return btn end
                                return o.Parent:FindFirstChildWhichIsA("GuiButton") or o.Parent
                        end
                end
        end

        local function findSearchBox()
                for _, o in ipairs(pg:GetDescendants()) do
                        if o:IsA("TextLabel") and o.Text:upper():find("EMOTES", 1, true) and shown(o) then
                                local screen = o:FindFirstAncestorWhichIsA("ScreenGui")
                                for _, d in ipairs(screen and screen:GetDescendants() or {}) do
                                        if d:IsA("TextBox") and shown(d) then return d end
                                end
                        end
                end
        end

        local function waitFor(find)
                for _ = 1, 10 do
                        local found = find()
                        if found then return found end
                        task.wait(0.15)
                end
        end

        local function mousePress(btn)
                local c = btn.AbsolutePosition + btn.AbsoluteSize / 2
                local screen = btn:FindFirstAncestorWhichIsA("ScreenGui")
                if screen and not screen.IgnoreGuiInset then c += GuiService:GetGuiInset() end
                local wasOpen = UI.Visible
                if wasOpen then prismGui.Enabled = false end -- ไม่ให้หน้าต่างสคริปต์บังการ์ด
                VIM:SendMouseMoveEvent(c.X, c.Y, game)
                task.wait(0.1)
                VIM:SendMouseButtonEvent(c.X, c.Y, 0, true, game, 0)
                task.wait(0.08)
                VIM:SendMouseButtonEvent(c.X, c.Y, 0, false, game, 0)
                task.wait(0.1)
                if wasOpen then prismGui.Enabled = true end
        end

        local function tapMenu()
                VIM:SendKeyEvent(true, MENU_KEY, false, game)
                task.wait(0.05)
                VIM:SendKeyEvent(false, MENU_KEY, false, game)
        end

        local function pressFromMenu()
                if UIS:GetFocusedTextBox() then return false, "กำลังพิมพ์อยู่ กดท่าไม่ได้" end
                local opened = false
                local box_ = findSearchBox()
                if not box_ then
                        tapMenu()
                        opened = true
                        box_ = waitFor(findSearchBox)
                end
                local previous = box_ and box_.Text
                if box_ then box_.Text = SWIM_NAME end
                local card = waitFor(findCard)
                local ok, msg = false, "ไม่เจอการ์ด ว่ายน้ำ ในเมนูท่า"
                if card then
                        capture.on, capture.id = true, nil
                        if card:IsA("GuiButton") and firesignal and getconnections then
                                for _, name in ipairs({"Activated", "MouseButton1Click"}) do
                                        if #getconnections(card[name]) > 0 then
                                                firesignal(card[name])
                                                break
                                        end
                                end
                                task.wait(0.4)
                        end
                        if not (capture.id or Emote.active()) then mousePress(card) end
                        task.wait(0.4)
                        capture.on = false
                        if capture.id then env.SaimaiSwimId = capture.id end
                        ok, msg = true, "กดการ์ดว่ายน้ำแล้ว"
                end
                if box_ and box_.Parent then box_.Text = previous end
                if opened and findSearchBox() then tapMenu() end
                return ok, msg
        end

        function Emote.start()
                if busy then return false, "กำลังกดท่าอยู่" end
                busy, started = true, true
                swimTracks = {}
                local okRun, ok, msg = pcall(function()
                        local remote = remoteEvent()
                        if not remote then return false, "ไม่เจอ SaimaiEmoteRemote" end
                        if env.SaimaiSwimId then
                                remote:FireServer("stop")
                                task.wait(0.2)
                                remote:FireServer("startEmote", env.SaimaiSwimId)
                                task.wait(0.6)
                                if Emote.active() then return true end
                                env.SaimaiSwimId = nil -- รหัสใช้ไม่ได้ กลับไปกดจากเมนู
                        end
                        return pressFromMenu()
                end)
                capture.on = false
                busy, lastStart = false, os.clock()
                if not started then -- ถูกสั่งหยุดระหว่างกำลังกด
                        local remote = remoteEvent()
                        if remote then remote:FireServer("stop") end
                        return false, "หยุดท่าว่ายน้ำแล้ว"
                end
                if Emote.active() then
                        lastError = nil
                        swimTracks = loopedTracks()
                        return true, "ใช้ท่าว่ายน้ำอยู่"
                end
                if not okRun then lastError = "ผิดพลาด: " .. tostring(ok)
                elseif not ok then lastError = tostring(msg)
                else lastError = "กดแล้วแต่ตัวละครยังไม่เข้าท่า" end
                return false, lastError
        end

        function Emote.stop()
                if not started then return end
                started = false
                local remote = remoteEvent()
                if remote then remote:FireServer("stop") end
        end

        function Emote.play()
                if Emote.active() then return true, "ใช้ท่าว่ายน้ำอยู่แล้ว" end
                return Emote.start()
        end

        -- เรียกตลอดตอนค้างอยู่: ท่าหลุด = กดใหม่ (ถ้าครั้งก่อนกดไม่ติด เว้น 5 วิ ไม่ให้เมนูเด้งรัว)
        function Emote.keep()
                if not Emote.active() and os.clock() - lastStart >= (lastError and 2 or 0.3) then
                        Emote.start()
                end
        end
end

-- ===== ค้างอยู่ใต้ตู้: ล็อกตัวไว้ทุกเฟรม = ไม่โดนดึงกลับ และคนอื่นมองไม่เห็น =====
local camping = false -- กำลังค้างใต้ตู้อยู่
local campCF, campOutCF = nil, nil -- จุดค้างใต้ตู้ / จุดยืนบนพื้นเหนือจุดจก (ไว้เด้งออก)
local campConn = nil
local campStopHook = nil -- เรียกตอนหยุดค้าง (ไว้ปิดสวิตช์ TP บน UI)
local savedWalk = nil -- WalkSpeed เดิมของตัวละคร (คืนตอนเลิก)
local campStart = 0 -- เวลาเริ่มค้าง (ใช้คำนวณจังหวะจมตัว)
local lastWarpAt = 0 -- เวลาวาปล่าสุด (กันวาปถี่เกิน)

-- ปิดการชนก่อนฟิสิกส์ทุกเฟรมตอนวาป/ค้าง (Humanoid ชอบเปิดคืนเอง แล้วพื้นจะดันตัวขึ้นไป)
table.insert(conns, RunService.Stepped:Connect(function()
        if warping or camping then
                setCollide(Players.LocalPlayer.Character, false)
        end
end))

local function bobOffset(t) -- จมตัวลงเรื่อย ๆ แล้วดีดขึ้นนิดเดียว = ไม่ลอยนิ่ง
        return -((t % BOB_PERIOD) / BOB_PERIOD) * BOB
end

-- ===== ดึงพื้นมาไว้ใต้ตัว: วางแผ่นพื้นไว้ใต้เท้า ให้ยืนนิ่งเหมือนพื้นปกติ =====
local floor = {on = true, part = nil}

local function dropFloor() -- เก็บแผ่นพื้นออก
        if floor.part then
                floor.part:Destroy()
                floor.part = nil
        end
end

local function moveFloor(root) -- วางแผ่นพื้นใต้ฝ่าเท้าพอดี + ให้ตัวเกาะพื้น
        local p = floor.part
        if not p or not p.Parent then
                p = Instance.new("Part")
                p.Name = "SaimaiFloor"
                p.Size = Vector3.new(8, 1, 8)
                p.Anchored, p.CanCollide, p.CastShadow = true, true, false
                p.Color, p.Material, p.Transparency = Color3.fromRGB(95, 95, 100), Enum.Material.SmoothPlastic, 0.5
                p.Parent = workspace
                floor.part = p
        end
        -- ผิวบนของแผ่นอยู่ใต้ฝ่าเท้า 0.05 studs = Humanoid อ่านว่าเหยียบพื้นปกติ
        p.CFrame = CFrame.new(root.Position - Vector3.new(0, root.Size.Y / 2 + 0.55, 0))
end

local function stopCamp(popUp) -- หยุดค้าง: popUp = true จะเด้งขึ้นไปยืนบนพื้นเหนือจุดจก
        if not camping then return end
        camping = false
        dropFloor() -- เก็บแผ่นพื้นทิ้ง
        if not warping then Emote.stop() end -- ย้ายจุดใหม่ไม่ต้องหยุดท่า
        local outCF = popUp and campOutCF
        campCF, campOutCF = nil, nil
        if campConn then campConn:Disconnect() campConn = nil end
        local root = getRoot()
        local char = root and root.Parent
        if root and char then
                if outCF then -- เด้งขึ้นยืนบนพื้น แล้วเดินต่อได้เลย
                        root.CFrame = outCF
                        stopMotion(root)
                end
                setCollide(char, true) -- คืนการชน + คืน Humanoid เดินได้ตามปกติ
                setStand(char, false)
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then
                        if savedWalk then hum.WalkSpeed = savedWalk end -- คืนความเร็วเดินเดิม
                        hum.AutoRotate = true
                end
        end
        savedWalk = nil
        if campStopHook then campStopHook() end
end
campCleanup = function(popUp) warpCancel = true stopCamp(popUp) Emote.stop() end -- ให้ปุ่ม unload เรียกหยุดการค้างด้วย (คืนสถานะตัวก่อนปิดสคริปต์)

-- เช็กท่าว่ายน้ำตลอดตั้งแต่กดวาป จนออกจากจุดค้าง: หลุด/เป็นท่าอื่น = กดใหม่
task.spawn(function()
        while running do
                -- ระหว่างมินิเกม ถ้ายังไม่รู้รหัสท่า ไม่เปิดเมนูให้บังวงกลม
                if SWIM_ON and not extra.eating and not extra.surface and (warping or camping) and (env.SaimaiSwimId or not dialOpen()) then
                        local ok, err = pcall(Emote.keep)
                        if not ok then warn("[Saimai] ท่าว่ายน้ำ:", err) end
                end
                task.wait(0.15)
        end
end)

local function startCamp(cf, outCF) -- ล็อกตัวไว้ที่จุดใต้ตู้ กันโดนดึงกลับ
        stopCamp(false)
        camping = true
        campStart = os.clock()
        campCF, campOutCF = cf, outCF
        local dialWasOpen = false
        campConn = RunService.Heartbeat:Connect(function()
                if not camping then return end
                local root = getRoot()
                if root and campCF then
                        if floor.on then
                                -- มีแผ่นพื้น = ยืนนิ่งบนพื้นปกติ ไม่ลอยขึ้นลง
                                root.CFrame = campCF
                                moveFloor(root) -- ย้ายตัวกลับก่อน แล้วค่อยวางแผ่น
                                pcall(function()
                                        root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                                end)
                        else
                                -- ไม่มีแผ่นพื้น = จมตัวเป็นจังหวะ กัน Fly
                                root.CFrame = campCF + Vector3.new(0, bobOffset(os.clock() - campStart), 0)
                                pcall(function()
                                        root.AssemblyLinearVelocity = Vector3.new(0, -BOB / BOB_PERIOD, 0)
                                end)
                        end
                end
                -- ตรวจว่ามินิเกมเพิ่งจบ (วงกลมหายไป)
                if dialOpen() then
                        dialWasOpen = true
                elseif dialWasOpen then
                        dialWasOpen = false
                        local hum = root and root.Parent and root.Parent:FindFirstChildOfClass("Humanoid")
                        if tpLabel then
                                tpLabel.Text = "จบมินิเกมแล้ว | ตัว: " .. (hum and hum:GetState().Name or "?")
                                        .. ((hum and hum.PlatformStand) and " (PlatformStand)" or "")
                                        .. " | ท่าว่ายน้ำ: " .. tostring(Emote.active())
                        end
                end
        end)
end

-- ตัวตาย/รีสปอนตอนค้างอยู่ = ปลดล็อกอัตโนมัติ ไม่ให้ตัวใหม่โดนลากไปใต้ตู้
table.insert(conns, Players.LocalPlayer.CharacterRemoving:Connect(function()
        stopCamp(false)
end))

-- เดินทาง (lerp) ใต้ดิน: จำกัดก้าวต่อเฟรม + จมตัวเป็นจังหวะ + ตั้ง velocity/WalkSpeed ให้ตรง
local function moveTo(root, hum, goal)
        local startCF = root.CFrame
        local total = (goal.Position - startCF.Position).Magnitude
        if total < 0.05 then
                root.CFrame = goal
                return true
        end
        local speed = math.min(WARP_SPEED, MAX_STEP * 60)
        local dur = math.max(total / math.max(speed, 1), 0.12)
        local t0, lastT, lastPos = os.clock(), os.clock(), startCF.Position
        while root.Parent do
                if not TP_ON or warpCancel then return false end -- ปิดกลางทาง = หยุดทันที
                local now = os.clock()
                local a = math.min((now - t0) / dur, 1)
                local cf = startCF:Lerp(goal, a) + Vector3.new(0, bobOffset(now - t0), 0)
                local dt = math.max(now - lastT, 1 / 120)
                root.CFrame = cf
                pcall(function()
                        root.AssemblyLinearVelocity = (cf.Position - lastPos) / dt
                        if hum then hum.WalkSpeed = speed end -- ให้เกมคิดสตามินาเท่าความเร็วที่ขยับจริง
                end)
                if a >= 1 then break end
                lastT, lastPos = now, cf.Position
                RunService.Heartbeat:Wait()
        end
        if not root.Parent then return false end
        root.CFrame = goal
        stopMotion(root)
        return true
end

local function warpTo(wantWire, picked) -- picked = จุดที่เลือกจากรายการ (ไม่ใส่ = เลือกอัตโนมัติ)
        if ONLY_JOIN then return end
        if not TP_ON then
                if tpLabel then tpLabel.Text = "TP ปิดอยู่ (ติ๊ก เปิดใช้ TP ก่อน)" end
                return
        end
        if warping then
                if tpLabel then tpLabel.Text = "กำลังวาปอยู่ รอเสร็จก่อน" end
                return
        end
        local since = os.clock() - lastWarpAt
        if since < WARP_COOLDOWN then -- วาปถี่ = แอนตี้ชีทนับเป็น "เคลื่อนที่ผิดปกติหลายครั้ง"
                if tpLabel then tpLabel.Text = string.format("เพิ่งวาป ขอพักอีก %.1f วิ (กันแอนตี้ชีท)", WARP_COOLDOWN - since) end
                return
        end
        local name = wantWire and "จกสายไฟ" or "จกปูน"
        local root = getRoot()
        if not root then return end
        local spot, dist, skipped
        if picked then
                if not picked:IsDescendantOf(workspace) then
                        if tpLabel then tpLabel.Text = "จุดนี้ไกล แมพยังไม่โหลด (เดินเข้าไปใกล้ก่อน)" end
                        return
                end
                spot, dist = picked, math.floor((picked.Position - root.Position).Magnitude)
        else
                spot, dist, skipped = findSpot(wantWire)
        end
        if not spot then
                if tpLabel then
                        if skipped and skipped > 0 then
                                tpLabel.Text = "ปูนที่เหลืออยู่บนตึกหมด (ข้าม " .. skipped .. " จุด)"
                        else
                                tpLabel.Text = "ไม่เจอจุด" .. name .. "ในแมพ (รอแมพโหลดเต็มก่อน)"
                        end
                end
                return
        end
        local char = root.Parent
        local hum = char:FindFirstChildOfClass("Humanoid")
        local rot = root.CFrame.Rotation
        local origCF = root.CFrame -- จุดเดิม (ไว้เด้งกลับถ้าปิด TP กลางทาง)
        local rPos, sPos = root.CFrame.Position, spot.Position

        -- จุดค้างใต้ตู้: ปกติต่ำกว่าจุดจก HOLD_DEPTH  แต่ถ้าเป็นปูนจะลึกพอให้ "หัวต่ำกว่าผิวพื้น" ด้วย
        -- (ไม่ลึกเกินระยะกดจกของปุ่ม ไม่งั้นจกไม่ได้)
        local campY, headWarn = sPos.Y - HOLD_DEPTH, false
        if not wantWire then
                local info = spotGround(spot)
                if info.first then
                        local head = char:FindFirstChild("Head")
                        local headTop = head and (head.Position.Y + head.Size.Y / 2 - rPos.Y) or 0
                        local safeY = info.first - (math.max(headTop, 2.4) + HEAD_MARGIN)
                        if safeY < campY then campY = safeY end
                        local prompt = spot:FindFirstChildWhichIsA("ProximityPrompt")
                        local reach = prompt and prompt.MaxActivationDistance or 10
                        -- เผื่อระยะจมตัว BOB ด้วย ไม่งั้นจมเกินจนปุ่มหลุดระยะ
                        local lowest = sPos.Y - math.min(math.max(reach - 0.7, 1), math.max(MAX_CAMP_DEPTH, HOLD_DEPTH) + BOB)
                        if campY < lowest then
                                campY = lowest
                                headWarn = true -- ระยะกดจกสั้น ลงลึกกว่านี้จะกดไม่ติด
                        end
                end
        end

        -- ปูน: ถอยออกด้านข้างจากจุดเล็กน้อย (ไม่เกินระยะกด) อยู่ติดเกินไปปุ่มจกจะไม่ขึ้น
        local cx, cz = sPos.X, sPos.Z
        if not wantWire then
                local prompt = spot:FindFirstChildWhichIsA("ProximityPrompt")
                local reach = prompt and prompt.MaxActivationDistance or 10
                local dy = math.abs(sPos.Y - campY) + BOB
                local gap = math.min(CEMENT_GAP, math.sqrt(math.max((reach - 1) ^ 2 - dy ^ 2, 0)))
                local away = Vector3.new(rPos.X - sPos.X, 0, rPos.Z - sPos.Z)
                away = away.Magnitude > 0.5 and away.Unit or Vector3.new(1, 0, 0)
                cx, cz = sPos.X + away.X * gap, sPos.Z + away.Z * gap
                if gap > 0.5 then rot = CFrame.lookAt(Vector3.zero, -away).Rotation end -- หันหน้าเข้าหาจุด
                if prompt then prompt.RequiresLineOfSight = false end -- อยู่ใต้พื้น ไม่ให้พื้นบังปุ่ม
        end
        local underY = math.min(rPos.Y, sPos.Y, campY) - SINK_DEPTH -- ระดับเดินทางใต้ดิน (ต่ำกว่าพื้นทั้งสองจุด)
        local sinkCF = CFrame.new(rPos.X, underY, rPos.Z) * rot -- 1) จมลงใต้ดินที่จุดยืนเดิม
        local underCF = CFrame.new(cx, underY, cz) * rot -- 2) มุดใต้ดินไปแนวใต้จุดจก
        local campCFn = CFrame.new(cx, campY, cz) * rot -- 3) จุดค้างใต้ตู้
        local outCF = CFrame.new(sPos.X, sPos.Y + 3, sPos.Z) * rot -- จุดยืนบนพื้นเหนือจุด (ไว้เด้งออก)
        local wasCamping = camping -- กำลังอยู่ใต้ดินอยู่แล้ว
        if wasCamping and campOutCF then origCF = campOutCF end -- ยกเลิกกลางทาง = กลับขึ้นพื้น ไม่ใช่ค้างในพื้น
        warping, warpCancel = true, false
        extra.surface = not wasCamping -- ยังยืนอยู่บนพื้น
        campSpot = spot
        stopCamp(false) -- ถ้าค้างจุดเก่าอยู่ = ปลดก่อน แล้ววาปใหม่
        if wasCamping then
                setStand(char, true)
                setCollide(char, false)
                stopMotion(root)
        end
        if tpLabel then
                tpLabel.Text = "จมใต้ดิน → มุดไป" .. name .. " (" .. dist .. "m) " .. (warpSafe and "แบบกันแอนตี้ชีท" or "ฉับพลัน")
        end
        task.spawn(function()
                -- รอให้เท้าแตะพื้นก่อนออกตัว (กลางอากาศแล้ววาป = แอนตี้ชีทจับง่าย)
                local waited = 0
                while not wasCamping and hum and hum.FloorMaterial == Enum.Material.Air and waited < 1.5 and TP_ON do
                        waited += RunService.Heartbeat:Wait()
                end
                savedWalk = hum and hum.WalkSpeed or nil
                if hum then hum.AutoRotate = false end -- ห้ามหันตามความเร็ว จะได้ไม่สะบัด
                lastWarpAt = os.clock()
                if not warpSafe then -- วาปกะทันหัน = เสี่ยงโดนแอนตี้ชีทดึงกลับ
                        setStand(char, true)
                        root.CFrame = campCFn
                        stopMotion(root)
                        task.wait(0.05)
                else
                        -- เดินทาง 3 ช่วง ทั้งหมดอยู่ใต้พื้น คนอื่นมองไม่เห็นตลอดเส้นทาง:
                        -- จมลงที่ยืนเดิม → มุดแนวราบใต้ดิน → เลี้ยวขึ้นนิดเข้าจุดค้างใต้ตู้
                        setStand(char, true) -- ปิดตัว Humanoid ชั่วคราว ไม่ให้ดิ้นสู้กับการวาป
                        setCollide(char, false) -- ทะลุพื้น/ตู้ตามเส้นทาง ไม่ให้ฟิสิกส์ดีดตัวกลับกลางทาง
                        root.CFrame = sinkCF -- ลงใต้ดินทันที คนอื่นจะได้ไม่เห็นตอนค่อย ๆ จม
                        stopMotion(root)
                        RunService.Heartbeat:Wait()
                        extra.surface = false
                        local ok = root.Parent ~= nil
                        if ok then ok = moveTo(root, hum, underCF) end
                        if ok then ok = moveTo(root, hum, campCFn) end
                        if not ok then -- ตัวตายกลางทาง / ปิด TP กลางทาง = คืนสถานะเดิมแล้วหยุด
                                warping = false
                                Emote.stop()
                                if campStopHook then campStopHook() end
                                if (not TP_ON or warpCancel) and root.Parent then
                                        root.CFrame = origCF
                                        stopMotion(root)
                                end
                                setCollide(char, true)
                                setStand(char, false)
                                if hum then
                                        if savedWalk then hum.WalkSpeed = savedWalk end
                                        hum.AutoRotate = true
                                end
                                savedWalk = nil
                                return
                        end
                end
                warping = false
                extra.surface = false
                if hum then hum.AutoRotate = true end
                if CAMP_ON then -- ค้างล็อกใต้ตู้: ไม่โดนดึงกลับ และคนอื่นไม่เห็น
                        if floor.on then
                                -- มีแผ่นพื้น: ดึงพื้นมาใต้ตัวก่อน แล้วยืนบนแผ่นเหมือนพื้นจริง
                                setStand(char, false)
                                pcall(moveFloor, root)
                                startCamp(campCFn, outCF)
                                if tpLabel then
                                        tpLabel.Text = "ค้างใต้ตู้" .. name .. "แล้ว (ดึงพื้นใต้ตัว)"
                                                .. (headWarn and " [หัวอาจโผล่: ระยะกดจกสั้น]" or "")
                                end
                        else
                                setCollide(char, false) -- อยู่ใต้พื้น ปิดการชนไว้ ไม่ให้ฟิสิกส์ดันตัว
                                if SWIM_ON then setStand(char, false) end -- ใช้ตัวละครสถานะปกติ (ไม่ PlatformStand) ให้เกมให้ของได้ปกติ
                                startCamp(campCFn, outCF)
                                if tpLabel then
                                        tpLabel.Text = "ค้างใต้ตู้" .. name .. "แล้ว"
                                                .. (headWarn and " [หัวอาจโผล่: ระยะกดจกสั้น]" or "")
                                end
                        end
                else
                        setCollide(char, true)
                        setStand(char, false)
                        if hum and savedWalk then hum.WalkSpeed = savedWalk end
                        savedWalk = nil
                        if tpLabel then tpLabel.Text = "ถึงใต้ตู้" .. name .. "แล้ว (เปิด Auto จก แล้วมันกดเอง)" end
                        if SWIM_ON then
                                task.spawn(function()
                                        task.wait(0.3)
                                        local ok, msg = Emote.play()
                                        if tpLabel then tpLabel.Text = "ถึงใต้ตู้" .. name .. "แล้ว | " .. tostring(msg) end
                                end)
                        end
                end
        end)
end

-- กล่อง "วาป" อยู่ในแท็บ TP (ย้ายมาจากแท็บ Main)
local tpSec
if tpTab then
        tpSec = tpTab:Section("WARP - วาปจุดจก (จมใต้ดิน มุดไปใต้ตู้)")
end
local tpToggle
if tpSec then
        tpToggle = tpSec:Toggle({Name = "เปิดใช้ TP", Default = TP_ON, Desc = "ปิด = วาป/ค้างใต้ตู้หยุดทำงาน และเด้งออกจากจุดค้าง",
                Callback = function(v)
                        TP_ON = v
                        if not TP_ON then
                                if camping then stopCamp(true) end -- ปิด TP = เด้งออกจากจุดค้าง
                                uiMsg("ปิด TP แล้ว")
                        else
                                uiMsg("เปิด TP แล้ว")
                        end
                end})
end
local function flipTp()
        if tpToggle then tpToggle:Set(not TP_ON) end
end

-- ค้างใต้ตู้ + วาปกันแอนตี้ชีท เปิดตลอด ทำงานเบื้องหลัง (ไม่มีสวิตช์บน UI)
CAMP_ON, warpSafe = true, true

-- วาปจกปูน/จกสายไฟ พร้อมใช้ตลอด: จะวาปเมื่อกดรายการในแท็บ TP เท่านั้น
-- ค่าระยะ/ความเร็ว (ระยะใต้ตู้ 3, ลึกใต้ดิน 10, ความเร็ววาป 60, ปูนสูงสุด 12, ลึกสุดใต้ปูน 4) ทำงานเบื้องหลัง ซ่อนจาก UI
SWIM_ON = true
-- ===== รายการจุดจกปูน / จกสายไฟ: กดแล้ววาปไปจุดนั้น (ปูนที่อยู่บนตึกไม่ขึ้นรายการ) =====
if not ONLY_JOIN then
        local tracked = {} -- [part] = true  จุดจกทั้งหมดที่เห็นในแมพ
        local function trackPart(o)
                if isSpotPart(o) then tracked[o] = true end
        end
        table.insert(conns, workspace.DescendantAdded:Connect(trackPart))
        table.insert(conns, workspace.DescendantRemoving:Connect(function(o) tracked[o] = nil end))

        local function rescan() -- สแกนทั้งแมพเป็นช่วง ๆ ไม่ให้เฟรมกระตุก
                local n = 0
                for _, o in ipairs(workspace:GetDescendants()) do
                        if not running then return end
                        trackPart(o)
                        n = n + 1
                        if n % 4000 == 0 then task.wait() end
                end
        end
        task.spawn(rescan)

        -- Dropdown รายการจุดจก (ใช้แทนลิสต์เลื่อนเดิม): กดรายการ = วาปไปจุดนั้น
        local cementDd, wireDd
        local cementMap, wireMap = {}, {} -- [ข้อความในรายการ] = part จุดจก
        if tpTab then
                local listSec = tpTab:Section("LIST - จุดจก (กดรายการเพื่อวาป)")
                cementDd = listSec:Dropdown({Name = "จุดจกปูน (ไม่รวมบนตึก)", Options = {"กำลังสแกน..."},
                        Callback = function(v)
                                local p = cementMap[v]
                                if p then warpTo(false, p) end
                        end})
                wireDd = listSec:Dropdown({Name = "จุดจกสายไฟ", Options = {"กำลังสแกน..."},
                        Callback = function(v)
                                local p = wireMap[v]
                                if p then warpTo(true, p) end
                        end})
        end

        -- "busy" = พร้อมแล้วแต่ปุ่มหาย (มีคนกำลังจก), nil = ว่าง
        local function occupied(part)
                local readyAt = part:GetAttribute("SaimaiStealReadyAt")
                if (not readyAt or readyAt <= workspace:GetServerTimeNow())
                        and not part:FindFirstChildWhichIsA("ProximityPrompt") then
                        return "busy"
                end
        end

        local function refreshLists()
                local root = getRoot()
                local from = root and root.Position or workspace.CurrentCamera.CFrame.Position
                local now = workspace:GetServerTimeNow()
                local cement, wire = {}, {}
                for part in pairs(tracked) do
                        if part.Parent then
                                local isWire = spotAction(part) == "จกสายไฟ"
                                if isWire or not isHighSpot(part) then
                                        local dist = math.floor((part.Position - from).Magnitude)
                                        local readyAt = part:GetAttribute("SaimaiStealReadyAt")
                                        local left = readyAt and math.ceil(readyAt - now) or 0
                                        local text, color
                                        if left > 0 then
                                                text = string.format("%dm  คูลดาว %02d:%02d", dist, left // 60, left % 60)
                                                color = left < 40 and Color3.fromRGB(255, 255, 0) or Color3.fromRGB(255, 80, 80)
                                        else
                                                text = dist .. "m  พร้อมจก"
                                                color = Color3.fromRGB(80, 255, 80)
                                        end
                                        local who = occupied(part)
                                        if who then
                                                text = text:gsub("พร้อมจก", "") .. "  มีคนกำลังจก"
                                                color = Color3.fromRGB(255, 130, 0)
                                        end
                                        table.insert(isWire and wire or cement, {part = part, dist = dist, text = text, color = color})
                                end
                        end
                end
                -- จุดไกลที่แมพยังไม่โหลด แต่ ESP จำไว้ = แสดงในลิสต์ด้วย
                for _, spot in pairs(esp.spots) do
                        if not spot.part:IsDescendantOf(workspace) then
                                local dist = math.floor((spot.pos - from).Magnitude)
                                local left = spot.readyAt and math.ceil(spot.readyAt - now) or 0
                                local text = dist .. "m  " .. (left > 0 and string.format("คูลดาว %02d:%02d", left // 60, left % 60) or "ยังไม่รู้สถานะ") .. " (ไกล)"
                                table.insert(spot.action == "จกสายไฟ" and wire or cement, {part = spot.part, dist = dist, text = text, color = Color3.fromRGB(180, 180, 180)})
                        end
                end
                local function build(rows, label)
                        table.sort(rows, function(a, b) return a.dist < b.dist end)
                        for i = #rows, 41, -1 do rows[i] = nil end
                        for i, row in ipairs(rows) do row.text = label .. " #" .. i .. "  " .. row.text end
                        return rows
                end
                build(cement, "ปูน")
                build(wire, "สายไฟ")
                table.clear(cementMap)
                table.clear(wireMap)
                local cOpts, wOpts = {}, {}
                for i, row in ipairs(cement) do
                        cOpts[i] = row.text
                        cementMap[row.text] = row.part
                end
                for i, row in ipairs(wire) do
                        wOpts[i] = row.text
                        wireMap[row.text] = row.part
                end
                if #cOpts == 0 then cOpts[1] = "ไม่มีจุด (รอแมพโหลด)" end
                if #wOpts == 0 then wOpts[1] = "ไม่มีจุด (รอแมพโหลด)" end
                if cementDd then cementDd:SetOptions(cOpts) end
                if wireDd then wireDd:SetOptions(wOpts) end
        end

        -- ===== Auto TP: ไปจุดใกล้สุดที่คูลดาวเหลือต่ำกว่า 30 วิ แล้วอยู่จนได้ของ =====
        local AUTO_BEFORE = 30
        local autoTp = false
        local autoTpToggle
        if tpSec then
                autoTpToggle = tpSec:Toggle({Name = "Auto TP (คูลดาวเหลือต่ำกว่า 30 วิ)", Default = false,
                        Desc = "วาปไปจุดใกล้สุดที่ใกล้พร้อม แล้วรอจกจนได้ของ (เปิด Auto จกให้เอง)",
                        Callback = function(v)
                                autoTp = v
                                if autoTp then -- ต้องเปิด Auto จกด้วย ไม่งั้นไปถึงแล้วไม่จก
                                        if not enabled then flip() end
                                        if not scooping then flipScoop() end
                                end
                        end})
        end

        local current, gotItem, dialSeen, dialClosedAt, cooledAt, readySince = nil, false, false, nil, nil, nil
        local skipUntil = setmetatable({}, {__mode = "k"})

        -- ข้อความแจ้งได้ของ มุมขวาล่าง
        local function checkNotice(o)
                if not (current and camping and o.Parent and not o:IsDescendantOf(prismGui) and shown(o)) then return end
                local view = workspace.CurrentCamera.ViewportSize
                local at = o.AbsolutePosition + o.AbsoluteSize / 2
                if at.X < view.X * 0.6 or at.Y < view.Y * 0.45 then return end
                local msg = o.Text:gsub("<[^>]->", "")
                if msg:find("ได้รับไอเทม", 1, true) then gotItem = true end
        end
        table.insert(conns, pg.DescendantAdded:Connect(function(o)
                if autoTp and o:IsA("TextLabel") then
                        task.delay(0.15, checkNotice, o)
                        task.delay(0.6, checkNotice, o)
                end
        end))

        local function secondsLeft(part)
                local readyAt = part:GetAttribute("SaimaiStealReadyAt")
                return readyAt and (readyAt - workspace:GetServerTimeNow()) or 0
        end

        -- แบนเนอร์ "จกสายไฟได้อีกใน 01:35" = ตัวเรายังจกชนิดนั้นไม่ได้
        local blockedUntil = {}
        local function readPersonal()
                for _, o in ipairs(pg:GetDescendants()) do
                        if o:IsA("TextLabel") and o.Text:find("ได้อีกใน", 1, true) and not o:IsDescendantOf(prismGui) and shown(o) then
                                local msg = o.Text:gsub("<[^>]->", "")
                                local m, sec = msg:match("(%d+):(%d%d)")
                                if not m then
                                        for _, d in ipairs(o.Parent:GetDescendants()) do
                                                if d:IsA("TextLabel") then m, sec = d.Text:match("(%d+):(%d%d)") end
                                                if m then break end
                                        end
                                end
                                if m then
                                        local kind = msg:find("สายไฟ", 1, true) and "wire" or msg:find("ปูน", 1, true) and "cement"
                                        if kind then blockedUntil[kind] = os.clock() + tonumber(m) * 60 + tonumber(sec) end
                                end
                        end
                end
        end
        local function blocked(part)
                local kind = spotAction(part) == "จกสายไฟ" and "wire" or "cement"
                return (blockedUntil[kind] or 0) - os.clock() > AUTO_BEFORE
        end

        local collectingAt, busySince = 0, nil
        local function collecting() -- วงกลมรับของ มีข้อความ "กำลังจก..." ใต้วง
                for _, o in ipairs(pg:GetDescendants()) do
                        if o:IsA("TextLabel") and o.Text:gsub("<[^>]->", ""):match("^%s*กำลังจก")
                                and not o:IsDescendantOf(prismGui) and shown(o) then
                                return true
                        end
                end
                return false
        end

        local function finished() -- true = จุดนี้จบแล้ว ไปจุดต่อไปได้
                local now = os.clock()
                if dialOpen() then
                        dialSeen, dialClosedAt, readySince = true, nil, nil
                        return false
                end
                if dialSeen and not dialClosedAt then dialClosedAt = now end
                if collecting() then collectingAt = now end
                -- รอวงกลมหมุนครบจนหาย (และเผื่อช่วงที่วงกลมยังไม่ทันขึ้นหลังจบมินิเกม)
                if now - collectingAt < 1 or (dialClosedAt and now - dialClosedAt < 1.5) then return false end
                if gotItem or blocked(current) then return true end
                if not current:IsDescendantOf(workspace) then return true end
                local left = secondsLeft(current)
                if left > AUTO_BEFORE then -- คูลดาวเริ่มใหม่ = มีคนได้ของไปแล้ว (รอเผื่อข้อความ 3 วิ)
                        cooledAt = cooledAt or now
                        return now - cooledAt > 3 and (not dialClosedAt or now - dialClosedAt > 3)
                end
                cooledAt = nil
                if not dialSeen and occupied(current) == "busy" then -- คนอื่นกำลังจกจุดนี้
                        busySince = busySince or now
                        if now - busySince >= 0.5 then return true end
                else
                        busySince = nil
                end
                if left <= 0 then -- พร้อมแล้วแต่มินิเกมไม่ขึ้นนานเกิน 45 วิ = ข้ามจุดนี้
                        readySince = readySince or now
                        return now - readySince > 45
                end
                return false
        end

        local function nearest(from)
                local best, bestDist
                for part in pairs(tracked) do
                        if part.Parent and part:IsDescendantOf(workspace) and os.clock() >= (skipUntil[part] or 0)
                                and secondsLeft(part) < AUTO_BEFORE and not blocked(part)
                                and not occupied(part) then
                                local dist = (part.Position - from).Magnitude
                                if (not bestDist or dist < bestDist) and (spotAction(part) == "จกสายไฟ" or not isHighSpot(part)) then
                                        best, bestDist = part, dist
                                end
                        end
                end
                return best
        end

        local function autoStep()
                if warping then return end
                readPersonal()
                if camping and campSpot then
                        if current ~= campSpot then -- เพิ่งถึงจุดใหม่ (ออโต้ หรือกดจากรายการ)
                                current, gotItem, dialSeen, dialClosedAt, cooledAt, readySince = campSpot, false, false, nil, nil, nil
                                busySince = nil
                        end
                        if not finished() then return end -- อยู่จุดเดิมจนได้ของ แม้จุดอื่นใกล้พร้อมแล้ว
                        skipUntil[current] = os.clock() + 20
                end
                local root = getRoot()
                local part = root and nearest(root.Position)
                if part then
                        current = nil
                        warpTo(spotAction(part) == "จกสายไฟ", part)
                end
        end

        extra.getAutoTp = function() return autoTp end
        extra.setAutoTp = function(on)
                if on ~= autoTp then
                        autoTp = on
                        if autoTpToggle then autoTpToggle:Set(on, true) end
                end
        end

        task.spawn(function()
                while running do
                        if autoTp and TP_ON then
                                local ok, err = pcall(autoStep)
                                if not ok then warn("[Saimai] Auto TP:", err) end
                        end
                        task.wait(0.5)
                end
        end)

        task.spawn(function()
                local lastScan = os.clock()
                while running do
                        if UI.Visible then
                                if os.clock() - lastScan > 20 then
                                        lastScan = os.clock()
                                        task.spawn(rescan)
                                end
                                local ok, err = pcall(refreshLists)
                                if not ok then warn("[Saimai TP list]", err) end
                        end
                        task.wait(1)
                end
        end)
end

-- ===== ตอน TP (กำลังวาป/ค้างอยู่) ห้ามเดิน กระโดด ต่อย ใช้ของ =====
-- ออกจากจุดค้าง = เอาติ๊ก "เปิดใช้ TP" ออก
task.spawn(function()
        local CAS = game:GetService("ContextActionService")
        local controls
        pcall(function()
                local module = Players.LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule", 5)
                controls = require(module):GetControls()
        end)
        local locked = false
        local function setLock(on)
                locked = on
                pcall(function()
                        if controls then if on then controls:Disable() else controls:Enable() end end
                end)
                if on then
                        -- กลืนคลิก/ปุ่มเดิน (ไม่แตะ E กับ Space ที่มินิเกมใช้ และปุ่มบนหน้าต่างยังกดได้)
                        CAS:BindActionAtPriority("SaimaiLock", function() return Enum.ContextActionResult.Sink end, false, 10000,
                                Enum.UserInputType.MouseButton1, Enum.KeyCode.ButtonR2,
                                Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D,
                                Enum.KeyCode.Up, Enum.KeyCode.Down, Enum.KeyCode.Left, Enum.KeyCode.Right)
                else
                        CAS:UnbindAction("SaimaiLock")
                end
        end
        while running do
                local want = warping or camping
                if want ~= locked then setLock(want) end
                if locked then
                        pcall(function()
                                if controls then controls:Disable() end -- เผื่อเกมเปิดคืน
                                local char = Players.LocalPlayer.Character
                                local hum = char and char:FindFirstChildOfClass("Humanoid")
                                if hum and not extra.eating then hum:UnequipTools() end -- ไม่ถืออาวุธ/ของ
                        end)
                end
                task.wait(0.1)
        end
        if locked then setLock(false) end
end)

-- ===== สวิตช์ดึงพื้น (ตัวแผ่นพื้นอยู่ในส่วนค้างใต้ตู้ด้านบน) =====
local floorToggle
if tpSec then
        floorToggle = tpSec:Toggle({Name = "ดึงพื้นมาไว้ใต้ตัว", Default = floor.on, Count = false,
                Desc = "ตอนค้างใต้ตู้ วางแผ่นพื้นใต้เท้า ยืนนิ่งเหมือนพื้นปกติ",
                Callback = function(v)
                        if ONLY_JOIN then return end
                        floor.on = v
                        local root = getRoot()
                        if not floor.on then
                                dropFloor()
                                if camping and root then setCollide(root.Parent, false) end -- กลับไปใช้การจมตัวเป็นจังหวะ
                        elseif camping and root then
                                moveFloor(root) -- เปิดตอนค้างอยู่ = ดึงพื้นมาใต้ตัวแล้วยืนนิ่งทันที
                        end
                end})
end

-- (การเก็บแผ่นพื้นตอนปิดสคริปต์ อยู่ใน unload แล้ว)

local reserved = {[Enum.KeyCode.End] = true,
        [Enum.KeyCode.Space] = true, [Enum.KeyCode.E] = true}

-- ปุ่มลัดแต่ละฟังก์ชันย้ายไปตั้ง/กดผ่านแท็บ KEYBINDS แล้ว (จับการกดโดย Prism)
-- เหลือแค่ปุ่ม End = ปิดสคริปต์ทั้งตัว
table.insert(conns, UIS.InputBegan:Connect(function(input)
        if UIS:GetFocusedTextBox() then return end -- กำลังพิมพ์แชทอยู่
        if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
        if input.KeyCode == Enum.KeyCode.End then unload() return end
        local code = input.KeyCode
        task.defer(function() -- รอให้ Changed ของช่องตั้งปุ่มทำงานก่อน กันตั้งปุ่มแล้วสลับฟังก์ชันทันที
        	if not running or os.clock() - lastBound < 0.25 then return end
        	for _, b in ipairs(binds) do
        		if keys[b.id] == code and b.run then b.run() break end
        	end
        end)
end))

-- ===== เช็กตำรวจ + Auto กินอาหาร =====
do
        local LOBBY_ID = 94073499984480 -- แมพลงเซิฟ: สคริปต์จะเลือกห้องที่มีตำรวจ 2+ ให้เอง
        local MIN_POLICE = 2
        local TeleportService = game:GetService("TeleportService")
        local eatAt = 50 -- หิวเหลือเท่านี้หรือต่ำกว่าถึงกิน
        extra.rejoin, extra.eat = false, false

        local copToggle, eatToggle, eatSlider
        if tpSec then
                copToggle = tpSec:Toggle({Name = "ตำรวจต่ำกว่า 2 = rejoin", Default = false, Count = false,
                        Desc = "เช็กทุก 5 วิ ถ้าตำรวจในเซิฟน้อยกว่า 2 = ออกไปหน้าลงเซิฟ",
                        Callback = function(v) extra.apply(v, extra.eat) end})
        end
        if not ONLY_JOIN then
                local foodSec = mainTab:Section("FOOD - อาหาร")
                eatToggle = foodSec:Toggle({Name = "Auto กินอาหาร", Default = false, Count = false,
                        Desc = "หิวต่ำกว่าค่าที่ตั้งด้านล่าง = กินข้าวกล่องอัตโนมัติ",
                        Callback = function(v) extra.apply(extra.rejoin, v) end})
                eatSlider = foodSec:Slider({Name = "กินเมื่อหิวเหลือ", Min = 1, Max = 99, Step = 1, Default = eatAt, Suffix = "%",
                        Callback = function(v) extra.apply(extra.rejoin, extra.eat, v) end})
        end

        function extra.apply(rejoin, eat, at)
                extra.rejoin, extra.eat = rejoin and not ONLY_JOIN, eat and not ONLY_JOIN
                eatAt = math.clamp(math.floor(tonumber(at) or eatAt), 1, 99)
                if copToggle then copToggle:Set(extra.rejoin, true) end
                if eatToggle then eatToggle:Set(extra.eat, true) end
                if eatSlider then eatSlider:Set(eatAt, true) end
        end
        function extra.eatAt() return eatAt end

        local function clean(o)
                if not (o:IsA("TextLabel") or o:IsA("TextButton")) then return "" end
                return (o.Text:gsub("<[^>]->", ""):gsub("%s+", ""))
        end

        -- ค่าความหิว = ตัวเลขใต้ไอคอนช้อนส้อม มุมซ้ายล่าง
        local function hunger()
                local view = workspace.CurrentCamera.ViewportSize
                local best, bestY
                for _, o in ipairs(pg:GetDescendants()) do
                        local t = clean(o)
                        if t:match("^%d+%%?$") and not o:IsDescendantOf(prismGui) and shown(o) then
                                local c = o.AbsolutePosition + o.AbsoluteSize / 2
                                if c.X > view.X * 0.17 and c.X < view.X * 0.27 and c.Y > view.Y * 0.85 and (not bestY or c.Y > bestY) then
                                        best, bestY = tonumber(t:match("%d+")), c.Y
                                end
                        end
                end
                return best
        end

        -- คืน true ถ้าเกมรับคำสั่งกิน (ข้าวกล่อง Saimai ใช้เวลากิน 10 วินาที)
        local function eat()
                local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("RainbowRemotes")
                local remote = remotes and remotes:FindFirstChild("UseSkinItem")
                if not remote then return false, "ไม่เจอ UseSkinItem" end
                local result = remote:InvokeServer("Food")
                if type(result) ~= "table" then return false, "เกมไม่ตอบกลับ" end
                return result.ok == true, result.msg
        end

        task.spawn(function()
                while running do
                        if extra.eat and not dialOpen() then
                                local value = hunger()
                                if value and value <= eatAt then
                                        extra.eating = true
                                        local ran, ok, msg = pcall(eat)
                                        if ran and ok then
                                                task.wait(11) -- รอกินเสร็จ
                                        else
                                                warn("[Saimai] กินอาหาร:", ran and msg or ok)
                                        end
                                        extra.eating = false
                                        task.wait(ran and ok and 5 or 15)
                                end
                        end
                        task.wait(3)
                end
        end)

        task.spawn(function()
                task.wait(20) -- รอข้อมูลเซิฟโหลดก่อน
                while running do
                        if extra.rejoin and extra.police and not dialOpen() then
                                local n = extra.police()
                                if not n then
                                        uiMsg("ยังอ่านจำนวนตำรวจไม่ได้ เปิดเมนูเกม 1 ครั้ง")
                                elseif n < MIN_POLICE then
                                        uiMsg("ตำรวจ " .. n .. " คน กำลัง rejoin...")
                                        local ok, err = pcall(function() TeleportService:Teleport(LOBBY_ID, Players.LocalPlayer) end)
                                        if not ok then uiMsg("rejoin ไม่สำเร็จ: " .. tostring(err)) end
                                        task.wait(20)
                                else
                                        uiMsg("ตำรวจ " .. n .. " คน")
                                end
                        end
                        task.wait(5)
                end
        end)
end

-- ===== แท็บ CONFIG + KEYBINDS: คอนฟิก และปุ่มลัด =====
if cfgTab then
do
        local Http = game:GetService("HttpService")
        local ROOT, CFG = "saimai", "saimai/configs"
        local function ensure(folder) -- สร้างโฟลเดอร์เฉพาะตอนกดเซฟ
                for _, f in ipairs({ROOT, folder}) do
                        if not isfolder(f) then makefolder(f) end
                end
        end
        local function path(folder, name)
                name = name and name:gsub([==[[/\\:%*%?"<>|%.]]==], "")
                assert(name and name ~= "", "ใส่ชื่อหรือเลือกไฟล์ก่อน")
                return folder .. "/" .. name .. ".json", name
        end

        local cfgSec = cfgTab:Section("CONFIG - บันทึก/โหลดค่าที่ตั้งไว้")

        -- รายชื่อไฟล์คอนฟิกในโฟลเดอร์ saimai/configs (เลือกใน Dropdown แล้วกดปุ่มด้านล่าง)
        local cfgDd = cfgSec:Dropdown({Name = "ไฟล์คอนฟิก", Options = {"-"}, Callback = function() end})
        local function refreshCfg(pick)
                local names = {}
                for _, p in ipairs(isfolder(CFG) and listfiles(CFG) or {}) do
                        local n = p:match("([^/\\]+)%.json$")
                        if n then table.insert(names, n) end
                end
                table.sort(names)
                cfgDd:SetOptions(#names > 0 and names or {"-"})
                if pick and table.find(names, pick) then cfgDd:Set(pick, true) end
        end
        local function picked()
                local v = cfgDd:Get()
                return v ~= "-" and v or nil
        end

        local saveConfig, loadConfig -- กำหนดด้านล่าง (ปุ่มด้านบนเรียกตอนกด)

        local function cfgButton(name, desc, run)
                cfgSec:Button({Name = name, Desc = desc, Callback = function()
                        local ok, err = pcall(run)
                        if not ok then
                                warn("[Saimai]", err)
                                uiMsg(tostring(err))
                                pcall(function() UI:Notify({Title = "SAIMAI", Text = tostring(err), Duration = 4}) end)
                        end
                end})
        end

        cfgButton("Create config", "สร้างไฟล์ใหม่ ตั้งชื่ออัตโนมัติตามเวลา (Prism ไม่มีช่องพิมพ์ชื่อ)", function()
                local name = "cfg-" .. os.date("%Y%m%d-%H%M%S")
                local file = path(CFG, name)
                assert(not isfile(file), "มีชื่อนี้แล้ว ใช้ Overwrite")
                saveConfig(name)
                refreshCfg(name)
                uiMsg("สร้างคอนฟิกแล้ว: " .. name)
        end)
        cfgButton("Load config", "โหลดค่าจากไฟล์ที่เลือกในรายการ", function() loadConfig(picked()) end)
        cfgButton("Overwrite config", "เซฟทับไฟล์ที่เลือกในรายการ", function() saveConfig(picked()) end)
        cfgButton("Refresh list", "อ่านรายชื่อไฟล์ใหม่", function() refreshCfg(picked()) end)
        cfgButton("Delete", "ลบไฟล์ที่เลือกในรายการ", function()
                delfile((path(CFG, picked())))
                refreshCfg()
        end)

        -- ===== ปุ่มลัดแต่ละฟังก์ชัน: กดช่องขวาเพื่อจับปุ่มใหม่, Backspace = ล้าง =====
        local keybindSec = (ONLY_JOIN and noUI() or UI:Tab("KEYBINDS")):Section("KEYBINDS - ปุ่มลัด (กดช่องขวาเพื่อตั้ง)")
        for _, b in ipairs(binds) do
                local hideBind = (NO_JOIN and b.id == "join")
                        or (ONLY_JOIN and b.id == "esp")
                if not hideBind then
                        bindApis[b.id] = keybindSec:Keybind({
                                Name = b.name,
                                Default = keys[b.id] or Enum.KeyCode.Unknown,
                                Changed = function(newKey)
                                	if loadingKeys then return end -- ค่าที่สคริปต์เซ็ตเองตอนโหลด ไม่นับ
                                	if newKey == Enum.KeyCode.Unknown then keys[b.id] = nil return end
                                        if reserved[newKey] then -- End/Space/E สงวนไว้
                                                pcall(function() bindApis[b.id]:Set(keys[b.id] or Enum.KeyCode.Unknown) end)
                                                UI:Notify({Title = "KEYBIND", Text = "ปุ่ม " .. newKey.Name .. " สงวนไว้ ใช้ปุ่มอื่น", Duration = 3})
                                                return
                                        end
                                        if newKey == Enum.KeyCode.Backspace then -- ล้างปุ่ม กลับเป็นยังไม่ตั้ง
                                                keys[b.id] = nil
                                                pcall(function() bindApis[b.id]:Set(Enum.KeyCode.Unknown) end)
                                                return
                                        end
                                        for id, used in pairs(keys) do -- ปุ่มเดียวใช้ได้ฟังก์ชันเดียว
                                                if used == newKey then
                                                        keys[id] = nil
                                                        if bindApis[id] then pcall(function() bindApis[id]:Set(Enum.KeyCode.Unknown) end) end
                                                end
                                        end
                                        keys[b.id] = newKey
                                        lastBound = os.clock()
                                        UI:Notify({Title = "KEYBIND", Text = b.name .. " → " .. newKey.Name, Duration = 2})
                                end,
                                Callback = function() end, -- จับการกดเองใน UIS.InputBegan (กันทำงานซ้อน 2 รอบ)
                        })
                end
        end

        cfgButton("Unload (End)", "ปิดสคริปต์ทั้งหมด (เหมือนกดปุ่ม End)", unload)

        -- ===== เซฟ/โหลดคอนฟิก =====
        function saveConfig(name)
                local file = path(CFG, name)
                local data = {police = autoPolice, rooms = roomList(), space = enabled, scoop = scooping, join = joining,
                        keys = {},
                        extra = {rejoin = extra.rejoin, eat = extra.eat, eatAt = extra.eatAt(), autotp = extra.getAutoTp and extra.getAutoTp()},
                        esp = {on = esp.on, name = esp.name, dist = esp.dist, cd = esp.cd, range = esp.range},
                        warp = {speed = WARP_SPEED, safe = warpSafe, sink = SINK_DEPTH, hold = HOLD_DEPTH, camp = CAMP_ON, maxh = MAX_SPOT_HEIGHT, on = TP_ON, maxdepth = MAX_CAMP_DEPTH, swim = SWIM_ON, floor = floor.on}}
                for id, key in pairs(keys) do data.keys[id] = key.Name end
                ensure(CFG)
                writefile(file, Http:JSONEncode(data))
        end
        function loadConfig(name)
                local d = Http:JSONDecode(readfile((path(CFG, name))))
                -- โหลดปุ่มลัดก่อนอย่างอื่น ถ้าค่าอื่น error ปุ่มจะยังมา
                table.clear(keys)
                for id, n in pairs(d.keys or {}) do
                	pcall(function()
                		if n ~= "Unknown" then keys[id] = Enum.KeyCode[n] end
                	end)
                end
                loadingKeys = true
                for id, api in pairs(bindApis) do -- เซ็ตช่องปุ่มลัดบน UI ให้ตรงกับที่โหลด
                	local ok, err = pcall(function() api:Set(keys[id] or Enum.KeyCode.Unknown, true) end)
                	if not ok then warn("[Saimai] ตั้งปุ่ม " .. id .. ":", err) end
                end
                loadingKeys = false
                table.clear(rooms)
                for _, n in ipairs(d.rooms or {d.room}) do rooms[n] = true end
                autoPolice = not NO_JOIN and d.police ~= false
                if policeToggle then policeToggle:Set(autoPolice, true) end
                showJoin()
                if d.space ~= nil and d.space ~= enabled then flip() end
                if d.scoop ~= nil and d.scoop ~= scooping then flipScoop() end
                if d.join ~= nil and d.join ~= joining then flipJoin() end
                if d.esp then -- config เก่าที่ไม่มี ESP จะไม่เปลี่ยนค่า ESP
                        for _, field in ipairs({"on", "name", "dist", "cd"}) do esp[field] = not ONLY_JOIN and d.esp[field] == true end
                        esp.setRange(tonumber(d.esp.range) or esp.range)
                end
                if d.warp then -- config เก่าที่ไม่มีค่าวาป = ใช้ค่าปัจจุบันต่อ
                        WARP_SPEED = math.clamp(math.floor(tonumber(d.warp.speed) or WARP_SPEED), 10, 300)
                        SINK_DEPTH = math.floor(math.clamp(tonumber(d.warp.sink) or SINK_DEPTH, 3, 200))
                        HOLD_DEPTH = math.clamp(tonumber(d.warp.hold) or HOLD_DEPTH, 1, 30)
                        MAX_SPOT_HEIGHT = math.floor(math.clamp(tonumber(d.warp.maxh) or MAX_SPOT_HEIGHT), 3, 500)
                        MAX_CAMP_DEPTH = math.floor(math.clamp(tonumber(d.warp.maxdepth) or MAX_CAMP_DEPTH), 2, 30)
                        SWIM_ON = d.warp.swim ~= false
                        if d.warp.on ~= nil and (d.warp.on ~= false) ~= TP_ON then flipTp() end
                        floor.on = not ONLY_JOIN and d.warp.floor ~= false
                        if floorToggle then floorToggle:Set(floor.on, true) end
                        if not floor.on then dropFloor() end
                end
                if d.extra then
                        extra.apply(d.extra.rejoin == true, d.extra.eat == true, d.extra.eatAt)
                        if extra.setAutoTp then extra.setAutoTp(d.extra.autotp == true) end
                end
                showJoin()
        end

        -- ===== Auto load: โหลด config ที่ตั้งไว้ทุกครั้งที่รัน =====
        local AUTO = ROOT .. "/autoload.txt"
        local function autoName()
                return isfile and isfile(AUTO) and readfile(AUTO) or nil
        end
        cfgButton("Set auto load", "ตั้งไฟล์ที่เลือกเป็นคอนฟิกที่โหลดอัตโนมัติทุกครั้ง", function()
                local file, name = path(CFG, picked())
                assert(isfile(file), "ไม่เจอ config นี้")
                ensure(CFG)
                writefile(AUTO, name)
                uiMsg("Auto load: " .. name)
        end)
        cfgButton("Clear auto load", "ยกเลิกโหลดคอนฟิกอัตโนมัติ", function()
                if autoName() then delfile(AUTO) end
                uiMsg("Auto load: -")
        end)

        pcall(function() refreshCfg() end)
        local okAuto, errAuto = pcall(function()
                local name = autoName()
                if name then
                        loadConfig(name)
                        refreshCfg(name)
                end
        end)
        if not okAuto then warn("[Saimai] auto load:", errAuto) end

        -- ===== อ่านจำนวนตำรวจจากการ์ด "ตำรวจ" ใน SAIMAI MENU (แมพ 92008398898600) =====
        local policeValue, lastSearch = nil, 0 -- ป้ายตัวเลขของการ์ดตำรวจ
        local function text(o) -- ข้อความล้วน ตัดแท็กสีและช่องว่างออก
                if not o:IsA("TextLabel") and not o:IsA("TextButton") then return "" end
                return (o.Text:gsub("<[^>]->", ""):match("^%s*(.-)%s*$"))
        end
        local function findPoliceValue()
                for _, o in ipairs(pg:GetDescendants()) do
                        if text(o) == "ตำรวจ" and not o:IsDescendantOf(prismGui) then
                                local card = o.Parent
                                for _ = 1, 3 do -- ไล่ขึ้นหากรอบการ์ดที่มีตัวเลข
                                        if not card or card == pg then break end
                                        local numbers, other = {}, false
                                        for _, d in ipairs(card:GetDescendants()) do
                                                local t = text(d)
                                                if t == "หมอ" or t == "สภา" then other = true end
                                                if t:match("^%d+$") then table.insert(numbers, d) end
                                        end
                                        if other then break end -- เลยขอบการ์ดตำรวจแล้ว
                                        if #numbers == 1 then return numbers[1] end
                                        card = card.Parent
                                end
                        end
                end
        end
        local lastCount = nil
        local function policeCount() -- คืน nil ถ้ายังไม่เคยเจอการ์ด
                if not (policeValue and policeValue:IsDescendantOf(pg)) and os.clock() - lastSearch >= 2 then
                        lastSearch = os.clock() -- ค้นใหม่ทุก 2 วิ ไม่ให้กิน FPS
                        policeValue = findPoliceValue()
                end
                if policeValue and policeValue:IsDescendantOf(pg) then
                        lastCount = tonumber(text(policeValue)) or lastCount
                end
                return lastCount
        end
        extra.police = policeCount
end
end
-- แมพลงเซิฟ: เปิด Auto ลงเซิฟให้ทันทีตอนรัน
if ONLY_JOIN and not joining then flipJoin() end

-- ===== ปุ่มลอย 2K + เมาส์ออกเฉพาะตอนเปิดเมนู =====
do
	local NAME = "SaimaiMouse"
	local BALL_SCALE = 0.45 -- ขนาดปุ่มลอย (1 = เท่าเดิม, ยิ่งน้อยยิ่งเล็ก)
	local ball = nil
	local modals = {} -- ปุ่ม Modal / แผ่นใสของ Prism ที่ปิดไว้ชั่วคราว
	local closed = false -- true = ผู้ใช้ปิดปุ่มลอยไว้

	local function showBall(on)
		closed = not on
		if ball then ball.Visible = on end
	end
	local ballToggle = cfgTab:Section("ปุ่มลอย 2K"):Toggle({Name = "แสดงปุ่มลอย 2K", Default = true, Count = false,
		Desc = "เปิด/ปิดปุ่มกลม 2K บนหน้าจอ",
		Callback = showBall})

	local function screenSize()
		return prismGui.AbsoluteSize
	end
	local function fullScreen(o)
		local size, screen = o.AbsoluteSize, screenSize()
		return size.X >= screen.X * 0.9 and size.Y >= screen.Y * 0.9
	end
	local function visible(o)
		while o and o ~= prismGui do
			if o:IsA("GuiObject") and not o.Visible then return false end
			if o:IsA("CanvasGroup") and o.GroupTransparency > 0.9 then return false end
			o = o.Parent
		end
		return prismGui.Enabled
	end

	-- หาปุ่มลอย: ป้าย "2K" แล้วไล่ขึ้นไปหากรอบนอกสุดของปุ่ม
	local function findBall()
		for _, o in ipairs(prismGui:GetDescendants()) do
			if (o:IsA("TextLabel") or o:IsA("TextButton")) and o.Text:gsub("<[^>]->", ""):match("^%s*2K%s*$") then
				local top = o
				while top.Parent and top.Parent:IsA("GuiObject")
					and top.Parent.AbsoluteSize.X <= 130 and top.Parent.AbsoluteSize.Y <= 130 do
					top = top.Parent
				end
				local p = top.Parent
				-- โลโก้ที่อยู่ในหน้าต่างไม่นับ เอาเฉพาะปุ่มที่ลอยบนจอ
				if p == prismGui or (p and p:IsA("GuiObject") and fullScreen(p)) then return top end
			end
		end
	end

	local function setupBall(target)
		local scale = target:FindFirstChildOfClass("UIScale") or Instance.new("UIScale")
		scale.Scale = BALL_SCALE
		scale.Parent = target
		table.insert(conns, scale:GetPropertyChangedSignal("Scale"):Connect(function()
			if scale.Scale ~= BALL_SCALE then scale.Scale = BALL_SCALE end
		end))

		table.insert(conns, target:GetPropertyChangedSignal("Visible"):Connect(function()
			if closed and target.Visible then target.Visible = false end -- กันไลบรารีเปิดกลับมา
		end))
		if closed then target.Visible = false end -- ปิดสวิตช์ไว้ก่อนหาปุ่มเจอ
	end

	-- หน้าต่างใหญ่ยังแสดงอยู่จริงไหม (ไม่พึ่ง UI.Visible อย่างเดียว)
	local function windowShown()
		for _, o in ipairs(prismGui:GetDescendants()) do
			if (o:IsA("Frame") or o:IsA("CanvasGroup") or o:IsA("ImageLabel"))
				and o.AbsoluteSize.X > 300 and o.AbsoluteSize.Y > 200
				and not fullScreen(o) and visible(o)
				and (o:IsA("CanvasGroup") or o.BackgroundTransparency < 0.9) then
				return true
			end
		end
		return false
	end

	-- ปุ่ม Modal ของไลบรารีจะปลดล็อกเมาส์ค้างจนหันจอไม่ได้ = ปิดทิ้งตลอด
	local function dropModal()
		for _, o in ipairs(prismGui:GetDescendants()) do
			if o:IsA("GuiButton") and o.Modal then o.Modal = false end
		end
	end
	-- เมนูปิด = ซ่อนแผ่นใสเต็มจอที่อาจค้างบังการลากกล้อง / เมนูเปิด = คืนค่าเดิม
	local function release()
		for _, o in ipairs(prismGui:GetDescendants()) do
			if o:IsA("GuiObject") and o.Visible and (o:IsA("GuiButton") or o.Active)
				and o.BackgroundTransparency >= 0.95 and fullScreen(o)
				and not (ball and ball:IsDescendantOf(o)) then
				o.Visible = false
				table.insert(modals, {o, "Visible"})
			end
		end
	end
	local function giveBack()
		for _, item in ipairs(modals) do
			pcall(function() item[1][item[2]] = true end)
		end
		table.clear(modals)
	end

	-- ดูจากปุ่มแท็บ MAIN: มองเห็นอยู่บนจอ = เมนูเปิด
	local tabLabel
	local function onScreen(o)
		local pos, size, screen = o.AbsolutePosition, o.AbsoluteSize, screenSize()
		if size.X < 5 or size.Y < 5 or o.TextTransparency > 0.9 or not visible(o) then return false end
		if pos.X + size.X <= 0 or pos.Y + size.Y <= -60 or pos.X >= screen.X or pos.Y >= screen.Y then return false end
		local p = o.Parent
		while p and p ~= prismGui do -- หน้าต่างถูกหุบจนเหลือนิดเดียว = ปิด
			if p:IsA("GuiObject") and p.ClipsDescendants and (p.AbsoluteSize.X < 50 or p.AbsoluteSize.Y < 20) then
				return false
			end
			p = p.Parent
		end
		return true
	end
	local function menuOpen()
		if UI.Visible == false or not prismGui.Enabled then return false end
		if not (tabLabel and tabLabel:IsDescendantOf(prismGui)) then
			tabLabel = nil
			for _, o in ipairs(prismGui:GetDescendants()) do
				if (o:IsA("TextLabel") or o:IsA("TextButton")) and o.Text:upper():match("^%s*MAIN%s*$") then
					tabLabel = o
					break
				end
			end
		end
		if tabLabel then return onScreen(tabLabel) end
		return windowShown()
	end

	-- ===== เปิดเมนู = กด Alt ค้างไว้ / ปิดเมนู = ปล่อย Alt =====
	local isOpen, altHeld = false, false
	local function syncMouse(open)
		if open then
			-- กดครั้งแรก และกดซ้ำถ้า Alt หลุด (เช่น สลับหน้าต่าง หรือผู้เล่นกดแล้วปล่อยเอง)
			if not altHeld or not UIS:IsKeyDown(Enum.KeyCode.LeftAlt) then
				altHeld = true
				VIM:SendKeyEvent(true, Enum.KeyCode.LeftAlt, false, game)
			end
		elseif altHeld then
			altHeld = false
			VIM:SendKeyEvent(false, Enum.KeyCode.LeftAlt, false, game)
		end
	end

	task.spawn(function()
		while running do
			if not ball then
				ball = findBall()
				if ball then setupBall(ball) end
			end
			dropModal()
			isOpen = menuOpen()
			syncMouse(isOpen)
			if isOpen then giveBack() else release() end
			-- เกมไม่ได้ใช้ Scriptable ตั้งแต่แรก แต่ตอนปิดเมนูยังค้างอยู่ = คืนโหมดเดิม
			local cam = workspace.CurrentCamera
			if not isOpen and not (warping or camping) and env.SaimaiCamStart ~= Enum.CameraType.Scriptable
				and cam.CameraType == Enum.CameraType.Scriptable then
				cam.CameraType = env.SaimaiCamStart
			end
			task.wait(0.1)
		end
		syncMouse(false) -- ปิดสคริปต์ตอนเมนูเปิดอยู่ = คืนเมาส์
	end)
end

-- แท็บ SETTINGS ของ Prism: ธีม/ขนาดจอ/ปุ่มเปิด-ปิดเมนู/ทำลายสคริปต์
if not ONLY_JOIN then UI:AddSettingsTab() end

-- เปิดหน้าต่าง UI ครั้งแรก (กด RightControl เพื่อเปิด/ปิด เปลี่ยนปุ่มได้ในแท็บ SETTINGS)
UI:Toggle(true)
pcall(function()
        UI:Notify({Title = "SAIMAI", Text = "โหลดแล้ว | กด RightCtrl เปิด/ปิดเมนู (เปลี่ยนได้ในแท็บ SETTINGS)", Duration = 5})
end)
print("[Saimai] สร้าง UI (Prism) แล้ว")
