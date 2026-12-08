-- VODKA HUB v9 : + MAG DUMP (แตะยิงทีเดียว = ปืนรัวต่อเองจนกระสุนหมดคลิป / จับค่ากระสุนจริง + รองรับปืนกึ่งอัตโนมัติ) | Cyber Grid UI + No Recoil (4 ชั้น) + แก้กระสุนเลยหัว (Prediction ใช้ความเร็วกระสุนจริงจาก Config ของเกม + แยกปุ่ม Bullet Drop + จำกัดการชดเชยไม่ให้พุ่งเกินหัว) + แก้กระตุกเป็นช่วง (getgc สแกนเป็นชุดข้ามเฟรม + ตัดรอบสแกนซ้ำทุก 12 วิ) + Infinite Stamina + Auto Shoot + Wall Check + Spin Bot | [v10] + No Spread (ปุ่มแยก: เคลียร์ค่ากระจายของปืนทุกเฟรม แม้ปิด No Recoil) + Rapid Fire (ยิงรัวต่อเนื่อง ~20 นัด/วิ + Aim Required: เล็งมีเป้าใน FOV ที่มองเห็นจริงถึงยิงรัว) | [v11] แก้กระตุก: รันซ้ำปิดตัวเก่าอัตโนมัติ (getgenv) + ESP สร้างตอนเปิดใช้เท่านั้น + สแกน getgc คายเฟรมทุกชุด + ตัดรอบสแกนเปล่า | [v12] Rapid Fire ยิงเร็วขึ้นจริง: ปลดเพดานเรทปืน (เคลียร์ค่า lastShot/nextShot/cooldown ของปืนในโมดูลเกมทุกเฟรม) + แตะรัวแทบทุกเฟรม (เดิมได้จริงแค่ ~15 จังหวะ/วิ) + Aim Required กันยิงสะดุดตอนเป้าหลุดชั่ววูบ | [v13] แก้ยิงออกนัดเดียวแล้วค้าง: ถอดชั้นเคลียร์ค่าเวลายิงทุกเฟรมออก (ตัวการทำให้เกมงอน) กลับไปจังหวะแตะที่เสถียร + เพิ่มชั้นปลดคูลดาวน์ปืนแบบถูกวิธี (hook Input ของปืน เคลียร์ ShootCooldown/QuickShotCooldown ตอนเกมเรียกใช้จริง เกมไหนไม่รองรับก็ข้ามอัตโนมัติ) | [v14] ยิงเร็วขึ้นจริงอีกครั้งโดยเกมไม่งอน: ปลดคูลดาวน์ปืนด้วยการเคลียร์เฉพาะ "ค่าคงที่" ดีเลย์/คูลดาวน์ (ShootCooldown/QuickShotCooldown/FireDelay) ใน Info/Config ของปืนเฉพาะตอนกำลังยิง ปล่อยปุ่มคืนค่าเดิมทันที (ไม่ยุ่งเวลายิงล่าสุดของเกมเลย = ไม่กลับไปอาการยิงนัดเดียวแล้วค้างแบบ v12) + สแกน heap หา Info ของปืนที่เกมเก็บที่อื่น (getgc แบบค่อยๆ ข้ามเฟรม ไม่กระตุก) | [v15] แก้ 3 จุดจากเกมจริง: (1) Auto Shoot/Rapid Fire/Mag Dump กดคลิกขวา (เล็ง) ให้ก่อนยิงเอง เพราะเกมนี้ต้องเล็งก่อนถึงยิงได้ เดิมกดแต่ปุ่มซ้ายเกมเลยไม่ยอมยิง (2) Rapid Fire เปลี่ยนไปใช้จังหวะจาก "ค่ากระสุนจริง" (กระสุนลด 1 นัด = คลิกนัดถัดไปทันที แบบ Mag Dump ที่ใช้ได้ผลจริง) แทนการแตะรัวตามเวลาที่ปืนกึ่งอัตโนมัติกลืนหมด (3) เพิ่มปุ่ม Shoot Corpses ยิงศพ/คนล้มซ้ำเพื่อรับตัง + แก้ RF เปิดคู่ Auto Shoot แล้วไม่ยิง (yield ทั้งคู่) | [v16] Spin Bot แบบรูปที่ 2: พลิกตัวคว่ำ หัวจมใต้พื้น (ศัตรูยิงหัวไม่โดน เห็นแค่ตัวชี้ขึ้นหมุนตลอดเหมือนในรูป) + ปุ่มสลับสไตล์หมุน (HEAD DOWN/ปกติ) + สไลเดอร์ Head Depth ปรับความลึกที่กดหัวลงดิน + กันฟิสิกส์สะดุดตอนคว่ำ (ปิดชนตัวเอง + กันตัวพุ่งลอย) และดึงท่ากลับมายืนตรงทันทีเมื่อปิดหมุน/ยันท์ | [v17] แก้หัวไม่จม: กดหมุนปุ๊บ = จมดินทันที หัวจมใต้พื้นตลอด โผล่แค่ตัว/ขา (ตรึงตัวระหว่างหมุน กันเกมดีดตัวขึ้นจากดิน เพราะเดิมเกมคำนวณฟิสิกส์หลังเราทุกเฟรมแล้วดันกลับขึ้นเสมอ) + คำนวณความลึกจากระดับพื้นจริง (raycast) และขนาดหัวจริงของตัวละคร = จมแน่นอนทุกริก + ลากสไลเดอร์ Head Depth ระหว่างหมุน จมลึกขึ้นทันที + รีสปอร์นแล้วฝังใหม่ให้ตัวใหม่เอง + ปิดหมุน = ปลดตรึง กลับไปยืนจุดเดิมตรงปกติทันที | [v18] คว่ำแล้วเดิน/กระโดดข้ามสิ่งกีดขวางได้: เลิกตรึงตำแหน่ง (เดิม anchor ห้ามขยับ) = เดินยำๆ ระหว่างคว่ำได้ หัวยังจมใต้พื้นเหมือนเดิม (จอยเดิน + ความเร็วเดินของเกมทำงานปกติ) + ปุ่มกระโดด = พุ่งข้ามกำแพงต่ำ/กล่องแบบทรงโค้ง (ตอนลอยไม่เช็คกำแพง = ลอดข้ามได้ ลงฝังใหม่ที่ระดับพื้นจริงด้านหลังสิ่งกีดขวาง) + เดินตามระดับพื้นจริง raycast ทุกเฟรม = ขึ้นลงเนิน/บันไดไม่จมดินเพิ่มและไม่ลอยหลุดพื้น + กระสุนออกจากตีน: ตอนคว่ำจุดเริ่มกระสุน ย้ายจากกล้อง (จมใต้ดิน) ไปที่ปลายเท้าที่โผล่พ้นพื้น = ยิงโดนเป้าปกติ (ปุ่ม Bullet From Feet ปิดได้) | [v19] แก้ 2 จุดจากเกมจริง: (1) หัวไม่จม = กลับมาตรึงตัว (anchor) ตอนคว่ำเหมือน v17 เพราะ v18 เลิกตรึงแล้วฮิวแมน/ฟิสิกส์ของเกมดันตัวขึ้นแรงกว่าที่เราค่อยๆ กดลงได้ทุกเฟรม = หัวลอยค้างที่ผิวดิน ปรับ Head Depth เท่าไหร่ก็ไม่จม ตอนนี้จมลึกแค่ไหนก็จมจริงทันที แต่เดิน/กระโดดข้ามสิ่งกีดขวางยังทำงานเหมือน v18 (ย้ายตำแหน่งด้วยการเขียน CFrame เอง anchor ไม่ขวาง) (2) กระสุนไม่ออกตีนตอนหมุน = จุดเช็คกำแพง (VisibleCheck) เดิมเช็คจากกล้องที่จมใต้ดิน เจอพื้นตัวเองตลอดจนหาเป้าไม่เจอ ตอนนี้ย้ายไปเช็คจากปลายเท้าที่โผล่พ้นพื้นเหมือนจุดเริ่มกระสุน = เล็ง/ยิงอัตโนมัติใช้ได้ปกติตอนคว่ำ + raycast หาพื้น/กำแพงนับเฉพาะชิ้นที่ชนจริง (RespectCanCollide) หญ้า/ของประดับ/เอฟเฟกต์โปร่งใสไม่หลอกให้คำนวณพื้นผิดอีก | [v20] แก้ลุกแล้วโดนดึงกลับจุดฝัง: ปิดหมุน = ลุกขึ้นยืน "ตรงจุดที่เดินมาถึง" เสมอ ไม่ดึงกลับไปจุดที่ลงฝังอีก (สาเหตุ: ระหว่างตรึงคว่ำ ระบบตำแหน่งของเกมไม่รับการเคลื่อนที่ใต้ดิน พอปลดตรึงมันดึงกลับไปจุดเริ่มฝังทันที) แก้ด้วยการวางท่ายืนระดับพื้นจริง "ขณะยังตรึง" แล้วค่อยปลดตรึง + บังคับฮิวแมนลุกท่าปกติ = เกมเห็นแต่คนยืนธรรมดา (หันหน้าตามกล้อง = เดินต่อทันที ไม่หันสุ่มทางแบบเดิมที่อ่านมุมจากตัวคว่ำ) ใช้ลำดับเดียวกันตอนกดยันท์ (Unload) ขณะคว่ำด้วย + โล่ค้ายืน 8 วิ: ถ้าเกม/เซิร์ฟเวอร์ยังดึงตัวกลับ เขียนตำแหน่งทับกลับทุกเฟรมจนเกมยอมรับตำแหน่งใหม่ (เดินหนีเกิน 6 studs/ขึ้นรถ/รีสปอร์น = โล่หลุดเอง ไม่ขวางการเล่นปกติ) | [v21] แก้ "รันไม่ขึ้น" (สคริปต์คอมไพล์ไม่ผ่าน: error "Exceeded local register limit" เกินลิมิต 200 register ของ Luau เพราะไฟล์ยาวขึ้นทุกเวอร์ชันจน local ระดับไฟล์เกิน ตัวที่ผลักให้แซงคือ local โล่ค้ายืน 5 ตัวของ v20) = รวมตัวแปรสถานะของแต่ละระบบเข้าเป็นตารางเดียวกลุ่มละตัว (spinState/magDumpState/rfState/staminaState = local 37 ตัว เหลือ 4 ตัว) สคริปต์คอมไพล์ผ่านรันขึ้นปกติ พฤติกรรมทุกฟีเจอร์เหมือน v20 เป๊ะ ไม่มีอะไรเปลี่ยน (หมุนคว่ำหัวจมดิน/เดิน/กระโดดข้ามของ/กระสุนออกตีน/ลุกไม่โดนดึงกลับจุดฝัง/โล่ค้ายืน ใช้ได้เหมือนเดิมทุกอย่าง) | [v22] แก้ลุกแล้วยังโดนดึงกลับจุดแรกที่หมุน + ตัวค้างยิงไม่ได้ (โล่ค้ายืน v20/v21 แพ้เกม: เกมดึงกลับจุดฝังเป็นจังหวะ โล่เขียนตำแหน่งสวนทุกเฟรม = ตัวค้างแกว่งระหว่างจุดลุกกับจุดเริ่มหมุน เดิน/ยิงไม่ได้ พอโล่หมดเวลาเกมชนะ = กลับไปยืนจุดแรกที่หมุนตลอด) = เปลี่ยนเป็นระบบ "ไกลด์กลับจุดลุก": ไม่สู้แรงดึง ปล่อยให้เกมลากไปที่เก่าก่อน แล้วค่อยพาเดินกลับจุดที่ลุกแบบนุ่มๆ ทีละนิดเหมือนคนเดินจริง (เกมยอมรับการเดินปกติเสมอ = ไม่โดนดึงสวน ไม่ค้าง ยิงได้ตลอดทาง) เดินหนีเองเกิน 2 วิ / ขึ้นรถ / ตาย / ครบ 12 วิ / มีกำแพงขวาง = ไกลด์หยุดเอง ไม่ขวางการเล่นปกติ | [v23] + Gun Aura (ยิงรอบตัว 360 องศา: เปิดปุ๊บปืนยิงเอง ไม่ต้องกดคลิกขวาเล็ง ไม่ต้องหันจอไปหาเป้าเลย = ระบบหาเป้าจากระยะรอบตัวจริงๆ เลือกศัตรูที่ใกล้ตัวเราสุดในรัศมีที่ตั้งไว้ (สไลเดอร์ Aura Range) เช็คกำแพงทุกเป้าเหมือนเดิมแล้วหลอกทิศกระสุนไปโดนเอง = ศัตรูข้างหลัง/ข้างตัวก็โดน ใช้คู่หมุนคว่ำได้ = คว่ำหมุนอยู่ปืนยิงเองรอบทิศ กระสุนยังออกจากตีนเหมือนเดิม | จังหวะรัวใช้ Auto Shoot Delay เดิม (ปืนกึ่งอัตโนมัติตั้ง > 0 เช่น 80) | เปิดคู่ Auto Shoot = เป้าที่เล็งบนจอมีสิทธิ์ก่อน ไม่มีเป้าบนจอค่อยยิงรอบตัว) | [v24] แก้ "คลิกขวาค้างแต่บางทียิงบางทีไม่ยิง" (Gun Aura/Auto Shoot): (1) เจอตัวการจริง = ลูป Rapid Fire ตอนปิดอยู่ปล่อยคลิกขวาทุกเฟรม ทั้งที่ Auto Shoot/Gun Aura เพิ่งกดในเฟรมเดียวกัน = กด/ปล่อยคลิกขวาวน 60 ครั้ง/วิ สถานะเล็งของเกมกระพริบ = ยิงโดนบ้างเงียบบ้าง ตอนนี้จดว่า "ใครกดคลิกขวา" (Rapid Fire/Auto Shoot/Gun Aura/Mag Dump) ปล่อยได้เฉพาะเจ้าของ = คลิกขวาค้างจริงตลอดเหมือนกดเอง (2) Gun Aura เปลี่ยนจังหวะยิงเป็นอ่าน "ค่ากระสุนจริง" แบบ Rapid Fire/Mag Dump = ปืนกึ่งอัตโนมัติไม่ติดโหมดกดค้างแล้วยิงนัดเดียวเงียบอีก กระสุนลด 1 นัด = แตะนัดถัดไปทันทียิงต่อเนื่องเองจนเป้าหาย แม็กว่าง = หยุดแตะรอรีโหลด (ไม่ต้องตั้ง Auto Shoot Delay แล้ว) (3) Watchdog: มีเป้าแต่เงียบเกิน 0.4 วิ = ปล่อยคลิกขวาแล้วกดใหม่ให้สดอัตโนมัติ (เกมปลดเล็งเงียบๆ เช่นเปลี่ยนปืน/รีโหลด = ตัวเองกดใหม่เอง ไม่ต้องรอเป้าหลุดก่อน) + ยันท์ปล่อยปุ่มยิง/คลิกขวาที่ค้างครบทุกระบบ | [v25] แก้พับจอไปแอปอื่นแล้วเมาส์ยังคลิกค้าง (สาเหตุ: ปุ่มยิง/คลิกขวาที่สคริปต์กดค้างไว้ ไม่มี event "ปล่อย" ตามมาตอนสลับแอป): ออกจากแอป = ปล่อยปุ่มยิง+คลิกขวาทุกระบบทันที (Auto Shoot/Gun Aura/Rapid Fire/Mag Dump) กลับเข้าเกม = ปล่อยซ้ำอีกรอบกันค้างเหลือ + ลูปยิงอัตโนมัติงดกดปุ่มระหว่างพับจอ (กลับมามีเป้า = กดใหม่เองตามปกติ) | Gun Aura เลือกโหมดยิงได้ที่ปุ่ม Aura Fire (หน้า Combat): AUTO = ปืนยิงเองเหมือนเดิม | MANUAL = กดยิงเองตามจังหวะมือ ยิงทันทีไม่ต้องรอเครื่องยิงอัตโนมัติ แต่กระสุนยังหลอกทิศเข้าเป้าใกล้สุด 360° เหมือนเดิม | แก้กว่าจะยิงได้ช้า: (1) เพิ่งกดเล็งให้ = หน่วงแตะยิงแรก 0.1 วิ ให้เกมเริ่มเล็งก่อน นัดแรกไม่ถูกกลืนเงียบ (2) แก้ Watchdog ของ v24 ที่ตาย (เงื่อนไขใช้ lastSeenAt ที่รีเฟรชทุกเฟรม = ไม่มีวันเขียว) ตอนนี้ไม่เห็นกระสุนลดเกิน 1 วิ = ปล่อยคลิกขวากดใหม่ให้สด + จับช่องกระสุนใหม่เองอัตโนมัติ | [v26] แก้วอเช็คติดรถ: คนขับรถ/นั่งบนรถวิ่งเข้ามา = เส้นเช็คกำแพงโดนตัวรถ ระบบคิดว่าไม่เห็นเป้า = เปิดวอเช็คแล้วยิงไม่โดนเลย ตอนนี้วอเช็ค "มองทะลุรถ" (โดนชิ้นส่วนรถ = ยิงเส้นต่อข้ามรถไปหาเป้า สูงสุด 6 ชั้น + จำโมเดลรถไว้ในแคชไม่สแกนซ้ำ) จับรถจาก VehicleSeat หรือชื่อโมเดล (car/truck/heli/boat/jeep ฯลฯ เจอทั้งคำเท่านั้น ไม่โดน Carbon/Cardboard หลอก) = กำแพง/บ้าน/ดินยังบล็อกเหมือนเดิมทุกอย่าง + ปุ่มใหม่หน้า Combat "ยิงทะลุรถ (Shoot Thru Car)" เปิดมาให้เลย ปิดได้ถ้าอยากให้รถบังเป้า | [v27] แก้พับจอไม่ได้ (เปิดฟังชั่นยิงอัตโนมัติแล้วพับจอ = แอปดีดกลับมาหน้าโรบอคทันที): ตัวการ = จังหวะแตะยิง/คลิกขวาที่สคริปต์ฉีดออกจอยังหลุดออกไปโดนจออื่นระหว่างพับ (หน้าสลับแอป/แอปทับ) แตะโดนการ์ดแอป = เกมถูกดึงกลับมาเอง เดิม v25 กันด้วย event โฟกัสอย่างเดียว ตัวรันบางตัวไม่ยอมยิง event = ปุ่มยังหลุดอยู่ ตอนนี้เพิ่มชั้นเฝ้าจอที่ไม่พึ่ง event: ตอนเล่นปกติทุกปุ่มที่ฉีดไปเกมได้รับกลับมาเสมอ (echo) ถ้ากำลังฉีดปุ่มรัวอยู่แต่เกมไม่ได้รับอินพุตเลย 0.3 วิ = ปุ่มหลุดไปโดนจออื่นแน่นอน (พับจอแล้ว) = ปล่อยปุ่มค้าง + งดฉีดปุ่มทุกลูปทันที กลับเข้าเกม (โฟกัสกลับ/แตะจอ) = ทำงานต่อเองตามปกติ + ต่อ event โฟกัสแยกกันทีละตัวกันตัวรันที่ event พังทั้งชุด + ชั้นกันเหนียว: พับอยู่ = ห้ามกดปุ่มสังเคราะห์ใหม่ที่ตัวกดปุ่มเลย ตัดโอกาสปุ่มหลุดทุกทาง (เล่นปกติไม่กระทบ เพราะตอนเล่นจริงทุกปุ่มที่ฉีดเกมได้รับครบ ระบบเฝ้าจอเงียบๆ ไม่ยุ่ง) | [v28] แก้กด Alt+Tab แล้วจอรวน (กด Alt+Tab สลับหน้าต่าง = จอกระพริบ/สลับแอปมั่ว/เด้งกลับเกมตลอด): เจอตัวการ 2 จุด = (1) ธงพับจอไม่เหนียว: echo ของปุ่มที่สคริปต์ฉีดเอง (เด้งเข้า UserInputService เหมือนอินพุตจริง) เผลอปลดธง unfocused ทุกครั้ง = พอระบบพับจอปิดพัก ลูปยิงกดปุ่มใหม่ ปุ่มที่กดก็ echo กลับมาปลดธงซ้ำ = ลูปยิงกดคลิกต่อเนื่องระหว่างที่จอยังสลับแอปอยู่ คลิกหลุดไปโดนหน้าสลับแอป/แอปอื่น = จอรวน วนไม่จบ ตอนนี้ echo ใช้นับเวลาเฝ้าจอได้อย่างเดียว ปลดธงพับจอได้เฉพาะ "อินพุตจริงของผู้เล่น" (แตะจอ/ขยับเมาส์โดยไม่มีปุ่มสังเคราะห์เพิ่งถูกกดภายใน 0.15 วิ) หรือ event โฟกัสกลับ (2) จังหวะกด Alt ค้าง (ก่อน event โฟกัสจะยิง/ก่อนเฝ้าจอ 0.3 วิจะทัน) ลูปยิงยังฉีดคลิกออกไปโดนหน้าสลับแอป Alt+Tab โดยตรง = ตอนนี้กด Alt ค้างอยู่ = ห้ามฉีดปุ่ม "กด" ใหม่ทุกระบบ (Auto Shoot/Gun Aura/Rapid Fire/Mag Dump/คลิกขวาเล็ง ปล่อยปุ่มทำได้ตามปกติ) + กันต่ออีก 0.35 วิหลังปล่อย Alt ให้สลับจอจบก่อนค่อยยิงต่อเอง (เล่นปกติไม่กระทบ เพราะเล่นจริงไม่มีใครกด Alt ค้าง) | [v29] แก้ให้ถึงต้นตอจริงๆ: เลิก "สั่งกดคลิก" ทุกระบบ = เกมเป็นคนกดเอง (ตามที่ผู้เล่นสั่ง) ต้นเหตุที่ v25-v28 แก้ไม่หาย ("แค่รันก็จอรวน/พับจอเด้งกลับ/Alt+Tab รวน") คือ (1) ปุ่มยิง/คลิกขวาที่สคริปต์ฉีดด้วย mouse1press/mouse2press/VirtualInputManager เป็นอินพุตระดับหน้าจอ พอพับจอ/สลับหน้าต่างคลิกหลุดไปโดนหน้าสลับแอป/แอปอื่น (2) ตอนสลับโฟกัส ระบบปล่อยปุ่มฉีด event ปล่อยคลิกออกนอกเกมทุกครั้ง แม้ตอนรันสดๆ จะไม่ได้เปิดฟังชั่นไหนเลย ตอนนี้สคริปต์ไม่ฉีดอินพุตออกนอกเกมแม้แต่ครั้งเดียว: เครื่องยิงทุกระบบ (Auto Shoot/Gun Aura/Rapid Fire/Mag Dump/คลิกขวาเล็ง) เปลี่ยนไปเรียกฟังก์ชัน Input ของปืนในเกมโดยตรง ด้วยตัวอย่างที่จดจากจังหวะที่เกมเรียกเองเมื่อผู้เล่นกดยิง/เล็งเอง (hook ตัวเดิมของ v13 + จดตัวอย่าง + ลอง hook ใหม่ทุก 2 วิจนสำเร็จ) ถ้ายังไม่มีตัวอย่าง หรือชั้นเรียกตรงไม่ตอบสนอง = คลิกผ่าน VirtualUser ของเกมเอง (อินพุตระดับเอนจิน เกมรับเหมือนคลิกจริง และไม่มีทางหลุดไปโดนหน้าต่างอื่น) = พับจอ/Alt+Tab ปลอดภัยทุกจังหวะ จอรวนหายที่ต้นทาง + จังหวะยิง/ลำดับเป้า/watchdog/เจ้าของปุ่ม/พับจอพักลูป คงเดิมเป๊ะทุกระบบ | [v30] + Fly (บินได้: กดปุ่ม Fly Key (ค่าเริ่ม F) ปุ๊บ = ลอยบิน กดซ้ำ = เลิกบินตกกลับพื้นปกติ | ขณะบิน: จอย/WASD เดินอากาศตามกล้องเหมือนเดินปกติ ปุ่มกระโดด (Space) = ขึ้น LeftControl = ลง ปล่อยทุกปุ่ม = ลอยนิ่งกับที่ | สไลเดอร์ Fly Speed = ปรับความเร็วบิน (studs/วิ) + สไลเดอร์ Fly Height = ตั้งความสูงสุดจากพื้นใต้ตัว (บินเกินเพดาน = ตัดความสูงทันที ปรับลากได้เลยระหว่างบิน) | ทำงานด้วยการเขียนความเร็วตัวละครทุกเฟรม = ลอยนุ่มไม่กระตุก ไม่ฉีดอินพุตหลอกเกมแม้แต่ครั้งเดียว (ตามกติกา v29) ไม่ยุ่งฟีเจอร์อื่น + ยันท์/กด Unload = ปิดบิน ปล่อยความเร็วค้าง คืนตัวละครให้เกมเอง | [v31] บินทะลุทุกอย่าง + พื้นแข็งไม่จมดิน (กดบินปุ๊บ = ลอดผ่านกำแพง/บ้าน/ต้นไม้/รถ/คนได้หมด แต่กดลงแล้วหยุดนิ่งที่ผิวพื้นใต้ตัวเสมอ ไม่ทะลุพื้น/ไม่จมดินแม้แต่นิดเดียว: raycast หาผิวพื้นใต้ตัวทุกเฟรม ใกล้ผิวพื้น = ตัดความเร็วลงอัตโนมัติ + ดันตัวกลับขึ้นที่ผิวพื้น ยืนบนพื้นได้เหมือนปกติ | ปุ่ม Fly Noclip หน้า Player เปิด/ปิดทะลุได้ระหว่างบิน ปิดแล้ว = บินชนของปกติ | ปิดบิน/ยันท์/ปิด noclip กลางคัน = คืนการชนทุกชิ้นส่วนครบ เดินธรรมดาได้ทันที) | [v32] แก้ Rapid Fire ให้ใช้ได้จริงใน URBEN: เปลี่ยนเครื่องยิงเป็นส่ง Remote ของเกมโดยตรง (Remotes.Fire 13 ค่าตามตัวอย่างการยิงจริง + Remotes.AimFlag เปิดสถานะเล็งให้เอง) เพราะเครื่องยิงเดิมต้องจดตัวอย่างปุ่มจากโมดูลปืนที่เกมนี้ไม่มี = กดยังไงก็ไม่ออกกระสุน | จังหวะรัวคงเดิมทุกเงื่อนไข (Aim Required เล็งมีเป้าถึงยิงรัว / ปิด = กดคลิกซ้ายค้าง + กระสุนลด 1 นัด = ยิงนัดถัดไปทันที แม็กว่างพักรอรีโหลดเอง) + จดตำแหน่งปากกระบอกปืนจริงจากจังหวะที่เกมยิงเองครั้งแรก = นัดยิงตรงตามเกมทุกค่า | + ปุ่มใหม่หน้า Combat ยิงไม่ต้องคลิกขวา (No Aim): ส่ง AimFlag(true) ค้างไว้เอง = กดคลิกซ้ายปุ๊บยิงได้เลยโดยไม่ต้องเล็ง (ผู้เล่นกดคลิกขวาเองอยู่ = เกมยิงเอง ไม่ยิงซ้ำทับ | ปิดปุ่ม/ยันท์ = คืนสถานะเล็งปกติให้เกม) | ไม่มีการจำลองการกดปุ่มใดๆ ทั้งสิ้น (ตามกติกา v29) ไม่ยุ่งฟีเจอร์อื่นทุกอย่าง | [v33] แก้ "รันไม่ขึ้น" (คอมไพล์ไม่ผ่าน: error "Cannot use '...' outside of a vararg function" = โค้ดจดตัวอย่างการยิงจริงของ v32 เอาค่า ... ไปใช้ในฟังก์ชันซ้อน ซึ่ง Luau ห้าม สคริปต์เลยคอมไพล์ไม่ผ่าน รันไม่ขึ้นเลย) = จับค่า args ของ Remote เป็นตารางก่อนเข้าฟังก์ชันซ้อน แล้วส่งผ่านตัวแปรแทน (ห้ามใช้ ... ในฟังก์ชันซ้อน) สคริปต์คอมไพล์ผ่านรันขึ้นปกติ พฤติกรรมทุกฟีเจอร์เหมือน v32 เป๊ะ (Rapid Fire ยิงผ่าน Remotes.Fire / ปุ่มยิงไม่ต้องคลิกขวา / ไม่มีการจำลองการกดปุ่มใดๆ) ไม่ยุ่งฟีเจอร์อื่นทุกอย่าง | [v34] แก้ "เปิด Rapid Fire แล้วยิงไม่รัว" (ตัวการ = จังหวะรัวของ v32 รอ "กระสุนลด 1 นัด = ยิงนัดถัดไปทันที" แต่เกมนี้ยิงผ่าน Remotes.Fire ตรงๆ แล้วค่ากระสุนฝั่งจอ (CS) ไม่ลด เพราะเกมตัดกระสุนในระบบปืนของตัวเองซึ่งสคริปต์ไม่ได้เรียก = รอยืนยันไม่มีวันเจอ ตกไปใช้จังหวะสำรอง "รอ 0.3 วิ + พัก 0.1 วิ" = ยิงเพียง ~2.5 นัด/วิ) = เปลี่ยนจังหวะรัวเป็นตามเวลาคงที่ 0.05 วิ/นัด (ราว 20 นัด/วิ ตามสเปคเดิม v10) ยิงนัดถัดไปอัตโนมัติโดยไม่ต้องรอยืนยันกระสุนอีก | ค่ากระสุนที่จับไว้ยังใช้หยุดเองตอนแม็กว่างรอรีโหลดเหมือนเดิม + กันช่องค่า 0 หลอก (นับเฉพาะช่องที่เคยเห็นมีกระสุน = ไม่งั้นลูปหยุดยิงตายตลอด) | เงื่อนไขอื่นคงเดิมเป๊ะ (Aim Required / No Aim / AimFlag / Mag Dump มาก่อน / พับจอพักลูป / ไม่มีการจำลองการกดปุ่มใดๆ) ไม่ยุ่งฟีเจอร์อื่นทุกอย่าง | [v35] ยิงรัวแบบ MUZER: เพิ่มสไลเดอร์ RF Rate (นัดต่อวินาที) หน้า Combat ปรับความรัวได้ 10-100 (ค่าเริ่ม 60 เท่าความรัวของ Rapid Fire ตัวอ้างอิง)
-- ตัวการที่เดิมไม่รัวเท่าตัวอ้างอิง = จังหวะยิงของ v34 คงที่ 0.05 วิ/นัด (~20 นัด/วิ) และปรับไม่ได้ = ตอนนี้ลูปยิงอ่านอัตราจากสไลเดอร์ตรง ๆ
-- ยิง 1 นัดต่อเฟรมตามอัตราที่ตั้ง + ถ้า FPS จอต่ำกว่าอัตราที่ตั้ง (นัดค้างสะสม) = ยิงชดเชยได้สูงสุด 3 นัด/เฟรม = ตั้งเท่าไรก็ได้จริงเท่านั้น
-- งวดล้าหลังเวลาจริง (FPS ตกหนัก) = เริ่มนับจังหวะใหม่ ไม่สะสมยิงงวดเดียวแรงเกิน | เงื่อนไขเดิมคงเป๊ะ (Aim Required / No Aim / AimFlag /
-- Mag Dump มาก่อน / แม็กว่างพักรอรีโหลด / พับจอพักลูป / ไม่มีการจำลองการกดปุ่มใด ๆ) ไม่ยุ่งฟีเจอร์อื่นทุกอย่าง
-- [v36] แก้ต้นตอ "เปิด Rapid Fire แล้วไม่มีความรัวแบบตัวอ้างอิง (MUZER) เลย": ตัวการ = เงื่อนไขเริ่มยิงของลูป Rapid Fire ไม่ใช่ความเร็ว
--   เดิม Aim Required เปิดมาให้ (ค่าเริ่ม true) = ยิงได้เฉพาะตอนเล็งมีเป้าใน FOV ที่มองเห็นจริง และถ้าปิด Aim Required ก็ต้อง "กดคลิกซ้ายค้าง" ถึงยิง
--   = เปิด Rapid Fire แล้วไม่กดคลิกอะไรเลย/ไม่มีเป้าอยู่ในจอ = ปืนเงียบสนิท ไม่มีทางรัวเหมือนตัวอ้างอิง (สไลเดอร์ RF Rate ปรับเท่าไรก็ไม่มีผล เพราะลูปไม่เคยเริ่มยิง)
--   ตอนนี้: เปิด Rapid Fire = ยิงเองต่อเนื่องทันทีที่เปิด ไม่ต้องกดคลิกซ้าย/คลิกขวา ไม่ต้องมีเป้าในจอ (ยิงที่จุดที่เล็ง, Silent Aim เปิด = กระสุนเข้าเป้าเหมือนเดิม)
--   Aim Required เปลี่ยนเป็นตัวเลือกกรองเป้า (ค่าเริ่ม false): อยากให้ยิงเฉพาะตอนเล็งมีเป้าค่อยเปิดเอง | ความรัวยังปรับได้ที่สไลเดอร์ RF Rate 10-100 นัด/วิ (ค่าเริ่ม 60)
--   เงื่อนไขอื่นคงเดิมเป๊ะ (แม็กว่างพักรอรีโหลด / Mag Dump มาก่อน / พับจอพักลูป / ส่ง AimFlag(true) ค้างเองตอนยิง / ไม่มีการจำลองการกดปุ่มใดๆ) ไม่ยุ่งฟีเจอร์อื่นทุกอย่าง
-- [v37] แก้ Gun Aura AUTO "ไม่ยิงเองเมื่อมีศัตรูโผล่มา + ไปโดนแอปอื่นจนจอรวน": ต้นเหตุ = เครื่องยิงของ Aura เดิม (v23-v25)
--   เรียกฟังก์ชัน Input ของปืน ซึ่ง URBEN ไม่มีโมดูลนั้น = ปืนไม่มีทางยิงออกเอง (ยิงรอบตัวได้เฉพาะตอนผู้เล่นกดเอง)
--   แล้วตกชั้นไปคลิกผ่าน VirtualUser = การ "สั่งคลิก" ที่ผู้เล่นสั่งห้าม (ต้นเหตุเดียวกับที่คลิกหลุดไปโดนแอปอื่นจนจอรวน)
--   ตอนนี้: AUTO ยิงด้วยการส่ง Remote ของเกมโดยตรงแบบเดียวกับ Rapid Fire v32+ (Remotes.Fire 13 ค่าตามตัวอย่างการยิงจริง
--   + Remotes.AimFlag(true) ค้างเอง) ยิงเข้าเป้าใกล้สุดรอบตัว 360° ตรงจุด = ศัตรูโผล่มาแวบเดียวในรัศมี Aura Range ก็โดนรัวจนตาย
--   ไม่ต้องหันจอ/ไม่ต้องกดคลิกอะไรเลย และไม่มีการสั่งคลิก/จำลองการกดปุ่มแม้แต่ครั้งเดียว = ไม่มีปุ่มให้หลุดไปโดนแอปอื่นได้อีกตลอดไป
--   ความรัว = อัตราเดียวกับสไลเดอร์ RF Rate (นัด/วิ ค่าเริ่ม 60, ชดเชยนัดค้างสูงสุด 3 นัด/เฟรม, แม็กว่างพักรอรีโหลดเอง)
--   | MANUAL คงเดิมเป๊ะ (กดยิงเอง กระสุนหลอกทิศเข้าเป้า 360° เหมือนเดิม) | Auto Shoot เดิม/Mag Dump/Rapid Fire/ฟีเจอร์อื่น ไม่ยุ่งเลย
-- [v38] แก้ Gun Aura (360) "เลขกระสุนลดรัวๆ แต่กระสุนจริงไม่ลด ไม่มีดาเมจ ไม่มีเสียงปืน" + ออโต้360 กดคลิกขวาค้างให้เอง:
--   ต้นเหตุ = เครื่องยิงของ v37 ส่ง Remotes.Fire ของเกมตรงๆ เอง ค่าชุดนั้นเกมไม่รับ = เซิร์ฟเวอร์ทิ้งทุกนัด
--   (เลขกระสุนบนจอลดเฉยๆ แต่กระสุนจริงฝั่งเซิร์ฟเวอร์ไม่ลด = ไม่มีดาเมจ ไม่มีเสียงปืน)
--   ตอนนี้เปลี่ยนเป็นยิงผ่าน "ระบบยิงจริงของเกม": กดคลิกขวา (เล็ง) ค้างให้ + แตะคลิกซ้ายตามอัตราสไลเดอร์ RF Rate
--   ผ่านอินพุตระดับเอนจินของเกม (VirtualInputManager ของโรบล็อกเอง = อินพุตอยู่ในเกมล้วนๆ ไม่มีทางหลุดไปโดนแอปอื่น
--   แม้พับจอ/Alt+Tab ต่างจาก mouse1press ของตัวรันบางตัวที่ส่งออกนอกหน้าต่างจริง) = เกมยิงเองทุกค่า มีเสียงปืน มีดาเมจ
--   กระสุนจริงลด รีโหลดเอง แล้ว hook เดิม (v23) หลอกทิศกระสุนเข้าเป้าใกล้สุดรอบตัว 360° เหมือนเดิมทุกอย่าง
--   + ตามที่ผู้เล่นสั่ง: เปิดออโต้ 360 = สคริปต์กดคลิกขวา (เล็ง) ค้างไว้ให้ตลอด แต่ "กล้อง/ความเร็วเดินเหมือนไม่ได้เล็ง"
--   (จด FOV/จุดกล้อง/ความเร็วเดินก่อนกดเล็ง แล้วคืนค่าทุกเฟรมระหว่างกดค้าง | ผู้เล่นเล็งเอง = เกมทำงานปกติทุกอย่าง)
--   | ยังส่ง AimFlag(true) ยืนยันสถานะเล็งควู่ไว้ (ชั้นที่ใช้ได้ผลจริงใน URBEN ตั้งแต่ v32) | แม็กว่างพักรอรีโหลดเอง
--   | Watchdog: มีเป้าแต่ไม่เห็นกระสุนลด 1 วิ = ปล่อยคลิกขวากดใหม่ให้สดเอง | ตัวรันไม่มีชั้นอินพุตเอนจิน = ตกกลับยิงผ่าน Remote แบบ v37 เอง
-- [v38] เปลี่ยน Fly Hack → Speed Boost (หน้า Player): ปุ่ม Speed Boost เปิด/ปิด + สไลเดอร์ Speed (studs/s)
--   เปิด = เดินเร็วขึ้นทันทีตามค่าที่ตั้ง (เกมเขียนทับเมื่อไรก็เร่งกลับทุกเฟรม) ปิด/ยันท์ = จดความเร็วปกติไว้คืนให้เกมเอง
local Players = game:GetService("Players")

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera
-- [v7] เกมบางเกมเปลี่ยน CurrentCamera ตอนรีสปอร์น = ระบบทั้งหมดอ้างกล้องตัวเก่าค้าง
-- ให้ตามชี้กล้องตัวใหม่ทุกครั้งที่เกมสลับ (ทุกฟังก์ชันใช้ตัวแปร Camera เดียวกัน)
pcall(function()
    Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
        local cam = Workspace.CurrentCamera
        if cam then Camera = cam end
    end)
end)
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

if PlayerGui:FindFirstChild("VodkaHubUI") then PlayerGui.VodkaHubUI:Destroy() end

-- ===== [v11 FIX กระตุกไม่หาย] ปิดสคริปต์รอบเก่าทุกตัวก่อนเริ่มรอบใหม่ =====
-- สาเหตุที่รันซ้ำแล้วกระตุก และกด Unload แล้วไม่หาย: สคริปต์รอบเก่าไม่มีทางปิดตัวเอง
-- (รอบใหม่ลบแค่ GUI ตัวเก่า แต่ลูป RenderStepped/ลูปหลังบ้าน/Drawing ESP ของรอบเก่ายังวนอยู่ครบชุด
--  ยิ่งรันซ้ำกี่ครั้ง ยิ่งมีกี่ชุดวนอยู่ = กระตุกถี่ขึ้นเรื่อยๆ และยันท์ก็จบแค่รอบล่าสุด)
-- v11 จดฟังก์ชันยันท์ไว้ใน getgenv = รอบใหม่เรียกปิดรอบเก่าให้ก่อนเริ่มทุกครั้ง
-- (หมายเหตุ: ตัว v9/v10 เก่าที่เปิดค้างอยู่ตอนนี้ไม่มี hook นี้ รอบแรกต้องรีเอ็กซ์คิวต์ในห้องใหม่/รีเข้าเกม 1 ครั้ง)
pcall(function()
    if getgenv and getgenv().VodkaHubUnloadAll then
        getgenv().VodkaHubUnloadAll()
    end
end)

-- Clean up old config to prevent bugs
if isfile and isfile("VodkaHub_Config.json") then
    pcall(function() delfile("VodkaHub_Config.json") end)
end

local Unloaded = false
local FOVCircle, ESPConn, SpinBtn, BGConn -- ประกาศไว้ก่อน เพื่อให้ปุ่มอื่น/ปุ่มลับเรียกใช้ได้
local spinFeetPos = nil -- [v18] จุดปลายเท้าที่โผล่พ้นพื้นตอนคว่ำ (hook กระสุนอ่านตรงนี้ = กระสุนออกจากตีน)

-- ===== THEME (v4 : Cyber Grid - เขียวนีออน) =====
local Theme = {
    Background = Color3.fromRGB(4, 10, 7),      -- เขียวดำสนิท
    TopBar = Color3.fromRGB(6, 16, 11),
    Accent = Color3.fromRGB(0, 255, 156),       -- เขียวนีออน
    AccentDark = Color3.fromRGB(0, 168, 102),
    Text = Color3.fromRGB(230, 255, 242),
    SubText = Color3.fromRGB(140, 175, 158),
    ElementBg = Color3.fromRGB(10, 24, 17),
    SectionBg = Color3.fromRGB(7, 18, 13),
    Outline = Color3.fromRGB(30, 70, 50)
}

-- ===== SETTINGS =====
local Settings = {
    -- Combat
    SilentAim = false,
    FOV = 200,
    FOVMode = "Mobile", -- Mobile or PC
    AimPart = "Auto",       -- Auto / Head / Torso
    AutoShoot = false,
    AutoShootDelay = 0,     -- 0 = กดค้าง (ปืน full-auto) | มากกว่า 0 = แตะทีละนัดทุก X ms (ปืน semi)
    MagDump = false,        -- [v9] แตะยิงทีเดียว (กดแล้วปล่อยเร็ว) = ปืนรัวต่อเองจนกระสุนหมด ไม่ต้องกดค้าง
    VisibleCheck = true,    -- [FIX] เล็ง/ยิงเฉพาะเป้าที่มองเห็นจริง = ไม่ยิงทะลุกำแพง
    WallCheckIgnoreCars = true, -- [v26] เปิดวอเช็คแล้วยิงทะลุรถได้: ตัวรถไม่นับเป็นกำแพง (กำแพง/บ้าน/ดินยังบล็อกเหมือนเดิม)
    IgnoreTeam = true,      -- ไม่เล็งเพื่อนร่วมทีม
    Prediction = false,     -- เดาตำแหน่งเป้าล่วงหน้า (เปิดเฉพาะเกมที่กระสุนเดินทางใช้เวลาจริง)
    BulletSpeed = 1000,     -- ความเร็วกระสุน (studs/s) - [v8] ถ้าหาค่าจริงใน Config ของเกมเจอ จะใช้ค่าจริงทับอัตโนมัติ
    BulletDrop = false,     -- [v8] ชดเชยแรงโน้มถ่วง (เล็งสูงขึ้นให้กระสุนตกลงมาโดน) - เปิดเฉพาะเกมที่กระสุนตกจริง
                            -- ถ้ากระสุนเลยหัว = ปิดตัวนี้ไว้ (เกมส่วนใหญ่ยิงแบบ hitscan ไม่ต้องชดเชย)
    NoRecoil = false,
    NoCameraKick = true,    -- ชั้นสำรอง: ถ้าเกมยังดีดกล้องเอง ให้ดึงกล้องกลับเอง (ปิดได้ถ้าเกมเพี้ยน)
    NoSpread = false,       -- [v10] ปุ่มแยก: เคลียร์ค่า spread/bloom ของปืนทุกเฟรม (ทำงานได้แม้ปิด No Recoil)
    RapidFire = false,      -- [v10] Rapid Fire: ปืนยิงต่อเนื่องเร็วสุด (แปลงปืนกึ่งอัตโนมัติให้ยิงต่อเอง)
    RapidFireAimRequired = false, -- [v10][v36] Aim Required: เปิด = ยิงรัวเฉพาะตอนเล็งมีเป้าใน FOV ที่มองเห็นจริง | ปิด (ค่าเริ่มต้น) = เปิด Rapid Fire แล้วยิงเองต่อเนื่องทันที ไม่ต้องกดคลิกอะไรเลย (แบบ Rapid Fire ของ MUZER)
    RapidFireRate = 60,     -- [v35] ความรัวของ Rapid Fire (นัดต่อวินาที) ปรับได้ที่สไลเดอร์ RF Rate หน้า Combat (ค่าเริ่ม 60 = ระดับความรัวของ Rapid Fire ตัวอ้างอิง, ตั้งได้ 10-100)
    ShootNoAim = false,     -- [v32] ยิงไม่ต้องกดคลิกขวา (No Aim): ส่ง AimFlag(true) ค้างไว้ = กดคลิกซ้ายยิงได้เลยโดยไม่ต้องเล็ง (ปุ่มอยู่หน้า Combat)
    ShootCorpses = true,        -- [v15] ยิงศพ: เล็ง/ยิง "คนล้ม (Downed)" และ "ศพ HP หมด" ได้ = ยิงซ้ำรับตัง (เปิดมาให้เลย ปิดได้ในหน้า Combat)
    GunAura = false,        -- [v23] Gun Aura: ยิงรอบตัว 360 องศาอัตโนมัติ ไม่ต้องกดคลิกขวาเล็ง/หันจอหาเป้า = เลือกเป้าใกล้ตัวสุดรอบตัวยิงเอง
    GunAuraRange = 150,     -- [v23] รัศมี (studs) หาเป้าของ Gun Aura ปรับได้ที่สไลเดอร์ Aura Range
    GunAuraAutoFire = true, -- [v25] โหมดยิงของ Gun Aura: true = AUTO ปืนยิงเองอัตโนมัติ (เดิม) | false = MANUAL กดยิงเอง แต่กระสุนยังหลอกทิศเข้าเป้า 360° (สลับที่ปุ่ม Aura Fire หน้า Combat)
    
    -- Player
    InfJump = false,
    JumpPower = 20,
    InfStamina = false,     -- [v7] วิ่งแล้วสเตมิน่าไม่ลด (freeze ค่า stamina/energy ที่เกมเก็บ)
    SpeedBoost = false,     -- [v38] Speed Boost (แทน Fly Hack): เปิด = เดินเร็วขึ้นตามค่า Speed Boost ทันที ปิด = คืนความเร็วปกติให้เกม
    SpeedBoostSpeed = 40,   -- [v38] ความเร็วเดินตอนเปิด Speed Boost (studs/วิ) ปรับได้ที่สไลเดอร์ Speed หน้า Player
    
    -- Spin Bot
    SpinBot = false,   -- เปิด/ปิดหมุนตัว (หรือกดปุ่มที่ตั้งไว้)
    SpinKey = "X",     -- ปุ่มสลับหมุนตัว กดซ้ำ = เปิด/ปิด
    SpinSpeed = 12,    -- ความเร็วหมุน (รอบ/วินาที)
    SpinHeadDown = true, -- [v16] สไตล์รูปที่ 2: พลิกตัวคว่ำ หัวจมใต้พื้น แล้วหมุนรอบแกนตั้งต่อ (ปิด = หมุนยืนแบบเดิม)
    SpinSink = 1,      -- [v17] ความลึกที่หัวจมใต้ผิวดิน (studs) ปรับได้ที่สไลเดอร์ Head Depth x0.1 (ลากได้ระหว่างหมุน)
    SpinBulletsFromFeet = true, -- [v18] ตอนคว่ำ = จุดเริ่มกระสุนอยู่ที่ปลายเท้าที่โผล่พ้นพื้น (ไม่ใช่กล้องที่จมใต้ดิน) ปิดได้ที่ปุ่ม Bullet From Feet
    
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
}

-- ===== AUTO CONFIG =====
local ConfigFile = "VodkaHub_Config.json"
local function SaveConfig()
    if writefile then 
        pcall(function() 
            local saveData = {}
            for k, v in pairs(Settings) do
                if typeof(v) == "Color3" then saveData[k] = {v.R * 255, v.G * 255, v.B * 255}
                else saveData[k] = v end
            end
            writefile(ConfigFile, HttpService:JSONEncode(saveData)) 
        end) 
    end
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
        CS = require(Weapons:WaitForChild("ClientState"))
        CFG = require(Weapons:WaitForChild("Config"))
    end
end)

-- ===== [v8] หาความเร็วกระสุน/แรงโน้มถ่วงกระสุนจริงจาก Config ของเกม =====
-- สาเหตุ "กระสุนเลยหัวบางที": เดิม Prediction ใช้ค่า BulletSpeed ที่ผู้เล่นตั้งไว้ (ค่าเริ่ม 1000)
-- ถ้าความเร็วจริงของเกมเร็วกว่านั้น t (เวลาที่กระสุนใช้บิน) จะถูกประเมินสูงเกินจริง
-- = ส่วนชดเชย lead/drop เยอะเกิน = จุดเล็งลอยเหนือหัวเป้า เฉพาะยิงไกล/เป้ากำลังกระโดด (ใกล้ๆ t เล็ก จึงบางทีได้)
-- v8 สแกน Config หา field ความเร็วกระสุนจริง เจอ = ใช้ค่าจริงทันที ไม่ต้องเดา
local DetectedBulletSpeed, DetectedBulletGravity = nil, nil

local SPEED_FIELDS = {
    bulletspeed = true, bulletvelocity = true, muzzlevelocity = true,
    projectilespeed = true, projectilevelocity = true, travelspeed = true,
    bullettravelspeed = true,
}
local GRAV_FIELDS = {
    bulletgravity = true, bulletdrop = true, bulletdropamount = true,
    gravity = true, dropamount = true,
}

local function detectWeaponStats()
    DetectedBulletSpeed, DetectedBulletGravity = nil, nil
    if not CFG then return end
    local speeds, gravs = {}, {}
    local visited = {}
    local function scan(tbl, depth)
        if type(tbl) ~= "table" or depth > 3 or visited[tbl] then return end
        visited[tbl] = true
        for k, v in pairs(tbl) do
            local lk = string.lower(tostring(k))
            if type(v) == "number" then
                if SPEED_FIELDS[lk] and v >= 150 and v <= 5000 then
                    speeds[#speeds + 1] = v
                elseif GRAV_FIELDS[lk] and v >= 5 and v <= 300 then
                    gravs[#gravs + 1] = v
                end
            elseif type(v) == "table" then
                scan(v, depth + 1)
            end
        end
    end
    pcall(function() scan(CFG, 1) end)
    if #speeds > 0 then
        table.sort(speeds)
        DetectedBulletSpeed = speeds[math.ceil(#speeds / 2)] -- ค่ากลาง (median) = ไม่โดนปืนเร็วสุด/ช้าสุดดึงเกิน
    end
    if #gravs > 0 then
        table.sort(gravs)
        DetectedBulletGravity = gravs[math.ceil(#gravs / 2)]
    end
end

-- ===== SILENT AIM (v2 : WALL CHECK + AIM PART + PREDICTION) =====
local function GetFOVCenter()
    if Settings.FOVMode == "PC" then 
        return UserInputService:GetMouseLocation()
    else 
        return Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2) 
    end
end

-- [FIX] เช็คว่าเห็นเป้าจริงไหม ด้วย Raycast (กันเล็ง/ยิงทะลุกำแพง)
-- [v7 PERF] เดิมทุกครั้งที่เช็คจะสร้างตาราง exclude + RaycastParams ใหม่ทั้งชุด
-- (ยิงรัว + Auto Shoot = หลายสิบครั้งต่อวินาที = เปลืองอย่างมาก)
-- v7 สร้างครั้งเดียวแล้วใช้ซ้ำ รีเฟรชเฉพาะตอนคนเข้า/ออก/รีสปอร์น หรือทุก 2 วิ
local visParams = nil
local visParamsTime = 0
local function RebuildVisParams()
    local exclude = {}
    if LocalPlayer.Character then table.insert(exclude, LocalPlayer.Character) end
    for _, p in pairs(Players:GetPlayers()) do
        if p.Character then table.insert(exclude, p.Character) end
    end
    if ClientHitboxes then
        for char, folder in pairs(ClientHitboxes.folders) do
            if typeof(char) == "Instance" then table.insert(exclude, char) end
            if typeof(folder) == "Instance" then table.insert(exclude, folder) end
        end
    end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = exclude
    params.IgnoreWater = true
    visParams = params
    visParamsTime = tick()
end
pcall(function()
    Players.PlayerAdded:Connect(function() visParamsTime = 0 end)
    Players.PlayerRemoving:Connect(function() visParamsTime = 0 end)
    LocalPlayer.CharacterAdded:Connect(function() visParamsTime = 0 end)
end)

-- ===== [v26] WALL CHECK มองข้ามรถ (ยิงทะลุรถได้) =====
-- เดิม: เช็คกำแพง raycast จากตีน/กล้องไปหาเป้า ถ้าเส้นทับตัวรถ = hit โดนรถ
-- ระบบคิดว่า "ไม่เห็นเป้า" เสมอ = คนขับรถ/นั่งบนรถวิ่งเข้ามา เปิดวอเช็คยิงไม่โดนเลย
-- (ทั้งที่ปืนของเกมยิงเข้า hitbox คนบนรถได้อยู่แล้ว เห็นจากตอนปิดวอเช็คยิงโดนปกติ)
-- ตอนนี้: ถ้าเส้นโดนชิ้นส่วนของ "รถ" = มองทะลุ ยิงเส้นต่อข้ามรถไปหาเป้า (สูงสุด 6 ชั้น)
-- จำผลโมเดลไหนเป็นรถไว้ในแคช = ไม่สแกนซ้ำทุกนัด กำแพง/บ้าน/ดินยังบล็อกเหมือนเดิมทุกอย่าง
local VEH = {
    cache = setmetatable({}, {__mode = "k"}), -- [model] = true(รถ)/false(ไม่ใช่) weak key โมเดลถูกลบ = แคชหายเอง
    words = {
        "car", "cars", "vehicle", "vehicles", "truck", "trucks", "van", "vans",
        "bus", "buses", "jeep", "jeeps", "atv", "utv", "bike", "bikes", "motor",
        "motorcycle", "scooter", "heli", "helicopter", "chopper", "plane",
        "airplane", "jet", "boat", "ship", "ships", "tank", "tanks", "buggy",
        "kart", "sedan", "suv", "pickup", "tractor", "train", "wagon",
        "ambulance", "taxi", "swat", "lamborghini", "porsche", "ferrari",
        "bmw", "toyota", "mustang", "camaro", "supra", "gtr",
    },
}
for i = 1, #VEH.words do
    -- %f[%a]คำ%f[%A] = จับเฉพาะ "ทั้งคำ" เช่น car โดน Car1 / cars แต่ไม่โดน Carbon/Cardboard หลอก
    VEH.words[i] = "%f[%a]" .. VEH.words[i] .. "%f[%A]"
end

function VEH.isModel(inst)
    if not inst or typeof(inst) ~= "Instance" then return false end
    local cached = VEH.cache[inst]
    if cached ~= nil then return cached end
    local isVeh = false
    pcall(function()
        if (inst:IsA("Model") or inst:IsA("Folder"))
            and inst:FindFirstChildWhichIsA("VehicleSeat", true) then
            isVeh = true -- มีที่นั่งแบบรถ (VehicleSeat) ในโมเดล = รถแน่นอน
        else
            local nm = string.lower(tostring(inst.Name))
            for i = 1, #VEH.words do
                if nm:find(VEH.words[i]) then isVeh = true break end
            end
        end
    end)
    VEH.cache[inst] = isVeh
    return isVeh
end

function VEH.isPart(part)
    local cur = part
    local guard = 0
    while cur and typeof(cur) == "Instance" and cur ~= Workspace and guard < 12 do
        guard = guard + 1
        if VEH.isModel(cur) then return true end
        cur = cur.Parent
    end
    return false
end

local function IsVisible(targetPos)
    if not visParams or (tick() - visParamsTime) > 2 then RebuildVisParams() end
    local origin = Camera.CFrame.Position
    -- [v19] ตอนคว่ำหัวจมดิน กล้องจม/ติดพื้น = ย้ายจุดเช็คกำแพงไปที่ "ปลายเท้า" ที่โผล่พ้นพื้น
    -- (เหมือนจุดเริ่มกระสุน v18 เป๊ะ เดิมเช็คจากกล้องใต้ดิน = เจอพื้นตัวเองตลอด
    --  Silent Aim/Auto Shoot หาเป้าไม่เจอ = ยิงไม่ออกตอนหมุน ทั้งที่ปุ่ม Bullet From Feet เปิดอยู่)
    if spinFeetPos then origin = spinFeetPos end
    local dir = targetPos - origin
    if dir.Magnitude < 0.5 then return true end

    -- [v26] เปิดปุ่มยิงทะลุรถ = โดนรถไม่ถือว่าบัง เดินเส้นต่อทะลุรถไปหาเป้าจนกว่าจะโดนกำแพงจริง
    -- (ใช้กับทุกระบบ: Silent Aim / Auto Shoot / Rapid Fire / Gun Aura / Bullet From Feet เช็คจากตีน)
    if Settings.WallCheckIgnoreCars then
        local curOrigin = origin
        local remaining = dir
        for _ = 1, 6 do
            local h = Workspace:Raycast(curOrigin, remaining, visParams)
            if not h then return true end
            if not VEH.isPart(h.Instance) then return false end -- โดนกำแพง/ดิน/บ้าน = บังจริง
            local used = (h.Position - curOrigin).Magnitude + 0.5
            if used >= remaining.Magnitude then return true end
            curOrigin = h.Position + remaining.Unit * 0.5
            remaining = targetPos - curOrigin
        end
        return false
    end

    local hit = Workspace:Raycast(origin, dir, visParams)
    return hit == nil -- ไม่โดนอะไรเลย = เห็นเป้าจริง
end

local function SameTeam(char)
    local plr = Players:GetPlayerFromCharacter(char)
    if plr and plr.Team ~= nil and plr.Team == LocalPlayer.Team then
        return true
    end
    return false
end

local function GetAimCandidates(char, folder)
    -- [v7 PERF] ไม่สร้าง closure/vararg ใหม่ทุกครั้ง (เดิม findPart(...) สร้างตาราง {"Head"} ต่อคนต่อเฟรม)
    local list = {}
    local head, torso

    if Settings.AimPart ~= "Torso" then
        head = (folder and folder:FindFirstChild("Head")) or char:FindFirstChild("Head")
        if head and not head:IsA("BasePart") then head = nil end
    end

    if Settings.AimPart ~= "Head" then
        torso = (folder and folder:FindFirstChild("UpperTorso")) or char:FindFirstChild("UpperTorso")
        if not (torso and torso:IsA("BasePart")) then
            torso = (folder and folder:FindFirstChild("Torso")) or char:FindFirstChild("Torso")
        end
        -- HRP ใช้เป็นทางเลือกเฉพาะโหมด Torso เท่านั้น (คงพฤติกรรมเดิมของโหมด Auto)
        if Settings.AimPart == "Torso" and not (torso and torso:IsA("BasePart")) then
            torso = (folder and folder:FindFirstChild("HumanoidRootPart")) or char:FindFirstChild("HumanoidRootPart")
        end
        if torso and not torso:IsA("BasePart") then torso = nil end
    end

    if head then list[#list + 1] = head end
    if torso then list[#list + 1] = torso end
    return list
end

-- [v8 FIX กระสุนเลยหัว] คำนวณจุดเล็งล่วงหน้าใหม่ทั้งหมด:
-- 1) ใช้ความเร็วกระสุนจริงจาก Config ถ้าหาเจอ (เดิมใช้ค่าที่ตั้งไว้ ถ้าค่าจริงเร็วกว่า = ชดเชยเกิน = เลยหัว)
-- 2) จำกัด t ไม่เกิน 0.25 วิ = ยิงไกลมากๆ ก็ไม่มีทางชดเชยพุ่งเกินหัว
-- 3) lead แนวตั้ง (เป้ากระโดด/ตก) ลดแรงและจำกัดสูงสุด 2 studs เมื่อไม่รู้ความเร็วจริง = เป้ากระโดดก็ไม่หลุดหัว
-- 4) ชดเชย drop แยกเป็นปุ่ม BulletDrop ต่างหาก (เดิมยัดมากับ Prediction เสมอ = สาเหตุหลักที่กระสุนเลยหัว)
local function GetPredictedPos(targetPos, char)
    local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
    if not root then return targetPos end

    local speed = DetectedBulletSpeed or math.max(Settings.BulletSpeed, 1)
    local distance = (targetPos - Camera.CFrame.Position).Magnitude
    local t = math.min(distance / speed, 0.25)

    local vel = root.AssemblyLinearVelocity
    -- lead แนวนอน (เป้าวิ่ง) = ต้องมีเมื่อกระสุนใช้เวลาเดินทาง
    local lead = Vector3.new(vel.X * t, 0, vel.Z * t)
    -- lead แนวตั้ง (เป้ากระโดด/ตก) = ประเมินผิดคือกระสุนเลยหัวขึ้นบน จึงจำกัดไม่เกิน 2 studs เสมอ
    if DetectedBulletSpeed then
        lead += Vector3.new(0, math.clamp(vel.Y * t, -2, 2), 0)
    else
        lead += Vector3.new(0, math.clamp(vel.Y * t * 0.5, -2, 2), 0)
    end
    local predicted = targetPos + lead

    -- ชดเชย drop: เฉพาะเปิดปุ่ม BulletDrop (เกมที่กระสุนตกจริงเท่านั้น) + ใช้ค่า gravity จริงของเกมถ้ามี
    if Settings.BulletDrop then
        local g = DetectedBulletGravity or Workspace.Gravity
        predicted += Vector3.new(0, 0.5 * g * t * t, 0)
    end
    return predicted
end

-- [v7 PERF] เลือกเป้าที่ใกล้จุดเล็งสุดก่อน (ไม่ยิง raycast เลย) แล้วค่อยเช็คกำแพง "เฉพาะตัวที่จะใช้จริง"
-- เดิมเช็ค raycast ทุกส่วนของทุกคนใน FOV ต่อเฟรม = สิบกว่า raycast/เฟรม = FPS ตกตอนยิง/Auto Shoot
-- และแคชผลไว้ 0.03 วิ เพื่อไม่ให้ Auto Shoot กับ Silent Aim คำนวณซ้ำกันหลายรอบในเฟรมเดียว
-- [v8] แคชเก็บ "part ของเป้า" แทนพิกัด = ทุกครั้งที่ยิงจะอ่านพิกัดล่าสุด + คำนวณ Prediction ใหม่เสมอ
-- (เดิมแคชพิกัดที่ผ่าน Prediction แล้ว เป้าเคลื่อนระหว่าง 0.03 วิ กระสุนเลยหลุดหัวนิดๆ ตอนยิงรัว)
local aimCachePart, aimCacheChar, aimCacheTime = nil, nil, 0

local function ApplyPrediction(pos, char)
    if pos and char and Settings.Prediction then
        return GetPredictedPos(pos, char)
    end
    return pos
end

local function GetClosestTarget()
    -- [v10] เพิ่ม RapidFire เข้าเงื่อนไข = Aim Required ของ Rapid Fire ใช้ระบบหาเป้านี้ได้แม้ปิด Silent Aim/Auto Shoot
    if (not Settings.SilentAim and not Settings.AutoShoot and not Settings.RapidFire) or not ClientHitboxes then return nil end

    local now = tick()
    if aimCachePart and aimCacheChar and (now - aimCacheTime) < 0.03 then
        return ApplyPrediction(aimCachePart.Position, aimCacheChar)
    end

    local ok, bestPart, bestChar = pcall(function()
        local center = GetFOVCenter()
        local cands = {}
        for char, folder in pairs(ClientHitboxes.folders) do
            if typeof(char) == "Instance" and char ~= LocalPlayer.Character then
                local hum = char:FindFirstChildOfClass("Humanoid")
                -- [v15] Shoot Corpses (ยิงศพเก็บตัง): เกมนี้ยิงคนที่ล้มแล้วซ้ำอีกนัด = ได้เงิน/ค่าหัว
                -- เปิดปุ่ม = เล็ง/ยิง "คนล้ม (Downed)" และ "ศพ HP หมด" ได้ด้วย (Silent Aim + Auto Shoot + Rapid Fire ใช้เป้าชุดนี้ร่วมกัน)
                -- ปิดปุ่ม = เล็งแต่คนที่ยังมีชีวิตอย่างเดิม
                if hum and (hum.Health > 0 or Settings.ShootCorpses)
                    and (char:GetAttribute("Downed") ~= true or Settings.ShootCorpses) then
                    if (not Settings.IgnoreTeam) or (not SameTeam(char)) then
                        for _, part in pairs(GetAimCandidates(char, folder)) do
                            local sp, onScreen = Camera:WorldToViewportPoint(part.Position)
                            if onScreen then
                                local dist = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                                if dist < Settings.FOV then
                                    cands[#cands + 1] = { part = part, pos = part.Position, dist = dist, char = char }
                                end
                            end
                        end
                    end
                end
            end
        end

        table.sort(cands, function(a, b) return a.dist < b.dist end)
        -- เช็คกำแพงจากตัวใกล้สุดไปตัวถัดไป = raycast แค่จนเจอตัวที่มองเห็นจริง (ปกติครั้งเดียวจบ)
        -- พฤติกรรมเหมือนเดิมทุกอย่าง: เลือกเป้าที่ใกล้สุด "ที่มองเห็นจริง"
        for i = 1, #cands do
            local c = cands[i]
            if (not Settings.VisibleCheck) or IsVisible(c.pos) then
                return c.part, c.char
            end
        end
        return nil, nil
    end)

    if not ok then return nil end
    aimCachePart, aimCacheChar, aimCacheTime = bestPart, bestChar, now
    if bestPart and bestChar then
        return ApplyPrediction(bestPart.Position, bestChar)
    end
    return nil
end

-- ===== [v23] GUN AURA : ยิงรอบตัว 360 องศา ไม่ต้องเล็ง =====
-- เดิม Auto Shoot หาเป้าจาก "จุดเล็งบนจอ" (WorldToViewportPoint + วง FOV) = ศัตรูที่ไม่ได้อยู่บนจอ
-- (ข้างหลัง/ข้างตัว) ไม่มีทางโดน และต้องกดคลิกขวาเล็งเองก่อนถึงยิงได้
-- Gun Aura เปลี่ยนเป็นหาเป้าจาก "ระยะรอบตัวเราจริงๆ" (360 องศา) เลือกศัตรูที่ใกล้สุด
-- ในรัศมี Aura Range + เช็คกำแพงทุกเป้า (IsVisible เดิม = ตอนคว่ำหมุนเช็คจากปลายเท้าให้เองแล้ว)
-- แล้วให้ระบบยิงสังเคราะห์กดเล็ง+ยิงให้เอง และ hook กระสุนหลอกทิศไปที่เป้า = ยิงโดนโดยไม่ต้องเล็ง
-- เกณฑ์เป้าใช้ชุดเดียวกับ Silent Aim (Shoot Corpses / Ignore Team / Aim Part / Prediction ใช้ร่วมกัน)
local auraCache = { part = nil, char = nil, t = 0 }
local function GetGunAuraTarget()
    if not Settings.GunAura or not ClientHitboxes then return nil end

    local now = tick()
    if auraCache.part and auraCache.char and (now - auraCache.t) < 0.03 then
        return ApplyPrediction(auraCache.part.Position, auraCache.char)
    end

    local myChar = LocalPlayer.Character
    local myRoot = myChar and (myChar:FindFirstChild("HumanoidRootPart")
        or myChar:FindFirstChild("UpperTorso") or myChar:FindFirstChild("Torso"))
    if not myRoot then return nil end
    local myPos = myRoot.Position

    local ok, bestPart, bestChar = pcall(function()
        local best, bestChar2, bestDist = nil, nil, math.huge
        for char, folder in pairs(ClientHitboxes.folders) do
            if typeof(char) == "Instance" and char ~= LocalPlayer.Character then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum and (hum.Health > 0 or Settings.ShootCorpses)
                    and (char:GetAttribute("Downed") ~= true or Settings.ShootCorpses) then
                    if (not Settings.IgnoreTeam) or (not SameTeam(char)) then
                        for _, part in pairs(GetAimCandidates(char, folder)) do
                            local d = (part.Position - myPos).Magnitude
                            if d <= Settings.GunAuraRange and d < bestDist then
                                -- เช็คกำแพง = ยิงเฉพาะเป้าที่มองเห็นจริงเสมอ (ยิงไม่ทะลุกำแพง)
                                if (not Settings.VisibleCheck) or IsVisible(part.Position) then
                                    best, bestChar2, bestDist = part, char, d
                                end
                            end
                        end
                    end
                end
            end
        end
        return best, bestChar2
    end)

    if not ok then return nil end
    auraCache.part, auraCache.char, auraCache.t = bestPart, bestChar, now
    if bestPart and bestChar then
        return ApplyPrediction(bestPart.Position, bestChar)
    end
    return nil
end

local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
    local method = getnamecallmethod()
    if Unloaded then return oldNamecall(self, ...) end
    if not checkcaller() and (method == "ViewportPointToRay" or method == "ScreenPointToRay") and rawequal(self, Camera) then
        local ray = oldNamecall(self, ...)
        -- [v18] ตอนคว่ำหัวจมดิน: กล้อง/หัวจมใต้พื้น = กระสุนที่เริ่มจากกล้องชนพื้นตัวเองเสมอ
        -- ย้ายจุดเริ่มกระสุนไปที่ "ปลายเท้า" ที่โผล่พ้นพื้นแทน = ยิงออกจากตีน โดนเป้าปกติ
        -- (คงจุดเล็งเดิมไว้ที่ระยะ ~250 studs ไม่ให้เลื่อนเป้าเพราะย้ายต้นทาง)
        if spinFeetPos and Settings.SpinBulletsFromFeet ~= false then
            local okShift, shifted = pcall(function()
                local d = ray.Direction
                if d.Magnitude < 0.001 then return nil end
                local aimPoint = ray.Origin + d.Unit * 250
                local nd = aimPoint - spinFeetPos
                if nd.Magnitude < 0.001 then return nil end
                return Ray.new(spinFeetPos, nd.Unit)
            end)
            if okShift and shifted then ray = shifted end
        end
        if Settings.SilentAim then
            local targetPos = GetClosestTarget()
            if targetPos then
                local dir = targetPos - ray.Origin
                if dir.Magnitude > 0.01 then
                    return Ray.new(ray.Origin, dir.Unit)
                end
            end
        end
        -- [v23] Gun Aura: เปิดอยู่ = หลอกทิศกระสุนไปที่เป้ารอบตัว 360° เสมอ (ไม่ต้องเล็งบนจอ ศัตรูข้างหลังก็โดน)
        -- (Silent Aim เป้าบนจอมาก่อน = เปิดสองปุ่มพร้อมกัน เป้าที่เราเล็งอยู่มีสิทธิ์ก่อน)
        if Settings.GunAura then
            local auraPos = GetGunAuraTarget()
            if auraPos then
                local dir = auraPos - ray.Origin
                if dir.Magnitude > 0.01 then
                    return Ray.new(ray.Origin, dir.Unit)
                end
            end
        end
        return ray
    end
    return oldNamecall(self, ...)
end))

-- ===== NO RECOIL & NO SPREAD (v6 : 4 ชั้น แก้อาการ "บางทีได้บางทีไม่ได้") =====
-- ชั้น 1 : กวาดล้างค่า recoil/spread ในโมดูลของเกม (ClientState + Config ทุกตาราง) ทุกเฟรม
-- ชั้น 2 : หา spring ของปืน (recoilRot/cameraRecoil) = บล็อก impulse + เคลียร์ state ของ spring ทุกเฟรม
--          แม้เกมจะจับฟังก์ชัน spring เดิมไว้เรียกข้าม hook ของเรา ค่าก็ถูกเคลียร์ให้นิ่งก่อนเกมอ่านเสมอ
-- ชั้น 3 : ล็อกมุมกล้องขณะยิง - สาเหตุที่ v5 "บางทีได้บางทีไม่ได้" คือเกมเขียนกล้องหลังจังหวะที่เราจับมุม
--          หรือเราขยับเมาส์/นิ้วพอดีตอนยิง แรงดีดเลยกลายเป็นจุดตั้งต้นใหม่ ระบบคิดว่ากล้องนิ่ง = ไม่ดึงกลับ
--          v6 เก็บมุมกล้องที่ยอมรับไว้ตลอด (เปลี่ยนเฉพาะตอนเราขยับเอง) แล้วบังคับกล้องกลับมุมนั้นทุกเฟรมขณะยิง
-- ชั้น 4 : ล็อกถึง 2 จังหวะ (หลังกล้องเกม + หลังทุกอย่าง) ไม่ว่าเกมเขียนกล้องจังหวะไหนก็โดนดึงกลับ

pcall(function() RunService:UnbindFromRenderStep("VodkaNoRecoil") end)
pcall(function() RunService:UnbindFromRenderStep("VodkaNoRecoilLate") end)
pcall(function() RunService:UnbindFromRenderStep("VodkaNoRecoilLate2") end)

local lastShotTime = 0
local magDumpShotSeen = 0 -- [v9] จังหวะ "ยิงจริง" ล่าสุดสำหรับ Mag Dump (lastShotTime โดน input กด/ปล่อยรีเฟรชเยอะ จึงแยกตัวแปรกัน)
local lmbReal, lmbHeldVirtual = false, false
-- [v15] สถานะคลิกขวา (เล็ง/ADS): rmbReal = ผู้เล่นกดเอง | สคริปต์กดให้ = จด "เจ้าของ" ใน aimHeldOwner
-- เกมนี้ต้อง "กดคลิกขวาก่อนยิง" = ทุกการยิงสังเคราะห์ (Auto Shoot/Rapid Fire/Mag Dump) ต้องกดเล็งให้ก่อนด้วย
-- [v24] เดิมเก็บเป็น aimHeldVirtual true/false ตัวเดียว = ระบบไหนก็ปล่อยได้หมด ลูป Rapid Fire (ตอนปิดอยู่)
--       ปล่อยคลิกขวา "ทุกเฟรม" ทั้งที่ Auto Shoot/Gun Aura เพิ่งกดในเฟรมเดียวกัน = กด/ปล่อยวน 60 ครั้ง/วิ
--       สถานะเล็งของเกมกระพริบ = ยิงโดนบ้างเงียบบ้าง ("บางทียิงบางทีไม่ยิง") ตอนนี้ปล่อยได้เฉพาะเจ้าของ
local rmbReal = false
local aimHeldOwner = nil -- เจ้าของคลิกขวาที่สคริปต์กด: "rf" = Rapid Fire | "auto" = Auto Shoot/Gun Aura | "dump" = Mag Dump | nil = ไม่มีใครกด
local lastSynthAimChange = 0 -- เวลาสคริปต์กด/ปล่อยคลิกขวาเองล่าสุด (กันนับ event ตัวเองเป็นคลิกขวาของผู้เล่น)
local activeTouches = 0
local mouseMoved, camTouchMoved = false, false
local lockedRot = nil -- มุมกล้องที่ "ยอมรับ" ล่าสุด เปลี่ยนได้เฉพาะตอนผู้เล่นขยับกล้องเอง
local recoilRefs, spreadRefs = {}, {}
local recoilVecRefs, spreadVecRefs = {}, {} -- [v8] ค่า recoil/spread ที่เกมเก็บแบบ Vector3 (เดิมไม่จับ = สุ่มเบี่ยงขึ้นเหนือหัว)

local function IsFiringNow()
    return lmbReal or lmbHeldVirtual or activeTouches > 0 or (tick() - lastShotTime) < 0.35
end

-- จับ event เมาส์/นิ้ว เพื่อแยกให้ได้ว่า "กล้องขยับเพราะเราขยับเอง" หรือ "เกมดีดเอง"
-- [FIX v6] นิ้วที่วางบนปุ่ม UI (จอยเดิน/ปุ่มยิง) ไม่นับเป็นการหมุนกล้องอีกต่อไป
-- เดิม: เดิน+ยิงพร้อมกันบนมือถือ = นิ้วบนจอยขยับทุกเฟรม = ระบบคิดว่าเราหมุนกล้องเอง = ปล่อยให้ดีด
local camTouchIds = {}
local NRFireConn = UserInputService.InputBegan:Connect(function(input, gpe)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        lmbReal = true
        lastShotTime = tick()
    elseif input.UserInputType == Enum.UserInputType.MouseButton2 then
        -- [v15] จับคลิกขวาจริงของผู้เล่น (เกมต้องเล็งก่อนยิง) = สคริปต์จะไม่กดเล็งซ้ำทับ / ไม่ปล่อยของผู้เล่น
        if (tick() - lastSynthAimChange) > 0.15 then rmbReal = true end
    elseif input.UserInputType == Enum.UserInputType.Touch then
        activeTouches = activeTouches + 1
        lastShotTime = tick()
        if not gpe then
            camTouchIds[input.UserId or 0] = true -- นิ้วนอกปุ่ม UI = นิ้วที่ใช้หมุนกล้อง
        end
    end
end)
local NRFireEndConn = UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        lmbReal = false
        lastShotTime = tick() -- พึ่งปล่อยนัดสุดท้าย = แรงดีดยังไม่หาย ให้เกรซไว้
    elseif input.UserInputType == Enum.UserInputType.MouseButton2 then
        if (tick() - lastSynthAimChange) > 0.15 then rmbReal = false end
    elseif input.UserInputType == Enum.UserInputType.Touch then
        activeTouches = math.max(0, activeTouches - 1)
        lastShotTime = tick()
        camTouchIds[input.UserId or 0] = nil
    end
end)
local NRTouchConn = UserInputService.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        if camTouchIds[input.UserId or 0] and input.Delta.Magnitude > 0.01 then
            camTouchMoved = true -- ลากนิ้วนอก UI = หมุนกล้องเองจริง
        end
    elseif input.UserInputType == Enum.UserInputType.MouseMovement then
        if input.Delta.X ~= 0 or input.Delta.Y ~= 0 then
            mouseMoved = true
        end
    end
end)

-- [ชั้น 1] หาว่าโมดูลของเกมเก็บค่า recoil/spread ไว้ที่ field ไหนบ้าง (เปลี่ยนปืน = ค่าชุดใหม่ เลยต้องหาใหม่เรื่อยๆ)
local RECOIL_FIELD = {
    recoilpitch = true, recoilyaw = true, recoilroll = true, recoil = true,
    currentrecoil = true, camerarecoil = true, camrecoil = true, recoilamount = true,
    kickback = true, viewkick = true,
}
local SPREAD_FIELD = {
    spread = true, spreadrest = true, spreadmultiplier = true, spreadmodifier = true,
    currentspread = true, bloom = true, bloomamount = true, bloomscale = true,
}

-- ===== [v14] RAPID FIRE : รายชื่อ field "ค่าคงที่" ของดีเลย์/คูลดาวน์ยิงปืน =====
-- เกมเช็คว่ายิงนัดถัดไปได้ไหมโดยเทียบ "เวลายิงล่าสุด" กับ "ค่าคงที่" ตัวนี้ (เช่น Info.ShootCooldown)
-- Rapid Fire เปิด + กำลังยิง = เคลียร์ "ค่าคงที่" เป็น 0 = เกมคิดว่าผ่านคูลดาวน์แล้ว ยิงตามจังหวะแตะได้เลย
-- สำคัญ: ไม่แตะ field "เวลายิงล่าสุด/เวลายิงถัดไป" (lastShot/nextShot) เด็ดขาด
-- = เกมยังจับเวลายิงเองถูกต้อง สถานะปืนปกติเสมอ (ต่างจาก v12 ที่เคลียร์ค่าเวลาจนยิงนัดเดียวแล้วค้าง)
-- ปล่อยปุ่ม/ปิด Rapid Fire/ยันท์ = คืนค่าเดิมทันที (fireDelayOrig) ปืนกลับเป็นปืนปกติเหมือนไม่ได้แตะอะไร
local FIRE_DELAY_FIELD = {
    shootcooldown = true, quickshotcooldown = true, shotcooldown = true, firecooldown = true,
    attackcooldown = true, weaponcooldown = true,
    firedelay = true, shotdelay = true, shootdelay = true, attackdelay = true,
    fireinterval = true, shotinterval = true, shotwait = true, firewait = true,
    fireratedelay = true, cooldownremaining = true, cooldownleft = true,
}
local fireDelayRefs = {}   -- เจอในโมดูล CS/CFG (รีเฟรชทุกรอบ collectFields)
local fireDelayGCRefs = {} -- เจอจากการสแกน heap (getgc) = Info ของปืนที่เกมเก็บ "ที่อื่น" เช่นใน PlayerScripts
local fireDelayOrig = setmetatable({}, {__mode = "k"}) -- [ตาราง] = {[field] = ค่าเดิม} ไว้คืนค่า (weak key = ปืนเก่าถูกเก็บกวาดเอง)
local fireDelayDirty = false -- เคลียร์ค่าค้างอยู่ไหม (คืนค่ารอบเดียวพอ ไม่ต้องวนทุกเฟรม)
local function restoreFireDelays()
    for tbl, fields in pairs(fireDelayOrig) do
        for k, v in pairs(fields) do
            pcall(function()
                if tbl[k] == 0 then tbl[k] = v end -- คืนเฉพาะช่องที่เราเคลียร์เป็น 0 ไว้ (ค่าที่เกมเขียนทับไปเองไม่แตะ)
            end)
        end
    end
    fireDelayDirty = false
end

local function collectFields()
    recoilRefs, spreadRefs = {}, {}
    recoilVecRefs, spreadVecRefs = {}, {}
    -- [v14] รายการ CS/CFG สร้างใหม่ทุกรอบสแกน ยกเว้นตอนกำลังยิงอยู่ (ค่าโดนเคลียร์เป็น 0 ค้าง = สแกนใหม่จะได้รายการว่างเปล่า)
    if not (Settings.RapidFire and IsFiringNow()) then
        fireDelayRefs = {}
    end
    local visited = {}
    local function scanTable(tbl, depth)
        if type(tbl) ~= "table" or depth > 4 then return end
        if visited[tbl] then return end
        visited[tbl] = true
        for k, v in pairs(tbl) do
            local lk = string.lower(tostring(k))
            if type(v) == "number" then
                if RECOIL_FIELD[lk] then
                    table.insert(recoilRefs, {tbl, k})
                elseif SPREAD_FIELD[lk] then
                    table.insert(spreadRefs, {tbl, k})
                elseif FIRE_DELAY_FIELD[lk] and (not Settings.RapidFire or not IsFiringNow()) and v >= 0.01 then
                    -- [v14] เก็บเฉพาะตอนไม่ได้ยิง = กันจดค่า 0 ที่เราเคลียร์ไว้ทับค่าเดิม + ข้ามค่าเริ่มต้น 0
                    table.insert(fireDelayRefs, {tbl, k})
                    if fireDelayOrig[tbl] == nil then fireDelayOrig[tbl] = {} end
                    if fireDelayOrig[tbl][k] == nil then fireDelayOrig[tbl][k] = v end
                end
            elseif typeof(v) == "Vector3" then
                -- [v8] เกมบางเกมเก็บ spread/recoil เป็น Vector3 เดิมปล่อยผ่าน = กระสุนสุ่งเบี่ยงรวมถึงเบี่ยงขึ้นเหนือหัว
                if SPREAD_FIELD[lk] then
                    table.insert(spreadVecRefs, {tbl, k})
                elseif RECOIL_FIELD[lk] then
                    table.insert(recoilVecRefs, {tbl, k})
                end
            elseif type(v) == "table" then
                scanTable(v, depth + 1)
            end
        end
    end
    pcall(function()
        scanTable(CS, 1)
        -- [FIX v6] เดิมสแกนแค่ CFG.Global = เจอค่า recoil เฉพาะบางปืน สแกนทั้งโมดูลแทน
        if CFG then scanTable(CFG, 1) end
    end)
end

-- [ชั้น 2] หา spring ของปืนในหน่วยความจำ (getgc) แล้ว hook + จด state ที่ต้องเคลียร์ทุกเฟรม
local hookedSprings = setmetatable({}, {__mode = "k"})
local springStateRefs = setmetatable({}, {__mode = "k"}) -- [spring] = รายชื่อ field ที่เป็นตัวแรงดีด (weak key = spring ตายเก็บกวาดได้)
local springStateList = {} -- [v7 PERF] array สำหรับวนทุกเฟรม (เร็วกว่า pairs บน hash และไม่สร้างขยะ)
local RECOIL_SPRING = {
    recoilrot = true, camerarecoil = true, recoilpos = true, recoil = true,
    camrecoil = true, recoilkick = true, viewkick = true, kickback = true,
    camkick = true, springrecoil = true, aimpunch = true,
}
local SPRING_STATE_FIELD = {
    pos = true, vel = true, force = true, accel = true, offset = true,
    current = true, velocity = true, position = true, acceleration = true,
}

local function hookSpring(spring)
    if hookedSprings[spring] then return end
    hookedSprings[spring] = true
    pcall(function()
        -- จด field ตัวแรงดีดไว้เคลียร์ทุกเฟรม = แม้เกมเรียกฟังก์ชันเดิม (ข้าม hook) ค่าก็นิ่งอยู่ดี
        local fields = {}
        for k, v in pairs(spring) do
            if SPRING_STATE_FIELD[string.lower(tostring(k))] and (type(v) == "number" or typeof(v) == "Vector3") then
                table.insert(fields, k)
            end
        end
        if #fields > 0 and springStateRefs[spring] == nil then
            springStateRefs[spring] = fields
            table.insert(springStateList, {spring, fields})
        end
    end)
    local oldShove = spring.shove
    if type(oldShove) == "function" then
        spring.shove = function(...)
            if Settings.NoRecoil and not Unloaded then return end
            return oldShove(...)
        end
    end
end

-- [v8 FIX กระตุกเป็นช่วง] เดิม getgc(true) กวาด heap ทั้งกองจบใน "เฟรมเดียว" (และยังมีรอบสำรองยิงทุก 12 วิ)
-- เครื่องมือถือ/executor ช้าๆ หนึ่งรอบกินหลักร้อย ms = เกมกระตุกเป็นจังหวะสม่ำเสมอพอดี ๆ
-- v8: ตัดเป็นชุดละ ~3000 object แล้วคายเฟรมระหว่างชุด (task.wait) = ครบทุก object เท่าเดิม แต่ไม่กินเฟรมเดียว
local nrScanActive = false
local function tryHookObject(obj)
    -- รูปแบบ 1: กล่องรวม spring เช่น viewmodel.Springs.RecoilRot
    local springsBox = rawget(obj, "Springs") or rawget(obj, "springs")
        or rawget(obj, "viewmodelSprings") or rawget(obj, "cameraSprings") or rawget(obj, "gunSprings")
    if type(springsBox) == "table" then
        for name, spring in pairs(springsBox) do
            local lname = string.lower(tostring(name))
            if type(spring) == "table" and RECOIL_SPRING[lname] then
                hookSpring(spring)
            end
        end
    end
    -- รูปแบบ 2: field ชื่อ recoil ตรงๆ ในโมดูล เช่น Camera.RecoilSpring = spring
    for name, v in pairs(obj) do
        local lname = string.lower(tostring(name))
        if type(v) == "table" and RECOIL_SPRING[lname] then
            hookSpring(v)
        end
    end
end

local function scanSprings()
    if Unloaded or not getgc or nrScanActive then return end
    nrScanActive = true
    task.spawn(function()
        local ok, objs = pcall(getgc, true)
        if not ok or objs == nil then nrScanActive = false return end
        if type(objs) == "table" then
            local total = #objs
            local i = 1
            while i <= total and not Unloaded do
                local stop = math.min(i + 2999, total)
                for j = i, stop do
                    local obj = objs[j]
                    if type(obj) == "table" then
                        pcall(tryHookObject, obj)
                    end
                end
                i = stop + 1
                task.wait() -- คาย 1 เฟรมต่อชุด = FPS ไม่ดิ่งเป็นช่วง
            end
        else
            -- [v11 FIX กระตุก] executor บางตัวคืน iterator function:
            -- เดิมวน heap ทั้งกองจบใน pcall เดียว = กินเฟรมเดียวจบ จอกระตุกแรงพอดีจังหวะสแกน
            -- แก้เป็นนับชุดละ 2000 object แล้วคาย 1 เฟรม = ครบทุก object เท่าเดิมแต่ FPS ไม่ดิ่ง
            local count = 0
            for _, obj in getgc(true) do
                if Unloaded then return end
                if type(obj) == "table" then
                    pcall(tryHookObject, obj)
                end
                count = count + 1
                if count % 2000 == 0 then task.wait() end
            end
        end
        nrScanActive = false
    end)
end

-- ถ้าเข้าห้องใหม่แล้วโมดูลยังไม่โหลด ลอง require ใหม่ (เดิมโหลดพลาด = No Recoil เงียบทั้งรอบ)
local function tryRequireModules()
    if CS then return end
    pcall(function()
        local Weapons = ReplicatedStorage:WaitForChild("Weapons", 1)
        if Weapons then
            CS = require(Weapons:WaitForChild("ClientState"))
            CFG = require(Weapons:WaitForChild("Config"))
        end
    end)
end

-- [ชั้น 1+2] ทำงานทุกเฟรม "ก่อน" ระบบกล้องของเกมรัน: เคลียร์ค่า recoil/spread + state ของ spring
RunService:BindToRenderStep("VodkaNoRecoil", Enum.RenderPriority.Camera.Value - 1, function()
    if Unloaded then return end
    pcall(function()
        if Settings.NoRecoil then
            for i = 1, #recoilRefs do
                local ref = recoilRefs[i]
                local cur = ref[1][ref[2]]
                if type(cur) == "number" and cur ~= 0 then
                    lastShotTime = tick() -- เจอแรงดีดที่เพิ่งเกิด = จับจังหวะยิงไว้ให้ชั้น 3 ใช้
                    magDumpShotSeen = tick() -- [v9] จับนัดจริงให้ Mag Dump ด้วย
                    ref[1][ref[2]] = 0
                end
            end
            -- [v8] recoil แบบ Vector3 = เคลียร์เป็นศูนย์ด้วย (ครอบคลุมทุกรูปแบบที่เกมเก็บค่า)
            for i = 1, #recoilVecRefs do
                local ref = recoilVecRefs[i]
                local cur = ref[1][ref[2]]
                if typeof(cur) == "Vector3" and cur ~= Vector3.zero then
                    lastShotTime = tick()
                    magDumpShotSeen = tick() -- [v9]
                    ref[1][ref[2]] = Vector3.zero
                end
            end
            -- [ชั้น 2] เคลียร์ state ของ spring ทุกเฟรม = แรงดีดที่หลุด hook ก็ถูกเคลียร์ก่อนเกมอ่าน
            -- [v7 PERF] วนผ่าน array แทน pairs บน hash ทุกเฟรม
            for li = 1, #springStateList do
                local spring, fields = springStateList[li][1], springStateList[li][2]
                for i = 1, #fields do
                    local k = fields[i]
                    local v = spring[k]
                    if typeof(v) == "Vector3" then
                        if v.Magnitude > 0 then spring[k] = Vector3.zero end
                    elseif type(v) == "number" then
                        if v ~= 0 then spring[k] = 0 end
                    end
                end
            end
            -- บางเกมดีดผ่าน Humanoid.CameraOffset แทนกล้องตรงๆ = เคลียร์ตอนกำลังยิง
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum and IsFiringNow() and hum.CameraOffset.Magnitude > 0.001 then
                hum.CameraOffset = Vector3.zero
            end
        end
        -- [FIX ยิงไกล] ต้องรีเซ็ต spread ตอน Silent Aim เปิดด้วย
        -- ไม่งั้นเกมสุ่มเบี่ยงกระสุนหลังจากเราเปลี่ยนทิศยิงแล้ว = ยิงไกลปืนหลุด/ดาเมจไม่ขึ้น
        -- [v8] เพิ่ม AutoShoot เข้าเงื่อนไข = ยิงอัตโนมัติก็ไม่มี spread หลุดเป้า
        -- [v10] เพิ่ม NoSpread เข้าเงื่อนไข = ปุ่ม No Spread แยกทำงานได้แม้ปิด No Recoil/Silent Aim
        -- [v12] เพิ่ม RapidFire = ยิงรัวเกินเรทปกติ bloom จะสะสมเร็ว เคลียร์ความกระจายควบคู่กันไป
        if Settings.NoRecoil or Settings.SilentAim or Settings.AutoShoot or Settings.NoSpread or Settings.RapidFire then
            for i = 1, #spreadRefs do
                local ref = spreadRefs[i]
                if type(ref[1][ref[2]]) == "number" then
                    ref[1][ref[2]] = 0
                end
            end
            -- [v8] spread แบบ Vector3 = เคลียร์ให้เป็นศูนย์ด้วย ไม่งั้นยิงแล้วสุ่มเบี่ยงขึ้นเหนือหัว
            for i = 1, #spreadVecRefs do
                local ref = spreadVecRefs[i]
                if typeof(ref[1][ref[2]]) == "Vector3" then
                    ref[1][ref[2]] = Vector3.zero
                end
            end
        end
        -- ===== [v14] RAPID FIRE ปลดคูลดาวน์ปืน (ทำงานทุกเฟรมเฉพาะตอนกำลังยิง) =====
        -- เคลียร์เฉพาะ "ค่าคงที่" คูลดาวน์/ดีเลย์ของปืนเป็น 0 = เกมอนุญาตให้ยิงนัดถัดไปได้ทันทีตามจังหวะแตะ
        -- ไม่ยุ่งเวลายิงล่าสุดของเกม = สถานะปืนถูกต้อง ไม่มีอาการยิงนัดเดียวแล้วค้างแบบ v12
        if Settings.RapidFire and IsFiringNow() then
            for i = 1, #fireDelayRefs do
                local ref = fireDelayRefs[i]
                local cur = ref[1][ref[2]]
                if type(cur) == "number" and cur ~= 0 then
                    ref[1][ref[2]] = 0
                    fireDelayDirty = true
                end
            end
            for i = 1, #fireDelayGCRefs do
                local ref = fireDelayGCRefs[i]
                local cur = ref[1][ref[2]]
                if type(cur) == "number" and cur ~= 0 then
                    ref[1][ref[2]] = 0
                    fireDelayDirty = true
                end
            end
        elseif fireDelayDirty then
            restoreFireDelays() -- ปล่อยปุ่ม/ปิด RF = คืนค่าดีเลย์เดิมทันที ปืนกลับสู่ความเร็วปกติ
        end
    end)
end)

-- [ชั้น 3] ล็อกมุมกล้องขณะยิง - FIX อาการ "บางทีได้บางทีไม่ได้" (กลไกเดิมของ v6)
-- เก็บมุมกล้องที่ยอมรับ (lockedRot) ไว้ตลอด อัปเดตเฉพาะตอนผู้เล่นหมุนกล้องเอง
-- ขณะยิงและไม่ได้หมุนกล้อง = บังคับกล้องกลับมุมนั้นทุกเฟรม ไม่มีทางเลี่ยน
-- [v7 PERF] ล็อกจังหวะเดียว (Last+500 = หลังทุกอย่าง) พอแล้ว ไม่ต้องล็อก 2 จังหวะพร้อมกัน
-- เหตุผล: ภาพที่จอแสดงคือสภาพกล้อง "หลัง callback ตัวสุดท้าย" เกมเขียนกล้องก่อนหน้านั้นจังหวะไหนก็โดนดึงกลับเสมอ
-- เดิม bind 2 ตัวรันงานเดียวกันทุกเฟรม = แรงเปล่า 2 เท่า (และ GetMouseDelta ก็เรียกซ้ำ)
local function NR_LateStep()
    if Unloaded then return end
    if not (Settings.NoRecoil and Settings.NoCameraKick) then
        lockedRot = nil
        mouseMoved = false
        camTouchMoved = false
        return
    end
    local moving = mouseMoved or camTouchMoved
    if not moving then
        pcall(function()
            local md = UserInputService:GetMouseDelta()
            if md.X ~= 0 or md.Y ~= 0 then moving = true end
        end)
    end
    local cur = Camera.CFrame
    if not IsFiringNow() or moving then
        lockedRot = cur.Rotation -- ไม่ได้ยิง / เราหมุนกล้องเอง = ยอมรับมุมปัจจุบันเป็นจุดตั้งต้น
    else
        if lockedRot == nil then lockedRot = cur.Rotation end
        pcall(function()
            Camera.CFrame = CFrame.new(cur.Position) * lockedRot
        end)
    end
    mouseMoved = false
    camTouchMoved = false
end
RunService:BindToRenderStep("VodkaNoRecoilLate", Enum.RenderPriority.Last.Value + 500, NR_LateStep)

-- [v8 PERF] หมุนหลังบ้านแบบ event-driven เท่าที่จำเป็น
-- สาเหตุ "กระตุกเป็นช่วง" ที่ยังหลงเหลือใน v7: รอบสำรองยังสแกน getgc ใหญ่ "ทุก 12 วินาที" ตอน No Recoil เปิด
-- = กระตุกสม่ำเสมอทุก ~12 วิ พอดี ๆ (บวกกับตอนเปลี่ยนปืน/รีสปอร์น)
-- v8: ตัดรอบสำรอง 12 วิทิ้ง + สแกนแบบค่อยๆ ข้ามเฟรม (ใน scanSprings) + จับเฉพาะ viewmodel จริง (Model เท่านั้น)
-- สแกนใหม่เฉพาะจังหวะสำคัญ = เปิด No Recoil / รีสปอร์น / เปลี่ยนปืน / ยังหา spring ไม่เจอเลย (รอบยาว 30 วิ)
local lastNRScan = 0
local nrEmptyFallbacks = 0 -- [v11] นับรอบสแกน fallback ที่หา spring ไม่เจอ (กันสแกนเปล่าวนทุก 30 วิ = กระตุกเป็นช่วง)
local function doNRScan(_reason)
    if Unloaded then return end
    detectWeaponStats() -- [v8] อัปเดตความเร็วกระสุนจริงด้วย (เบามาก = เดินตาราง Config ไม่กินเวลา)
    collectFields()
    if Settings.NoRecoil then scanSprings() end
    -- เก็บกวาดรายการ spring ตัวเก่าที่หายไปออกจาก array ที่ใช้ทุกเฟรม (weak map เหลือแค่ตัวที่ยังมีชีวิต)
    local fresh = {}
    for spring, fields in pairs(springStateRefs) do
        table.insert(fresh, {spring, fields})
    end
    springStateList = fresh
    lastNRScan = tick()
    -- [v11] เจอ spring = รีเซ็ตนับ / fallback รอบไหนยังไม่เจอ = นับเพิ่ม (ครบ 5 รอบ = หยุดสแกน fallback อัตโนมัติ)
    if #springStateList > 0 then
        nrEmptyFallbacks = 0
    elseif _reason == "fallback" then
        nrEmptyFallbacks = nrEmptyFallbacks + 1
    end
end

-- ===== [v14] สแกน heap (getgc) หาตาราง Info/Config ของปืนที่เกมเก็บ "ที่อื่น" (ไม่ได้อยู่ใน CS/CFG) =====
-- เช่น เกมระบบ ClientItem ที่เก็บ Info.ShootCooldown ไว้ในโมดูลฝั่ง PlayerScripts - เจอยังไงก็เคลียร์ได้
-- สแกนแบบค่อยๆ ข้ามเฟรมเหมือน scanSprings = ไม่กระตุก | ทำงานเฉพาะ Rapid Fire เปิด "และไม่ได้ยิงอยู่"
-- (สแกนตอนกำลังยิงไม่ได้ = ค่าที่โดนเคลียร์เป็น 0 แล้วจะถูกจดค่าเดิมผิดเป็น 0)
local rfScanActive = false
local rfEmptyScans = 0 -- [v14] นับรอบสแกนที่หา field คูลดาวน์ไม่เจอ (ครบ 3 รอบ = หยุดเอง กันสแกนเปล่าวนไม่จบ)
local function tryCollectFireFields(obj)
    for k, v in pairs(obj) do
        local lk = string.lower(tostring(k))
        if FIRE_DELAY_FIELD[lk] and type(v) == "number" and v >= 0.01 and v <= 3600 then
            table.insert(fireDelayGCRefs, {obj, k})
            rfEmptyScans = 0
            if fireDelayOrig[obj] == nil then fireDelayOrig[obj] = {} end
            if fireDelayOrig[obj][k] == nil then fireDelayOrig[obj][k] = v end
        end
    end
end
local function scanFireFields(_reason)
    if Unloaded or not Settings.RapidFire or not getgc or rfScanActive then return end
    if IsFiringNow() then return end
    rfScanActive = true
    task.spawn(function()
        fireDelayGCRefs = {} -- สร้างรายการใหม่จากสแกนล่าสุดเสมอ (ตารางปืนเก่าที่หมดอายุหล่นหายเอง)
        local ok, objs = pcall(getgc, true)
        if ok and type(objs) == "table" then
            local total = #objs
            local i = 1
            while i <= total and not Unloaded do
                local stop = math.min(i + 2999, total)
                for j = i, stop do
                    local obj = objs[j]
                    if type(obj) == "table" then
                        pcall(tryCollectFireFields, obj)
                    end
                end
                i = stop + 1
                task.wait()
            end
        else
            local count = 0
            for _, obj in getgc(true) do
                if Unloaded then rfScanActive = false return end
                if type(obj) == "table" then
                    pcall(tryCollectFireFields, obj)
                end
                count = count + 1
                if count % 2000 == 0 then task.wait() end
            end
        end
        rfScanActive = false
    end)
end

-- จับ "เปลี่ยนปืน/เปลี่ยน viewmodel": เกมส่วนใหญ่ยัด model ปืนเข้า Camera
-- [v8] รับเฉพาะ Model เท่านั้น + debounce 3 วิ = เกมยัด effect/shake ใส่ Camera ถี่ๆ ไม่ทำให้สแกนรัวจนกระตุก
local NRCamChildConn
pcall(function()
    NRCamChildConn = Camera.ChildAdded:Connect(function(child)
        -- [v14] Rapid Fire ก็ต้องรีสแกนตอนเปลี่ยนปืนเหมือนกัน (จับคูลดาวน์ของปืนใหม่ทันที ไม่ต้องรอรีสปอร์น)
        if Unloaded or (not Settings.NoRecoil and not Settings.RapidFire) then return end
        if not child:IsA("Model") then return end
        task.delay(1, function()
            if not Unloaded and (Settings.NoRecoil or Settings.RapidFire) and (tick() - lastNRScan) > 3 then
                doNRScan("viewmodel")
                pcall(scanFireFields, "viewmodel") -- [v14] หา Info/คูลดาวน์ของปืนใหม่จาก heap ด้วย
            end
        end)
    end)
end)

local NRSpawnConn = LocalPlayer.CharacterAdded:Connect(function()
    task.delay(1.5, function() doNRScan("respawn") end)
end)

task.spawn(function()
    while not Unloaded do
        if not CS then
            tryRequireModules()
            if CFG then detectWeaponStats() end -- [v8] CFG เพิ่งโหลดได้ = หาความเร็วกระสุนรอบแรก
        end
        -- [v8] รอบสำรองเฉพาะกรณี "ยังไม่เคยเจอ spring เลย" และ No Recoil เปิดอยู่ ทุก 30 วิ
        -- (เดิมสแกนใหญ่ทุก 12 วิแม้หาเจอแล้ว = ตัวการกระตุกเป็นช่วงที่ยังหลงเหลือ)
        -- [v11] จำกัดรอบ fallback: สแกนหา spring ไม่เจอ 5 รอบติด = หยุดเอง (จะสแกนใหม่เมื่อเปิดปุ่ม No Recoil อีกครั้ง/รีสปอร์น/เปลี่ยนปืน)
        if Settings.NoRecoil and #springStateList == 0 and nrEmptyFallbacks < 5 and (tick() - lastNRScan) > 30 then
            doNRScan("fallback")
        end
        -- [v14] Rapid Fire: ยังจับ field คูลดาวน์ปืนไม่ได้เลย (โมดูลเพิ่งโหลด/เพิ่งถือปืน) = ลองใหม่ทุก ~8 วิเฉพาะตอนไม่ได้ยิง
        -- หาไม่เจอ 3 รอบติด = หยุดเอง (เกมนี้ไม่มี field แบบนี้ให้หา กันสแกนเปล่าวนไม่จบจนกระตุกเป็นช่วง)
        if Settings.RapidFire and #fireDelayRefs == 0 and #fireDelayGCRefs == 0 and rfEmptyScans < 3 and (tick() - lastNRScan) > 8 then
            doNRScan("rffallback")
            pcall(scanFireFields, "rffallback")
            rfEmptyScans = rfEmptyScans + 1
        end
        task.wait(3)
    end
end)
doNRScan("init")

-- ===== AUTO SHOOT (ยิงอัตโนมัติเมื่อมีเป้าใน FOV และมองเห็นจริง) =====
-- [v15] เกมนี้ต้อง "กดคลิกขวา (เล็ง) ก่อนยิง" = ก่อนกดยิงสังเคราะห์ทุกครั้งต้องกดเล็งให้ก่อน
--       (เดิมกดแต่ปุ่มซ้าย = เกมไม่ยอมยิง ทั้งที่จับเป้า/เช็คกำแพงถูกแล้ว) ไม่มีเป้า = ปล่อยทั้งปุ่มยิง+คลิกขวา
-- [v24] AMMO_FIELD + collectAmmoCandidates + DumpShotDetected = ย้ายขึ้นมาไว้เหนือลูปยิงอัตโนมัติ (เดิมอยู่ลงไปในส่วน Mag Dump)
-- = ลูป Auto Shoot/Gun Aura ใช้จับ "ค่ากระสุนจริง" เป็นจังหวะยิงได้ (Lua เรียกใช้ local ได้เฉพาะตัวที่ประกาศก่อนหน้า)
local AMMO_FIELD = {
    ammo = true, ammocount = true, currentammo = true, ammoamount = true,
    mag = true, magazine = true, magazinecount = true, magazineammo = true,
    clip = true, clipammo = true, currentmag = true, bullets = true, rounds = true,
}

local function collectAmmoCandidates()
    local cands = {}
    pcall(function()
        if not CS then return end
        local visited = {}
        local function scanAmmo(tbl, depth)
            if type(tbl) ~= "table" or depth > 4 or visited[tbl] then return end
            visited[tbl] = true
            for k, v in pairs(tbl) do
                local lk = string.lower(tostring(k))
                if type(v) == "number" then
                    if AMMO_FIELD[lk] and v >= 0 and v <= 1000 then
                        cands[#cands + 1] = { ref = tbl, key = k }
                    end
                elseif type(v) == "table" then
                    scanAmmo(v, depth + 1)
                end
            end
        end
        scanAmmo(CS, 1)
    end)
    return cands
end

-- เจอค่า recoil ค้างในโมดูลเกม = เพิ่งยิงไม่นาน (ใช้ได้ตอน No Recoil ปิด เพราะไม่มีตัวเคลียร์ค่าให้)
local function DumpShotDetected()
    for i = 1, #recoilRefs do
        local r = recoilRefs[i]
        local ok, v = pcall(function() return r[1][r[2]] end)
        if ok and type(v) == "number" and v ~= 0 then return true end
    end
    for i = 1, #recoilVecRefs do
        local r = recoilVecRefs[i]
        local ok, v = pcall(function() return r[1][r[2]] end)
        if ok and typeof(v) == "Vector3" and v.Magnitude > 0.0001 then return true end
    end
    return false
end

-- [v24] สถานะเครื่องยิงของ Gun Aura (จังหวะจากค่ากระสุนจริง + watchdog กดคลิกขวาใหม่เมื่อเกมปลดเล็งเงียบๆ)
local auraFire = {
    snap = {}, -- ช่องกระสุนจริงที่จับได้ {ref = ตาราง, key = ชื่อ field, prev = ค่ารอบก่อน}
    hasRefs = false, -- จับช่องกระสุนสำเร็จไหม (จับไม่ได้ = ใช้จังหวะเวลาสำรอง)
    capAt = 0, -- เวลาจับสแนปช็อตล่าสุด
    tapDown = false, -- กดยิงอยู่ไหม (สถานะแตะของ Aura แยกจากโหมด Auto Shoot เดิม)
    tapPhaseAt = 0, -- เวลาเริ่มกดครั้งล่าสุด
    tapNext = 0, -- เวลาที่แตะครั้งถัดไปอนุญาต
    lastShotAt = 0, -- เวลาล่าสุดที่เห็นกระสุนลดลง/recoil = ยิงออกจริง
    lastSeenAt = 0, -- เวลาล่าสุดที่มีเป้า (ห่างหายเกิน 0.4 วิ = เริ่มจังหวะใหม่ จับสแนปช็อตกระสุนใหม่)
    reAimAt = 0, -- เวลาบังคับกดคลิกขวาใหม่ล่าสุด (คูลดาวน์ 0.6 วิ กันกด/ปล่อยวนไม่จบ)
    forceRecapture = false, -- [v25] ธงให้จับสแนปช็อตกระสุนใหม่ (watchdog ตั้ง / จับแล้วเคลียร์)
    tapEver = false, -- [v25] เคยแตะยิงแล้วตั้งแต่จับช่องกระสุนรอบนี้ไหม (กัน watchdog ลั่นก่อนแตะแรก)
    -- [v37] สถานะเครื่องยิง Remote ของ Aura AUTO (ยิงผ่าน Remotes.Fire แบบเดียวกับ Rapid Fire v32+ = ไม่มีการสั่งคลิกใดๆ)
    ownAim = false, -- Aura เป็นคนส่ง AimFlag(true) เองไหม (หยุดยิง = คืนค่า false เฉพาะที่ตัวเองส่ง ไม่ยุ่งของผู้เล่น/Rapid Fire)
    nextShotAt = 0, -- เวลาที่อนุญาตให้ส่งนัดถัดไป (ความรัวตามสไลเดอร์ RF Rate นัด/วิ)
    sawAmmoOnce = false, -- เคยเห็นช่องกระสุนที่จับไว้มีค่ามากกว่า 0 แล้ว (กันช่องค่า 0 หลอกที่ไม่ใช่แม็กปืนที่ถือ = หยุดยิงตาย)
    wasAura = false, -- กำลังอยู่ในจังหวะยิงของ Aura ไหม (เริ่มจังหวะใหม่ = จับสแนปช็อตกระสุนใหม่ + ยิงนัดแรกทันที)
    -- [v38] เครื่องยิงจริงของ Aura AUTO: กดคลิกขวา (เล็ง) ค้าง + แตะคลิกซ้ายตามอัตรา RF Rate ผ่านอินพุตเอนจินของเกม
    -- = เกมยิงเองทุกค่า (มีเสียงปืน/มีดาเมจ/กระสุนจริงลด/รีโหลดเอง) แล้ว hook เดิม (v23) หลอกทิศกระสุนเข้าเป้ารอบตัว 360°
    aimDown = false, -- Aura กดคลิกขวา (เล็ง) ค้างอยู่ไหม (อินพุตเอนจิน v38)
    lmbDown = false, -- Aura กดคลิกซ้าย (ยิง) ค้างอยู่ไหม (ระหว่างจังหวะแตะ)
    tapStartAt = 0, -- เวลาเริ่มกดคลิกซ้ายของแตะปัจจุบัน (กดค้าง 0.03 วิ ต่อแตะ เหมือนจังหวะแตะของ Auto Shoot เดิม)
    aimPressedAt = 0, -- เวลาที่เพิ่งกดเล็งให้ล่าสุด (หน่วงแตะแรก 0.1 วิ + grace ของ watchdog)
    hold = nil, -- ค่ากล้อง/ความเร็ว "ก่อนเล็ง" {fov=, camOff=, walk=} ระหว่าง Aura กดเล็งค้าง = คืนค่าพวกนี้ทุกเฟรม (กล้อง/ความเร็วเหมือนไม่ได้เล็ง)
    lastAmmoDropAt = 0, -- เวลาล่าสุดที่เห็นกระสุนลด = ยิงออกจริง (watchdog เงียบเกิน 1 วิ = ปล่อยเล็งกดใหม่ให้สด)
    fallbackRemote = false, -- ตัวรันไม่มีชั้นอินพุตเอนจินเลย (VIM/mouse กดไม่ได้ครบ 3 ครั้งติด) = ตกกลับยิงผ่าน Remote แบบ v37 เดิม
    tapMiss = 0, -- นับครั้งที่กดคลิกซ้ายผ่านชั้นอินพุตไม่สำเร็จติดกัน
    aimMiss = 0, -- นับครั้งที่กดคลิกขวา (เล็ง) ผ่านชั้นอินพุตไม่สำเร็จติดกัน
}

local fireDown = false
local lastTapStart = 0
local lastTapEnd = 0
local lastSynthFireChange = 0 -- [v9] เวลาที่เครื่องยิงเรียกเกมกด/ปล่อยล่าสุด (กันนับ echo ของตัวเองเป็น "แตะยิงของผู้เล่น")
local magDumpActive = false   -- [v9] กำลัง Mag Dump อยู่ไหม (ประกาศไว้ก่อน = AutoShoot งดแย่งปุ่มยิงระหว่าง dump)

-- ===== [v25][v29] สถานะโฟกัสของเกม: พับจอ/สลับไปแอปอื่น = ลูปยิงทุกตัวพัก ไม่เรียกเกมกดระหว่างนั้น =====
-- [v29] ตัดระบบเฝ้าจอ echo/กัน Alt ของ v27/v28 ออกทั้งชุด เพราะสคริปต์ไม่ฉีดปุ่มออกนอกเกมอีกต่อไป
-- เหลือแค่ธงให้ลูปยิงพักตอนพับจอ = กันเกมยิงไปด้วยตอนผู้เล่นไม่ได้อยู่ในเกม
local appFocus = {
    unfocused = false, -- true = เกมถูกพับจอ/สลับไปแอปอื่นอยู่
    leaveConn = nil, -- event ตอนออกจากแอป (WindowFocusReleased)
    backConn = nil, -- event ตอนกลับเข้าเกม (WindowFocused)
}

-- ===== [v29] เครื่องยิงแบบ "เกมเป็นคนกด" = สคริปต์เลิกฉีดคลิกออกนอกเกมเด็ดขาด =====
-- ต้นเหตุจริงของ "แค่รันก็จอรวน / พับจอเด้งกลับหน้าโรบอค / Alt+Tab รวน" (v25-v28 แก้ไม่หาย):
-- ปุ่มยิง/คลิกขวาที่สคริปต์ฉีดด้วย mouse1press/mouse2press/VirtualInputManager เป็น "อินพุตระดับหน้าจอ"
-- พอสลับหน้าต่าง คลิกที่ฉีด (รวมถึง event ปล่อยปุ่มที่ระบบปล่อยค้างให้ตอนสลับแอป ซึ่งยิงออกมาทุกครั้ง
-- แม้ตอนรันสดๆ จะไม่ได้เปิดฟังชั่นไหนเลย) หลุดไปโดนหน้าสลับแอป/แอปอื่น = จอรวน วนไม่จบ
-- วิธีใหม่ตามที่ผู้เล่นสั่ง "ไม่ให้สคริปต์สั่งกด ให้เกมเป็นคนกดเอง" ด้วย 2 ชั้น (ทุกชั้นอยู่ในเกมล้วนๆ
-- = ไม่มีทางหลุดออกไปโดนแอปอื่นได้อีก ต่อให้พับจอ/Alt+Tab เมื่อไหร่ก็ตาม):
--   ชั้น 1: hook ฟังก์ชัน Input ของปืนในเกม จด "ตัวอย่างการเรียกจริง" ที่เกมเรียกเองเมื่อผู้เล่นกดยิง/
--           คลิกขวาเอง แล้วเวลาจะยิง = เรียกฟังก์ชันตัวเดียวกันของเกมกลับ (เกมเห็นเหมือนผู้เล่นกดเอง)
--   ชั้น 2: ยังไม่มีตัวอย่าง (ผู้เล่นยังไม่เคยกดในรอบนี้) หรือชั้น 1 เรียกแล้วเกมไม่ยิงจริง
--           = คลิกผ่าน VirtualUser (เอนจินของโรบล็อกเอง) เกมรับเหมือนคลิกจริง แต่ไม่มีทางไปโดนหน้าต่างอื่น
-- ลำดับเป้า/จังหวะแตะ/watchdog/เจ้าของปุ่มของทุกระบบเดิม (Auto Shoot/Gun Aura/Rapid Fire/Mag Dump)
-- คงเดิมเป๊ะ เปลี่ยนแค่ "ตัวกดปุ่ม" จากอินพุตสังเคราะห์ = ฟังก์ชันของเกม
local nativeFire = {
    hookOk = false, -- hook ฟังก์ชัน Input ของปืนสำเร็จไหม (สำเร็จ = จดตัวอย่างการกดจริงได้)
    ClientItem = nil, -- โมดูลปืนของเกม (มีฟังก์ชัน Input ที่เกมเรียกทุกจังหวะกด/ปล่อย)
    vu = nil, -- VirtualUser (เอนจินอินพุตของเกม) ใช้ชั้น 2
    replaying = false, -- กำลังเรียกฟังก์ชันของเกมอยู่ (ไม่จดตัวอย่างซ้ำตอน replay)
    samples = {}, -- [UserInputType] = ตัวอย่างการเรียกจริงล่าสุด {args = ตาราง args, idx = ตำแหน่ง InputObject, uType/pos/delta/key = ค่าจากจังหวะจริง}
    engine = false, -- ชั้น 1 เรียกแล้วเกมไม่ยิงจริง = สลับไปใช้ชั้น 2 (คลิกผ่านเอนจิน) อัตโนมัติ
    pending = nil, -- เวลาที่ชั้น 1 เพิ่งเรียกกดไป (รอดูผล 0.4 วิว่ายิงออกจริงไหม)
    warned = false, -- เตือนคอนโซลไปแล้ว (เตือนรอบเดียวพอ ไม่สแปม)
}
-- [v29] ฟังก์ชันยิงทั้งหมดเก็บเป็น field ของตาราง = ไม่เพิ่ม local ระดับไฟล์ (กันลิมิต register ของ Luau ประเด็น v21)
pcall(function() nativeFire.vu = game:GetService("VirtualUser") end)

-- ชั้น 1: เรียกฟังก์ชัน Input ของปืนด้วยตัวอย่างที่เกมเคยเรียกเอง (down = จังหวะกด / ปล่อย = จังหวะปล่อย)
function nativeFire.replay(inputType, down)
    local s = nativeFire.samples[inputType]
    if not s or not nativeFire.ClientItem or type(nativeFire.ClientItem.Input) ~= "function" then
        return false
    end
    local callArgs = {}
    for i = 1, #s.args do callArgs[i] = s.args[i] end
    -- สร้าง InputObject ใหม่แบบเป๊ะจากจังหวะจริง แล้วตั้งสถานะ Begin/End ตามที่ต้องการ
    pcall(function()
        local obj = Instance.new("InputObject")
        obj.UserInputType = s.uType
        obj.UserInputState = down and Enum.UserInputState.Begin or Enum.UserInputState.End
        obj.Position = s.pos
        obj.Delta = s.delta
        obj.KeyCode = s.key
        callArgs[s.idx] = obj
    end)
    nativeFire.replaying = true
    local ok = pcall(function()
        nativeFire.ClientItem.Input(table.unpack(callArgs))
    end)
    nativeFire.replaying = false
    return ok
end

-- ชั้น 2: คลิกผ่าน VirtualUser = อินพุตระดับเอนจินของเกม (เกมรับเหมือนคลิกจริง ไม่มีทางหลุดออกนอกหน้าต่างเกม)
function nativeFire.click()
    local vu = nativeFire.vu
    if not vu or not vu.ClickButton then return false end
    return pcall(function()
        local c = GetFOVCenter()
        vu:CaptureController()
        vu:ClickButton(Vector2.new(c.X, c.Y))
    end)
end

-- โหมดกดค้าง (Auto Shoot Delay = 0 / ช่วง hold ของ Mag Dump) ตอนใช้ชั้น 2 = คลิกซ้ำแทนการกดค้าง
-- (ปืน auto ยิงต่อทุกคลิกอยู่แล้ว / พอมีตัวอย่างการกดแล้ว = ชั้น 1 กดค้างจริงแบบเดิมเอง)
function nativeFire.holdRepeat()
    task.spawn(function()
        while fireDown and not Unloaded do
            task.wait(0.06)
            if not fireDown or Unloaded then return end
            if not nativeFire.click() then return end
            lastSynthFireChange = tick() -- จดจังหวะคลิกของตัวเองทุกครั้ง (กัน echo ไปเผลอเริ่ม Mag Dump)
        end
    end)
end

-- ===== [v15][v24][v29] คลิกขวาเล็ง (ADS) ให้ก่อนยิง - เกมนี้ต้องกดคลิกขวาก่อนถึงจะยิงได้ =====
-- เดิมกดด้วย mouse2press/VirtualInputManager = อินพุตหลุดออกนอกเกมได้ (ต้นเหตุจอรวนตอนสลับหน้าต่าง)
-- ตอนนี้กดผ่านตัวเกมเท่านั้น (ชั้น 1: replay จังหวะคลิกขวาจริงของเกม) + คงระบบ "เจ้าของคลิกขวา" ของ v24 เดิมทุกอย่าง
-- (ผู้เล่นกดคลิกขวาเองอยู่ = ไม่กดซ้ำทับ | ปล่อยได้เฉพาะเจ้าของ = ระบบอื่นวนอยู่ไม่ปล่อยแทน)
local function SetAim(down, owner)
    if down and appFocus.unfocused then return end -- พับจออยู่ = งดเรียกเกมกดใหม่
    if down then
        if aimHeldOwner ~= nil then return end -- มีคนกดเล็งอยู่แล้ว = ไม่กดซ้ำ (สถานะเล็งคงเดิม)
    else
        if aimHeldOwner == nil then return end
        if owner ~= nil and owner ~= aimHeldOwner then return end -- ไม่ใช่เจ้าของ = ห้ามปล่อยของคนอื่น
    end
    local done = nativeFire.replay(Enum.UserInputType.MouseButton2, down) -- เกมกดเอง (ชั้น 1)
    if done then
        aimHeldOwner = down and (owner or "auto") or nil
        lastSynthAimChange = tick()
    end
end
-- กดเล็งให้ก่อนยิงเสมอ (ถ้าผู้เล่นไม่ได้กดเอง) | เลิกยิง = ปล่อยคืน (ถ้าเราเป็นคนกด และผู้เล่นไม่ได้กดค้าง)
-- [v24] ระบุเจ้าของด้วย (owner) = ปล่อยได้เฉพาะคนที่กดเอง ระบบอื่นวนอยู่ไม่ปล่อยทับ
local function EnsureAimHeld(owner)
    if not rmbReal and not aimHeldOwner then SetAim(true, owner or "auto") end
end
local function ReleaseAimIfVirtual(owner)
    if not aimHeldOwner then return end
    if owner ~= nil and owner ~= aimHeldOwner then return end -- [v24] ไม่ใช่เจ้าของ = ข้าม (ไม่ปล่อยของระบบอื่น)
    if rmbReal then return end -- ผู้เล่นกดคลิกขวาค้างอยู่ = ให้เค้าปล่อยเอง
    SetAim(false, aimHeldOwner)
end

-- ===== [v9][v29] ปุ่มยิงของระบบอัตโนมัติ (Auto Shoot/Gun Aura/Rapid Fire/Mag Dump ใช้ร่วมกัน) =====
-- เดิมกด/ปล่อยด้วย mouse1press/mouse1click/VirtualInputManager = ฉีดคลิกออกนอกเกม (จอรวนตอนพับจอ/Alt+Tab)
-- ตอนนี้เรียกเกมให้ยิงเอง: ชั้น 1 replay ฟังก์ชัน Input ของปืน / ชั้น 2 คลิกผ่าน VirtualUser
-- = ไม่มีอินพุตหลุดออกนอกหน้าต่างเกมอีกต่อไป
local function SetFire(down)
    if fireDown == down then return end
    if down and appFocus.unfocused then return end -- พับจออยู่ = งดเรียกเกมกดใหม่
    if down then
        local done = false
        if not nativeFire.engine then
            -- ชั้น 1: เรียกเกมกดเอง แล้วเฝ้าดูผล 0.4 วิ ว่ายิงออกจริงไหม (ไม่ยิงจริง = สลับชั้น 2 ให้เอง)
            done = nativeFire.replay(Enum.UserInputType.MouseButton1, true)
            if done then
                local pressedAt = tick()
                nativeFire.pending = pressedAt
                task.delay(0.4, function()
                    if nativeFire.pending ~= pressedAt or Unloaded then return end
                    nativeFire.pending = nil
                    -- เรียกไปแล้วแต่ไม่มีหลักฐานว่ายิงออกจริง (recoil ค้าง/จังหวะยิงล่าสุด) = ชั้น 1 ใช้ไม่ได้กับเกมนี้
                    if not DumpShotDetected() and (tick() - lastShotTime) > 0.45 and auraFire.lastShotAt < pressedAt then
                        nativeFire.engine = true
                        if not nativeFire.warned then
                            nativeFire.warned = true
                            warn("[VodkaHub v29] ชั้นเรียกฟังก์ชันปืนตรงๆ ไม่ตอบสนอง = สลับไปคลิกผ่านเอนจินของเกมอัตโนมัติ (ยังปลอดภัย ไม่หลุดออกนอกหน้าต่างเกม)")
                        end
                    end
                end)
            end
        end
        if not done then
            done = nativeFire.click() -- ชั้น 2: คลิกผ่านเอนจินของเกม (เกมจะจดตัวอย่างการกดให้เองผ่าน hook)
            if done then
                nativeFire.holdRepeat()
                if not nativeFire.warned then
                    nativeFire.warned = true
                    warn("[VodkaHub v29] ยังไม่มีตัวอย่างการกดของเกม = คลิกผ่านเอนจินของเกมก่อน (ปลอดภัย ไม่หลุดออกนอกหน้าต่าง) พอผู้เล่นกดยิง/คลิกขวาเองสักครั้ง เกมจะจดตัวอย่างให้เองแล้วเปลี่ยนไปยิงผ่านฟังก์ชันของเกมตรงๆ")
                end
            end
        end
        if done then
            fireDown = true
            lmbHeldVirtual = true -- บอกระบบกันกล้องดีดว่ากำลังยิงอยู่ (ยิงอัตโนมัติก็นับ)
            lastSynthFireChange = tick()
        end
    else
        nativeFire.replay(Enum.UserInputType.MouseButton1, false) -- เกมปล่อยเอง (มีตัวอย่าง = ปล่อยให้เกมเห็น)
        fireDown = false
        lmbHeldVirtual = false
        lastSynthFireChange = tick()
    end
end

local AutoShootConn = RunService.RenderStepped:Connect(function()
    if Unloaded then return end
    -- [v25] พับจอ/สลับไปแอปอื่นอยู่ = งดกดปุ่มยิง/คลิกขวาสังเคราะห์ทั้งหมด (กันผีกดระหว่างไม่ได้เปิดเกม)
    if appFocus.unfocused then
        if fireDown then SetFire(false) end
        auraFire.tapDown = false
        ReleaseAimIfVirtual("auto")
        return
    end
    if magDumpActive then return end -- [v9] Mag Dump กำลังคุมปุ่มยิงอยู่ = งดแย่งกัน
    -- [v12 FIX] เดิม return เปล่าๆ = ถ้าเปิด RF ตอน Auto Shoot กำลังกดปุ่มยิงค้างอยู่ ปุ่มยิงจะค้างไม่ปล่อย
    -- [v15] RF คุมปุ่มยิงและปล่อยเองเสมอ (rfStopTap) = ที่นี่ยกสิทธิ์ให้ RF เต็ม ๆ ไม่แย่งปุ่มกันเอง
    -- (เดิม Auto Shoot ยอม RF แล้ว RF ก็ยอม Auto Shoot = เปิดพร้อมกันแล้วเงียบทั้งคู่ ไม่มีอะไรยิงเลย)
    -- [v24] เคลียร์สถานะแตะของ Aura ด้วย = พอปิด RF แล้ว Aura เริ่มจังหวะใหม่สด ปุ่มยิงไม่ค้างสถานะเก่า
    if Settings.RapidFire then
        auraFire.tapDown = false
        return
    end

    -- [v23] Gun Aura เปิด = ลูปยิงอัตโนมัติทำงานได้แม้ปิด Auto Shoot (ใช้เป้ารอบตัว 360° แทนเป้าใน FOV)
    if not Settings.AutoShoot and not Settings.GunAura then
        if fireDown then SetFire(false) end
        auraFire.tapDown = false -- [v24]
        ReleaseAimIfVirtual("auto") -- [v24] ปล่อยเฉพาะคลิกขวาที่ลูปนี้กดเอง (ไม่แตะของ Rapid Fire/Mag Dump)
        return
    end

    -- [v25] Gun Aura โหมด MANUAL = ปืนไม่ยิงเอง ผู้เล่นกดยิงเองตามจังหวะมือ (ยิงทันที ไม่ต้องรอเครื่องยิงอัตโนมัติ)
    -- แต่ hook กระสุนยังหลอกทิศไปที่เป้าใกล้สุดรอบตัว 360° เหมือนเดิม = กดทีเดียวโดนเป้าทันที ไม่ต้องหันจอ
    -- (สลับโหมดที่ปุ่ม Aura Fire หน้า Combat | ถ้าเพิ่งสลับจาก AUTO คลิกขวาที่ลูปเคยกดค้าง = ปล่อยให้ทันที)
    if Settings.GunAura and not Settings.GunAuraAutoFire then
        if fireDown then SetFire(false) end
        auraFire.tapDown = false
        ReleaseAimIfVirtual("auto")
        return
    end

    -- [v38] Gun Aura โหมด AUTO = ยิงในลูปแยกของตัวเอง (remoteFire.auraConn หลังส่วน Rapid Fire ด้านล่าง)
    -- ยิงผ่าน "ระบบยิงจริงของเกม" = กดคลิกขวา (เล็ง) ค้าง + แตะคลิกซ้ายตามอัตรา RF Rate ผ่านอินพุตเอนจินของเกม
    -- = มีเสียงปืน/มีดาเมจ/กระสุนจริงลด (แก้ v37 ที่ส่ง Remote ตรงๆ แล้วเกมไม่รับ) ลูปนี้จึงงดยุ่งปุ่มยิง/คลิกขวาแทน Aura
    if Settings.GunAura then
        if fireDown then SetFire(false) end
        auraFire.tapDown = false
        ReleaseAimIfVirtual("auto")
        return
    end

    -- ถ้าไม่มีเป้าใน FOV หรือเป้าโดนกำแพงบัง = ปล่อยปุ่มยิงทันที (ยิงไม่ทะลุ) — Auto Shoot อย่างเดียวจากตรงนี้ลงไป (เดิมเป๊ะ)
    local target = GetClosestTarget()
    if not target then
        if fireDown then SetFire(false) end
        auraFire.tapDown = false -- [v24]
        ReleaseAimIfVirtual("auto") -- [v24]
        return
    end

    -- [v15][v24][v25] Auto Shoot อย่างเดียว (ไม่ได้เปิด Gun Aura) = จังหวะ/วิธียิงเดิมเป๊ะทุกบรรทัด
    -- [v15] เกมต้องกดคลิกขวา (เล็ง) ก่อนยิง = กดเล็งให้ก่อนทุกครั้งที่จะเริ่มยิง (ผู้เล่นเล็งเองอยู่ = ข้าม)
    -- [v24] จดว่าลูปนี้เป็นเจ้าของคลิกขวา = ระบบอื่น (ลูป RF ตอนปิด) ไม่มีสิทธิ์ปล่อยแทนอีกต่อไป
    -- [v25] จดสถานะก่อนกดเล็ง = รู้ว่า "เพิ่งกดคลิกขวา (เล็ง) ให้ในเฟรมนี้" ไหม
    local hadAimBeforeEnsure = (aimHeldOwner ~= nil) or rmbReal
    EnsureAimHeld("auto")

    local interval = math.max(Settings.AutoShootDelay, 0) / 1000
    local now = tick()

    -- [v25] เพิ่งกดเล็งให้ในเฟรมนี้ = หน่วงแตะยิงแรก 0.1 วิ ให้เกมเริ่มเล็งก่อนแวบเดียว
    -- (ต้นเหตุ "กว่าจะยิงได้โครตช้า": เดิมกดเล็ง + แตะยิงในเฟรมเดียวกัน ปืนกลืนนัดแรกเงียบ
    --  = ต้องรอปลดเล็งกดใหม่ถึงยิงได้ ตอนนี้นัดแรกออกทันทีที่เกมเริ่มเล็ง)
    if not hadAimBeforeEnsure and aimHeldOwner ~= nil and auraFire.tapNext < now + 0.1 then
        auraFire.tapNext = now + 0.1
    end

    if interval <= 0.01 then
        -- Hold mode: กดค้าง เหมาะกับปืน full-auto
        SetFire(true)
    else
        -- Tap mode: แตะทีละนัด สำหรับปืน semi-auto
        if not fireDown and (now - lastTapEnd) >= interval then
            lastTapStart = now
            SetFire(true)
        elseif fireDown and (now - lastTapStart) >= 0.03 then
            SetFire(false)
            lastTapEnd = tick()
        end
    end
end)

-- ===== [v9] MAG DUMP : แตะยิงทีเดียว = ปืนรัวต่อเองจนกระสุนหมดแม่ง =====
-- วิธีใช้:
--   PC     : เปิดปุ่ม Mag Dump แล้ว "แตะยิงเร็วๆ ทีเดียว" (กดแล้วปล่อยภายใน ~0.3 วิ) = ยิงต่อเองจนหมดคลิป
--   มือถือ : กดปุ่ม "MAG DUMP NOW" ในหน้า Combat ปุ๊บ ปืนยิงต่อเองจนหมดคลิปทันที
-- หยุดเองเมื่อ: กระสุนหมด (จับค่า ammo ที่ลดลงตอนยิงเป็นหลัก) หรือปืนเงียบไปพักหนึ่ง (จับกระสุนไม่ได้)
-- ปืนกึ่งอัตโนมัติที่กดค้างไม่ยิง = ระบบสลับไปแตะรัวให้เองอัตโนมัติ / กดค้างเองนานๆ = ยิงปกติ ไม่เริ่ม dump
-- [v21] รวมตัวแปรสถานะของระบบนี้ไว้ในตารางเดียว (เดิมกระจายเป็น local ระดับไฟล์หลายตัว)
-- ไฟล์ยาวขึ้นทุกเวอร์ชันจน local ระดับไฟล์แซงลิมิต 200 register ของ Luau
-- = error "Exceeded local register limit" ตอนคอมไพล์ สคริปต์รันไม่ขึ้นเลย (v20)
-- พฤติกรรมเดิมครบทุกอย่าง เปลี่ยนแค่วิธีเก็บค่าเป็น field ในตาราง = ลด local ลงได้มาก
local magDumpState = {
    magDumpPhase = "hold", -- hold = กดค้าง (ปืน auto) | tap = แตะรัว (ปืนกึ่งอัตโนมัติ)
    magDumpStarted = 0,
    magDumpLastShot = 0, -- เวลาที่ยิง "นัดใหม่หลังเริ่ม dump" ล่าสุด
    magDumpTapNext = 0,
    magDumpAmmoPrev = nil,
    magDumpAmmoRef = nil, -- ช่องกระสุนจริงที่จับได้ {ref = ตาราง, key = ชื่อ field, start = ค่าตอนเริ่ม}
    magDumpAmmoSnap = {}, -- สแนปช็อตค่ากระสุนทุกช่องตอนเริ่ม dump (ไว้หาช่องที่ลดลง = คลังกระสุนปืนที่ถือ)
    tapPendingStart = nil, -- เวลาเริ่มกดยิงจริง (รอปล่อยแล้วเช็คว่าแตะเร็วไหม)
    magDumpStartShotSeen = 0, -- ค่า magDumpShotSeen ตอนเริ่ม dump (นับเฉพาะ "นัดที่ยิงหลังจากนี้")
    magDumpSeenShot = 0, -- นัดที่อ่านไปแล้ว (กันอ่านนัดเดิมซ้ำทุกเฟรม)
}

local function startMagDump()
    if magDumpActive or Unloaded then return end
    local snap = {}
    pcall(function()
        local cands = collectAmmoCandidates()
        for i = 1, #cands do
            local ok, v = pcall(function() return cands[i].ref[cands[i].key] end)
            if ok and type(v) == "number" then
                snap[#snap + 1] = { ref = cands[i].ref, key = cands[i].key, start = v }
            end
        end
    end)
    magDumpState.magDumpAmmoSnap = snap
    magDumpState.magDumpAmmoRef = nil
    magDumpState.magDumpAmmoPrev = nil
    magDumpState.magDumpPhase = "hold"
    magDumpState.magDumpStarted = tick()
    magDumpState.magDumpLastShot = 0
    magDumpState.magDumpTapNext = 0
    magDumpState.magDumpStartShotSeen = magDumpShotSeen
    magDumpState.magDumpSeenShot = magDumpShotSeen
    magDumpActive = true
    EnsureAimHeld("dump") -- [v15][v24] เกมต้องเล็งก่อนยิง = กดคลิกขวาให้ด้วย (ผู้เล่นเล็งเองอยู่แล้ว = ข้าม)
    SetFire(true)
end

local function stopMagDump()
    if not magDumpActive then return end
    magDumpActive = false
    if fireDown then SetFire(false) end
    ReleaseAimIfVirtual("dump") -- [v15][v24] ปล่อยเฉพาะถ้า Mag Dump เป็นเจ้าของ (ไม่ปล่อยทับของ Auto Shoot/Gun Aura)
end

-- จับ "แตะยิงทีเดียว" ของผู้เล่น (PC): กด -> ปล่อยภายใน 0.3 วิ = เริ่ม dump ทั้งคลิป
-- กดค้างเกินนั้น = ยิงเองตามปกติ (ไม่เริ่ม dump) และกรอง event ที่สคริปต์ยิงเองทิ้งด้วย lastSynthFireChange
local DumpBeganConn = UserInputService.InputBegan:Connect(function(input, gpe)
    if Unloaded or gpe then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        if Settings.MagDump and not magDumpActive and (tick() - lastSynthFireChange) > 0.15 then
            magDumpState.tapPendingStart = tick()
        end
    end
end)
local DumpEndedConn = UserInputService.InputEnded:Connect(function(input)
    if Unloaded then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 and magDumpState.tapPendingStart then
        local held = tick() - magDumpState.tapPendingStart
        magDumpState.tapPendingStart = nil
        if Settings.MagDump and not magDumpActive and held < 0.3 and (tick() - lastSynthFireChange) > 0.15 then
            startMagDump()
        end
    end
end)

local MagDumpConn = RunService.RenderStepped:Connect(function()
    if Unloaded or not magDumpActive or appFocus.unfocused then return end -- [v25] พับจอ = พักลูป (ตัวปล่อยปุ่มตอนสลับแอปจัดการแล้ว)
    local now = tick()

    -- [จับนัดใหม่หลังเริ่ม dump] จาก 2 แหล่ง: recoil ค้างในโมดูล (NoRecoil ปิด)
    -- และจังหวะที่ระบบกันดีดเจอแรงยิงจริง (NoRecoil เปิด) - นัดที่แตะจริงก่อนเริ่ม dump ไม่นับ
    if DumpShotDetected() then
        magDumpState.magDumpLastShot = now
    end
    if magDumpShotSeen ~= magDumpState.magDumpSeenShot then
        magDumpState.magDumpSeenShot = magDumpShotSeen
        if magDumpShotSeen > magDumpState.magDumpStartShotSeen then
            magDumpState.magDumpLastShot = now
        end
    end

    -- หาช่องกระสุนจริง: ช่องไหนค่าลดลงจากตอนเริ่ม dump = คลังกระสุนของปืนที่ถืออยู่
    if magDumpState.magDumpAmmoRef == nil then
        for i = 1, #magDumpState.magDumpAmmoSnap do
            local s = magDumpState.magDumpAmmoSnap[i]
            local ok, v = pcall(function() return s.ref[s.key] end)
            if ok and type(v) == "number" and v < s.start then
                magDumpState.magDumpAmmoRef = s
                magDumpState.magDumpAmmoPrev = v
                break
            end
        end
    end

    -- เช็คกระสุน: หมด = ปล่อยปุ่มพอดีจังหวะคลิปว่าง
    local ammoNow = nil
    if magDumpState.magDumpAmmoRef then
        local ok, v = pcall(function() return magDumpState.magDumpAmmoRef.ref[magDumpState.magDumpAmmoRef.key] end)
        if ok and type(v) == "number" then ammoNow = v end
    end
    if ammoNow ~= nil then
        if ammoNow <= 0 then stopMagDump() return end
        if magDumpState.magDumpAmmoPrev ~= nil and ammoNow < magDumpState.magDumpAmmoPrev then
            magDumpState.magDumpLastShot = now -- กระสุนลด = ยิงอยู่จริง
        end
        magDumpState.magDumpAmmoPrev = ammoNow
    end

    -- จับค่ากระสุนไม่ได้ = ใช้กฎ "เงียบ": ยิงแล้วเงียบเกิน 0.5 วิ (หรือเริ่มแล้วไม่ยอมยิงเกิน 0.35 วิ) = หยุด
    if magDumpState.magDumpAmmoRef == nil then
        local hadShot = magDumpState.magDumpLastShot > 0
        local silentFor = hadShot and (now - magDumpState.magDumpLastShot) or (now - magDumpState.magDumpStarted)
        if silentFor > (hadShot and 0.5 or 0.35) then stopMagDump() return end
    end
    if (now - magDumpState.magDumpStarted) > 12 then stopMagDump() return end -- เพดานสูงสุด (แม็กยาวๆ ก็พอ)

    -- กดค้างก่อนเสมอ (ปืน auto ยิงทันที) - เงียบเกิน 0.3 วิ = ปืนกึ่งอัตโนมัติ สลับไปแตะรัวแทน
    if magDumpState.magDumpPhase == "hold" then
        if not fireDown then SetFire(true) end
        if (now - magDumpState.magDumpLastShot) > 0.3 and (now - magDumpState.magDumpStarted) > 0.35 then
            magDumpState.magDumpPhase = "tap"
            magDumpState.magDumpTapNext = 0
        end
    else
        if now >= magDumpState.magDumpTapNext then
            if fireDown then
                SetFire(false)
                magDumpState.magDumpTapNext = now + 0.02
            else
                SetFire(true)
                magDumpState.magDumpTapNext = now + 0.03
            end
        end
    end
end)

-- ===== [v10] RAPID FIRE (ยิงรัวต่อเนื่อง) + AIM REQUIRED (เล็งโดนเป้าถึงยิงรัว) =====
-- Rapid Fire เปิด = ปืนยิงต่อเนื่องเร็วสุด (ปืนกึ่งอัตโนมัติที่กดค้างไม่ยิงก็ยิงต่อเนื่องได้)
-- [v15] เปลี่ยนวิธียิงรัวเป็นแบบ "อ่านค่ากระสุน" (แบบเดียวกับ Mag Dump ที่ใช้ได้ผลจริงในเกมนี้):
--       จับค่ากระสุนของปืนไว้ ทุกครั้งที่ค่ากระสุนลดลง = นัดที่แล้วออกไปจริง = กดคลิกนัดถัดไปทันที
--       เร็วกว่าคนกดปกติมาก (ไม่มีเวลาหน่วงของนิ้ว) และปืนกึ่งอัตโนมัติรับทุกจังหวะคลิก ไม่ถูกกลืนหายแบบแตะรัวตามเวลา
--       + กดคลิกขวา (เล็ง) ให้ก่อนยิงเองอัตโนมัติ = เกมที่ต้องเล็งก่อนถึงยิงได้ ยิงรัวทำงานทันที
-- [v14] ยิงเร็วขึ้นจริงโดยเกมไม่งอน (v13 เร็วแค่ระดับปกติเพราะคูลดาวน์ปืนยังกัดอยู่):
--       ปลดคูลดาวน์ 2 ชั้น - (1) เคลียร์เฉพาะ "ค่าคงที่" คูลดาวน์/ดีเลย์ของปืน (ShootCooldown/QuickShotCooldown/FireDelay)
--       ใน Info/Config เป็น 0 เฉพาะตอนกำลังยิง ปล่อยปุ่ม = คืนค่าเดิม (เกมยังจับเวลายิงเองถูกต้อง = ไม่ค้างแบบ v12)
--       (2) hook ฟังก์ชัน Input ของปืน เคลียร์คูลดาวน์ตอนเกมเรียกใช้จริง (เกมไหนไม่รองรับก็ข้าม)
--       + Aim Required กันยิงสะดุดตอนเป้าหลุดชั่ววูบ (จาก v12)
--   - เปิด Aim Required (ค่าเริ่มต้น): ยิงรัวเฉพาะตอน "เล็งมีเป้า" = มีเป้าใน FOV ที่มองเห็นจริงเท่านั้น
--     เล็งโดน = ยิงรัวให้เองอัตโนมัติ | ไม่มีเป้า = ปล่อยปุ่ม ยิงตามปกติ ไม่แทรกแซงปุ่มยิงของผู้เล่น
--   - ปิด Aim Required: ต้องกดยิงค้างเอง ระบบถึงจะแตะรัวต่อให้ (ใช้ปุ่มยิงของผู้เล่นเป็นตัวเปิด)
--   - เปิดคู่กับ Silent Aim = เล็งใส่ข้าศึก ปืนยิงรัวเองแล้วกระสุนหลุดเข้าเป้าเอง
--   - ลำดับความสำคัญของปุ่มยิง: Mag Dump > Rapid Fire > Auto Shoot
--     [v15] แก้เดิม: RF ยอมให้ Auto Shoot แล้ว Auto Shoot ก็ยอมให้ RF = เปิดพร้อมกันแล้วไม่มีใครยิงเลย (ยกสิทธิ์ให้ RF ตามลำดับด้านบน)
--   - เงื่อนไขหาเป้าใช้ของเดิมทั้งหมด: FOV, Wall Check (Visible Check), ไม่เล็งเพื่อนร่วมทีม
--     + [v15] ศพที่ล้มอยู่/HP หมด ก็เป็นเป้าได้เมื่อเปิด Shoot Corpses (ยิงซ้ำรับตัง)
-- [v21] รวมตัวแปรสถานะของระบบนี้ไว้ในตารางเดียว (เดิมกระจายเป็น local ระดับไฟล์หลายตัว)
-- ไฟล์ยาวขึ้นทุกเวอร์ชันจน local ระดับไฟล์แซงลิมิต 200 register ของ Luau
-- = error "Exceeded local register limit" ตอนคอมไพล์ สคริปต์รันไม่ขึ้นเลย (v20)
-- พฤติกรรมเดิมครบทุกอย่าง เปลี่ยนแค่วิธีเก็บค่าเป็น field ในตาราง = ลด local ลงได้มาก
local rfState = {
    rfTapDown = false, -- สถานะปุ่มยิงที่ Rapid Fire กดอยู่ (กดสั้น = 1 จังหวะคลิกเต็ม)
    rfPhaseAt = 0, -- เวลาที่กดล่าสุด (จับเวลาถึงตอนปล่อย)
    rfNextClick = 0, -- เวลาที่คลิกถัดไปอนุญาต (กันคลิกถี่เกินจนเกมไม่รับ)
    rfLastSeen = 0, -- [v12] เวลาล่าสุดที่เจอเป้า (Aim Required: เป้าหลุดชั่ววูบ = ยิงต่ออีกแวบก่อนปล่อยปุ่ม)
    -- [v15] จับค่ากระสุนใช้เป็น "จังหวะยิงจริง" (แบบเดียวกับ Mag Dump): กระสุนลด = เพิ่งยิงออก = คลิกนัดถัดไปทันที
    rfAmmoRefs = {}, -- ช่องกระสุนที่จับได้ {ref = ตาราง, key = ชื่อ field, prev = ค่ารอบก่อน}
    rfWasWant = false, -- กำลังยิงรัวอยู่ไหม (เพิ่งเริ่มจังหวะใหม่ = จับสแนปช็อตกระสุนใหม่ กันค่าค้างจากปืนเก่า/รีโหลด)
    rfLastShotAt = 0, -- เวลาล่าสุดที่เห็นกระสุนลดลง (นัดที่ยิงออกจริงล่าสุด)
}

local function rfStopTap()
    if rfState.rfTapDown then
        SetFire(false)
        rfState.rfTapDown = false
    end
    rfState.rfWasWant = false -- [v15] จบจังหวะ = ครั้งหน้าเริ่มใหม่จับสแนปช็อตกระสุนใหม่
end

-- [v15] สแนปช็อตช่องกระสุนทั้งหมดที่หาเจอในโมดูลเกม (ใช้ตัวเดียวกับ Mag Dump) = วงจรยิงรัวเทียบ "ลด/ไม่ลด" จากค่านี้
local function rfCaptureAmmo()
    rfState.rfAmmoRefs = {}
    pcall(function()
        local cands = collectAmmoCandidates()
        for i = 1, #cands do
            local ok, v = pcall(function() return cands[i].ref[cands[i].key] end)
            if ok and type(v) == "number" then
                rfState.rfAmmoRefs[#rfState.rfAmmoRefs + 1] = { ref = cands[i].ref, key = cands[i].key, prev = v }
            end
        end
    end)
end

-- [v13] ชั้นปลดคูลดาวน์ปืน (แก้อาการยิงไม่เร้วแบบไม่ทำให้เกมงอน):
-- เกม FPS ส่วนใหญ่ (เช่น RIVALS) เรียกฟังก์ชัน Input ของปืนทุกครั้งที่กดยิง โดยส่งตาราง Info ของปืนเข้ามาด้วย
-- คูลดาวน์ยิง (ShootCooldown/QuickShotCooldown) อยู่ใน Info นั้น = hook แล้วเคลียร์ "ตอนเกมเรียกใช้จริง" เท่านั้น
-- (ชั้นนี้เสริมกับชั้นเคลียร์ค่าคงที่ใน bind ก่อนกล้องของ v14 = เกมไม่งอนทั้งคู่เพราะไม่ยุ่งเวลายิงล่าสุดของเกม)
-- เกมที่ไม่มีโมดูลนี้ = pcall พลาดเงียบๆ ข้ามไป ไม่มีผลอะไรกับเกมอื่น
-- [v13/v14 เดิม] ชั้นปลดคูลดาวน์ปืน: hook ฟังก์ชัน Input ของปืน เคลียร์ ShootCooldown/QuickShotCooldown
-- ตอนเกมเรียกใช้จริง (เกมไหนไม่รองรับก็ข้ามอัตโนมัติ)
-- [v29 เพิ่ม] จด "ตัวอย่างการเรียกจริง" ที่เกมเรียกเองเมื่อผู้เล่นกดยิง/คลิกขวาเอง (หา InputObject ใน args)
-- = เก็บไว้ให้เครื่องยิง v29 เรียกกลับผ่านฟังก์ชันของเกมเอง (เกมเป็นคนกด สคริปต์ไม่ฉีดคลิกออกนอกเกม)
-- [v29 แก้] เดิม require พลาดตอนโมดูลปืนยังไม่โหลด = ข้ามเงียบๆ ทั้งรอบ (ตอนนั้นชั้นนี้แค่เสริม ไม่จำเป็น)
-- ตอนนี้จำเป็นแล้ว (เครื่องยิงต้องใช้ตัวอย่างจาก hook นี้) = ลองใหม่ทุก 2 วิจนกว่า hook สำเร็จ
task.spawn(function()
    while not Unloaded and not nativeFire.hookOk do
        pcall(function()
            local ClientItem = require(LocalPlayer.PlayerScripts.Modules.ClientReplicatedClasses.ClientFighter.ClientItem)
            if type(ClientItem) ~= "table" or type(ClientItem.Input) ~= "function" then return end
            nativeFire.ClientItem = ClientItem
            local function rfCleanCooldown(args)
                if not Unloaded and Settings.RapidFire and type(args) == "table" and type(args[1]) == "table" then
                    -- รูปแบบ 1: เกมเรียก self:Input(...) คูลดาวน์ซ้อนอยู่ใน self.Info (เช่น RIVALS)
                    pcall(function()
                        local info = args[1].Info
                        if type(info) == "table" then
                            info.ShootCooldown = 0
                            info.QuickShotCooldown = 0
                        end
                    end)
                    -- [v14] รูปแบบ 2: บางเกมส่งตาราง Info เข้ามาเป็นตัวแรงเลย (field คูลดาวน์อยู่หน้าตรง)
                    pcall(function()
                        if args[1].ShootCooldown ~= nil then args[1].ShootCooldown = 0 end
                        if args[1].QuickShotCooldown ~= nil then args[1].QuickShotCooldown = 0 end
                    end)
                end
            end
            local function rfRecord(args)
                if nativeFire.replaying or Unloaded then return end
                for i = 1, #args do
                    local v = args[i]
                    if typeof(v) == "Instance" and v:IsA("InputObject") then
                        local st = v.UserInputState
                        if st == Enum.UserInputState.Begin or st == Enum.UserInputState.End then
                            nativeFire.samples[v.UserInputType] = {
                                args = args, idx = i, uType = v.UserInputType,
                                pos = v.Position, delta = v.Delta, key = v.KeyCode,
                            }
                        end
                    end
                end
            end
            local hookedOk = false
            if hookfunction then
                local oldInput
                local okHook, resHook = pcall(function()
                    oldInput = hookfunction(ClientItem.Input, function(...)
                        local args = { ... }
                        rfCleanCooldown(args)
                        rfRecord(args)
                        return oldInput(...)
                    end)
                    return type(oldInput) == "function"
                end)
                hookedOk = okHook and resHook == true
            end
            if not hookedOk then
                local trueInput = ClientItem.Input
                ClientItem.Input = function(...)
                    local args = { ... }
                    rfCleanCooldown(args)
                    rfRecord(args)
                    return trueInput(...)
                end
            end
            nativeFire.hookOk = true
        end)
        if nativeFire.hookOk then break end
        task.wait(2)
    end
end)

-- ===== [v32] RAPID FIRE ใช้ได้จริงใน URBEN: ยิงผ่าน Remote ของเกมโดยตรง (Remotes.Fire / Remotes.AimFlag) =====
-- สาเหตุที่ Rapid Fire เดิม (v10-v29) ใช้ไม่ได้จริงในเกมนี้: เครื่องยิงเดิมต้อง "จดตัวอย่างปุ่ม" จากฟังก์ชัน Input ของปืนก่อน
-- (hook โมดูล ClientItem.Input) แต่เกมนี้ไม่มีโมดูลนั้น = จดตัวอย่างไม่ได้ กดปุ่มแทนก็ไม่มีทางออกกระสุน และคลิกขวาเล็งแบบเดิมก็กดไม่ติดด้วย
-- เหตุผลเดียวกับที่ผู้เล่นรายงานว่า "Rapid Fire ใน URBEN ใช้ไม่ได้จริง"
-- วิธีใหม่ (ตามข้อมูล Remote ที่จับได้จากเกมจริง): เกมยิงจริงด้วยการส่ง Remotes.Fire (13 ค่า) และเช็คสถานะเล็งจาก Remotes.AimFlag
-- = สคริปต์ส่งชุดค่าเดียวกัน ทุกค่า ทุกลำดับ โดยอ่านตำแหน่ง/ทิศจากกล้องจริงของผู้เล่น ณ จังหวะยิงนั้นๆ:
--   [1] ปากกระบอกปืน  [2] ทิศจากปากกระบอกไปจุดชน  [3][4] nil  [5] จุดที่กระสุนชน  [6] nil  [7] {} ว่าง
--   [8][9] nil  [10] seed กระสุน  [11] ตำแหน่งกล้อง  [12] ทิศจากกล้องไปจุดชน  [13] จุดชน (ค่าเดียวกับ [5])
-- + ส่ง AimFlag(true) ค้างไว้ตอนยิง = เกมถือว่ากำลังเล็งอยู่ นัดถึงเซิร์ฟเวอร์จริง (หยุดยิง = คืนค่า false ให้เกม = สถานะปกติ)
-- ไม่มีการจำลองการกดปุ่มใดๆ ทั้งสิ้น (ไม่ฉีดคลิก/ไม่กดปุ่มแทน = ตามกติกา v29) และไม่ยุ่งฟีเจอร์อื่น
-- + [v32] ปุ่มใหม่ "ยิงไม่ต้องคลิกขวา (No Aim)": ส่ง AimFlag(true) ค้างไว้ตลอด = กดคลิกซ้ายปุ๊บยิงได้เลยโดยไม่ต้องเล็ง
--   (ยิงแทนเกมเฉพาะตอน "ไม่ได้กดคลิกขวา" เท่านั้น = ผู้เล่นเล็งเองปุ๊บเกมยิงเองตามปกติ ไม่ยิงซ้ำทับกัน)
-- [v21] เก็บสถานะ/ฟังก์ชันทั้งหมดเป็น field ของตาราง = ไม่เพิ่ม local ระดับไฟล์ (กันลิมิต register ของ Luau)
local remoteFire = {
    fireRemote = nil,   -- Remotes.Fire (ตัวยิงจริงของเกม)
    aimRemote = nil,    -- Remotes.AimFlag (สถานะเล็งของเกม)
    remotesAt = 0,      -- เวลาล่าสุดที่ลองหา Remote (หาไม่เจอ = พัก 1 วิค่อยลองใหม่ ไม่หน่วงเกม)
    replaying = false,  -- กำลังส่งนัดของเราเอง = ตัวจดตัวอย่างงดจด (กันจดของตัวเอง)
    muzzleOffset = nil, -- ตำแหน่งปากกระบอกปืนเทียบกล้อง (จดจากการยิงจริงของเกมเองครั้งแรกที่ผู้เล่นยิงเอง)
    hasTemplate = false,
    rfOwnAim = false,   -- Rapid Fire เป็นคนส่ง AimFlag(true) เองไหม (หยุดยิง = คืนค่า false เฉพาะที่ตัวเองส่ง ไม่ยุ่งของผู้เล่น)
    wasWant = false,    -- กำลังยิงรัวอยู่ไหม (เริ่มจังหวะใหม่ = จับสแนปช็อตกระสุนใหม่ แบบเดิม v15)
    pending = false,    -- [v34 เลิกใช้] เดิม = ส่งนัดแล้วรอดูผลกระสุนลด (v34 ยิงตามเวลาคงที่ ไม่รอยืนยันแล้ว คงฟิลด์ไว้กันพังที่อื่น)
    sentAt = 0,         -- เวลาที่ส่งนัดล่าสุด
    sawAmmoOnce = false, -- [v34] เคยเห็นช่องกระสุนที่จับไว้มีค่ามากกว่า 0 แล้ว (ช่องไหนเริ่ม 0 มาแต่แรก = ไม่ใช่แม็กของปืนที่ถือ ห้ามใช้หยุดยิง)
    nextShotAt = 0,     -- เวลาที่อนุญาตให้ส่งนัดถัดไป
    aimSentAt = 0,      -- เวลาล่าสุดที่ส่ง AimFlag (กันส่งรัวเกินจำเป็น)
    lastNoAimShotAt = 0, -- เวลายิงล่าสุดของปุ่ม No Aim (กันยิงถี่เกินจากการคลิกรัวมากๆ)
    shotParams = nil,   -- RaycastParams หาจุดชนของกระสุน (ตัดตัวเราออก = กระสุนไม่ชนตัวเอง)
    shotParamsChar = nil,
    lmbConn = nil,      -- event คลิกซ้ายของปุ่ม No Aim
    DEFAULT_MUZZLE = Vector3.new(1.2, -1.3, -5), -- ค่าประมาณจากตัวอย่างการยิงจริง (ขวา 1.2 / ลง 1.3 / หน้า 5 จากกล้อง)
}

-- หา Remote ของเกม (Remotes.Fire / Remotes.AimFlag) แบบไม่หน่วงเกม (หาเจอเมื่อไรยิงได้ทันที)
function remoteFire.ensureRemotes()
    if Unloaded then return end
    if remoteFire.fireRemote ~= nil and remoteFire.aimRemote ~= nil then return end
    local now = tick()
    if (now - remoteFire.remotesAt) < 1 then return end
    remoteFire.remotesAt = now
    pcall(function()
        local remotes = ReplicatedStorage:FindFirstChild("Remotes")
        if not remotes then return end
        if remoteFire.fireRemote == nil then
            local f = remotes:FindFirstChild("Fire")
            if f and f:IsA("RemoteEvent") then remoteFire.fireRemote = f end
        end
        if remoteFire.aimRemote == nil then
            local a = remotes:FindFirstChild("AimFlag")
            if a and a:IsA("RemoteEvent") then remoteFire.aimRemote = a end
        end
    end)
end

-- ส่งสถานะเล็งให้เกม (AimFlag: true = กำลังเล็ง / false = ยกเลิกเล็ง)
function remoteFire.sendAimFlag(on)
    local r = remoteFire.aimRemote
    if not r then return false end
    local ok = pcall(function() r:FireServer(on == true) end)
    if ok then remoteFire.aimSentAt = tick() end
    return ok
end

-- [v32] จด "ตัวอย่างการยิงจริง" จากเกมเอง: พอผู้เล่นยิงเองสักครั้ง (คลิกขวาเล็ง + คลิกซ้าย)
-- เกมจะส่ง Remotes.Fire เอง = เราจดตำแหน่งปากกระบอกปืนจริงเทียบกล้อง ไว้ใช้สร้างนัดยิงของ Rapid Fire ให้ตรงเป๊ะกับของเกม
pcall(function()
    if hookmetamethod and getnamecallmethod and newcclosure and checkcaller then
        local oldNC
        oldNC = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
            local method = getnamecallmethod()
            if method == "FireServer" and not Unloaded and not checkcaller() and not remoteFire.replaying
                and remoteFire.fireRemote ~= nil and rawequal(self, remoteFire.fireRemote) then
                -- [v33 FIX รันไม่ขึ้น] Luau ห้ามใช้ ... ในฟังก์ชันซ้อน (error: Cannot use '...' outside of a vararg function)
                -- เดิม v32 เอา ... ไปใช้ใน pcall(function() ... end) = คอมไพล์ไม่ผ่าน สคริปต์รันไม่ขึ้นเลย
                -- ตอนนี้: จับ args เป็นตารางตรงนี้ (ฟังก์ชันนี้รับ ... เอง) แล้วส่งผ่านตัวแปร args เข้าฟังก์ชันซ้อนแทน
                -- เงื่อนไขเช็ค Remote ย้ายขึ้นมาบน (เช็คเดิม ไม่มีทาง error จึงย้ายได้ปลอดภัย) = สร้างตารางเฉพาะนัดยิงจริงเหมือนเดิม
                local args = { ... }
                pcall(function()
                    local a1, a10, a11 = args[1], args[10], args[11]
                    if typeof(a1) == "Vector3" and typeof(a11) == "Vector3" and type(a10) == "number" then
                        remoteFire.muzzleOffset = Camera.CFrame:PointToObjectSpace(a1)
                        remoteFire.hasTemplate = true
                    end
                end)
            end
            return oldNC(self, ...)
        end))
    end
end)

-- จุดชนของกระสุนจากกล้องผู้เล่น (ยิงตรงที่เล็งจริง):
-- คว่ำหมุนอยู่ = เริ่มเส้นกระสุนจากปลายเท้าที่โผล่พ้นพื้น (เหมือนจุดยิงจากตีนของ v18/v19 = กระสุนไม่ชนพื้นตัวเอง)
function remoteFire.crosshairHit()
    local origin = Camera.CFrame.Position
    local look = Camera.CFrame.LookVector
    if spinFeetPos and Settings.SpinBulletsFromFeet ~= false then
        local aimPoint = origin + look * 250
        local nd = aimPoint - spinFeetPos
        if nd.Magnitude > 0.001 then
            origin = spinFeetPos
            look = nd.Unit
        end
    end
    local char = LocalPlayer.Character
    if char and remoteFire.shotParamsChar ~= char then
        local okP, p = pcall(function()
            local rp = RaycastParams.new()
            rp.FilterType = Enum.RaycastFilterType.Exclude
            local ex = { char }
            pcall(function()
                if ClientHitboxes and typeof(char) == "Instance" and ClientHitboxes.folders[char] then
                    table.insert(ex, ClientHitboxes.folders[char])
                end
            end)
            rp.FilterDescendantsInstances = ex
            rp.IgnoreWater = true
            return rp
        end)
        if okP and p then
            remoteFire.shotParams = p
            remoteFire.shotParamsChar = char
        end
    end
    local hit = nil
    if remoteFire.shotParams then
        local okH, h = pcall(function()
            return Workspace:Raycast(origin, look * 1000, remoteFire.shotParams)
        end)
        if okH then hit = h end
    end
    if hit then return hit.Position end
    return origin + look * 1000
end

-- เลือกจุดชนของนัดที่จะยิง: Silent Aim เปิด = ยิงเข้าเป้าที่ระบบเล็งเจอ (เหมือนเดิม: กระสุนหลุดเข้าเป้าเอง)
-- ไม่อย่างนั้น = ยิงตามกล้องที่ผู้เล่นเล็งเอง
function remoteFire.pickHit()
    if Settings.SilentAim then
        local t = GetClosestTarget()
        if t then return t end
    end
    return remoteFire.crosshairHit()
end

-- ยิง 1 นัดผ่าน Remote ของเกม: สร้างค่าทั้ง 13 ค่าตามตัวอย่างจริง (ทิศ/จุดชนสอดคล้องกันทุกค่า = เหมือนเกมยิงเอง)
function remoteFire.fireShot(hitPos)
    local r = remoteFire.fireRemote
    if not r or not hitPos then return false end
    local ok = pcall(function()
        local camCF = Camera.CFrame
        local camPos = camCF.Position
        local off = remoteFire.DEFAULT_MUZZLE
        if remoteFire.hasTemplate and remoteFire.muzzleOffset then
            off = remoteFire.muzzleOffset -- มีตัวอย่างจริงจากเกม = ใช้ตำแหน่งปากกระบอกจริง
        end
        local muzzle = camCF:PointToWorldSpace(off)
        local d1 = hitPos - muzzle
        if d1.Magnitude < 0.05 then d1 = camCF.LookVector end
        local d2 = hitPos - camPos
        if d2.Magnitude < 0.05 then d2 = camCF.LookVector end
        local seed = math.random(1, 2147483647)
        remoteFire.replaying = true
        r:FireServer(muzzle, d1.Unit, nil, nil, hitPos, nil, {}, nil, nil, seed, camPos, d2.Unit, hitPos)
    end)
    remoteFire.replaying = false
    if ok then
        lastShotTime = tick() -- บอกระบบกันกล้องดีด/ชั้นปลดคูลดาวน์ว่ากำลังยิงอยู่ (เหมือนยิงจริง)
        return true
    end
    return false
end

-- หยุดยิงรัว: คืนสถานะเล็งฝั่งเซิร์ฟเวอร์เฉพาะ "ที่ตัวเองส่งไป" (ผู้เล่นกดคลิกขวาเองอยู่ = ไม่ยุ่ง)
function remoteFire.rfStop()
    if remoteFire.rfOwnAim then
        remoteFire.rfOwnAim = false
        if not rmbReal and not Settings.ShootNoAim then
            remoteFire.sendAimFlag(false)
        end
    end
    if remoteFire.wasWant then
        remoteFire.wasWant = false
        remoteFire.pending = false
    end
end

-- ยันท์ (Unload): เคลียร์สถานะยิง + คืนสถานะเล็งปกติให้เกม (เรียกจาก UnloadHubAll)
function remoteFire.shutdown()
    remoteFire.rfStop()
    if Settings.ShootNoAim and not rmbReal then
        remoteFire.sendAimFlag(false)
        Settings.ShootNoAim = false
    end
end

-- [v38] คืนสถานะเล็ง + ปล่อยปุ่มที่ Gun Aura กดค้างเอง (เรียกจากลูป Aura/พับจอ/ยันท์)
-- เฉพาะ "ที่ Aura กด/ส่งเอง" เท่านั้น = ผู้เล่นกดคลิกขวาเอง / No Aim เปิด / Rapid Fire กำลังส่ง = ไม่ยุ่ง (เจ้าของจัดการเอง)
-- (AimFlag = ส่ง Remote เฉยๆ | คลิกขวา/คลิกซ้าย = อินพุตระดับเอนจินของเกม v38 = ปลอดภัยทุกจังหวะแม้พับจอ/Alt+Tab)
function remoteFire.auraReleaseAim()
    if auraFire.ownAim then
        auraFire.ownAim = false
        if not rmbReal and not Settings.ShootNoAim and not Settings.RapidFire then
            remoteFire.sendAimFlag(false)
        end
    end
    if auraFire.lmbDown then
        auraFire.lmbDown = false
        remoteFire.engineMouse(0, false) -- ปล่อยคลิกซ้ายค้าง (โดนพับจอ/ยันท์/watchdog กลางจังหวะแตะ)
    end
    if auraFire.aimDown then
        auraFire.aimDown = false
        if aimHeldOwner == "aura" then aimHeldOwner = nil end
        lastSynthAimChange = tick()
        remoteFire.engineMouse(1, false) -- ปล่อยคลิกขวา (เล็ง) ที่ Aura กดค้างไว้
        auraFire.hold = nil -- หยุดคืนค่ากล้อง/ความเร็ว (เกมคืนสภาพเล็งปกติเอง)
    end
end

-- ===== [v38] เครื่องกดปุ่มระดับ "เอนจินของเกม" (ต่างจากการฉีดคลิกออกนอกเกมของชุด v15-v28) =====
-- ชั้นหลัก = VirtualInputManager:SendMouseButtonEvent (บริการของโรบล็อกเอง): ฉีดอินพุตเข้าไปป์ไลน์อินพุตของเกมโดยตรง
-- = เกมรับเหมือนกดจริงทุกจังหวะ แต่อินพุตอยู่ในเกมล้วนๆ ไม่มีทางหลุดไปโดนหน้าสลับแอป/แอปอื่นแม้พับจอ/Alt+Tab
-- ชั้นสำรอง = mouse1press/mouse1release/mouse2press/mouse2release ของตัวรัน (เหมือนชุด v15-v28 ที่เคยใช้ได้)
-- คืน true = กด/ปล่อยสำเร็จ | false = ตัวรันนี้ไม่มีชั้นอินพุตให้ใช้ (ผู้เรียกจะตกกลับไปใช้ทางอื่นเอง)
remoteFire.vim = nil
pcall(function() remoteFire.vim = game:GetService("VirtualInputManager") end)

function remoteFire.engineMouse(btn, down)
    local c = GetFOVCenter()
    if remoteFire.vim then
        local ok = pcall(function()
            remoteFire.vim:SendMouseButtonEvent(c.X, c.Y, btn, down == true, game, 0)
        end)
        if ok then return true end
    end
    if btn == 0 then
        if down and mouse1press then return (pcall(mouse1press)) end
        if not down and mouse1release then return (pcall(mouse1release)) end
    else
        if down and mouse2press then return (pcall(mouse2press)) end
        if not down and mouse2release then return (pcall(mouse2release)) end
    end
    return false
end

-- [v38] กดคลิกขวา (เล็ง) ค้างให้ Gun Aura AUTO + จดค่ากล้อง/ความเร็ว "ก่อนเล็ง" ไว้คืนทุกเฟรม
-- ตามที่ผู้เล่นสั่ง: "เปิดยิงออโต้ 360 แล้วให้มันคลิกขวาค้างไว้ตลอด แต่มุมกล้องอยู่ที่เดิม ความเร็วไม่ลด"
-- = สถานะเล็งของเกมเปิด (ยิงได้) แต่ FOV/จุดกล้อง (CameraOffset)/ความเร็วเดินถูกคืนค่าเดิมทุกเฟรม เหมือนไม่ได้เล็ง
-- (ผู้เล่นกดคลิกขวาเองอยู่ / ระบบอื่นกดเล็งอยู่ = ไม่กดซ้ำทับ | กดไม่สำเร็จครบ 3 ครั้งติด = ตกโหมดยิงผ่าน Remote แบบ v37)
function remoteFire.auraHoldAim()
    if auraFire.aimDown or auraFire.fallbackRemote then return end
    if rmbReal or aimHeldOwner ~= nil then return end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not remoteFire.engineMouse(1, true) then
        auraFire.aimMiss = (auraFire.aimMiss or 0) + 1
        if auraFire.aimMiss >= 3 then auraFire.fallbackRemote = true end
        return
    end
    auraFire.aimDown = true
    aimHeldOwner = "aura"
    lastSynthAimChange = tick()
    auraFire.aimPressedAt = tick()
    auraFire.tapNext = auraFire.aimPressedAt + 0.1 -- หน่วงแตะแรก 0.1 วิ ให้เกมเริ่มเล็งก่อน (เหมือน v25)
    auraFire.hold = {
        fov = Camera.FieldOfView,
        camOff = hum and hum.CameraOffset or nil,
        walk = hum and hum.WalkSpeed or nil,
    }
end

-- [v32] ปุ่ม "ยิงไม่ต้องคลิกขวา": กดคลิกซ้าย = ยิง 1 นัดทันทีโดยไม่ต้องเล็ง (ยิงผ่าน Remote ของเกม)
-- กันยิงซ้ำทับของเกม: ผู้เล่นกดคลิกขวาเล็งเอง = เกมยิงเองอยู่แล้ว ไม่ยิงซ้ำ | เปิด Rapid Fire = RF คุมจังหวะเอง
remoteFire.lmbConn = UserInputService.InputBegan:Connect(function(input, gpe)
    if Unloaded or gpe then return end
    if input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
    if not Settings.ShootNoAim or Unloaded then return end
    if rmbReal or magDumpActive or appFocus.unfocused then return end
    if Settings.RapidFire then return end
    local now = tick()
    if (now - remoteFire.lastNoAimShotAt) < 0.05 then return end
    remoteFire.ensureRemotes()
    if remoteFire.fireRemote == nil then return end
    remoteFire.lastNoAimShotAt = now
    if (now - remoteFire.aimSentAt) > 1 then remoteFire.sendAimFlag(true) end -- กันสถานะเล็งโดนเกมปลดเงียบๆ
    remoteFire.fireShot(remoteFire.pickHit())
end)

-- เฝ้าค้างสถานะเล็งของปุ่ม No Aim: ยืนยัน AimFlag(true) ทุก ~1 วิ
-- = เกมปลดเล็งเงียบๆ เมื่อไร (รีโหลด/เปลี่ยนปืน) กลับมาเปิดให้เอง กดคลิกซ้ายยิงได้ตลอด ไม่ต้องกดปุ่มซ้ำ
task.spawn(function()
    while not Unloaded do
        task.wait(0.5)
        pcall(function()
            if Unloaded or not Settings.ShootNoAim or appFocus.unfocused then return end
            if remoteFire.aimRemote == nil then
                remoteFire.ensureRemotes()
                return
            end
            if (tick() - remoteFire.aimSentAt) > 1 then
                remoteFire.sendAimFlag(true)
            end
        end)
    end
end)

-- ===== [v32] ลูป Rapid Fire: เงื่อนไขเดิมเป๊ะ (Aim Required / เจ้าของปุ่ม / Mag Dump มาก่อน / พับจอพักลูป)
-- เปลี่ยนแค่ "ตัวยิง": จากเดิมกดปุ่มแทนผู้เล่น (เกมนี้รับไม่ได้) = ส่งนัดผ่าน Remote ของเกมโดยตรง
-- [v36] เงื่อนไขเริ่มยิงใหม่: เปิด Rapid Fire อยู่ = ยิงเองต่อเนื่องทันที ไม่ต้องมีเป้าในจอ/ไม่ต้องกดคลิก (เงื่อนไขหยุดคงเดิม: แม็กว่าง/พับจอ/Mag Dump มาก่อน)
-- จังหวะรัว [v35]: ยิงตามอัตราที่ผู้เล่นปรับเอง (สไลเดอร์ RF Rate, นัด/วิ ค่าเริ่ม 60 = ความรัวระดับ Rapid Fire ของ MUZER)
--   เดิม [v34] ยิงคงที่ 0.05 วิ/นัด = ~20 นัด/วิ และปรับไม่ได้ = ไม่รัวเท่าตัวอ้างอิง | ตอนนี้ยิงชดเชยนัดค้างได้ (สูงสุด 3 นัด/เฟรม)
--   = อัตราที่ตั้งเป็นอัตราที่ยิงออกจริง แม้ FPS จอต่ำกว่าอัตรานั้น | เงื่อนไขอื่นคงเดิมเป๊ะทุกอย่าง
local RapidFireConn = RunService.RenderStepped:Connect(function()
    if Unloaded then return end
    -- Mag Dump ทำงานอยู่ / ปิด Rapid Fire / พับจอ = งดยิง และคืนสถานะเล็งที่ตัวเองส่งไป (เหมือนเดิม)
    if not Settings.RapidFire or magDumpActive or appFocus.unfocused then
        remoteFire.rfStop()
        return
    end
    remoteFire.ensureRemotes()
    if remoteFire.fireRemote == nil then return end -- เกมเพิ่งโหลด Remote ยังไม่มี = รอรอบถัดไป

    local now = tick()
    local want = false
    if Settings.RapidFireAimRequired then
        -- AIM REQUIRED: ใช้ระบบหาเป้าเดิมของสคริปต์ (FOV + Wall Check + ไม่เล็งทีมเดียวกัน) เหมือนเดิมทุกอย่าง
        -- [v12 เดิม] เป้าหลุดชั่ววูบ = ยิงต่ออีก 0.12 วิก่อนหยุด = จังหวะยิงรัวไม่สะดุดเป็นพักๆ
        if GetClosestTarget() ~= nil then rfState.rfLastSeen = now end
        want = (now - rfState.rfLastSeen) < 0.12
    else
        -- [v36] ไม่เปิด Aim Required: เปิด Rapid Fire อยู่ = ยิงเองต่อเนื่องทันที (แบบ Rapid Fire ของ MUZER)
        -- แก้ต้นตอ "เปิด Rapid Fire แล้วไม่มีความรัวเลย": เดิมบรรทัดนี้ = want = lmbReal or activeTouches > 0 (ต้องกดคลิกซ้ายค้างถึงยิง)
        -- = เปิด Rapid Fire แล้วไม่กดคลิกซ้าย = ปืนเงียบทั้งเกม สไลเดอร์ RF Rate ปรับเท่าไรก็ไม่มีผล เพราะลูปไม่เคยเริ่มยิง
        want = true
    end
    if not want then
        remoteFire.rfStop()
        return
    end

    -- สถานะเล็งฝั่งเซิร์ฟเวอร์: ผู้เล่นกดคลิกขวาเอง (เกมส่ง AimFlag อยู่แล้ว) หรือเปิดปุ่ม No Aim (เราส่งค้างไว้แล้ว) = ข้าม
    -- ไม่อย่างใดอย่างหนึ่ง = ส่ง AimFlag(true) เอง และจดว่า Rapid Fire เป็นคนส่ง (หยุดยิง = คืนค่าให้เกม)
    if not rmbReal and not Settings.ShootNoAim and not remoteFire.rfOwnAim then
        if remoteFire.sendAimFlag(true) then remoteFire.rfOwnAim = true end
    end
    -- กันเกมปลดสถานะเล็งเงียบๆ กลางจังหวะ (รีโหลด/เปลี่ยนปืน) = ยืนยันซ้ำทุก ~1.5 วิ เฉพาะตอนยิงรัวอยู่
    if not rmbReal and not Settings.ShootNoAim and remoteFire.rfOwnAim and (now - remoteFire.aimSentAt) > 1.5 then
        remoteFire.sendAimFlag(true)
    end

    -- [v15 เดิม] เริ่มจังหวะใหม่ = จับสแนปช็อตค่ากระสุน (เปลี่ยนปืน/รีโหลดระหว่างจังหวะก็จับใหม่ให้เอง)
    -- [v34] ค่ากระสุนที่จับไว้ใช้เช็ค "แม็กว่าง = หยุดรอรีโหลด" เหมือนเดิม แต่ไม่ใช้เป็นจังหวะยิงรัวอีกต่อไป
    if not remoteFire.wasWant or #rfState.rfAmmoRefs == 0 then
        rfCaptureAmmo()
        remoteFire.sawAmmoOnce = false
        remoteFire.wasWant = true
    end

    -- [v34 แก้ "เปิด Rapid Fire แล้วยิงไม่รัว"] ตัวการ = จังหวะรัวของ v32 ที่รอ "กระสุนลด 1 นัด = ยิงนัดถัดไปทันที"
    -- แต่เกมนี้ยิงผ่าน Remotes.Fire ตรงๆ แล้วค่ากระสุนฝั่งจอ (CS) ไม่ลด เพราะเกมตัดกระสุนในระบบปืนของตัวเอง (ที่สคริปต์ไม่ได้เรียก)
    -- = รอยืนยันกระสุนลดไม่มีวันเจอ ตกไปใช้จังหวะสำรอง "รอ 0.3 วิ + พัก 0.1 วิ" = ยิงเพียง ~2.5 นัด/วิ
    -- [v34] เปลี่ยนมายิงตามเวลาคงที่ 0.05 วิ/นัด (~20 นัด/วิ) = หายจากอาการยิงไม่รัว แต่ความรัวยังปรับไม่ได้
    -- [v35] บล็อกด้านล่าง: ยิงตามอัตราจากสไลเดอร์ RF Rate (นัดต่อวินาที ค่าเริ่ม 60 แบบตัวอ้างอิง) = รัวและปรับเร็วได้จริง
    local anyAmmo, ammoReadable = false, false
    for i = 1, #rfState.rfAmmoRefs do
        local a = rfState.rfAmmoRefs[i]
        local ok, v = pcall(function() return a.ref[a.key] end)
        if ok and type(v) == "number" then
            ammoReadable = true
            if v > 0 then
                anyAmmo = true
                remoteFire.sawAmmoOnce = true -- เคยเห็นแม็กมีกระสุน = ช่องนี้เช็คแม็กว่างได้จริง
            end
            a.prev = v
        end
    end
    -- แม็กว่าง = หยุดยิงรอรีโหลดเอง (นับเฉพาะช่องที่เคยเห็นมีกระสุน = กันช่องค่า 0 หลอกที่ไม่ใช่แม็กปืนที่ถือหยุดยิงตาย)
    local magEmpty = ammoReadable and not anyAmmo and remoteFire.sawAmmoOnce
    if magEmpty then return end

    -- [v35] ส่งนัดถัดไปตามอัตราที่ผู้เล่นตั้ง (สไลเดอร์ RF Rate หน้า Combat, นัด/วิ แบบ Rapid Fire ของ MUZER):
    -- ยิงที่จุดที่เล็งจริง (Silent Aim เปิด = กระสุนเข้าเป้าเหมือนเดิม) | ค่าเริ่ม 60 นัด/วิ (เร็วกว่า v34 ที่ได้แค่ ~20 นัด/วิ 3 เท่า)
    if now >= remoteFire.nextShotAt then
        local rate = math.max(Settings.RapidFireRate or 60, 1)
        if rate > 100 then rate = 100 end -- เพดานเดียวกับสไลเดอร์ (กันค่า config ที่แก้มือเกินเพดาน)
        local interval = 1 / rate
        -- จำนวนนัดที่ควรยิงงวดนี้: ปกติเฟรมละ 1 นัด | ถ้า FPS จอต่ำกว่าอัตราที่ตั้ง (นัดค้างสะสม) = ยิงชดเชยได้สูงสุด 3 นัด/เฟรม
        -- = ตั้ง 100 นัด/วิ บนจอ 30-60fps ก็ยิงครบอัตราจริง ไม่หลุดไปครึ่งทางแบบยิงเฟรมละนัดเดียว
        local shots = 1 + math.floor((now - remoteFire.nextShotAt) / interval)
        if shots > 3 then shots = 3 end
        local hitPos = remoteFire.pickHit()
        if hitPos then
            local sent = 0
            for _ = 1, shots do
                if remoteFire.fireShot(hitPos) then sent = sent + 1 else break end
            end
            if sent > 0 then
                remoteFire.nextShotAt = remoteFire.nextShotAt + interval * sent
                if remoteFire.nextShotAt < now then
                    remoteFire.nextShotAt = now -- งวดล้าหลังเวลาจริง (FPS ตกหนัก/เพิ่งเริ่มจังหวะ) = เริ่มนับใหม่จากตอนนี้ กันยิงงวดเดียวแรงเกิน
                end
            else
                remoteFire.nextShotAt = now + 0.25 -- ส่งพลาด (Remote หาย/ผิดพลาด) = พักแล้วลองใหม่ (เหมือนเดิม)
            end
        else
            remoteFire.nextShotAt = now + 0.08
        end
    end
end)

-- ===== [v38] GUN AURA AUTO ยิงผ่าน "ระบบยิงจริงของเกม" (แก้ v37 ที่ส่ง Remote ตรงๆ แล้วเกมไม่รับ) =====
-- ต้นเหตุตามที่ผู้เล่นรายงาน "เปิด 360 ละคลิกขวา = เลขกระสุนลดรัวๆ แต่กระสุนจริงไม่ลด ไม่มีดาเมจ ไม่มีเสียงปืน":
--   เครื่องยิง v37 ส่ง Remotes.Fire เองตรงๆ ค่าชุดนั้นเกมไม่รับ = เซิร์ฟเวอร์ทิ้งทุกนัด (เลขกระสุนบนจอลดเฉยๆ กระสุนจริงไม่ลด)
-- v38 เปลี่ยนเป็นให้ "เกมยิงเองทุกค่า" = กดคลิกขวา (เล็ง) ค้างให้ + แตะคลิกซ้ายตามอัตราสไลเดอร์ RF Rate
--   ผ่านอินพุตระดับเอนจินของเกม (VirtualInputManager ของโรบล็อกเอง = อินพุตอยู่ในเกมล้วนๆ ไม่มีทางหลุดไปโดนแอปอื่น
--   แม้พับจอ/Alt+Tab) = เกมยิงจริง มีเสียงปืน มีดาเมจ กระสุนจริงลด รีโหลดเอง แล้ว hook เดิม (v23) หลอกทิศกระสุน
--   เข้าเป้าใกล้สุดรอบตัว 360° เหมือนเดิมทุกอย่าง | ตามที่ผู้เล่นสั่ง: เปิดออโต้ 360 = สคริปต์กดคลิกขวา (เล็ง)
--   ค้างไว้ให้ตลอดเอง แต่ "กล้อง/ความเร็วเดินเหมือนไม่ได้เล็ง" (จดค่าก่อนเล็งแล้วคืนทุกเฟรม ดู auraHoldAim)
-- เงื่อนไขคงเดิมเป๊ะ: หาเป้าจากระยะรอบตัวจริง (สไลเดอร์ Aura Range) + เช็คกำแพง + ไม่เล็งทีมเดียวกัน + Shoot Corpses
--   | เปิดคู่ Auto Shoot = เป้าบนจอมาก่อน ไม่มีค่อยยิงรอบตัว (กติกา v23 เดิม) | MANUAL = ไม่ยิงเอง (กดยิงเอง กระสุนหลอกทิศเข้าเป้า 360° เหมือนเดิม)
--   | Mag Dump มาก่อน | พับจอพักลูป+ปล่อยปุ่มค้าง | แม็กว่างพักรอรีโหลดเอง | ความรัว = สไลเดอร์ RF Rate (นัด/วิ)
--   | Watchdog: มีเป้าแต่ไม่เห็นกระสุนลด 1 วิ = ปล่อยคลิกขวากดใหม่ให้สดเอง (เกมปลดเล็งเงียบๆ เช่นรีโหลด/เปลี่ยนปืน)
--   | ตัวรันไม่มีชั้นอินพุตเอนจินเลย (VIM/mouse กดไม่ได้ครบ 3 ครั้งติด) = ตกกลับยิงผ่าน Remote แบบ v37 เดิมอัตโนมัติ
remoteFire.auraConn = RunService.RenderStepped:Connect(function()
    if Unloaded then return end
    if not Settings.GunAura or not Settings.GunAuraAutoFire then
        remoteFire.auraReleaseAim() -- ปิด Aura/สลับ MANUAL = ปล่อยคลิกขวา/คลิกซ้ายที่กดค้าง + คืนสถานะเล็ง (เฉพาะที่ตัวเองกด/ส่ง)
        return
    end
    if magDumpActive then return end -- [v24] Mag Dump คุมปืนอยู่ = งดแย่งกัน (เหมือนเดิม)
    if appFocus.unfocused then
        remoteFire.auraReleaseAim() -- [v25] พับจอ = พักลูป + ปล่อยปุ่มค้างทุกอย่างก่อน
        return
    end
    if Settings.RapidFire then
        -- [v23/v24] Rapid Fire มาก่อน = Aura งดยิง (ปล่อยคลิกที่กดค้าง แต่ไม่ส่ง AimFlag(false) ทับสถานะเล็งของ RF)
        remoteFire.auraReleaseAim()
        return
    end

    local now = tick()

    -- [v38] กดคลิกขวา (เล็ง) ค้างให้ตลอดตามที่ผู้เล่นสั่ง (ผู้เล่นกดเอง/ระบบอื่นกดเล็งอยู่ = ไม่กดซ้ำทับ)
    remoteFire.auraHoldAim()
    -- สถานะเล็งฝั่งเซิร์ฟเวอร์ผ่าน Remote (ยืนยันคู่กับคลิกขวาจริง): ผู้เล่นกดคลิกขวาเอง / ปุ่ม No Aim เปิดอยู่ = มีคนจัดการแล้ว ไม่ยุ่ง
    if not rmbReal and not Settings.ShootNoAim and not auraFire.ownAim then
        if remoteFire.sendAimFlag(true) then auraFire.ownAim = true end
    end
    -- กันเกมปลดสถานะเล็งเงียบๆ กลางจังหวะ (รีโหลด/เปลี่ยนปืน) = ยืนยันซ้ำทุก ~1.5 วิ เฉพาะตอนยิงอยู่ (เหมือน Rapid Fire)
    if not rmbReal and not Settings.ShootNoAim and auraFire.ownAim and (now - remoteFire.aimSentAt) > 1.5 then
        remoteFire.sendAimFlag(true)
    end

    -- [v38] ระหว่าง Aura กดเล็งค้าง = คืนค่ากล้อง/ความเร็วเดินที่จดไว้ก่อนเล็ง ทุกเฟรม
    -- = เกมถือว่าเรากำลังเล็ง (ยิงได้) แต่กล้องไม่ซูม/จุดกล้องไม่ขยับ/เดินไม่ช้าลง = เหมือนไม่ได้เล็งทุกด้าน
    if auraFire.aimDown and auraFire.hold then
        pcall(function()
            if Camera.FieldOfView ~= auraFire.hold.fov then
                Camera.FieldOfView = auraFire.hold.fov
            end
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                if auraFire.hold.camOff and hum.CameraOffset ~= auraFire.hold.camOff then
                    hum.CameraOffset = auraFire.hold.camOff
                end
                if auraFire.hold.walk and hum.WalkSpeed < auraFire.hold.walk - 0.5 then
                    hum.WalkSpeed = auraFire.hold.walk -- เกมห้ามเดินช้าลงเพราะเล็ง (ความเร็วที่เกม/Speed Boost เร่งขึ้นเอง = ไม่ยุ่ง)
                end
            end
        end)
    end

    -- เป้าของ Aura: เปิดคู่ Auto Shoot = เป้าที่เล็งบนจอมีสิทธิ์ก่อน ไม่มีเป้าบนจอค่อยยิงรอบตัว 360° (กติกา v23 เดิม)
    local target
    if Settings.AutoShoot then
        target = GetClosestTarget() or GetGunAuraTarget()
    else
        target = GetGunAuraTarget()
    end
    if not target then
        -- [v38] ไม่มีเป้า = หยุดแตะยิง แต่ "คลิกขวาค้างต่อ" (เป้าโผล่มาแวบเดียว = ยิงทันที ไม่ต้องเล็งใหม่)
        if auraFire.lmbDown then
            remoteFire.engineMouse(0, false)
            auraFire.lmbDown = false
            lastSynthFireChange = now
        end
        return
    end

    -- เริ่มจังหวะใหม่ (เป้าหายเกิน 0.4 วิ / จับช่องกระสุนไม่ได้เกิน 1 วิ / ธงจับใหม่ / เพิ่งเริ่มรอบแรก) = จับสแนปช็อตช่องกระสุนใหม่
    if (now - auraFire.lastSeenAt) > 0.4 or (not auraFire.hasRefs and (now - auraFire.capAt) > 1)
        or auraFire.forceRecapture or not auraFire.wasAura then
        auraFire.snap = {}
        pcall(function()
            local cands = collectAmmoCandidates()
            for i = 1, #cands do
                local ok, v = pcall(function() return cands[i].ref[cands[i].key] end)
                if ok and type(v) == "number" then
                    auraFire.snap[#auraFire.snap + 1] = { ref = cands[i].ref, key = cands[i].key, prev = v }
                end
            end
        end)
        auraFire.hasRefs = #auraFire.snap > 0
        auraFire.capAt = now
        auraFire.forceRecapture = false
        auraFire.sawAmmoOnce = false
        auraFire.lastAmmoDropAt = 0
        auraFire.wasAura = true
    end
    auraFire.lastSeenAt = now

    -- อ่านค่ากระสุนจริงทุกช่อง: กระสุนลด = นัดที่แล้วยิงออกจริง (มีเสียง/มีดาเมจแล้ว) | หมด = พักรอรีโหลด
    -- [v38] ยิงผ่านระบบยิงจริงของเกมแล้ว = ค่ากระสุนฝั่งจอลดตามจริง (ต่างจาก v37 ที่ส่ง Remote ตรงแล้วค่าบนจอลดเฉยๆ)
    local anyAmmo, ammoReadable = false, false
    for i = 1, #auraFire.snap do
        local a = auraFire.snap[i]
        local ok, v = pcall(function() return a.ref[a.key] end)
        if ok and type(v) == "number" then
            ammoReadable = true
            if a.prev ~= nil and v < a.prev then
                auraFire.lastAmmoDropAt = now -- เห็นกระสุนลด = ยิงออกจริง (watchdog ใช้นับเงียบ)
            end
            a.prev = v
            if v > 0 then
                anyAmmo = true
                auraFire.sawAmmoOnce = true
            end
        end
    end
    if ammoReadable and not anyAmmo and auraFire.sawAmmoOnce then
        -- แม็กว่าง = หยุดแตะรอรีโหลดเอง + จับช่องกระสุนใหม่ทุกวิ (รีโหลดเสร็จ = เริ่มยิงต่อเองทันที)
        if auraFire.lmbDown then
            remoteFire.engineMouse(0, false)
            auraFire.lmbDown = false
            lastSynthFireChange = now
        end
        if (now - auraFire.capAt) > 1 then auraFire.forceRecapture = true end
        return
    end

    -- [v25 เดิม + v38] Watchdog: มีเป้า กำลังแตะยิง แต่ไม่เห็นกระสุนลดเกิน 1 วิ
    -- = เกมปลดเล็งเงียบๆ (รีโหลด/เปลี่ยนปืน/สถานะเล็งหลุด) = ปล่อยคลิกขวาแล้วกดใหม่ให้สด + จับช่องกระสุนใหม่
    if auraFire.aimDown and auraFire.hasRefs and auraFire.sawAmmoOnce
        and (now - auraFire.lastAmmoDropAt) > 1 and (now - auraFire.aimPressedAt) > 1.2 then
        remoteFire.auraReleaseAim()
        auraFire.forceRecapture = true
        return
    end

    -- [v38] ตัวรันไม่มีชั้นอินพุตเอนจินเลย = ตกกลับยิงผ่าน Remote ของเกมแบบ v37 เดิม (ใช้งานไม่สะดุด)
    if auraFire.fallbackRemote then
        remoteFire.ensureRemotes()
        if remoteFire.fireRemote == nil then return end
        if now >= auraFire.nextShotAt then
            local rate = math.max(Settings.RapidFireRate or 60, 1)
            if rate > 100 then rate = 100 end
            local interval = 1 / rate
            local shots = 1 + math.floor((now - auraFire.nextShotAt) / interval)
            if shots > 3 then shots = 3 end
            local sent = 0
            for _ = 1, shots do
                if remoteFire.fireShot(target) then sent = sent + 1 else break end
            end
            if sent > 0 then
                auraFire.nextShotAt = auraFire.nextShotAt + interval * sent
                if auraFire.nextShotAt < now then
                    auraFire.nextShotAt = now -- เริ่มนับจังหวะใหม่จากตอนนี้ (เหมือน Rapid Fire v35)
                end
            else
                auraFire.nextShotAt = now + 0.25 -- ส่งพลาด = พักแล้วลองใหม่ (เหมือน Rapid Fire)
            end
        end
        return
    end

    -- [v38] แตะคลิกซ้าย (ยิง) ตามอัตราสไลเดอร์ RF Rate ผ่านอินพุตเอนจิน = เกมยิงจริงเองทุกค่า
    -- (กดค้าง 0.03 วิ ต่อแตะ เหมือนจังหวะแตะของ Auto Shoot เดิม = ปืนกึ่งอัตโนมัติรับทุกจังหวะ ไม่ถูกกลืนเงียบ)
    if not auraFire.lmbDown then
        if now >= auraFire.tapNext then
            if remoteFire.engineMouse(0, true) then
                auraFire.lmbDown = true
                auraFire.tapStartAt = now
                lastSynthFireChange = now
                lastShotTime = now
            else
                -- ชั้นอินพุตกดไม่ได้ (ตัวรันไม่มี VIM/mouse) = นับพลาด ครบ 3 ครั้งติด ตกกลับยิงผ่าน Remote แบบ v37
                auraFire.tapMiss = (auraFire.tapMiss or 0) + 1
                if auraFire.tapMiss >= 3 then auraFire.fallbackRemote = true end
                auraFire.tapNext = now + 0.25
            end
        end
    elseif (now - auraFire.tapStartAt) >= 0.03 then
        remoteFire.engineMouse(0, false)
        auraFire.lmbDown = false
        lastSynthFireChange = now
        local rate = math.max(Settings.RapidFireRate or 60, 1)
        if rate > 100 then rate = 100 end -- เพดานเดียวกับสไลเดอร์ (กันค่า config ที่แก้มือเกินเพดาน)
        auraFire.tapNext = now + 1 / rate -- จังหวะนัดถัดไป = ตามสไลเดอร์ RF Rate (นัด/วิ)
    end
end)

-- ===== [v25][v29] สลับออกจากแอป/พับจอ = เคลียร์สถานะเครื่องยิงทันที (ไม่ฉีดอะไรออกนอกเกมอีก) =====
-- [v29 แก้ต้นเหตุ "แค่รันสคริปต์ + กด Alt+Tab แล้วจอรวน"]: เดิมทุกครั้งที่สลับหน้าต่าง/กลับเข้าเกม
-- ระบบปล่อยปุ่มฉีด event คลิกออกนอกเกมด้วย mouse1release/mouse2release/VirtualInputManager ทุกครั้ง
-- แม้ตอนนั้นจะไม่ได้เปิดฟังชั่นไหนเลย = คลิกสังเคราะห์หลุดไปโดนหน้าสลับแอป/แอปอื่น = จอรวน วนไม่จบ
-- ตอนนี้สคริปต์ไม่มีอินพุตสังเคราะห์ให้ปล่อยแล้ว = เหลือแค่เคลียร์สถานะ + ให้เกมปล่อยปุ่มผ่านตัวเกมเอง
local function ReleaseAllSyntheticInput()
    if fireDown then SetFire(false) end -- เกมปล่อยปุ่มยิง (ผ่านเกมเท่านั้น)
    auraFire.tapDown = false
    pcall(remoteFire.auraReleaseAim) -- [v38] ปล่อยคลิกขวา/คลิกซ้ายที่ Aura กดค้าง (อินพุตเอนจิน = ไม่หลุดออกนอกเกม) + คืนสถานะเล็งที่ Aura ส่งเอง
    pcall(stopMagDump) -- Mag Dump: หยุด dump + เคลียร์สถานะของตัวเอง
    pcall(rfStopTap) -- Rapid Fire: เคลียร์สถานะแตะของตัวเอง
    ReleaseAimIfVirtual(nil) -- ไม่ระบุเจ้าของ = ปล่อยคลิกขวาที่เครื่องยิงกดให้ ไม่ว่าใครเป็นเจ้าของ
    if aimHeldOwner ~= nil then
        pcall(function() SetAim(false, aimHeldOwner) end) -- กันค้างสุดท้าย: rmbReal ทำให้ด้านบนข้าม = บังคับปล่อยตรงๆ
    end
    -- สถานะนิ้ว/ปุ่มที่อาจค้างจากตอนพับจอ = เคลียร์ให้สด (ผู้เล่นกดใหม่ = จดใหม่เอง)
    rmbReal = false
    lmbReal = false
    lmbHeldVirtual = false
    activeTouches = 0
    table.clear(camTouchIds)
    lastShotTime = 0
end
-- [v27] ต่อ event โฟกัสแยกกันทีละตัว (เดิมอยู่ใน pcall เดียว = event ตัวใดตัวหนึ่งพัง อีกตัวก็ไม่ถูกต่อด้วย)
pcall(function()
    appFocus.leaveConn = UserInputService.WindowFocusReleased:Connect(function()
        appFocus.unfocused = true
        ReleaseAllSyntheticInput()
    end)
end)
pcall(function()
    appFocus.backConn = UserInputService.WindowFocused:Connect(function()
        appFocus.unfocused = false
        ReleaseAllSyntheticInput()
    end)
end)

-- ===== PLAYER MODS =====
local JumpConn = UserInputService.JumpRequest:Connect(function()
    if Settings.InfJump and LocalPlayer.Character then
        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            -- Velocity method bypasses server resync
            hrp.AssemblyLinearVelocity = Vector3.new(hrp.AssemblyLinearVelocity.X, Settings.JumpPower, hrp.AssemblyLinearVelocity.Z)
        end
    end
end)

-- ===== INFINITE STAMINA (v7 : วิ่งแล้วสเตมิน่าไม่ลด) =====
-- เกมเก็บค่า stamina ไว้หลายแบบ: attribute ของ Player/Character/Humanoid หรือ NumberValue/IntValue
-- (เช่น Player.PlayerStats.Stamina) - วิธีเบามือไม่กิน FPS: หาค่าพวกนี้แล้ว "ดึงกลับ" ทันทีที่เกมหักลด
-- ผ่าน event (GetAttributeChangedSignal / .Changed) + ตัวเสริมเช็คเงียบๆ ทุก 0.25 วิ เฉพาะตอนเปิด
-- ค่า MAX จดจากค่าสูงสุดที่เคยเห็น = เกม regen ขึ้นก็ล็อกตาม ไม่มีทางล็อกผิดค่า
local STAMINA_NAMES = {
    stamina = true, stam = true, energy = true, endurance = true,
    sprintenergy = true, runenergy = true, sprintstamina = true, runstamina = true,
}
-- [v21] รวมตัวแปรสถานะของระบบนี้ไว้ในตารางเดียว (เดิมกระจายเป็น local ระดับไฟล์หลายตัว)
-- ไฟล์ยาวขึ้นทุกเวอร์ชันจน local ระดับไฟล์แซงลิมิต 200 register ของ Luau
-- = error "Exceeded local register limit" ตอนคอมไพล์ สคริปต์รันไม่ขึ้นเลย (v20)
-- พฤติกรรมเดิมครบทุกอย่าง เปลี่ยนแค่วิธีเก็บค่าเป็น field ในตาราง = ลด local ลงได้มาก
local staminaState = {
    staminaRefs = {}, -- ค่าที่จับได้: {owner, attr, isValue, max, key}
    staminaConns = {}, -- connections ของ event (ปิดก่อนสแกนใหม่ กันต่อซ้ำ)
    staminaMaxSeen = {}, -- [key] = ค่าสูงสุดที่เคยเห็น (อยู่รอดข้ามการสแกนใหม่)
    lastStaminaPoll = 0,
}

local function clearStaminaConns()
    for i = 1, #staminaState.staminaConns do
        pcall(function() staminaState.staminaConns[i]:Disconnect() end)
    end
    staminaState.staminaConns = {}
end

local function staminaTrackNumeric(owner, name, isValue, key)
    local cur = isValue and owner.Value or owner:GetAttribute(name)
    if type(cur) ~= "number" then return end
    local max = math.max(cur, staminaState.staminaMaxSeen[key] or 0)
    staminaState.staminaMaxSeen[key] = max
    local ref = { owner = owner, attr = name, isValue = isValue, max = max, key = key }
    table.insert(staminaState.staminaRefs, ref)

    if isValue then
        table.insert(staminaState.staminaConns, owner.Changed:Connect(function(v)
            if not Settings.InfStamina or Unloaded then return end
            if type(v) == "number" then
                if v > ref.max then ref.max = v; staminaState.staminaMaxSeen[ref.key] = v end
                if v < ref.max then owner.Value = ref.max end
            end
        end))
    else
        table.insert(staminaState.staminaConns, owner:GetAttributeChangedSignal(name):Connect(function()
            if not Settings.InfStamina or Unloaded then return end
            local c2 = owner:GetAttribute(name)
            if type(c2) == "number" then
                if c2 > ref.max then ref.max = c2; staminaState.staminaMaxSeen[ref.key] = c2 end
                if c2 < ref.max then owner:SetAttribute(name, ref.max) end
            end
        end))
    end
end

local function scanStamina()
    clearStaminaConns()
    staminaState.staminaRefs = {}
    if not Settings.InfStamina or Unloaded then return end

    -- 1) attributes ของ Player / Character / Humanoid
    pcall(function()
        for name, val in pairs(LocalPlayer:GetAttributes()) do
            if STAMINA_NAMES[string.lower(name)] and type(val) == "number" then
                staminaTrackNumeric(LocalPlayer, name, false, "P|" .. name)
            end
        end
    end)
    local char = LocalPlayer.Character
    if char then
        pcall(function()
            for name, val in pairs(char:GetAttributes()) do
                if STAMINA_NAMES[string.lower(name)] and type(val) == "number" then
                    staminaTrackNumeric(char, name, false, "C|" .. tostring(char) .. "|" .. name)
                end
            end
        end)
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                for name, val in pairs(hum:GetAttributes()) do
                    if STAMINA_NAMES[string.lower(name)] and type(val) == "number" then
                        staminaTrackNumeric(hum, name, false, "H|" .. tostring(hum) .. "|" .. name)
                    end
                end
            end)
        end
        -- 2) NumberValue/IntValue ในตัวละคร
        pcall(function()
            for _, inst in ipairs(char:GetDescendants()) do
                if (inst:IsA("NumberValue") or inst:IsA("IntValue")) and STAMINA_NAMES[string.lower(inst.Name)] then
                    staminaTrackNumeric(inst, "", true, "V|" .. tostring(inst))
                end
            end
        end)
    end
    -- 3) Value ใน Player (PlayerStats/Stats ฯลฯ) ข้าม PlayerGui ไม่ให้สแกนของเยอะเปล่าๆ
    pcall(function()
        for _, child in ipairs(LocalPlayer:GetChildren()) do
            if child:IsA("PlayerGui") then continue end
            if (child:IsA("NumberValue") or child:IsA("IntValue")) and STAMINA_NAMES[string.lower(child.Name)] then
                staminaTrackNumeric(child, "", true, "V|" .. tostring(child))
            end
            for _, inst in ipairs(child:GetDescendants()) do
                if (inst:IsA("NumberValue") or inst:IsA("IntValue")) and STAMINA_NAMES[string.lower(inst.Name)] then
                    staminaTrackNumeric(inst, "", true, "V|" .. tostring(inst))
                end
            end
        end
    end)
end

-- ตัวเสริม: ดึงค่ากลับเงียบๆ ทุก 0.25 วิ เฉพาะตอนเปิด (รายหลักคือ event ด้านบน = แทบไม่ใช้แรง)
local StaminaLoopConn = RunService.Heartbeat:Connect(function()
    if Unloaded then return end
    if not Settings.InfStamina or #staminaState.staminaRefs == 0 then return end
    local now = tick()
    if now - staminaState.lastStaminaPoll < 0.25 then return end
    staminaState.lastStaminaPoll = now
    for i = 1, #staminaState.staminaRefs do
        local ref = staminaState.staminaRefs[i]
        pcall(function()
            if ref.isValue then
                local cur = ref.owner.Value
                if cur > ref.max then ref.max = cur; staminaState.staminaMaxSeen[ref.key] = cur end
                if cur < ref.max then ref.owner.Value = ref.max end
            else
                local cur = ref.owner:GetAttribute(ref.attr)
                if type(cur) == "number" then
                    if cur > ref.max then ref.max = cur; staminaState.staminaMaxSeen[ref.key] = cur end
                    if cur < ref.max then ref.owner:SetAttribute(ref.attr, ref.max) end
                end
            end
        end)
    end
end)

-- รีสแกน: ตอนรีสปอร์น + ทุก 10 วิเฉพาะตอนเปิด (เกมบางเกมสร้างที่เก็บ stamina ทีหลัง)
local StaminaSpawnConn = LocalPlayer.CharacterAdded:Connect(function()
    task.delay(2, function()
        if Settings.InfStamina and not Unloaded then scanStamina() end
    end)
end)
task.spawn(function()
    while not Unloaded do
        task.wait(10)
        pcall(scanStamina)
    end
end)

-- ===== [v38] SPEED BOOST (แทน Fly Hack ตามที่ผู้เล่นสั่ง): เปิด = เดินเร็วขึ้นตามสไลเดอร์ ปิด = คืนความเร็วปกติ =====
-- หลักทำงาน: เขียน Humanoid.WalkSpeed ทุก Heartbeat ตอนเปิด = เกม/ระบบวิ่งของเกมเขียนทับเมื่อไรก็เร่งกลับทันที
-- จดความเร็วเดินปกติไว้ตอนเปิดครั้งแรก = ปิดปุ่ม/ยันท์ คืนค่าเดิมให้เกม (ไม่ทิ้งความเร็วค้าง)
-- ไม่ยุ่งฟิสิกส์ตัวละคร/การกระโดด/ระบบอื่นเลย (ไม่เหมือนบินที่ต้องเขียนความเร็วทั้งตัว)
local speedState = {
    loop = nil,      -- Heartbeat connection ตอนเปิดใช้
    baseSpeed = nil, -- ความเร็วเดินปกติที่จดไว้ก่อนเริ่มเร่ง (ปิด = คืนค่านี้)
    btn = nil,       -- ปุ่ม UI (จดไว้ให้ปุ่มเปลี่ยนข้อความตามสถานะ)
}

local function speedUpdateBtn()
    if speedState.btn then speedState.btn.Text = "Speed Boost: " .. (Settings.SpeedBoost and "ON" or "OFF") end
end

local function speedStop()
    if speedState.loop then speedState.loop:Disconnect() speedState.loop = nil end
    Settings.SpeedBoost = false
    pcall(function()
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        -- คืนความเร็วเดินปกติที่จดไว้ (เกมคำนวณความเร็วของตัวเองต่อได้ตามปกติ)
        if hum and speedState.baseSpeed and hum.WalkSpeed > speedState.baseSpeed then
            hum.WalkSpeed = speedState.baseSpeed
        end
    end)
    speedState.baseSpeed = nil
    speedUpdateBtn()
end

local function speedStart()
    if speedState.loop then speedState.loop:Disconnect() speedState.loop = nil end
    speedState.baseSpeed = nil
    Settings.SpeedBoost = true
    speedState.loop = RunService.Heartbeat:Connect(function()
        if Unloaded or not Settings.SpeedBoost then speedStop() return end
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not (hum and hum.Health > 0) then return end
        -- จดความเร็วเดินปกติของเกมครั้งแรกก่อนเริ่มเร่ง (ไว้คืนตอนปิด)
        if not speedState.baseSpeed then
            speedState.baseSpeed = math.max(hum.WalkSpeed or 16, 1)
        end
        local want = math.max(Settings.SpeedBoostSpeed or 40, 1)
        if hum.WalkSpeed ~= want then
            hum.WalkSpeed = want
        end
    end)
    speedUpdateBtn()
end

local function speedSet(on)
    if on then
        speedStart()
    else
        speedStop()
    end
    SaveConfig()
end

-- ยันท์/Unload: หยุดเร่ง คืนความเร็วเดินปกติให้เกม (เรียกจาก UnloadHubAll)
speedState.shutdown = function()
    speedStop()
end

-- กันค่า config ค้างจากรอบก่อน: เริ่มรอบใหม่ = ปิด Speed Boost เสมอ (กดปุ่มค่อยเปิดเอง)
Settings.SpeedBoost = false

-- ===== SPIN BOT (หมุนตัวกันหัว แต่กล้องไม่หมุน) =====
local KeyConn = UserInputService.InputBegan:Connect(function(input, gpe)
    if Unloaded or gpe then return end
    local okKey, spinKeyEnum = pcall(function() return Enum.KeyCode[Settings.SpinKey] end)
    if okKey and spinKeyEnum and input.KeyCode == spinKeyEnum then
        Settings.SpinBot = not Settings.SpinBot
        if SpinBtn then SpinBtn.Text = "Spin Bot: " .. (Settings.SpinBot and "ON" or "OFF") end
        SaveConfig()
    end
end)

-- [v21] รวมตัวแปรสถานะของระบบนี้ไว้ในตารางเดียว (เดิมกระจายเป็น local ระดับไฟล์หลายตัว)
-- ไฟล์ยาวขึ้นทุกเวอร์ชันจน local ระดับไฟล์แซงลิมิต 200 register ของ Luau
-- = error "Exceeded local register limit" ตอนคอมไพล์ สคริปต์รันไม่ขึ้นเลย (v20)
-- พฤติกรรมเดิมครบทุกอย่าง เปลี่ยนแค่วิธีเก็บค่าเป็น field ในตาราง = ลด local ลงได้มาก
local spinState = {
    spinAngle = 0,
    wasSpinning = false,
    spinBuriedChar = nil, -- [v17] ตัวละครที่กำลังฝังอยู่ (รีสปอร์น = ฝังใหม่ให้ตัวใหม่เอง)
    spinSavedPos = nil, -- [v17] ตำแหน่งที่ยืนก่อนฝัง (ปิดหมุน = กลับไปยืนจุดเดิม)
    spinGroundY = nil, -- [v17] ระดับพื้นจริงที่เจอตอนเริ่มฝัง (ไว้คำนวณความลึกสดใหม่ทุกเฟรม)
    spinHeadExt = 1.8, -- [v17] ระยะจากกลางตัวถึงยอดหัวของริกตัวนี้ (วัดจริงตอนเริ่มฝัง)
    spinSavedAnchored = false, -- [v17] สถานะ anchor เดิมของตัวละคร (ปกติ = false)
    spinJumpQueued = false, -- [v18] จองจังหวะกดกระโดด (จอยมือถือ/Space) รอลูปหมุนประมวลผล
    spinJumpVelY = 0, -- [v18] ความเร็วแนวตั้งระหว่างกระโดด (0 = ฝังปกติอยู่พื้น)
    spinGlideTarget = nil, -- [v22] จุดยืนหลังลุกที่ต้องพาเดินกลับไป (ไกลด์แทนโล่ค้ายืน v20/v21)
    spinGlideUntil = 0, -- [v22] เวลาหมดอายุไกลด์ (รวมไม่เกิน 12 วิ)
    spinGlideStart = 0, -- [v22] เวลาเริ่มไกลด์ (รอจังหวะเกมดึงกลับรอบแรกจบก่อน ~0.5 วิ)
    spinGlideHRP = nil, -- [v22] HRP ที่ไกลด์กำลังเฝ้า
    spinGlideLastPos = nil, -- [v22] ตำแหน่งล่าสุด (จับว่ากำลังโดนเกมดึง/วาร์ปอยู่ไหม)
    spinGlideAwayTime = 0, -- [v22] เวลาสะสมที่ผู้เล่นเดินหนีจุดลุกเอง (เกิน 2 วิ = ยกเลิกไกลด์)
}
spinState.spinGroundParams = RaycastParams.new() -- [v18] raycast หาพื้นใต้ตัว (ตัดตัวเรา/ตัวคนอื่นออก)
spinState.spinGroundParams.FilterType = Enum.RaycastFilterType.Exclude
spinState.spinGroundParams.IgnoreWater = true
spinState.spinGroundParams.RespectCanCollide = true -- [v19] นับเฉพาะชิ้นที่ชนจริง = หญ้า/ของประดับโปร่งใสไม่หลอกให้คำนวณพื้นผิด
spinState.spinWallParams = RaycastParams.new() -- [v18] raycast เช็คสิ่งกีดขวางข้างหน้าตอนเดินคว่ำ
spinState.spinWallParams.FilterType = Enum.RaycastFilterType.Exclude
spinState.spinWallParams.IgnoreWater = true
spinState.spinWallParams.RespectCanCollide = true -- [v19] เอฟเฟกต์/ของประดับไม่นับเป็นกำแพง เดินผ่านได้
local SpinJumpConn = UserInputService.JumpRequest:Connect(function()
    if not Unloaded and Settings.SpinBot and Settings.SpinHeadDown then
        spinState.spinJumpQueued = true
    end
end)

pcall(function() RunService:UnbindFromRenderStep("VodkaSpin") end)
RunService:BindToRenderStep("VodkaSpin", Enum.RenderPriority.Camera.Value + 1, function(dt)
    if Unloaded then return end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp = char and char:FindFirstChild("HumanoidRootPart")

    -- ===== [v22] ไกลด์กลับจุดลุก (แทนโล่ค้ายืน v20/v21 ที่แพ้เกม) =====
    -- สาเหตุที่โล่เดิมแพ้: เกมดึงกลับจุดฝังเป็นจังหวะ โล่เขียนตำแหน่งสวนทุกเฟรม
    -- = ตัวค้างแกว่งระหว่างจุดลุกกับจุดแรกที่หมุน เดิน/ยิงไม่ได้ พอโล่หมดเวลาเกมชนะ
    -- วิธีใหม่: ไม่สู้แรงดึงเลย = ปล่อยให้เกมลากไปที่เก่าก่อน (งดขยับตอนโดนดึงแรง)
    -- แล้วค่อย "พาเดินกลับ" จุดที่ลุกแบบนุ่มๆ ทีละนิดเหมือนคนเดินจริง
    -- (เกมยอมรับการเดินปกติเสมอ = ไม่โดนดึงสวน ไม่ค้าง ยิงได้ตลอดทาง)
    if spinState.spinGlideTarget then
        local ghrp = spinState.spinGlideHRP
        local ghum = ghrp and ghrp.Parent and ghrp.Parent:FindFirstChildOfClass("Humanoid")
        local gCancel = Unloaded or not (ghrp and ghrp.Parent) or not ghum
            or ghum.Health <= 0 or ghum.SeatPart ~= nil
            or tick() > spinState.spinGlideUntil
        local curPos = ghrp and ghrp.Position
        local toT = curPos and Vector3.new(spinState.spinGlideTarget.X - curPos.X, 0, spinState.spinGlideTarget.Z - curPos.Z)
        -- ผู้เล่นเดิน "หนีจากจุดลุก" เองต่อเนื่องเกิน 2 วิ = ยกเลิกไกลด์ ไม่ขวางการเล่นปกติ
        -- (เดินเข้าหาจุดลุกเอง = ช่วยไกลด์ให้ถึงเร็วขึ้น ไม่ยกเลิก)
        if not gCancel and ghum.MoveDirection.Magnitude > 0.5 and toT.Magnitude > 1 then
            if ghum.MoveDirection.Unit:Dot(toT.Unit) < -0.25 then
                spinState.spinGlideAwayTime = spinState.spinGlideAwayTime + dt
                if spinState.spinGlideAwayTime > 2 then gCancel = true end
            else
                spinState.spinGlideAwayTime = 0
            end
        end
        if gCancel then
            spinState.spinGlideTarget = nil
            spinState.spinGlideHRP = nil
            spinState.spinGlideLastPos = nil
            spinState.spinGlideAwayTime = 0
        else
            -- วัดการขยับในเฟรมเดียว (แนวนอน) = กำลังโดนเกมดึง/วาร์ปแรงๆ = งดขยับเฟรมนั้น รอให้ดึงจบก่อน
            local dH = spinState.spinGlideLastPos and Vector3.new(curPos.X - spinState.spinGlideLastPos.X, 0, curPos.Z - spinState.spinGlideLastPos.Z)
            spinState.spinGlideLastPos = curPos
            if toT.Magnitude < 0.5 then
                -- พากลับถึงจุดลุกแล้ว = จบไกลด์ (ตำแหน่งนี้เกมยอมรับแล้ว เพราะเดินมาเองแบบปกติ)
                spinState.spinGlideTarget = nil
                spinState.spinGlideHRP = nil
                spinState.spinGlideLastPos = nil
                spinState.spinGlideAwayTime = 0
            elseif dH and (tick() - spinState.spinGlideStart) > 0.5 then
                pcall(function()
                    local dir = toT.Unit
                    local stepLen = math.min(toT.Magnitude, math.max(0.5, (ghum.WalkSpeed or 16) * 2 * dt))
                    if dH.Magnitude < math.max(4, stepLen * 3) then
                        -- เช็คกำแพงข้างหน้า 2 ระดับ = มีฉากขวางหยุดเอง ไม่ดันตัวเข้ากำแพง
                        local ex = {ghrp.Parent}
                        for _, pl in ipairs(Players:GetPlayers()) do
                            if pl.Character then table.insert(ex, pl.Character) end
                        end
                        spinState.spinWallParams.FilterDescendantsInstances = ex
                        local ahead = dir * (stepLen + 1.2)
                        local h1 = Workspace:Raycast(Vector3.new(curPos.X, curPos.Y + 1.2, curPos.Z), ahead, spinState.spinWallParams)
                        local h2 = Workspace:Raycast(Vector3.new(curPos.X, curPos.Y + 3.2, curPos.Z), ahead, spinState.spinWallParams)
                        if h1 or h2 then
                            -- กำแพงขวาง = หยุดไกลด์ อยู่จุดนี้ไปก่อน (ยิง/เดินใช้ได้ปกติ เดินอ้อมเองได้)
                            spinState.spinGlideTarget = nil
                            spinState.spinGlideHRP = nil
                            spinState.spinGlideLastPos = nil
                            spinState.spinGlideAwayTime = 0
                        else
                            -- ขยับทีละนิดเหมือนคนเดิน (เก็บทิศหน้าเดิม) = เกมเห็นแค่คนเดินปกติ
                            ghrp.CFrame = CFrame.new(curPos + dir * stepLen) * (ghrp.CFrame - ghrp.CFrame.Position)
                        end
                    end
                end)
            end
        end
    end
    spinFeetPos = nil -- [v18] เคลียร์จุดยิงจากตีนทุกเฟรม (โหมดคว่ำจะตั้งค่าใหม่เองด้านล่าง)
    if Settings.SpinBot and hrp and hum and hum.Health > 0 then
        if (not spinState.wasSpinning) or spinState.spinBuriedChar ~= char then
            spinState.wasSpinning = true
            spinState.spinBuriedChar = char
            pcall(function() hum.AutoRotate = false end)
            -- [v16] ปิดท่าล้ม/แร็กดอลของฮิวแมน กันเกมดีดท่าตอนตัวคว่ำ (หัวลงพื้นแบบรูปที่ 2)
            pcall(function()
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
            end)
            -- ===== [v17] จดตำแหน่งเดิม + หาระดับพื้นจริง + วัดขนาดหัวจริงของตัวละคร =====
            -- จุดฝังคำนวณจากค่านี้ = "หัวจมใต้ผิวดิน" แน่นอนทุกริก (R6/R15/ตัวสเกลใหญ่) ไม่ใช่กดลงคงที่แบบ v16
            spinState.spinSavedPos = hrp.Position
            spinState.spinSavedAnchored = hrp.Anchored
            spinState.spinGroundY = nil
            pcall(function()
                local rp = RaycastParams.new()
                rp.FilterType = Enum.RaycastFilterType.Exclude
                rp.FilterDescendantsInstances = {char}
                local ghit = Workspace:Raycast(hrp.Position, Vector3.new(0, -300, 0), rp)
                if ghit then spinState.spinGroundY = ghit.Position.Y end
            end)
            -- หาพื้นไม่เจอ หรือพื้นอยู่ไกลกว่า 6 studs (ลอย/กำลังตก) = ฝังเทียบตำแหน่งปัจจุบัน ไม่ดูดลงพื้นไกลๆ
            if not spinState.spinGroundY or (spinState.spinSavedPos.Y - spinState.spinGroundY) > 6 then
                spinState.spinGroundY = spinState.spinSavedPos.Y - 2.5
            end
            spinState.spinHeadExt = 1.8 -- ค่าประมาณสำรอง (ระยะกลางตัวถึงยอดหัว)
            pcall(function()
                local head = char:FindFirstChild("Head")
                if head and head:IsA("BasePart") then
                    spinState.spinHeadExt = (head.Position.Y + head.Size.Y / 2) - hrp.Position.Y
                end
            end)
            spinState.spinHeadExt = math.clamp(spinState.spinHeadExt, 1.2, 4)
            spinState.spinJumpVelY = 0   -- [v18] ตัวใหม่/เพิ่งเริ่มฝังใหม่ = ไม่มีแรงกระโดดค้าง
            spinState.spinJumpQueued = false
            spinState.spinGlideTarget = nil -- [v22] เริ่มหมุนใหม่ = ยกเลิกไกลด์ตัวเก่า (กันไกลด์ไปชนกับการคว่ำ/กระโดด)
            spinState.spinGlideHRP = nil
            spinState.spinGlideLastPos = nil
            spinState.spinGlideAwayTime = 0
        end
        spinState.spinAngle = (spinState.spinAngle + Settings.SpinSpeed * math.pi * 2 * dt) % (math.pi * 2)
        local camCF = Camera.CFrame
        if Settings.SpinHeadDown then
            -- ===== [v17] กดหมุนปุ๊บ = จมดินทันที หัวจมใต้พื้นตลอด โผล่แค่ตัว/ขา หมุนรอบแกนตั้ง =====
            -- [v18] เดิน/กระโดดข้ามสิ่งกีดขวางได้ระหว่างคว่ำ = ย้ายตำแหน่งด้วยการเขียน CFrame เองทุกเฟรม
            -- [v19] กลับมาตรึง (anchor) เหมือน v17 = ฟิสิกส์ของเกมแตะตำแหน่งเราไม่ได้เลย หัวจมลึกแค่ไหนก็จมจริงทุกเฟรม
            -- (สาเหตุที่ v18 หัวไม่จม: เลิกตรึงแล้ว ฮิวแมน/ดีเพนเนเทรชันดันตัวขึ้นแรงกว่าที่เราค่อยๆ ลงได้
            --  = สมดุลจบที่ผิวดิน หัวลอยค้างตลอด ปรับ Head Depth เท่าไหร่ก็ไม่มีผล)
            -- anchor ไม่ขวางการเขียน CFrame = เดิน/กระโดด/ยิงจากตีนยังทำงานเหมือน v18 ทุกอย่าง
            if not hrp.Anchored then
                hrp.Anchored = true
                hrp.AssemblyLinearVelocity = Vector3.zero
            end
            -- [v18] หาระดับพื้นจริง "ใต้ตัวตอนนี้" ทุกเฟรม = เดินขึ้นลงเนิน/บันไดได้ หัวจมลึกเท่าเดิมเสมอ ไม่จมดินเพิ่มและไม่ลอย
            pcall(function()
                local ex = {char}
                for _, pl in ipairs(Players:GetPlayers()) do
                    if pl.Character then table.insert(ex, pl.Character) end
                end
                spinState.spinGroundParams.FilterDescendantsInstances = ex
                spinState.spinWallParams.FilterDescendantsInstances = ex
                local ghit = Workspace:Raycast(Vector3.new(hrp.Position.X, hrp.Position.Y + 8, hrp.Position.Z), Vector3.new(0, -90, 0), spinState.spinGroundParams)
                if ghit then spinState.spinGroundY = ghit.Position.Y end
            end)
            -- ความลึกที่เลือก (Head Depth) = ยอดหัวคว่ำจมใต้ผิวดินเท่านี้เสมอ (ลากสไลเดอร์ระหว่างหมุนได้เหมือนเดิม)
            local bury = math.clamp(Settings.SpinSink or 1, 0, 3)
            local basePos = spinState.spinSavedPos or hrp.Position
            local restY = (spinState.spinGroundY or (basePos.Y - 2.5)) - bury + spinState.spinHeadExt
            -- พื้นเทกลง (เดินออกนอกขอบ/ลงบันได) = ค่อยๆ ตกลงตาม ไม่วาร์ปทางลงทันที
            if spinState.spinJumpVelY == 0 and (hrp.Position.Y - restY) > 0.05 then
                restY = math.max(restY, hrp.Position.Y - 30 * dt)
            end
            -- [v18] เดินได้ตอนคว่ำ: อ่านทิศจากจอย/ปุ่มเดิน (MoveDirection) คูณความเร็วเดินของเกม
            local mv = hum.MoveDirection
            if mv.Magnitude > 0.01 then
                local step = hum.WalkSpeed * dt
                local allowMove = true
                if spinState.spinJumpVelY == 0 then
                    -- ยืนพื้น = เดินชนกำแพง/กล่องแล้วหยุด (เช็คที่ระดับพ้นดิน 2 จุด) จะข้ามต้องกดกระโดด
                    pcall(function()
                        local dirH = Vector3.new(mv.X, 0, mv.Z)
                        if dirH.Magnitude > 0.01 then
                            local gY = spinState.spinGroundY or (restY + bury - spinState.spinHeadExt)
                            local dist = step + 2.2
                            local hit1 = Workspace:Raycast(Vector3.new(basePos.X, gY + 1.2, basePos.Z), dirH.Unit * dist, spinState.spinWallParams)
                            local hit2 = Workspace:Raycast(Vector3.new(basePos.X, gY + 2.4, basePos.Z), dirH.Unit * dist, spinState.spinWallParams)
                            if hit1 or hit2 then allowMove = false end
                        end
                    end)
                end
                if allowMove then
                    basePos = Vector3.new(basePos.X + mv.X * step, basePos.Y, basePos.Z + mv.Z * step)
                end
            end
            -- [v18] กระโดดข้ามสิ่งกีดขวาง: ปุ่มกระโดด (จอยมือถือ/Space) = ยกตัวเป็นทรงโค้งตามแรงโน้มถ่วงจริง
            -- ตอนลอยจะไม่เช็คกำแพง = ลอดข้ามกำแพงต่ำ/กล่องได้ แล้วลงฝังใหม่ที่ระดับพื้นจริงด้านหลังสิ่งกีดขวาง
            if spinState.spinJumpQueued then
                spinState.spinJumpQueued = false
                if spinState.spinJumpVelY == 0 then
                    local jp = 50
                    pcall(function()
                        if hum.UseJumpPower and hum.JumpPower and hum.JumpPower >= 30 then jp = hum.JumpPower end
                    end)
                    spinState.spinJumpVelY = jp
                end
            end
            local pivotY = restY
            if spinState.spinJumpVelY ~= 0 then
                spinState.spinJumpVelY = spinState.spinJumpVelY - Workspace.Gravity * dt
                pivotY = hrp.Position.Y + spinState.spinJumpVelY * dt
                if pivotY <= restY and spinState.spinJumpVelY < 0 then
                    pivotY = restY
                    spinState.spinJumpVelY = 0 -- ลงพื้นแล้ว = กลับมาฝังลึกเท่าเดิมพอดี (ไม่จมดิน)
                end
            end
            hrp.CFrame = CFrame.new(basePos.X, pivotY, basePos.Z)
                * CFrame.Angles(0, spinState.spinAngle, 0)
                * CFrame.Angles(math.pi, 0, 0)
            spinState.spinSavedPos = Vector3.new(basePos.X, pivotY, basePos.Z) -- [v18] จดจุดล่าสุดทุกเฟรม = ปิดหมุนแล้วอยู่จุดที่เดินมาถึง
            -- [v18] จุดยิงจากตีน: ตัวคว่ำ = "เท้า" คือส่วนที่โผล่พ้นดินเหนือจุดหมุน กระสุนจะเริ่มจากตรงนี้แทนกล้องที่จมดิน
            spinFeetPos = Vector3.new(basePos.X, pivotY + spinState.spinHeadExt + 0.6, basePos.Z)
            pcall(function()
                local lf = char:FindFirstChild("LeftFoot") or char:FindFirstChild("Left Leg")
                local rf = char:FindFirstChild("RightFoot") or char:FindFirstChild("Right Leg")
                if lf and rf and lf:IsA("BasePart") and rf:IsA("BasePart") then
                    spinFeetPos = Vector3.new((lf.Position.X + rf.Position.X) / 2, math.max(lf.Position.Y, rf.Position.Y) + 0.6, (lf.Position.Z + rf.Position.Z) / 2)
                end
            end)
            -- ปิดการชนของตัวเองระหว่างคว่ำ กันสะดุดกับขอบพื้น (ฮิวแมนคืนค่าเองเมื่อหยุดหมุน)
            for _, part in ipairs(char:GetChildren()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                    part.CanCollide = false
                end
            end
        else
            -- หมุนยืนปกติ (ถ้าเพิ่งสลับมาจากโหมดฝัง = วางท่ายืนก่อน [v20] แล้วค่อยปลดตรึง)
            if hrp.Anchored and not spinState.spinSavedAnchored then
                if spinState.spinSavedPos and spinState.spinGroundY then
                    -- [v20] วางท่ายืนบนพื้นจริง "ขณะยังตรึง" = เกมเห็นตำแหน่งถูกต้องก่อนปลด ไม่โดนดึงกลับ
                    hrp.CFrame = CFrame.new(spinState.spinSavedPos.X, spinState.spinGroundY + 3, spinState.spinSavedPos.Z) * CFrame.Angles(0, spinState.spinAngle, 0)
                elseif spinState.spinSavedPos then
                    hrp.CFrame = CFrame.new(spinState.spinSavedPos) * CFrame.Angles(0, spinState.spinAngle, 0)
                end
                hrp.Anchored = false
            end
            hrp.CFrame = CFrame.new(hrp.Position) * CFrame.Angles(0, spinState.spinAngle, 0)
            -- [v17] หมุนยืนเดินได้ = จดตำแหน่งล่าสุดไว้ตลอด ปิดหมุนแล้วอยู่ที่เดียวกับที่หยุด ไม่ดีดกลับจุดเริ่ม
            spinState.spinSavedPos = hrp.Position
        end
        -- ล็อกกล้องไว้ที่เดิม = หมุนแค่ตัว มุมกล้องไม่หมุนตาม
        pcall(function() Camera.CFrame = camCF end)
    else
        if spinState.wasSpinning then
            spinState.wasSpinning = false
            spinState.spinAngle = 0
            if hum then
                pcall(function() hum.AutoRotate = true end)
                pcall(function()
                    hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
                    hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
                end)
            end
            -- ===== [v20] ลุกขึ้น "ที่ที่เดินมาถึง" เท่านั้น = ห้ามดึงกลับจุดที่ลงฝัง =====
            -- สาเหตุที่ v19 ลุกแล้วโดนดึงกลับไปจุดที่ลง: ปลดตรึง (anchor) "ก่อน" วางตัว
            -- = เกมเห็นตัวคว่ำใต้ดินหลุดจากการตรึงกะทันหัน ระบบตำแหน่งของเกมงอน
            --   แล้วดึงกลับไปตำแหน่งเก่าที่มันจำไว้ (จุดเริ่มฝัง) ทั้งที่เราเดินมาไกลแล้ว
            -- แก้ 3 ขั้น: (1) ยังตรึงอยู่ = วางท่ายืนตรงจุดปัจจุบันให้เรียบร้อยก่อน
            -- (พื้นใต้ตัวใช้ค่า raycast สดที่จดไว้ตอนคว่ำ = ไม่โดนสะพาน/หลังคาข้างบนหลอก)
            -- (2) ค่อยปลดตรึง + บังคับฮิวแมนเข้าท่าลุกปกติ = เกมเห็นแค่คนยืนธรรมดา
            -- (3) ตั้งไกลด์กลับจุดลุก 12 วิ = ถ้ายังถูกดึงกลับ ปล่อยเกมดึงก่อนแล้วพาเดินกลับแบบนุ่มๆ [v22]
            if hrp then
                spinFeetPos = nil -- [v18] หยุดคว่ำ = เลิกยิงจากตีน กลับไปยิงจากกล้องปกติ
                local standPos = spinState.spinSavedPos or hrp.Position
                if spinState.spinGroundY then
                    standPos = Vector3.new(standPos.X, spinState.spinGroundY + 3, standPos.Z)
                else
                    pcall(function()
                        local ghit = Workspace:Raycast(Vector3.new(standPos.X, standPos.Y + spinState.spinHeadExt + 1, standPos.Z), Vector3.new(0, -80, 0), spinState.spinGroundParams)
                        if ghit and (standPos.Y - ghit.Position.Y) < 6 then
                            standPos = Vector3.new(standPos.X, ghit.Position.Y + 3, standPos.Z)
                        end
                    end)
                end
                -- [v20] หันหน้าไปทางที่กล้องมอง = ลุกขึ้นมาเดินต่อได้ทันที ไม่หันสุ่มทาง
                -- (เดิมอ่านมุมจากตัวที่คว่ำอยู่ซึ่งหมุนตลอด = ลุกแล้วหันเหลี่ยมสุ่มๆ)
                local look = Camera.CFrame.LookVector
                local yaw = math.atan2(-look.X, -look.Z)
                local standCF = CFrame.new(standPos) * CFrame.Angles(0, yaw, 0)
                hrp.CFrame = standCF -- [v20] ขั้น (1) ยังตรึง = เกมเห็น CFrame คนยืนปกติก่อนปลด
                hrp.AssemblyLinearVelocity = Vector3.zero
                pcall(function() if hum then hum.PlatformStand = false end end)
                if not spinState.spinSavedAnchored then
                    hrp.Anchored = false -- [v20] ขั้น (2) ปลดทีหลัง = ตัวเป็นคนยืนปกติแล้วจึงคืนฟิสิกส์
                end
                pcall(function() if hum then hum:ChangeState(Enum.HumanoidStateType.GettingUp) end end)
                -- [v22] ขั้น (3) ตั้งไกลด์กลับจุดลุก = ถ้าเกม/เซิร์ฟยังดึงกลับจุดฝัง ปล่อยให้ดึงก่อน
                -- (ไม่เขียนสวนแล้ว = ไม่ค้างแกว่ง ยิงได้ปกติ) แล้วตัวไกลด์จะพาเดินกลับจุดนี้แบบนุ่มๆ
                spinState.spinGlideTarget = standCF.Position
                spinState.spinGlideUntil = tick() + 12
                spinState.spinGlideStart = tick()
                spinState.spinGlideHRP = hrp
                spinState.spinGlideLastPos = standPos
                spinState.spinGlideAwayTime = 0
            end
            -- [v16] คืนการชนของตัวละครเหมือนเดิม (ฮิวแมนจัดการต่อเองหลังจากนี้)
            if char then
                for _, part in ipairs(char:GetChildren()) do
                    if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                        part.CanCollide = true
                    end
                end
            end
            spinState.spinBuriedChar = nil
            spinState.spinSavedPos = nil
            spinState.spinGroundY = nil
            spinState.spinJumpVelY = 0   -- [v18] เคลียร์สถานะกระโดดค้าง
            spinState.spinJumpQueued = false
        end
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

-- [v11 PERF] เดิมสร้าง Drawing ESP ของทุกคนในเซิร์ฟทันทีตอนรัน (~26 Drawing ต่อคน) = จอกระตุกตอนรันสคริปต์
-- แก้เป็นสร้างเฉพาะตอนเปิด ESP ครั้งแรก (ไม่เปิด ESP = ไม่สร้างเลย เครื่องอ่อนก็รันสบาย)
local espBuilt = false
local function buildAllESP()
    if espBuilt then return end
    espBuilt = true
    for _, p in pairs(Players:GetPlayers()) do createESP(p) end
end
local AddedConn = Players.PlayerAdded:Connect(function(p)
    if espBuilt then createESP(p) end -- [v11] ยังไม่เปิด ESP = ไม่ต้องสร้างของคนที่เข้ามาใหม่
end)
local RemovingConn = Players.PlayerRemoving:Connect(function(p)
    if espCache[p] then
        for _, l in pairs(espCache[p].Box) do l:Remove() end
        for _, l in pairs(espCache[p].Skeleton) do l:Remove() end
        espCache[p].HBg:Remove(); espCache[p].HBar:Remove()
        espCache[p].Tracker:Remove(); espCache[p].Dot:Remove()
        espCache[p].Name:Remove(); espCache[p].Dist:Remove()
        espCache[p] = nil
    end
end)

-- ===== UI BUILD (v4 : Cyber Grid - เขียวนีออน + ภาพขยับตามเมาส์) =====
local TweenService = game:GetService("TweenService")

local BG_PAD = 16       -- ขอบภาพส่วนเกิน (กันขอบโปร่งตอนภาพขยับ)
local BG_PARALLAX = 6   -- ความแรงขยับตามเมาส์ (px, เบาๆ หรูๆ)

-- [NEW] ภาพพื้นหลัง Cyber Grid ฝังในสคริปต์ (base64) - โหลดผ่าน getcustomasset ถ้า executor รองรับ
local VODKA_BG_B64 = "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"

local function VodkaB64Decode(s)
    local ok, r = pcall(function() return HttpService:Base64Decode(s) end)
    if ok and type(r) == "string" and #r > 0 then return r end
    pcall(function()
        if base64_decode then r = base64_decode(s) end
    end)
    if type(r) == "string" and #r > 0 then return r end
    return nil
end

local BG_IMAGE = ""
do
    local ok, result = pcall(function()
        if not (writefile and isfile and getcustomasset) then return "" end
        local path = "VodkaHub_CyberBG.png"
        if not isfile(path) then
            local raw = VodkaB64Decode(VODKA_BG_B64)
            if not raw or #raw == 0 then return "" end
            writefile(path, raw)
        end
        return getcustomasset(path)
    end)
    if ok and type(result) == "string" then BG_IMAGE = result end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "VodkaHubUI"
ScreenGui.Parent = PlayerGui
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local ToggleUIBtn = Instance.new("TextButton")
ToggleUIBtn.Parent = ScreenGui
ToggleUIBtn.Size = UDim2.new(0, 110, 0, 34)
ToggleUIBtn.Position = UDim2.new(0, 20, 0, 100)
ToggleUIBtn.BackgroundColor3 = Theme.Accent
ToggleUIBtn.TextColor3 = Theme.Background
ToggleUIBtn.Text = "Toggle UI"
ToggleUIBtn.Font = Enum.Font.GothamBold
ToggleUIBtn.TextSize = 12
ToggleUIBtn.BorderSizePixel = 0
ToggleUIBtn.AutoButtonColor = false
Instance.new("UICorner", ToggleUIBtn).CornerRadius = UDim.new(0, 8)
local ToggleStroke = Instance.new("UIStroke", ToggleUIBtn)
ToggleStroke.Color = Theme.AccentDark
ToggleStroke.Transparency = 0.1
ToggleUIBtn.MouseEnter:Connect(function()
    TweenService:Create(ToggleUIBtn, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = Color3.fromRGB(70, 255, 190)}):Play()
end)
ToggleUIBtn.MouseLeave:Connect(function()
    TweenService:Create(ToggleUIBtn, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = Theme.Accent}):Play()
end)

local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.Size = UDim2.new(0, 660, 0, 640) -- [v23] สูงขึ้นจาก 530 = เผื่อแถว Gun Aura (ปุ่ม/สไลเดอร์/โน้ต) ในหน้า Combat ไม่ล้นหน้าต่าง (เดิม v10 ขยาย 380 -> 530 พอดีทับริมล่างแล้ว)
MainFrame.Position = UDim2.new(0.5, -330, 0.5, -320) -- [v23] จัดกึ่งกลางตามความสูงใหม่
MainFrame.BackgroundColor3 = Theme.Background
MainFrame.BackgroundTransparency = 1
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Visible = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)
local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Thickness = 1.6
MainStroke.Color = Theme.AccentDark
MainStroke.Transparency = 0.25
local MainStrokeGrad = Instance.new("UIGradient", MainStroke)
MainStrokeGrad.Color = ColorSequence.new(Theme.Accent, Theme.AccentDark)

-- [NEW] วงแสงเรืองรอบขอบนอก (glow ring)
local GlowOuter = Instance.new("Frame")
GlowOuter.Name = "GlowOuter"
GlowOuter.Parent = MainFrame
GlowOuter.Position = UDim2.new(0, -6, 0, -6)
GlowOuter.Size = UDim2.new(1, 12, 1, 12)
GlowOuter.BackgroundTransparency = 1
GlowOuter.BorderSizePixel = 0
GlowOuter.ZIndex = 1
Instance.new("UICorner", GlowOuter).CornerRadius = UDim.new(0, 16)
local GlowStroke = Instance.new("UIStroke", GlowOuter)
GlowStroke.Thickness = 4
GlowStroke.Color = Theme.AccentDark
GlowStroke.Transparency = 0.85

-- ===== [NEW] พื้นหลังภาพ + เอฟเฟกต์ (ขยับตามเมาส์) =====
local BGHolder
do
    local ok = pcall(function()
        BGHolder = Instance.new("CanvasGroup")
        BGHolder.GroupTransparency = 0
    end)
    if not ok or not BGHolder then
        BGHolder = Instance.new("Frame")
    end
end
BGHolder.Name = "BGHolder"
BGHolder.Parent = MainFrame
BGHolder.Size = UDim2.new(1, 0, 1, 0)
BGHolder.BackgroundColor3 = Theme.Background
BGHolder.BorderSizePixel = 0
BGHolder.ClipsDescendants = true
BGHolder.ZIndex = 1
Instance.new("UICorner", BGHolder).CornerRadius = UDim.new(0, 10)

-- เลเยอร์ฐาน (ไล่เฉดเขียวดำ) ใช้เมื่อภาพโหลดไม่ได้
local BGBase = Instance.new("Frame")
BGBase.Name = "BGBase"
BGBase.Parent = BGHolder
BGBase.Size = UDim2.new(1, 0, 1, 0)
BGBase.BackgroundColor3 = Color3.fromRGB(3, 12, 8)
BGBase.BorderSizePixel = 0
BGBase.ZIndex = 1
local BaseGrad = Instance.new("UIGradient", BGBase)
BaseGrad.Rotation = 115
BaseGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(3, 12, 8)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(6, 22, 15)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(2, 6, 4)),
})

-- ภาพพื้นหลัง (ยื่นเกินขอบ BG_PAD px เพื่อให้ขยับแล้วไม่เห็นขอบโปร่ง)
local BGImage = Instance.new("ImageLabel")
BGImage.Name = "BGImage"
BGImage.Parent = BGHolder
BGImage.BackgroundTransparency = 1
BGImage.Size = UDim2.new(1, BG_PAD * 2, 1, BG_PAD * 2)
BGImage.Position = UDim2.new(0, -BG_PAD, 0, -BG_PAD)
BGImage.Image = BG_IMAGE
BGImage.ImageTransparency = 0
BGImage.ScaleType = Enum.ScaleType.Stretch
BGImage.BorderSizePixel = 0
BGImage.ZIndex = 2
if BG_IMAGE == "" then BGImage.Visible = false end

-- ถ้า executor ไม่รองรับภาพ ใส่วงแสงนุ่มๆ แทน
if BG_IMAGE == "" then
    local orbCfg = {
        {x = 0.25, y = 0.35, s = 210, c = Theme.Accent, tr = 0.90},
        {x = 0.78, y = 0.62, s = 170, c = Color3.fromRGB(0, 190, 120), tr = 0.88},
        {x = 0.55, y = 0.15, s = 130, c = Theme.AccentDark, tr = 0.85},
    }
    for _, o in ipairs(orbCfg) do
        local orb = Instance.new("Frame")
        orb.Size = UDim2.fromOffset(o.s, o.s)
        orb.Position = UDim2.new(o.x, 0, o.y, 0)
        orb.AnchorPoint = Vector2.new(0.5, 0.5)
        orb.BackgroundColor3 = o.c
        orb.BackgroundTransparency = o.tr
        orb.BorderSizePixel = 0
        orb.ZIndex = 2
        orb.Parent = BGHolder
        Instance.new("UICorner", orb).CornerRadius = UDim.new(1, 0)
    end
end

-- แสงสแกนวิ่งลง (Cyber Grid)
local ScanGroup = Instance.new("Frame")
ScanGroup.Name = "ScanGroup"
ScanGroup.Parent = BGHolder
ScanGroup.BackgroundTransparency = 1
ScanGroup.Size = UDim2.new(1, 0, 0, 46)
ScanGroup.Position = UDim2.new(0, 0, 0, -100)
ScanGroup.ZIndex = 3

local ScanTail = Instance.new("Frame")
ScanTail.Name = "ScanTail"
ScanTail.Parent = ScanGroup
ScanTail.Position = UDim2.new(0, 0, 0, -44)
ScanTail.Size = UDim2.new(1, 0, 0, 44)
ScanTail.BackgroundColor3 = Theme.Accent
ScanTail.BackgroundTransparency = 1
ScanTail.BorderSizePixel = 0
ScanTail.ZIndex = 3
local ScanTailGrad = Instance.new("UIGradient", ScanTail)
ScanTailGrad.Rotation = 90
ScanTailGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(1, 0.55),
})

local ScanLine = Instance.new("Frame")
ScanLine.Name = "ScanLine"
ScanLine.Parent = ScanGroup
ScanLine.Size = UDim2.new(1, 0, 0, 2)
ScanLine.BackgroundColor3 = Theme.Accent
ScanLine.BackgroundTransparency = 0.35
ScanLine.BorderSizePixel = 0
ScanLine.ZIndex = 3

-- จุดแสงลอย (floating particles)
local ParticlesLayer = Instance.new("Frame")
ParticlesLayer.Name = "ParticlesLayer"
ParticlesLayer.Parent = BGHolder
ParticlesLayer.BackgroundTransparency = 1
ParticlesLayer.Size = UDim2.new(1, 0, 1, 0)
ParticlesLayer.BorderSizePixel = 0
ParticlesLayer.ZIndex = 4

local ParticleRng = Random.new()
local Particles = {}
for i = 1, 24 do
    local size = ParticleRng:NextInteger(2, 5)
    local dot = Instance.new("Frame")
    dot.Name = "dot" .. i
    dot.Size = UDim2.fromOffset(size, size)
    dot.BackgroundColor3 = (ParticleRng:NextNumber() < 0.2) and Color3.fromRGB(200, 255, 230) or Theme.Accent
    dot.BackgroundTransparency = 0.5
    dot.BorderSizePixel = 0
    dot.ZIndex = 4
    dot.Parent = ParticlesLayer
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
    Particles[i] = {
        obj = dot,
        x0 = ParticleRng:NextNumber(0, 1),
        y = ParticleRng:NextNumber(0, 380),
        spd = ParticleRng:NextNumber(10, 34),
        amp = ParticleRng:NextNumber(6, 22),
        ph = ParticleRng:NextNumber(0, math.pi * 2),
        w = ParticleRng:NextNumber(0.4, 1.4),
        depth = ParticleRng:NextNumber(0.35, 1),
        tr = ParticleRng:NextNumber(0.35, 0.8),
    }
end

local TopBar = Instance.new("Frame")
TopBar.Parent = MainFrame
TopBar.ZIndex = 3
TopBar.Size = UDim2.new(1, 0, 0, 36)
TopBar.BackgroundColor3 = Theme.TopBar
TopBar.BackgroundTransparency = 0.35
TopBar.BorderSizePixel = 0
local TopBarGrad = Instance.new("UIGradient", TopBar)
TopBarGrad.Rotation = 90
TopBarGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.45),
    NumberSequenceKeypoint.new(1, 0.85),
})
local TopLine = Instance.new("Frame")
TopLine.Name = "TopLine"
TopLine.Parent = TopBar
TopLine.Size = UDim2.new(1, 0, 0, 1)
TopLine.Position = UDim2.new(0, 0, 1, -1)
TopLine.BackgroundColor3 = Theme.Accent
TopLine.BackgroundTransparency = 0.55
TopLine.BorderSizePixel = 0
local TopLineGrad = Instance.new("UIGradient", TopLine)
TopLineGrad.Color = ColorSequence.new(Theme.Accent, Theme.AccentDark)

local Title = Instance.new("TextLabel")
Title.Parent = TopBar
Title.Size = UDim2.new(1, 0, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = "MUZER HUB"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
local TitleGradient = Instance.new("UIGradient", Title)
TitleGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0.0, Color3.fromRGB(110, 190, 160)),
    ColorSequenceKeypoint.new(0.45, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(1.0, Color3.fromRGB(0, 255, 156)),
})

local SubTitle = Instance.new("TextLabel")
SubTitle.Parent = TopBar
SubTitle.Size = UDim2.new(0, 200, 1, 0)
SubTitle.Position = UDim2.new(1, -210, 0, 0)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "AI I KUY"
SubTitle.TextColor3 = Theme.Accent
SubTitle.Font = Enum.Font.GothamBold
SubTitle.TextSize = 10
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

local isOpen = true
ToggleUIBtn.MouseButton1Click:Connect(function()
    isOpen = not isOpen
    MainFrame.Visible = isOpen
end)

local TabContainer = Instance.new("Frame")
TabContainer.Parent = MainFrame
TabContainer.ZIndex = 3
TabContainer.Size = UDim2.new(1, -20, 0, 30)
TabContainer.Position = UDim2.new(0, 10, 0, 42)
TabContainer.BackgroundTransparency = 1
local TabLayout = Instance.new("UIListLayout", TabContainer)
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim.new(0, 2)

local function ApplyTabVisual(btn)
    local active = btn:GetAttribute("Active") == true
    btn.BackgroundColor3 = active and Theme.ElementBg or Theme.SectionBg
    btn.TextColor3 = active and Theme.Text or Theme.SubText
    btn.UIStroke.Color = active and Theme.Accent or Theme.Outline
    btn.UIStroke.Transparency = active and 0.05 or 0.35
end

local function CreateTab(name, isActive)
    local btn = Instance.new("TextButton")
    btn.Parent = TabContainer
    btn.Size = UDim2.new(0, 85, 1, 0)
    btn.BackgroundColor3 = Theme.SectionBg
    btn.TextColor3 = Theme.SubText
    btn.Text = name
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = false
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    local stroke = Instance.new("UIStroke", btn)
    stroke.Color = Theme.Outline
    stroke.Transparency = 0.35
    btn:SetAttribute("Active", isActive == true)
    ApplyTabVisual(btn)
    btn.MouseEnter:Connect(function()
        if btn:GetAttribute("Active") == true then return end
        TweenService:Create(btn, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = Theme.ElementBg, TextColor3 = Theme.Text}):Play()
        TweenService:Create(btn.UIStroke, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Color = Theme.Accent, Transparency = 0.2}):Play()
    end)
    btn.MouseLeave:Connect(function()
        if btn:GetAttribute("Active") == true then return end
        ApplyTabVisual(btn)
    end)
    return btn
end

local TabCombat = CreateTab("Combat", true)
local TabPlayer = CreateTab("Player", false)
local TabVisuals = CreateTab("Visuals", false)
local TabSettings = CreateTab("Settings", false)

local ContentFrame = Instance.new("Frame")
ContentFrame.Parent = MainFrame
ContentFrame.ZIndex = 2
ContentFrame.Size = UDim2.new(1, -20, 1, -85)
ContentFrame.Position = UDim2.new(0, 10, 0, 76)
ContentFrame.BackgroundColor3 = Theme.Background
ContentFrame.BackgroundTransparency = 0.22
ContentFrame.BorderSizePixel = 0
Instance.new("UICorner", ContentFrame).CornerRadius = UDim.new(0, 8)
local ContentStroke = Instance.new("UIStroke", ContentFrame)
ContentStroke.Color = Theme.Outline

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
        t:SetAttribute("Active", false)
        ApplyTabVisual(t)
    end
    page.Visible = true
    clickedTab:SetAttribute("Active", true)
    ApplyTabVisual(clickedTab)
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
    layout.Padding = UDim.new(0, 4)
    return frame
end

local function CreateSectionLabel(parent, text)
    local container = Instance.new("Frame")
    container.Parent = parent
    container.Size = UDim2.new(1, 0, 0, 24)
    container.BackgroundColor3 = Theme.SectionBg
    container.BackgroundTransparency = 0.15
    container.BorderSizePixel = 0
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 5)
    Instance.new("UIStroke", container).Color = Theme.Outline
    local bar = Instance.new("Frame")
    bar.Parent = container
    bar.Size = UDim2.new(0, 3, 1, -8)
    bar.Position = UDim2.new(0, 6, 0, 4)
    bar.BackgroundColor3 = Theme.Accent
    bar.BackgroundTransparency = 0.2
    bar.BorderSizePixel = 0
    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)
    local lbl = Instance.new("TextLabel")
    lbl.Parent = container
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.Position = UDim2.new(0, 14, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Theme.Text
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    return container
end

local function CreateCheckbox(parent, text, default, callback)
    local frame = Instance.new("Frame")
    frame.Parent = parent
    frame.Size = UDim2.new(1, 0, 0, 22)
    frame.BackgroundTransparency = 1
    local box = Instance.new("TextButton")
    box.Parent = frame
    box.Size = UDim2.new(0, 16, 0, 16)
    box.Position = UDim2.new(0, 5, 0.5, -8)
    box.BackgroundColor3 = default and Theme.Accent or Theme.ElementBg
    box.Text = ""
    box.BorderSizePixel = 0
    box.AutoButtonColor = false
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 4)
    Instance.new("UIStroke", box).Color = default and Theme.Accent or Theme.Outline
    local label = Instance.new("TextLabel")
    label.Parent = frame
    label.Size = UDim2.new(1, -30, 1, 0)
    label.Position = UDim2.new(0, 26, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Theme.Text
    label.Font = Enum.Font.Gotham
    label.TextSize = 11
    label.TextXAlignment = Enum.TextXAlignment.Left

    local state = default
    box.MouseButton1Click:Connect(function()
        state = not state
        box.BackgroundColor3 = state and Theme.Accent or Theme.ElementBg
        box.UIStroke.Color = state and Theme.Accent or Theme.Outline
        if callback then callback(state) end
        SaveConfig()
    end)
    return frame
end

local function CreateSlider(parent, text, min, max, default, suffix, callback)
    local frame = Instance.new("Frame")
    frame.Parent = parent
    frame.Size = UDim2.new(1, 0, 0, 36)
    frame.BackgroundTransparency = 1
    local label = Instance.new("TextLabel")
    label.Parent = frame
    label.Size = UDim2.new(1, 0, 0, 14)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Theme.Text
    label.Font = Enum.Font.Gotham
    label.TextSize = 11
    label.TextXAlignment = Enum.TextXAlignment.Left
    local track = Instance.new("Frame")
    track.Parent = frame
    track.Size = UDim2.new(1, 0, 0, 18)
    track.Position = UDim2.new(0, 0, 0, 16)
    track.BackgroundColor3 = Theme.ElementBg
    track.BorderSizePixel = 0
    Instance.new("UICorner", track).CornerRadius = UDim.new(0, 9)
    Instance.new("UIStroke", track).Color = Theme.Outline
    local fill = Instance.new("Frame")
    fill.Parent = track
    fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Theme.Accent
    fill.BorderSizePixel = 0
    Instance.new("UICorner", fill).CornerRadius = UDim.new(0, 9)
    local fillGrad = Instance.new("UIGradient", fill)
    fillGrad.Color = ColorSequence.new(Theme.Accent, Theme.AccentDark)
    local valText = Instance.new("TextLabel")
    valText.Parent = track
    valText.Size = UDim2.new(1, -10, 1, 0)
    valText.Position = UDim2.new(0, 5, 0, 0)
    valText.BackgroundTransparency = 1
    valText.Text = tostring(default) .. (suffix or "")
    valText.TextColor3 = Theme.Text
    valText.TextStrokeTransparency = 0.6
    valText.Font = Enum.Font.GothamBold
    valText.TextSize = 11
    valText.TextXAlignment = Enum.TextXAlignment.Right
    valText.ZIndex = 2

    local function updateTextColor(pos) if pos > 0.7 then valText.TextColor3 = Theme.Background else valText.TextColor3 = Theme.Text end end
    local dragging = false
    local function update(input)
        local pos = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
        local val = math.floor(min + ((max - min) * pos))
        fill.Size = UDim2.new(pos, 0, 1, 0)
        valText.Text = tostring(val) .. (suffix or "")
        updateTextColor(pos)
        if callback then callback(val) end
        SaveConfig()
    end
    updateTextColor((default - min) / (max - min))
    track.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = true; update(input) end end)
    UserInputService.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end end)
    UserInputService.InputChanged:Connect(function(input) if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then update(input) end end)
    return frame
end

local function CreateButton(parent, text, callback)
    local btn = Instance.new("TextButton")
    btn.Parent = parent
    btn.Size = UDim2.new(1, 0, 0, 24)
    btn.BackgroundColor3 = Theme.ElementBg
    btn.TextColor3 = Theme.Text
    btn.Text = text
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 11
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = false
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    local stroke = Instance.new("UIStroke", btn)
    stroke.Color = Theme.Outline
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = Color3.fromRGB(14, 36, 25), TextColor3 = Theme.Accent}):Play()
        TweenService:Create(stroke, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Color = Theme.Accent, Transparency = 0.2}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = Theme.ElementBg, TextColor3 = Theme.Text}):Play()
        TweenService:Create(stroke, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Color = Theme.Outline, Transparency = 0}):Play()
    end)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- ===== [NEW] BACKGROUND LOOP : ภาพขยับตามเมาส์ + แสงสแกน + จุดแสงลอย + ชื่อประกาย =====
local t0 = tick()
local mouseSmooth = Vector2.zero
BGConn = RunService.RenderStepped:Connect(function(dt)
    if Unloaded then return end
    if not MainFrame.Visible then return end
    dt = math.clamp(dt, 0, 0.1)
    local t = tick() - t0

    -- ตำแหน่งเมาส์ -> -1..1 (เลื่อนนุ่มๆ ด้วย lerp)
    local mPos = UserInputService:GetMouseLocation()
    local vp = Camera.ViewportSize
    local tx = (mPos.X / math.max(vp.X, 1) - 0.5) * 2
    local ty = (mPos.Y / math.max(vp.Y, 1) - 0.5) * 2
    local k = math.clamp(dt * 5, 0, 1)
    mouseSmooth = Vector2.new(mouseSmooth.X + (tx - mouseSmooth.X) * k, mouseSmooth.Y + (ty - mouseSmooth.Y) * k)

    -- ภาพพื้นหลังขยับตามเมาส์ (เบาๆ)
    BGImage.Position = UDim2.new(0, -BG_PAD - mouseSmooth.X * BG_PARALLAX, 0, -BG_PAD - mouseSmooth.Y * BG_PARALLAX)

    local W = BGHolder.AbsoluteSize.X
    local H = BGHolder.AbsoluteSize.Y
    if W > 0 and H > 0 then
        -- แสงสแกนวิ่งลงล่างๆ
        ScanGroup.Position = UDim2.new(0, 0, 0, ((t * 55) % (H + 130)) - 100)
        ScanLine.BackgroundTransparency = 0.32 + math.sin(t * 2.2) * 0.14

        -- จุดแสงลอยขึ้น (มีความลึกต่างกัน = parallax ซ้อนชั้น)
        for i = 1, #Particles do
            local p = Particles[i]
            p.y = p.y - p.spd * dt
            if p.y < -12 then
                p.y = H + 10
                p.x0 = ParticleRng:NextNumber(0, 1)
            end
            local px = p.x0 * W + math.sin(t * p.w + p.ph) * p.amp
            p.obj.Position = UDim2.new(math.clamp(px / W, -0.05, 1.05), mouseSmooth.X * BG_PARALLAX * p.depth * 1.6, 0, p.y + mouseSmooth.Y * BG_PARALLAX * p.depth * 1.6)
            p.obj.BackgroundTransparency = math.clamp(p.tr + math.sin(t * 1.7 + p.ph) * 0.12, 0, 1)
        end
    end

    -- ชื่อประกาย (แสงวิ่งบนตัวหนังสือ)
    TitleGradient.Offset = Vector2.new(math.sin(t * 0.9) * 0.65, 0)
end)
-- ===== POPULATE UI =====
local CombatCol1 = CreateColumn(PageCombat, 5)
local CombatCol2 = CreateColumn(PageCombat, 335)

CreateSectionLabel(CombatCol1, "Silent Aim")
CreateCheckbox(CombatCol1, "Enable Silent Aim", Settings.SilentAim, function(v) Settings.SilentAim = v end)
CreateSlider(CombatCol1, "FOV Radius", 50, 800, Settings.FOV, " px", function(v) Settings.FOV = v end)

local AimPartBtn
AimPartBtn = CreateButton(CombatCol1, "Aim Part: " .. Settings.AimPart, function()
    local modes = {"Auto", "Head", "Torso"}
    local nextIndex = (table.find(modes, Settings.AimPart) or 1) % #modes + 1
    Settings.AimPart = modes[nextIndex]
    AimPartBtn.Text = "Aim Part: " .. Settings.AimPart
    SaveConfig()
end)

CreateCheckbox(CombatCol1, "Auto Shoot", Settings.AutoShoot, function(v) Settings.AutoShoot = v end)
CreateSlider(CombatCol1, "Auto Shoot Delay", 0, 500, Settings.AutoShootDelay, " ms", function(v) Settings.AutoShootDelay = v end)

-- [v23] GUN AURA : ยิงรอบตัว 360 องศา ไม่ต้องเล็ง ไม่ต้องกดคลิกขวา ไม่ต้องหันจอหาเป้า
CreateCheckbox(CombatCol1, "Gun Aura (ยิงรอบตัว 360 องศา)", Settings.GunAura, function(v) Settings.GunAura = v end)
CreateSlider(CombatCol1, "Aura Range", 30, 500, Settings.GunAuraRange, " studs", function(v) Settings.GunAuraRange = v end)
do
    local AuraNote = Instance.new("TextLabel")
    AuraNote.Parent = CombatCol1
    AuraNote.Size = UDim2.new(1, 0, 0, 44)
    AuraNote.BackgroundTransparency = 1
    AuraNote.TextColor3 = Color3.fromRGB(160, 220, 190)
    AuraNote.Font = Enum.Font.Gotham
    AuraNote.TextSize = 10
    AuraNote.TextWrapped = true
    AuraNote.TextXAlignment = Enum.TextXAlignment.Left
    AuraNote.Text = "Gun Aura [v38]: ปืนยิงเองเข้าเป้าใกล้สุดในรัศมี Aura Range 360° ทันที ศัตรูโผล่มาแวบเดียวก็โดนรัวจนตาย (ไม่ต้องหันจอ) | ยิงผ่านระบบยิงจริงของเกม = มีเสียงปืน มีดาเมจ กระสุนจริงลด รีโหลดเอง (แก้ v37 ที่ยิงแล้วเงียบ/ไม่มีดาเมจ) | เปิดออโต้ = สคริปต์กดคลิกขวา (เล็ง) ค้างให้เองตลอด แต่กล้อง/ความเร็วเดินเหมือนไม่ได้เล็ง | ความรัวปรับที่สไลเดอร์ RF Rate (นัด/วิ) | โหมดยิงที่ปุ่ม Aura Fire หน้าขวา: AUTO = ยิงเอง | MANUAL = กดยิงเอง กระสุนยังหลอกเข้าเป้า 360°"
end

CreateSectionLabel(CombatCol1, "Hit Settings")
CreateCheckbox(CombatCol1, "Visible Check (No Wall Shoot)", Settings.VisibleCheck, function(v) Settings.VisibleCheck = v end)
CreateCheckbox(CombatCol1, "ยิงทะลุรถ (Shoot Thru Car)", Settings.WallCheckIgnoreCars, function(v) Settings.WallCheckIgnoreCars = v end)
CreateCheckbox(CombatCol1, "Ignore Teammates", Settings.IgnoreTeam, function(v) Settings.IgnoreTeam = v end)
CreateCheckbox(CombatCol1, "Shoot Corpses (ยิงศพเก็บตัง)", Settings.ShootCorpses, function(v) Settings.ShootCorpses = v end)

CreateSectionLabel(CombatCol1, "No Spread / Rapid Fire (v10)")
CreateCheckbox(CombatCol1, "No Spread (กระสุนไม่กระจาย)", Settings.NoSpread, function(v) Settings.NoSpread = v end)
CreateCheckbox(CombatCol1, "Rapid Fire (ยิงรัวต่อเนื่อง)", Settings.RapidFire, function(v)
    Settings.RapidFire = v
    if v then
        pcall(doNRScan, "toggle") -- [v14] เปิด = เก็บรายการคูลดาวน์ของปืนจาก CS/CFG ทันที ไม่ต้องรอรอบสแกน
        pcall(scanFireFields, "toggle") -- [v14] + สแกน heap หา Info ของปืนที่เกมเก็บที่อื่น (เช่น PlayerScripts)
    else
        pcall(restoreFireDelays) -- [v14] ปิด = คืนค่าดีเลย์เดิมของปืนทันที
    end
end)
CreateCheckbox(CombatCol1, "Aim Required (เล็งโดนเป้าถึงยิงรัว)", Settings.RapidFireAimRequired, function(v) Settings.RapidFireAimRequired = v end)
-- [v35] สไลเดอร์ RF Rate: ปรับความรัวของ Rapid Fire เป็นนัดต่อวินาที 10-100 (ค่าเริ่ม 60 = ระดับ Rapid Fire ตัวอ้างอิง) ลากปรับได้เลยระหว่างยิงรัว
CreateSlider(CombatCol1, "RF Rate (นัดต่อวินาที)", 10, 100, Settings.RapidFireRate, " นัด/วิ", function(v) Settings.RapidFireRate = v end)
local RFNote = Instance.new("TextLabel")
RFNote.Parent = CombatCol1
RFNote.Size = UDim2.new(1, 0, 0, 44)
RFNote.BackgroundTransparency = 1
RFNote.TextColor3 = Color3.fromRGB(160, 220, 190)
RFNote.Font = Enum.Font.Gotham
RFNote.TextSize = 10
RFNote.TextWrapped = true
RFNote.TextXAlignment = Enum.TextXAlignment.Left
RFNote.Text = "Rapid Fire [v36]: เปิดปุ๊บยิงเองต่อเนื่องทันที ไม่ต้องกดคลิกซ้าย/ขวา ไม่ต้องมีเป้าในจอ (แบบ Rapid Fire ของตัวอ้างอิง) | ยิงผ่าน Remote ของเกมโดยตรง (Remotes.Fire + AimFlag ตามตัวอย่างการยิงจริงของเกม) | ความรัวปรับได้ที่สไลเดอร์ RF Rate (นัดต่อวินาที 10-100, ค่าเริ่ม 60) ยิงที่จุดที่เล็ง Silent Aim เปิด = กระสุนเข้าเป้า | Aim Required: เปิด = ยิงเฉพาะตอนเล็งมีเป้าใน FOV ที่มองเห็นจริง (ค่าเริ่มต้นปิด) | แม็กว่าง = พักรอรีโหลดเอง | ปุ่ม No Aim: เปิดแล้วกดคลิกซ้ายยิงได้เลย ไม่ต้องคลิกขวาเล็ง"
CreateCheckbox(CombatCol1, "ยิงไม่ต้องคลิกขวา (No Aim)", Settings.ShootNoAim, function(v)
    Settings.ShootNoAim = v
    remoteFire.ensureRemotes()
    if v then
        if remoteFire.aimRemote then remoteFire.sendAimFlag(true) end -- เปิด = หลอกสถานะเล็งให้เกมทันที กดคลิกซ้ายยิงได้เลย
    else
        if not rmbReal then remoteFire.sendAimFlag(false) end -- ปิด = คืนสถานะเล็งปกติ (ผู้เล่นคลิกขวาเองอยู่ = เกมจัดการเอง)
    end
end)

local FOVModeBtn
FOVModeBtn = CreateButton(CombatCol2, "FOV Mode: " .. Settings.FOVMode, function()
    if Settings.FOVMode == "Mobile" then Settings.FOVMode = "PC" else Settings.FOVMode = "Mobile" end
    FOVModeBtn.Text = "FOV Mode: " .. Settings.FOVMode
    SaveConfig()
end)

-- [v25] โหมดยิงของ Gun Aura: AUTO = ปืนยิงเองอัตโนมัติ | MANUAL = กดยิงเอง (กระสุนยังหลอกเข้าเป้า 360° เหมือนเดิม)
CreateSectionLabel(CombatCol2, "Gun Aura Mode [v25]")
local AuraModeBtn
AuraModeBtn = CreateButton(CombatCol2, Settings.GunAuraAutoFire and "Aura Fire: AUTO (ปืนยิงเอง)" or "Aura Fire: MANUAL (กดยิงเอง)", function()
    Settings.GunAuraAutoFire = not Settings.GunAuraAutoFire
    AuraModeBtn.Text = Settings.GunAuraAutoFire and "Aura Fire: AUTO (ปืนยิงเอง)" or "Aura Fire: MANUAL (กดยิงเอง)"
    SaveConfig()
end)
do
    local AuraModeNote = Instance.new("TextLabel")
    AuraModeNote.Parent = CombatCol2
    AuraModeNote.Size = UDim2.new(1, 0, 0, 34)
    AuraModeNote.BackgroundTransparency = 1
    AuraModeNote.TextColor3 = Color3.fromRGB(160, 220, 190)
    AuraModeNote.Font = Enum.Font.Gotham
    AuraModeNote.TextSize = 10
    AuraModeNote.TextWrapped = true
    AuraModeNote.TextXAlignment = Enum.TextXAlignment.Left
    AuraModeNote.Text = "AUTO = ปืนยิงเองผ่านระบบยิงจริงของเกม (สคริปต์กดคลิกขวาเล็งค้างให้ + แตะยิงตามอัตรา RF Rate = มีเสียงปืน/มีดาเมจ/กระสุนจริงลด และกล้องกับความเร็วเดินเหมือนไม่ได้เล็ง) | MANUAL = กดยิงเองตามจังหวะมือ ยิงทันทีไม่ต้องรอเครื่องยิง แต่กระสุนยังหลอกเข้าเป้าใกล้สุดใน Aura Range เหมือนเดิม"
end

CreateSectionLabel(CombatCol2, "Weapon Mods")
CreateCheckbox(CombatCol2, "No Recoil & No Spread", Settings.NoRecoil, function(v)
    Settings.NoRecoil = v
    if v then pcall(doNRScan, "toggle") end -- เปิดครั้งแรก = เก็บ field + หา spring ของปืนทันที
end)
CreateCheckbox(CombatCol2, "No Camera Kick (Failsafe)", Settings.NoCameraKick, function(v) Settings.NoCameraKick = v end)

CreateSectionLabel(CombatCol2, "Mag Dump")
CreateCheckbox(CombatCol2, "Mag Dump (Tap Fire = Dump All)", Settings.MagDump, function(v) Settings.MagDump = v end)
CreateButton(CombatCol2, "MAG DUMP NOW (ยิงหมดคลิปทีเดียว)", function()
    pcall(startMagDump)
end)
local DumpNote = Instance.new("TextLabel")
DumpNote.Parent = CombatCol2
DumpNote.Size = UDim2.new(1, 0, 0, 44)
DumpNote.BackgroundTransparency = 1
DumpNote.TextColor3 = Color3.fromRGB(200, 150, 150)
DumpNote.Font = Enum.Font.Gotham
DumpNote.TextSize = 10
DumpNote.TextWrapped = true
DumpNote.TextXAlignment = Enum.TextXAlignment.Left
DumpNote.Text = "Mag Dump ON: quick tap fire (press + release fast) = the gun dumps the whole mag by itself. On mobile just press MAG DUMP NOW. Stops when the mag runs dry. Hold fire long = normal shooting (no dump)."

CreateSectionLabel(CombatCol2, "Long Range Fix")
CreateCheckbox(CombatCol2, "Bullet Prediction", Settings.Prediction, function(v) Settings.Prediction = v end)
CreateCheckbox(CombatCol2, "Bullet Drop Comp", Settings.BulletDrop, function(v) Settings.BulletDrop = v end)
CreateSlider(CombatCol2, "Bullet Speed", 100, 3000, Settings.BulletSpeed, " studs/s", function(v) Settings.BulletSpeed = v end)

local PredNote = Instance.new("TextLabel")
PredNote.Parent = CombatCol2
PredNote.Size = UDim2.new(1, 0, 0, 40)
PredNote.BackgroundTransparency = 1
PredNote.TextColor3 = Color3.fromRGB(200, 150, 150)
PredNote.Font = Enum.Font.Gotham
PredNote.TextSize = 10
PredNote.TextWrapped = true
PredNote.TextXAlignment = Enum.TextXAlignment.Left
PredNote.Text = "Bullets going OVER the head? Turn Bullet Drop Comp OFF (most games are hitscan). Bullet Speed is auto-detected from the game config (v8)."

local PlayerCol1 = CreateColumn(PagePlayer, 5)
CreateSectionLabel(PlayerCol1, "Exploits")
CreateCheckbox(PlayerCol1, "Infinite Jump", Settings.InfJump, function(v) Settings.InfJump = v end)
CreateSlider(PlayerCol1, "Jump Power", 0, 30, Settings.JumpPower, "", function(v) Settings.JumpPower = v end)

local JumpWarning = Instance.new("TextLabel")
JumpWarning.Parent = PlayerCol1
JumpWarning.Size = UDim2.new(1, 0, 0, 30)
JumpWarning.BackgroundTransparency = 1
JumpWarning.TextColor3 = Color3.fromRGB(200, 150, 150)
JumpWarning.Font = Enum.Font.Gotham
JumpWarning.TextSize = 10
JumpWarning.TextWrapped = true
JumpWarning.TextXAlignment = Enum.TextXAlignment.Left
JumpWarning.Text = "If you spam it too much you will hit a resync, but it technically does work."

CreateSectionLabel(PlayerCol1, "Spin Bot")
SpinBtn = CreateButton(PlayerCol1, "Spin Bot: " .. (Settings.SpinBot and "ON" or "OFF"), function()
    Settings.SpinBot = not Settings.SpinBot
    SpinBtn.Text = "Spin Bot: " .. (Settings.SpinBot and "ON" or "OFF")
    SaveConfig()
end)

local SpinKeyBtn
SpinKeyBtn = CreateButton(PlayerCol1, "Spin Key: " .. Settings.SpinKey, function()
    local keys = {"X", "Z", "C", "V", "B", "F", "G", "Q", "E", "T", "H"}
    local nextIndex = (table.find(keys, Settings.SpinKey) or 1) % #keys + 1
    Settings.SpinKey = keys[nextIndex]
    SpinKeyBtn.Text = "Spin Key: " .. Settings.SpinKey
    SaveConfig()
end)

CreateSlider(PlayerCol1, "Spin Speed", 1, 30, Settings.SpinSpeed, " rot/s", function(v) Settings.SpinSpeed = v end)

-- [v16] สไตล์หมุน: HEAD DOWN = พลิกคว่ำหัวจมใต้พื้นแบบรูปที่ 2 | NORMAL = หมุนยืนแบบเดิม
local SpinStyleBtn
SpinStyleBtn = CreateButton(PlayerCol1, "Spin Style: HEAD DOWN (รูป2)", function()
    Settings.SpinHeadDown = not Settings.SpinHeadDown
    SpinStyleBtn.Text = "Spin Style: " .. (Settings.SpinHeadDown and "HEAD DOWN (รูป2)" or "NORMAL")
    SaveConfig()
end)

CreateSlider(PlayerCol1, "Head Depth x0.1", 0, 25, math.floor((Settings.SpinSink or 1) * 10), "", function(v) Settings.SpinSink = v / 10 end)

-- [v18] จุดเริ่มกระสุนตอนคว่ำ: ON = กระสุนออกจากปลายเท้าที่โผล่พ้นดิน (แนะนำ เดิมกล้องจมใต้ดินยิงไม่ค่อยผ่าน)
local SpinFeetBtn
SpinFeetBtn = CreateButton(PlayerCol1, "Bullet From Feet: " .. (Settings.SpinBulletsFromFeet and "ON" or "OFF"), function()
    Settings.SpinBulletsFromFeet = not Settings.SpinBulletsFromFeet
    SpinFeetBtn.Text = "Bullet From Feet: " .. (Settings.SpinBulletsFromFeet and "ON" or "OFF")
    SaveConfig()
end)

local SpinWarning = Instance.new("TextLabel")
SpinWarning.Parent = PlayerCol1
SpinWarning.Size = UDim2.new(1, 0, 0, 24)
SpinWarning.BackgroundTransparency = 1
SpinWarning.TextColor3 = Color3.fromRGB(200, 150, 150)
SpinWarning.Font = Enum.Font.Gotham
SpinWarning.TextSize = 10
SpinWarning.TextWrapped = true
SpinWarning.TextXAlignment = Enum.TextXAlignment.Left
SpinWarning.Text = "Toggle with Spin Key. HEAD DOWN (รูป2) = the body sinks into the ground the moment you toggle it. Head stays buried under the floor the whole time (only legs/body show) and keeps spinning. Head Depth x0.1 = how deep the head goes under the surface (10 = 1 stud, works live while spinning). [v18] You CAN walk while buried (joystick works) + press Jump to hop over obstacles. Walking follows the real ground (no sinking / no floating). Bullets start from your feet instead of the buried camera = shooting works. Bullet From Feet button = ON/OFF. Very fast spin may trigger desync/kick. [v20] Toggle OFF = you stand up exactly where you walked to (never snapped back to the spot where you sank). A short stand-guard blocks the game from pulling you back; walking away, riding a vehicle or respawning clears it automatically."

local PlayerCol2 = CreateColumn(PagePlayer, 335)
CreateSectionLabel(PlayerCol2, "Stamina")
CreateCheckbox(PlayerCol2, "Infinite Stamina", Settings.InfStamina, function(v)
    Settings.InfStamina = v
    if v then pcall(scanStamina) end -- เปิด = หาค่า stamina ที่เกมเก็บแล้ว freeze ทันที
end)

local StaminaNote = Instance.new("TextLabel")
StaminaNote.Parent = PlayerCol2
StaminaNote.Size = UDim2.new(1, 0, 0, 44)
StaminaNote.BackgroundTransparency = 1
StaminaNote.TextColor3 = Color3.fromRGB(200, 150, 150)
StaminaNote.Font = Enum.Font.Gotham
StaminaNote.TextSize = 10
StaminaNote.TextWrapped = true
StaminaNote.TextXAlignment = Enum.TextXAlignment.Left
StaminaNote.Text = "Sprint without losing stamina. Detects attributes / Values named Stamina or Energy (Player, Character, Humanoid). Max is learned from the highest value seen."

-- ===== [v38] SPEED BOOST (หน้า Player แทน Fly): ปุ่มเปิด/ปิด + สไลเดอร์ความเร็วเดิน =====
CreateSectionLabel(PlayerCol2, "Speed Boost")
speedState.btn = CreateButton(PlayerCol2, "Speed Boost: " .. (Settings.SpeedBoost and "ON" or "OFF"), function()
    speedSet(not Settings.SpeedBoost)
end)
CreateSlider(PlayerCol2, "Speed", 16, 150, math.floor(Settings.SpeedBoostSpeed or 40), " studs/s", function(v) Settings.SpeedBoostSpeed = v end)
do
    local speedNote = Instance.new("TextLabel")
    speedNote.Parent = PlayerCol2
    speedNote.Size = UDim2.new(1, 0, 0, 30)
    speedNote.BackgroundTransparency = 1
    speedNote.TextColor3 = Color3.fromRGB(200, 150, 150)
    speedNote.Font = Enum.Font.Gotham
    speedNote.TextSize = 10
    speedNote.TextWrapped = true
    speedNote.TextXAlignment = Enum.TextXAlignment.Left
    speedNote.Text = "Speed Boost [v38] (แทน Fly Hack): เปิด = เดินเร็วขึ้นทันทีตามค่าสไลเดอร์ Speed (studs/s) เลยระหว่างเล่น ปิด = กลับเป็นความเร็วเดินปกติของเกมเอง (สคริปต์จดค่าปกติไว้ให้เอง ไม่ทิ้งความเร็วค้าง)"
end

local VisCol1 = CreateColumn(PageVisuals, 5)
local VisCol2 = CreateColumn(PageVisuals, 335)

CreateSectionLabel(VisCol1, "ESP Toggles")
CreateCheckbox(VisCol1, "Enable ESP", Settings.ESP_Enabled, function(v)
    Settings.ESP_Enabled = v
    if v then
        buildAllESP() -- [v11] สร้าง Drawing เฉพาะตอนเปิดใช้จริง (รันสคริปต์ครั้งแรกไม่กระตุกแล้ว)
    else
        -- [v7] ปิด ESP = เก็บ highlight ค้างทันที (ลูปหลักถูก throttle แล้ว เลยต้องเก็บตรงนี้)
        -- [v11] เก็บกรอบ/กระดูก/ชื่อทั้งหมดด้วย = เดิมของค้างจอติดแช่จนกว่าจะเปิดใหม่
        for _, data in pairs(espCache) do
            for _, l in pairs(data.Box) do l.Visible = false end
            for _, l in pairs(data.Skeleton) do l.Visible = false end
            data.HBg.Visible = false; data.HBar.Visible = false
            data.Tracker.Visible = false; data.Dot.Visible = false
            data.Name.Visible = false; data.Dist.Visible = false
        end
        for _, p in pairs(Players:GetPlayers()) do
            local c = p.Character
            if c and c:FindFirstChild("VodkaHighlight") then
                pcall(function() c.VodkaHighlight:Destroy() end)
            end
        end
    end
end)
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
CreateSectionLabel(SettingsCol1, "Socials")
CreateButton(SettingsCol1, "ลองกดดู", function()
    if setclipboard then
        setclipboard("กดหาพ่อมึงอะ")
        print("Discord copied!")
    end
end)
CreateSectionLabel(SettingsCol1, "Client")
-- [v11] ยันท์ให้สะอาดทุกชิ้น + จดฟังก์ชันยันท์ไว้ใน getgenv
-- = รันสคริปต์ซ้ำรอบถัดไปจะปิดตัวเก่าให้ก่อนเริ่มเสมอ (สาเหตุที่เดิมรันซ้ำแล้วกระตุกไม่หาย)
local UnloadHubAll
UnloadHubAll = function()
    Unloaded = true
    if fireDown then SetFire(false) end
    pcall(function() RunService:UnbindFromRenderStep("VodkaNoRecoil") end)
    pcall(function() RunService:UnbindFromRenderStep("NoRecoilLate") end)
    pcall(function() RunService:UnbindFromRenderStep("VodkaNoRecoilLate2") end)
    pcall(function() NRFireConn:Disconnect() end)
    pcall(function() NRFireEndConn:Disconnect() end)
    pcall(function() NRTouchConn:Disconnect() end)
    pcall(function() NRSpawnConn:Disconnect() end)
    pcall(function() NRCamChildConn:Disconnect() end)
    pcall(function() if appFocus.leaveConn then appFocus.leaveConn:Disconnect() end end) -- [v25]
    pcall(function() if appFocus.backConn then appFocus.backConn:Disconnect() end end) -- [v25]
    pcall(function() if appFocus.realConn then appFocus.realConn:Disconnect() end end) -- [v27]
    pcall(function() if appFocus.realConn2 then appFocus.realConn2:Disconnect() end end) -- [v27]
    pcall(function() if appFocus.watchConn then appFocus.watchConn:Disconnect() end end) -- [v27]
    pcall(function() StaminaLoopConn:Disconnect() end)
    pcall(function() StaminaSpawnConn:Disconnect() end)
    pcall(clearStaminaConns)
    pcall(function() RunService:UnbindFromRenderStep("VodkaSpin") end)
    pcall(function() KeyConn:Disconnect() end)
    pcall(function() SpinJumpConn:Disconnect() end) -- [v18]
    pcall(function() if speedState.shutdown then speedState.shutdown() end end) -- [v38] ปิด Speed Boost คืนความเร็วเดินปกติให้เกม
    pcall(function()
        local c = LocalPlayer.Character
        local h = c and c:FindFirstChildOfClass("Humanoid")
        local r = c and c:FindFirstChild("HumanoidRootPart")
        if h then
            h.AutoRotate = true
            -- [v16] คืนท่าล้ม/แร็กดอลตามปกติ
            pcall(function()
                h:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
                h:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
            end)
        end
        -- [v20] ยันท์ตอนกำลังฝัง/หมุน = ลุกแบบ v20 เหมือนตอนปิดหมุน:
        -- วางท่ายืน "จุดที่เดินมาถึง" ขณะยังตรึง แล้วค่อยปลดตรึง = เกมเห็นแต่คนยืนปกติ
        -- ไม่โดนเกมดึงกลับไปจุดฝังหลังยันท์ (โล่ค้ายืนหลังยันท์ทำงานไม่ได้เพราะสคริปต์ปิดแล้ว
        -- จึงต้องพึ่งลำดับวางท่าก่อนปลดเป็นหลัก)
        if r then
            spinFeetPos = nil -- [v18] ยันท์ = เลิกยิงจากตีนด้วย
            local standPos = spinState.spinSavedPos or r.Position
            if spinState.spinGroundY and Settings.SpinBot and Settings.SpinHeadDown then
                -- กำลังคว่ำอยู่ตอนยันท์ = พื้นใต้ตัวจาก raycast สดที่จดไว้ทุกเฟรมแม่นสุด
                standPos = Vector3.new(standPos.X, spinState.spinGroundY + 3, standPos.Z)
            else
                -- นอกนั้นเช็คพื้นใหม่ด้วย ray ที่ตัดตัวเราออก = ไม่โดนหัว/ตัวตัวเองหลอก
                pcall(function()
                    local rp = RaycastParams.new()
                    rp.FilterType = Enum.RaycastFilterType.Exclude
                    rp.FilterDescendantsInstances = {c}
                    local ghit = Workspace:Raycast(Vector3.new(standPos.X, standPos.Y + 10, standPos.Z), Vector3.new(0, -80, 0), rp)
                    if ghit and (standPos.Y - ghit.Position.Y) < 6 then
                        standPos = Vector3.new(standPos.X, ghit.Position.Y + 3, standPos.Z)
                    end
                end)
            end
            -- หันหน้าตามกล้อง = ยันท์แล้วเดินต่อทันที ไม่หันสุ่มทาง (เดิมอ่านมุมจากตัวคว่ำที่หมุนตลอด)
            local look = Camera.CFrame.LookVector
            local yaw = math.atan2(-look.X, -look.Z)
            r.CFrame = CFrame.new(standPos) * CFrame.Angles(0, yaw, 0)
            if not spinState.spinSavedAnchored then
                r.Anchored = false
            end
            pcall(function() if h then h:ChangeState(Enum.HumanoidStateType.GettingUp) end end)
        end
    end)
    pcall(function() AutoShootConn:Disconnect() end)
    pcall(function() MagDumpConn:Disconnect() end)
    pcall(function() RapidFireConn:Disconnect() end)
    pcall(function() if remoteFire.auraConn then remoteFire.auraConn:Disconnect() end end) -- [v37] ถอดลูปยิง Remote ของ Gun Aura
    pcall(function() if fireDown then SetFire(false) end end) -- [v24] ปล่อยปุ่มยิงที่ Auto Shoot/Gun Aura กดค้างไว้ก่อนยันท์ (เดิมปล่อยเฉพาะของ Rapid Fire)
    auraFire.tapDown = false -- [v24] เคลียร์สถานะแตะของ Aura
    pcall(remoteFire.auraReleaseAim) -- [v38] ปล่อยคลิกขวา/คลิกซ้ายที่ Aura กดค้าง + คืนสถานะเล็งฝั่งเซิร์ฟเวอร์ ก่อนปิดตัว
    pcall(rfStopTap) -- [v10] ปล่อยปุ่มยิงที่ Rapid Fire กดค้างไว้
    pcall(ReleaseAimIfVirtual) -- [v15][v24] ปล่อยคลิกขวาที่สคริปต์กดเล็งให้ (ไม่ระบุเจ้าของ = บังคับปล่อยทุกเจ้าของ)
    pcall(restoreFireDelays) -- [v14] คืนค่าคูลดาวน์/ดีเลย์ปืนที่เคลียร์ไว้ทั้งหมด ก่อนปิดตัว
    pcall(function() if remoteFire.lmbConn then remoteFire.lmbConn:Disconnect() end end) -- [v32] ถอด event คลิกยิงของ No Aim
    pcall(remoteFire.shutdown) -- [v32] คืนสถานะเล็ง/ยิงฝั่งเซิร์ฟเวอร์ให้เกมปกติ ก่อนปิดตัว
    pcall(function() DumpBeganConn:Disconnect() end)
    pcall(function() DumpEndedConn:Disconnect() end)
    pcall(function() ESPConn:Disconnect() end)
    pcall(function() BGConn:Disconnect() end)
    pcall(function() JumpConn:Disconnect() end)
    pcall(function() AddedConn:Disconnect() end)
    pcall(function() RemovingConn:Disconnect() end)
    pcall(function() FOVCircle:Remove() end)
    for _, data in pairs(espCache) do
        for _, l in pairs(data.Box) do pcall(function() l:Remove() end) end
        for _, l in pairs(data.Skeleton) do pcall(function() l:Remove() end) end
        pcall(function() data.HBg:Remove() end)
        pcall(function() data.HBar:Remove() end)
        pcall(function() data.Tracker:Remove() end)
        pcall(function() data.Dot:Remove() end)
        pcall(function() data.Name:Remove() end)
        pcall(function() data.Dist:Remove() end)
    end
    table.clear(espCache)
    for _, p in pairs(Players:GetPlayers()) do
        if p.Character and p.Character:FindFirstChild("VodkaHighlight") then
            pcall(function() p.Character.VodkaHighlight:Destroy() end)
        end
    end
    if ScreenGui then ScreenGui:Destroy() end
    pcall(function() if getgenv then getgenv().VodkaHubUnloadAll = nil end end) -- เคลียร์ hook ตัวเอง (กันยันท์ซ้ำซ้อน)
end
CreateButton(SettingsCol1, "Unload Hub", function()
    pcall(UnloadHubAll)
end)
pcall(function() getgenv().VodkaHubUnloadAll = UnloadHubAll end) -- [v11] จดไว้ให้รอบรันถัดไปปิดตัวนี้ก่อนเริ่ม

-- ===== RENDER LOOP =====
FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness = 1; FOVCircle.Filled = false; FOVCircle.Transparency = 0.5; FOVCircle.NumSides = 64
local espTick = 0 -- [v7 PERF] นับเฟรมสำหรับ throttle ESP ที่ ~30Hz

ESPConn = RunService.RenderStepped:Connect(function()
    if Unloaded then return end

    -- [v7 PERF] วง FOV อัปเดตทุกเฟรม (ต้องนุ่ม) ก่อน แล้วค่อยตัดสินใจว่าจะวาด ESP จริงไหม
    FOVCircle.Position = GetFOVCenter()
    FOVCircle.Radius = Settings.FOV
    FOVCircle.Visible = Settings.SilentAim or Settings.AutoShoot

    -- [v7 PERF] ESP ปิด = จบทันที ไม่วนคู่แข่งเปล่าๆ ทุกเฟรม
    -- (เดิมแม้ปิด ESP ก็ยังวนซ่อน drawing ทุกตัวของทุกคนทุกเฟรม = เปลือง FPS เปล่าๆ)
    if not Settings.ESP_Enabled then
        FOVCircle.Color = Theme.Accent
        return
    end

    -- [v7 PERF] ESP อัปเดตที่ ~30Hz พอ (เว้นเฟรมคู่) = ลดภาระเกือบครึ่ง ตาไม่ทันสังเกตความต่าง
    espTick = espTick + 1
    if espTick % 2 == 0 then return end

    local rainbowColor = Color3.fromHSV((tick() * (Settings.RainbowSpeed / 10)) % 1, 1, 1)
    local currentColor = Settings.ESP_Rainbow and rainbowColor or Theme.Accent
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
