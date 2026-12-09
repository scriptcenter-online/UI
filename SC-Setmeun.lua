local Module = {API=1, CoreAPI=1, Version="1.0.3", MinCoreVersion="1.0.0", Product="ScriptCenter.SCUI", Id="Setmeun"}
-- ============================================================
-- SC-SETMEUN | ส่วนที่ 1 : ตั้งค่ารูปลักษณ์จากภายนอก
-- ค่าเริ่มต้นยึดตาม UI เดิม แก้ค่าแล้วโหลด Library ใหม่
-- อย่าเปลี่ยนชื่อ Key หรือชนิดข้อมูล เพราะ Core ใช้เรียกโดยตรง
-- Vector2 = กว้าง, สูง | UDim2 = สัดส่วนและระยะพิกเซล
-- Color3.fromRGB = แดง, เขียว, น้ำเงิน (0-255)
-- ============================================================
-- ตั้งค่าระบบเสริม (ไม่จำเป็นต้องกรอก)
Module.SettingsOptions = {
    -- Adapter = {},  -- ตัวเชื่อมฟังก์ชันของแอป
    -- Storage = {},  -- ตัวจัดเก็บ Config แบบกำหนดเอง
    -- OnLanguage = function(language) end,
    -- ConfigNamespace = "my-script", -- แยกไฟล์ตั้งค่าของแต่ละสคริปต์ (เว้นว่าง = ใช้ที่เดิม)
}
Module.Appearance = {
    -- 00 | แบรนด์เริ่มต้น (ผู้เขียนสคริปต์กำหนดทับได้)
    -- เครดิตผู้พัฒนา UI และเวอร์ชัน Core ไม่ได้อ่านจากหมวดนี้
    Branding = {
        Name = "ScriptCenter",
        Logo = "rbxassetid://97517292167647",
        ScriptName = "Signature Interface",
        ScriptVersion = "—",
    },
    -- 01 | ขนาดหน้าต่างและเมนูด้านข้าง (พิกเซล)
    Window = {
        Compact = Vector2.new(420,300),
        Small = Vector2.new(480,340),
        Medium = Vector2.new(600,400),
        Large = Vector2.new(720,480),
        AutoBreakpoint = 540, -- จอเล็กกว่าเท่านี้ใช้ Small
        ScreenMargin = 16, -- ระยะขอบจอรวม
        CompactBreakpoint = 360, -- ต่ำกว่านี้แสดงเฉพาะไอคอน
        NarrowBreakpoint = 500, -- ต่ำกว่านี้ใช้เมนูแคบ
        SidebarCompact = 52, -- ความกว้างเมนูแบบไอคอน
        SidebarNarrow = 110, -- ความกว้างเมนูแคบ
        SidebarFull = 144, -- ความกว้างเมนูเต็ม
        DefaultSize = "Auto", -- Auto / Compact / Small / Medium / Large
    },
    -- 02 | ขนาดและรูปแบบแคปซูล
    Capsule = {
        FullWidth = 166,
        LogoWidth = 44,
        Height = 44,
        Top = 12,
        TextBreakpoint = 130, -- ความกว้างขั้นต่ำก่อนแสดงชื่อ
        DefaultMode = "Full", -- Full / Logo only
    },
    -- 03 | สีหลักและสเกลตัวอักษร
    Theme = {
        LabelScale = 1, -- สเกลขนาดข้อความ
        Background = Color3.fromRGB(19,19,22), -- สี
        Surface = Color3.fromRGB(27,27,31), -- สี
        Accent = Color3.fromRGB(218,189,126), -- สี
        Text = Color3.fromRGB(235,235,239), -- สี
        Muted = Color3.fromRGB(174,174,184), -- สี
        Control = Color3.fromRGB(41,41,45), -- สี
    },
    -- 04 | ค่าเริ่มต้นและปุ่มลัด
    Defaults = {
        Animation = true,
        AnimationSpeed = 0.15, -- ระยะเวลา Animation (วินาที)
        Draggable = true,
        Notifications = true,
        Keybind = Enum.KeyCode.RightControl,
    },
    -- 05 | ระยะจัดวางหน้าต่าง (ปรับแล้วคำนวณใหม่อัตโนมัติ)
    Layout = {
        HeaderGap = 10,          -- ช่องว่างใต้หัวหน้าต่าง
        SidebarLeft = 10,        -- ขอบซ้ายเมนู
        SidebarBottom = 10,      -- ขอบล่างเมนู
        ContentGap = 14,         -- ช่องระหว่างเมนูกับเนื้อหา
        ContentRight = 12,       -- ขอบขวาเนื้อหา
        ContentBottom = 12,      -- ขอบล่างเนื้อหา
        NavigationPadding = 6,   -- ระยะขอบปุ่มเมนู
        NavigationHeight = 36,   -- ความสูงปุ่ม Home / Settings
        NoticeWidth = 245,       -- ความกว้างแจ้งเตือน
        NoticeHeight = 214,      -- พื้นที่แจ้งเตือนรวม
        CloseTitle = "Unload interface?", -- ข้อความยืนยันปิด
    },
    -- ค่าละเอียดของ Component ด้านล่าง (แก้เฉพาะเมื่อจำเป็น)
    -- 06 | เส้นไอคอน
    UI_drawIcon = {
        StrokeWidth = 1.6, -- ความหนาเส้นไอคอน
        line_new_1 = Vector2.new(.5,.5),
        CornerRadius_1 = 2, -- ความโค้งมุม
    },
    -- 06 | ข้อความทั่วไป
    UI_label = {
        Layout_Font_1 = Enum.Font.Gotham, -- ฟอนต์
        Layout_fromRGB_1 = Color3.fromRGB(235,235,239), -- สี
    },
    -- 07 | ปุ่มทั่วไป
    UI_button = {
        Layout_Font_1 = Enum.Font.GothamMedium, -- ฟอนต์
        TextSize_1 = 13, -- ขนาดตัวอักษร
        Layout_fromRGB_1 = Color3.fromRGB(235,235,239), -- สี
        Layout_fromRGB_2 = Color3.fromRGB(43,43,49), -- สี
        CornerRadius_1 = 10, -- ความโค้งมุม
    },
    -- 08 | เมนูและหน้าแท็บ
    UI_CreateTab = {
        CompactIconPosition = UDim2.new(.5,-10,.5,-10), -- ตำแหน่งไอคอนเมื่อพับเมนู
        tabButton_new_1 = UDim2.new(1,0,0,36), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_fromScale_1 = UDim2.fromScale(1,1), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        ScrollBarThickness_1 = 3, -- ความหนาเส้น
        Layout_new_1 = UDim.new(0,8), -- ระยะ / ขอบ
        title_new_1 = UDim2.new(1,-8,0,30), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_Font_1 = Enum.Font.GothamBold, -- ฟอนต์
        subtitle_new_1 = UDim2.new(1,-8,0,22), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_2 = UDim2.new(0,9,0.5,-10), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_fromOffset_1 = UDim2.fromOffset(38,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_3 = UDim2.new(1,-44,1,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_Font_2 = Enum.Font.GothamMedium, -- ฟอนต์
        Layout_fromOffset_2 = UDim2.fromOffset(3,22), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_fromOffset_3 = UDim2.fromOffset(0,7), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        CornerRadius_1 = 2, -- ความโค้งมุม
    },
    -- 09 | คำอธิบายเพิ่มเติม
    UI_SetDescription = {
        Layout_new_1 = UDim2.new(1,0,0,20), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_2 = UDim2.new(1,0,0,30), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_3 = UDim.new(0,5), -- ระยะ / ขอบ
    },
    -- 10 | การ์ดและแถวฟังก์ชัน
    UI__element = {
        CornerRadius_1 = 12, -- ความโค้งมุม
        Layout_fromRGB_1 = Color3.fromRGB(63,58,49), -- สี
        Thickness_1 = 1, -- ความหนาเส้น
        Layout_new_1 = UDim.new(0,8), -- ระยะ / ขอบ
        Layout_new_2 = UDim.new(0,8), -- ระยะ / ขอบ
        Layout_new_3 = UDim.new(0,12), -- ระยะ / ขอบ
        Layout_new_4 = UDim.new(0,12), -- ระยะ / ขอบ
        Layout_new_5 = UDim.new(0,5), -- ระยะ / ขอบ
        title_new_1 = UDim2.new(1,0,0,20), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_Font_1 = Enum.Font.GothamMedium, -- ฟอนต์
        desc_new_1 = UDim2.new(1,0,0,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
    },
    -- 11 | ช่องกรอกข้อความ
    UI__textbox = {
        Layout_Font_1 = Enum.Font.Gotham, -- ฟอนต์
        TextSize_1 = 13, -- ขนาดตัวอักษร
        Layout_fromScale_1 = UDim2.fromScale(1,1), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        CornerRadius_1 = 9, -- ความโค้งมุม
        Layout_fromRGB_1 = Color3.fromRGB(100,89,66), -- สี
        Thickness_1 = 1, -- ความหนาเส้น
        Layout_new_1 = UDim.new(0,8), -- ระยะ / ขอบ
        Layout_new_2 = UDim.new(0,8), -- ระยะ / ขอบ
    },
    -- 12 | สวิตช์เปิดปิด
    UI_CreateToggle = {
        Layout_new_1 = UDim2.new(1,-112,0,30), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_2 = UDim2.new(1,-104,0,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_fromOffset_1 = UDim2.fromOffset(104,30), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        b_new_1 = UDim2.new(1,-48,0,2), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        b_fromOffset_1 = UDim2.fromOffset(48,26), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        knob_fromOffset_1 = UDim2.fromOffset(18,18), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        knob_fromOffset_2 = UDim2.fromOffset(4,4), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        knob_fromRGB_1 = Color3.fromRGB(225,225,231), -- สี
        CornerRadius_1 = 9, -- ความโค้งมุม
        status_new_1 = UDim2.new(1,-58,1,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_fromRGB_1 = Color3.fromRGB(43,35,23), -- สี
        Layout_fromRGB_2 = Color3.fromRGB(225,225,231), -- สี
    },
    -- 13 | แถบเลื่อนตัวเลข
    UI_CreateSlider = {
        track_fromOffset_1 = UDim2.fromOffset(8,24), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        track_new_1 = UDim2.new(1,-16,0,8), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        fill_fromScale_1 = UDim2.fromScale(0,1), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        CornerRadius_1 = 5, -- ความโค้งมุม
        thumb_new_1 = Vector2.new(0.5,0.5),
        thumb_fromScale_1 = UDim2.fromScale(0,0.5), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        thumb_fromOffset_1 = UDim2.fromOffset(16,16), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        thumb_fromRGB_1 = Color3.fromRGB(245,225,183), -- สี
        CornerRadius_2 = 8, -- ความโค้งมุม
        value_new_1 = UDim2.new(1,-82,0,18), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        edit_new_1 = UDim2.new(1,-76,0,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        edit_fromOffset_1 = UDim2.fromOffset(76,20), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
    },
    -- 14 | รายการตัวเลือกและช่องค้นหา
    UI_CreateDropdown = {
        Layout_new_1 = UDim.new(0,10), -- ระยะ / ขอบ
        Layout_new_2 = UDim.new(0,28), -- ระยะ / ขอบ
        arrow_new_1 = UDim2.new(1,7,.5,-7), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_3 = UDim2.new(1,0,0,32), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_4 = UDim2.new(1,0,0,32), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        panel_fromOffset_1 = UDim2.fromOffset(0,38), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        panel_new_1 = UDim2.new(1,0,0,224), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_5 = UDim2.new(1,0,0,262), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        search_new_1 = UDim2.new(1,0,0,28), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        search_Font_1 = Enum.Font.Gotham, -- ฟอนต์
        TextSize_1 = 12, -- ขนาดตัวอักษร
        CornerRadius_1 = 6, -- ความโค้งมุม
        holder_fromOffset_1 = UDim2.fromOffset(0,34), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        holder_new_1 = UDim2.new(1,0,0,152), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        prev_fromOffset_1 = UDim2.fromOffset(0,192), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        prev_fromOffset_2 = UDim2.fromOffset(42,28), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        nextButton_new_1 = UDim2.new(1,-42,0,192), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        nextButton_fromOffset_1 = UDim2.fromOffset(42,28), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        count_fromOffset_1 = UDim2.fromOffset(46,192), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        count_new_1 = UDim2.new(1,-92,0,28), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_6 = UDim2.new(.5,-7,.5,-7), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_7 = UDim2.new(.5,-7,.5,-7), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        row_new_1 = UDim2.new(1,0,0,27), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_8 = UDim.new(0,8), -- ระยะ / ขอบ
        Layout_new_9 = UDim.new(0,24), -- ระยะ / ขอบ
        Layout_new_10 = UDim2.new(1,5,.5,-6), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
    },
    -- 15 | แถบความคืบหน้า
    UI_CreateProgressBar = {
        fill_fromScale_1 = UDim2.fromScale(0,1), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        CornerRadius_1 = 8, -- ความโค้งมุม
        caption_fromScale_1 = UDim2.fromScale(1,1), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
    },
    -- 16 | ข้อความสถานะ
    UI_CreateStatus = {
        value_fromScale_1 = UDim2.fromScale(1,1), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
    },
    -- 17 | รูปภาพ
    UI_CreateImage = {
        image_fromScale_1 = UDim2.fromScale(1,1), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
    },
    -- 18 | กลุ่มและการ์ด
    UI_makeContainer = {
        Layout_Font_1 = Enum.Font.GothamBold, -- ฟอนต์
        Layout_new_1 = UDim2.new(1,0,0,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_2 = UDim.new(0,7), -- ระยะ / ขอบ
        trigger_new_1 = UDim2.new(1,0,0,28), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
    },
    -- 19 | กล่องแจ้งเตือน
    UI_Notify = {
        frame_new_1 = UDim2.new(1,0,0,66), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        CornerRadius_1 = 14, -- ความโค้งมุม
        Thickness_1 = 1, -- ความหนาเส้น
        accent_fromOffset_1 = UDim2.fromOffset(4,12), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        accent_new_1 = UDim2.new(0,3,1,-24), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        CornerRadius_2 = 2, -- ความโค้งมุม
        title_fromOffset_1 = UDim2.fromOffset(10,5), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        title_new_1 = UDim2.new(1,-38,0,23), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        content_fromOffset_1 = UDim2.fromOffset(10,29), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        content_new_1 = UDim2.new(1,-20,0,32), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        close_new_1 = UDim2.new(1,-26,0,3), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        close_fromOffset_1 = UDim2.fromOffset(23,23), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_1 = UDim2.new(.5,-7,.5,-7), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
    },
    -- 20 | กล่องยืนยัน
    UI_Confirm = {
        overlay_fromScale_1 = UDim2.fromScale(1,1), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        panel_new_1 = Vector2.new(.5,.5),
        panel_fromScale_1 = UDim2.fromScale(.5,.5), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        panel_new_2 = UDim2.new(0.9,0,0,150), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_1 = Vector2.new(340,150),
        CornerRadius_1 = 16, -- ความโค้งมุม
        Thickness_1 = 1, -- ความหนาเส้น
        title_fromOffset_1 = UDim2.fromOffset(12,8), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        title_new_1 = UDim2.new(1,-24,0,28), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        body_fromOffset_1 = UDim2.fromOffset(12,40), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        body_new_1 = UDim2.new(1,-24,0,55), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        yes_new_1 = UDim2.new(.5,4,1,-42), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        yes_new_2 = UDim2.new(.5,-16,0,32), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_fromRGB_1 = Color3.fromRGB(25,22,17), -- สี
        no_new_1 = UDim2.new(0,12,1,-42), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        no_new_2 = UDim2.new(.5,-16,0,32), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
    },
    -- 21 | แถบเลื่อนช่วงค่า
    UI_CreateRangeSlider = {
        readout_new_1 = UDim2.new(1,0,0,20), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        track_fromOffset_1 = UDim2.fromOffset(8,28), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        track_new_1 = UDim2.new(1,-16,0,14), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        CornerRadius_1 = 7, -- ความโค้งมุม
        Layout_new_1 = Vector2.new(.5,.5),
        Layout_fromOffset_1 = UDim2.fromOffset(18,18), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        CornerRadius_2 = 9, -- ความโค้งมุม
    },
    -- 22 | ตัวเลือกสี
    UI_CreateColorPicker = {
        preview_fromOffset_1 = UDim2.fromOffset(32,28), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        hex_fromOffset_1 = UDim2.fromOffset(40,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        hex_new_1 = UDim2.new(1,-40,0,28), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        sv_fromOffset_1 = UDim2.fromOffset(0,34), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        sv_new_1 = UDim2.new(1,-24,0,84), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        white_fromScale_1 = UDim2.fromScale(1,1), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        black_fromScale_1 = UDim2.fromScale(1,1), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        hue_new_1 = UDim2.new(1,-18,0,34), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        hue_fromOffset_1 = UDim2.fromOffset(18,84), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        marker_new_1 = Vector2.new(.5,.5),
        marker_fromOffset_1 = UDim2.fromOffset(10,10), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        CornerRadius_1 = 5, -- ความโค้งมุม
        Thickness_1 = 2, -- ความหนาเส้น
        readout_fromOffset_1 = UDim2.fromOffset(0,122), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        readout_new_1 = UDim2.new(1,0,0,20), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_fromRGB_1 = Color3.fromRGB(217,188,124), -- สี
    },
    -- 23 | หน้าต่างโหลด
    UI_CreateLoading = {
        overlay_fromScale_1 = UDim2.fromScale(1,1), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        panel_new_1 = Vector2.new(.5,.5),
        panel_fromScale_1 = UDim2.fromScale(.5,.5), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        panel_new_2 = UDim2.new(.85,0,0,110), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        CornerRadius_1 = 16, -- ความโค้งมุม
        Thickness_1 = 1, -- ความหนาเส้น
        Layout_new_1 = Vector2.new(320,110),
        title_fromOffset_1 = UDim2.fromOffset(12,8), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        title_new_1 = UDim2.new(1,-24,0,24), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        caption_fromOffset_1 = UDim2.fromOffset(12,36), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        caption_new_1 = UDim2.new(1,-24,0,24), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        track_fromOffset_1 = UDim2.fromOffset(12,72), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        track_new_1 = UDim2.new(1,-24,0,9), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        CornerRadius_2 = 5, -- ความโค้งมุม
        bar_fromScale_1 = UDim2.fromScale(0,1), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        CornerRadius_3 = 5, -- ความโค้งมุม
    },
    -- 24 | หน้าต่างหลัก หัวแถบ เมนู และแคปซูล
    UI__buildSignature = {
        Layout_fromScale_1 = UDim2.fromScale(1,1), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        panel_fromOffset_1 = UDim2.fromOffset(600,400), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        panel_fromOffset_2 = UDim2.fromOffset(0,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        CornerRadius_1 = 18, -- ความโค้งมุม
        Thickness_1 = 1, -- ความหนาเส้น
        header_fromOffset_1 = UDim2.fromOffset(8,8), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        header_new_1 = UDim2.new(1,-16,0,48), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        CornerRadius_2 = 13, -- ความโค้งมุม
        separator_new_1 = UDim2.new(0,12,1,-1), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        separator_new_2 = UDim2.new(1,-24,0,1), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        drag_new_1 = UDim2.new(1,-132,1,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        fallback_fromOffset_1 = UDim2.fromOffset(10,7), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        fallback_fromOffset_2 = UDim2.fromOffset(34,34), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        logo_fromOffset_1 = UDim2.fromOffset(10,7), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        logo_fromOffset_2 = UDim2.fromOffset(34,34), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        CornerRadius_3 = 9, -- ความโค้งมุม
        brand_fromOffset_1 = UDim2.fromOffset(56,7), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        brand_new_1 = UDim2.new(1,-60,0,22), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_Font_1 = Enum.Font.GothamBold, -- ฟอนต์
        sub_fromOffset_1 = UDim2.fromOffset(56,29), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        sub_new_1 = UDim2.new(1,-60,0,16), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        fold_new_1 = UDim2.new(1,-128,0,9), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        fold_fromOffset_1 = UDim2.fromOffset(28,30), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        minimize_new_1 = UDim2.new(1,-96,0,9), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        minimize_fromOffset_1 = UDim2.fromOffset(28,30), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        maximize_new_1 = UDim2.new(1,-64,0,9), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        maximize_fromOffset_1 = UDim2.fromOffset(28,30), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        close_new_1 = UDim2.new(1,-32,0,9), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        close_fromOffset_1 = UDim2.fromOffset(28,30), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_1 = UDim2.new(.5,-8,.5,-8), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_fromOffset_1 = UDim2.fromOffset(10,66), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_2 = UDim2.new(0,144,1,-76), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        CornerRadius_4 = 12, -- ความโค้งมุม
        Layout_fromOffset_2 = UDim2.fromOffset(6,6), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_3 = UDim2.new(1,-12,0,36), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_4 = UDim2.new(0,6,1,-42), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_5 = UDim2.new(1,-12,0,36), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_fromOffset_3 = UDim2.fromOffset(6,48), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_6 = UDim2.new(1,-12,1,-96), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        ScrollBarThickness_1 = 2, -- ความหนาเส้น
        Layout_new_7 = UDim.new(0,6), -- ระยะ / ขอบ
        grip_new_1 = UDim2.new(1,-24,1,-24), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        grip_fromOffset_1 = UDim2.fromOffset(24,24), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        gripIcon_fromOffset_1 = UDim2.fromOffset(4,4), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        capsule_fromOffset_1 = UDim2.fromOffset(166,44), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        capsule_fromOffset_2 = UDim2.fromOffset(12,12), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        CornerRadius_5 = 22, -- ความโค้งมุม
        Thickness_2 = 1, -- ความหนาเส้น
        capLogo_fromOffset_1 = UDim2.fromOffset(32,32), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        capLogo_fromOffset_2 = UDim2.fromOffset(6,6), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        CornerRadius_6 = 16, -- ความโค้งมุม
        capFallback_fromOffset_1 = UDim2.fromOffset(6,6), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        capFallback_fromOffset_2 = UDim2.fromOffset(32,32), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        capText_fromOffset_1 = UDim2.fromOffset(46,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        capText_new_1 = UDim2.new(1,-68,1,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        capArrow_new_1 = UDim2.new(1,-23,0.5,-8), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_Font_2 = Enum.Font.GothamMedium, -- ฟอนต์
        Layout_new_8 = Vector2.new(1,1),
        Layout_new_9 = UDim2.new(1,-10,1,-10), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_10 = UDim.new(0,6), -- ระยะ / ขอบ
    },
    -- 25 | จัดแถวปุ่ม Config
    UI_ArrangeConfigRow = {
        holder_new_1 = UDim2.new(1,0,0,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        layout_new_1 = UDim.new(0,8), -- ระยะ / ขอบ
        Layout_new_1 = UDim2.new(1,0,0,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
    },
    -- 26 | จัดคอลัมน์การ์ด
    UI_ArrangeExtensionCards = {
        holder_new_1 = UDim2.new(1,-8,0,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_1 = UDim2.new(1,0,0,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_2 = UDim.new(0,8), -- ระยะ / ขอบ
        Layout_new_3 = UDim2.new(.5,-4,0,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_4 = UDim2.new(1,0,0,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_5 = UDim2.new(.5,-4,0,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_6 = UDim2.new(.5,4,0,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
        Layout_new_7 = UDim2.new(1,0,0,0), -- ตำแหน่ง / ขนาด (ตามชื่อส่วน)
    },
}

-- ============================================================
-- ส่วนที่ 2 : เชื่อมต่อ Core (ไม่เปลี่ยน API)
-- ============================================================
function Module.Install(SC)
    assert(type(SC)=="table" and SC.ModuleAPI==1 and type(SC.ExtensionAPI)=="table", "Incompatible SC-UI")
-- ============================================================
-- ส่วนที่ 3 : หน้าหลัก Home
-- ============================================================
function SC.ExtensionAPI.Window:CreateHome(options)
    local api=SC.ExtensionAPI
    local create,corner,label,drawIcon,finite=api.Create,api.Corner,api.Label,api.Icon,api.Finite
    local Players,RunService,BRAND=api.Players,api.RunService,api.Brand
    local uiDeveloper,uiName,uiVersion=api.GetUICredit()
    options = api.Options(options)
    if self:FindTab("Home") then return self:FindTab("Home") end
    local tab = self:CreateTab({Name="Home",Icon="home"})
    local ctx=self:GetExtensionContext(tab)
    local scope,page=ctx.Scope,ctx.Page
    ctx.Title.Visible=false
    local player = Players.LocalPlayer
    ctx.Title.Text="Home"
    local gold = Color3.fromRGB(225,196,139)
    local muted = Color3.fromRGB(165,162,168)
    local white = Color3.fromRGB(240,238,235)
    local function txt(parent,value,size,x,y,w,h,color,bold)
        local t=label(scope,parent,value,size,UDim2.new(0,x,0,y),UDim2.new(1,w,0,h))
        t.TextColor3=color or white
        t.Font=bold and Enum.Font.GothamBold or Enum.Font.Gotham
        return t
    end
    local dashboard=create(scope,"Frame",{Name="HomeDashboard",BackgroundTransparency=1,Size=UDim2.new(1,-8,0,310),LayoutOrder=1},page)
    local function card(name)
        local f=create(scope,"Frame",{Name=name,BackgroundColor3=Color3.fromRGB(36,35,38),BorderSizePixel=0,ClipsDescendants=true},dashboard)
        corner(scope,f,12)
        create(scope,"UIGradient",{Rotation=125,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(255,249,235)),ColorSequenceKeypoint.new(.45,Color3.fromRGB(206,203,208)),ColorSequenceKeypoint.new(1,Color3.fromRGB(143,141,147))})},f)
        create(scope,"UIStroke",{Color=gold,Transparency=.79,Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},f)
        return f
    end
    local profile=card("Profile")
    local avatar=create(scope,"ImageLabel",{BackgroundColor3=Color3.fromRGB(25,25,28),Position=UDim2.fromOffset(10,11),Size=UDim2.fromOffset(52,52),Image="rbxasset://textures/ui/GuiImagePlaceholder.png",ScaleType=Enum.ScaleType.Fit},profile)
    corner(scope,avatar,26)
    create(scope,"UIStroke",{Color=gold,Transparency=.2,Thickness=1},avatar)
    txt(profile,player.DisplayName,16,72,13,-82,24,white,true)
    txt(profile,"@"..player.Name,11,72,32,-82,18,muted)
    txt(profile,"UID: "..player.UserId,10,72,49,-82,17,muted)
    local fpsCard,timeCard=card("FPS"),card("Time")
    local function metric(parent,icon,title)
        drawIcon(scope,parent,icon,UDim2.fromOffset(10,9),15,gold)
        txt(parent,title,11,31,6,-38,20,muted)
        return txt(parent,"—",22,10,25,-20,31,gold,true)
    end
    local homeLabels={}
    local fps=metric(fpsCard,"activity","FPS")
    local timer=metric(timeCard,"clock","Time")
    timer.TextSize=17
    timer.TextScaled=true
    create(scope,"UITextSizeConstraint",{MinTextSize=9,MaxTextSize=20},timer)
    local function info(name,icon,rows)
        local f=card(name)
        drawIcon(scope,f,icon,UDim2.fromOffset(10,9),16,gold)
        homeLabels[name]=txt(f,name,13,32,5,-39,24,white,true)
        local result={}
        for i,key in ipairs(rows) do
            local y=30+(i-1)*23
            create(scope,"Frame",{Position=UDim2.fromOffset(10,y),Size=UDim2.new(1,-20,0,1),BackgroundColor3=gold,BackgroundTransparency=.89,BorderSizePixel=0},f)
            local k=txt(f,key,12,10,y+2,-20,19,muted)
            homeLabels[key]=k
            k.Size=UDim2.new(.43,-10,0,19)
            local v=txt(f,"—",12,0,y+2,-10,19,white)
            v.Position=UDim2.new(.43,0,0,y+2)
            v.Size=UDim2.new(.57,-10,0,19)
            v.TextXAlignment=Enum.TextXAlignment.Right
            result[key]=v
        end
        return f,result
    end
    -- ============================================================
    -- ข้อมูลเกมและข้อมูลสคริปต์
    -- ============================================================
    local gameCard,g=info("ข้อมูลเกมและเซิร์ฟเวอร์","gamepad",{"ชื่อเกม","Place ID","Server ID","Players","Ping"})
    local scriptCard,s=info("ข้อมูลสคริปต์","code",{"ชื่อสคริปต์","Version","UI Version","Developer","Status","Errors","UI Developer","UI Name"})
    local homeEnglish={["ข้อมูลเกมและเซิร์ฟเวอร์"]="Game & server",["ข้อมูลสคริปต์"]="Script information",["ชื่อเกม"]="Game",["ชื่อสคริปต์"]="Script",Players="Players",Ping="Ping",Version="Version",Developer="Developer",Status="Status",Errors="Errors"}
    local homeThai={Players="ผู้เล่น",Ping="Ping",Version="เวอร์ชัน",["UI Version"]="เวอร์ชัน UI",["UI Developer"]="ผู้พัฒนา UI",["UI Name"]="ชื่อ UI",Developer="ผู้พัฒนา",Status="สถานะ",Errors="ข้อผิดพลาด"}
    function self:SetHomeLanguage(language)
        if not scope.Alive then return false end
        for key,object in pairs(homeLabels) do object.Text=language=="English" and (homeEnglish[key] or key) or (homeThai[key] or key) end
        return true
    end
    local function val(v)
        if type(v)=="string" and v~="" then return v end
        if finite(v) then return tostring(v) end
        return "—"
    end
    g["ชื่อเกม"].Text=val(options.Game)
    g["Place ID"].Text=tostring(game.PlaceId)
    g["Server ID"].Text=#game.JobId>16 and (game.JobId:sub(1,8).."…"..game.JobId:sub(-6)) or (game.JobId~="" and game.JobId or "—")
    s["ชื่อสคริปต์"].Text=val(options.ScriptName or options.Name or options.Title)
    s.Version.Text=val(options.Version)
    s.Developer.Text=val(options.Developer or BRAND)
    -- เครดิต UI ดึงจาก Core ไม่ใช้ค่าที่ผู้เขียนส่งมา
    s["UI Version"].Text=uiVersion
    s["UI Developer"].Text=uiDeveloper
    s["UI Name"].Text=uiName
    s.Status.Text="UI Ready"
    s.Errors.Text="0 UI"
    -- ============================================================
    -- จัดตำแหน่งการ์ดตามความกว้าง
    -- ============================================================
    local lastWidth
    local function layout()
        if not scope.Alive then return end
        local width=dashboard.AbsoluteSize.X
        if width<1 or width==lastWidth then return end
        lastWidth=width
        local function place(f,x,y,w,h)
            f.Position=UDim2.fromOffset(x,y); f.Size=UDim2.fromOffset(math.max(1,w),h)
        end
        local gap=8
        if width>=400 then
            local left=math.floor((width-gap)*.50)
            local right=width-gap-left
            local half=math.floor((left-gap)/2)
            place(profile,0,0,left,74)
            place(fpsCard,0,82,half,65)
            place(timeCard,half+gap,82,left-half-gap,65)
            place(gameCard,left+gap,0,right,150)
            place(scriptCard,0,158,width,218)
            dashboard.Size=UDim2.new(1,-8,0,380)
        else
            local half=math.floor((width-gap)/2)
            place(profile,0,0,width,74)
            place(fpsCard,0,82,half,65)
            place(timeCard,half+gap,82,width-half-gap,65)
            place(gameCard,0,155,width,150)
            place(scriptCard,0,313,width,218)
            dashboard.Size=UDim2.new(1,-8,0,535)
        end
    end
    scope:Connect(dashboard:GetPropertyChangedSignal("AbsoluteSize"),layout)
    layout()
    -- ============================================================
    -- อัปเดต FPS เวลา Ping และสถานะ
    -- ============================================================
    local started=os.clock()
    timer.Text="00:00:00"
    g.Players.Text=string.format("%d/%d",#Players:GetPlayers(),Players.MaxPlayers)
    local frames,elapsed,slow=0,0,0
    local function visible() return ctx.Visible() end
    local function updateFPS(dt)
        if not visible() then frames,elapsed,slow=0,0,0; return end
        frames+=1; elapsed+=dt
        if elapsed>=.5 then
            local rate=math.floor(frames/elapsed+.5)
            fps.Text=tostring(rate)
            fps.TextColor3=rate>=50 and Color3.fromRGB(113,201,154) or (rate>=30 and gold or Color3.fromRGB(224,120,120))
            frames,elapsed=0,0
        end
    end
    local function updateStatus(dt)
        if not visible() then slow=0; return end
        slow+=dt
        if slow>=1 then
            slow=0
            s.Errors.Text=tostring(ctx.Errors()).." UI"
            if type(options.GetStatus)=="function" then
                local ok,status=pcall(options.GetStatus)
                s.Status.Text=ok and val(status) or "Unavailable"
            end
            local t=math.max(0,math.floor(os.clock()-started))
            timer.Text=string.format("%02d:%02d:%02d",math.floor(t/3600),math.floor(t/60)%60,t%60)
            g.Players.Text=string.format("%d/%d",#Players:GetPlayers(),Players.MaxPlayers)
            local ok,ping=pcall(function() return player:GetNetworkPing() end)
            g.Ping.Text=ok and finite(ping) and string.format("%d ms",math.floor(ping*1000+.5)) or "—"
        end
    end
    if ctx.OnVisibilityChanged then
        local metricsScope
        local function syncMetrics()
            if visible() then
                if metricsScope and metricsScope.Alive then return end
                frames,elapsed,slow=0,0,0
                metricsScope=scope:Child("VisibleMetrics")
                metricsScope:Connect(RunService.RenderStepped,updateFPS)
                metricsScope:Connect(RunService.Heartbeat,updateStatus)
            elseif metricsScope then
                metricsScope:Destroy(); metricsScope=nil
                frames,elapsed,slow=0,0,0
            end
        end
        ctx.OnVisibilityChanged(syncMetrics)
        syncMetrics()
    else
        scope:Connect(RunService.RenderStepped,updateFPS)
        scope:Connect(RunService.Heartbeat,updateStatus)
    end
    scope:Spawn(function()
        for attempt=1,3 do
            if not scope.Alive then return end
            local ok,image,ready=pcall(function() return Players:GetUserThumbnailAsync(player.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size150x150) end)
            if not scope.Alive then return end
            if ok and type(image)=="string" and image~="" then avatar.Image=image; if ready then return end end
            if attempt<3 then task.wait(attempt) end
        end
    end)
    if not options.Game then
        scope:Spawn(function()
            local ok,info=pcall(function() return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId) end)
            if scope.Alive and ok and type(info)=="table" then g["ชื่อเกม"].Text=val(info.Name) end
        end)
    end
    return tab
end

-- ============================================================
-- SCRIPTCENTER | SETTINGS (editable extension)
-- ============================================================
-- ============================================================
-- ส่วนที่ 4 : หน้าตั้งค่า Settings
-- ============================================================
function SC.ExtensionAPI.Window:CreateSettings(options)
    -- Owner-only optional integration (Adapter, Storage, OnLanguage).
    options=SC.ExtensionAPI.Options(Module.SettingsOptions)
    if self:FindTab("Settings") then return self:FindTab("Settings") end
    local tab=self:CreateTab({Name="Settings",Icon="settings"})
    local ctx=self:GetExtensionContext(tab)
    local scope=ctx.Scope
    local http=game:GetService("HttpService")
    local root="ScriptCenter/Config/"..tostring(game.GameId)
    local namespace=options.ConfigNamespace
    local gameRoot=root
    if type(namespace)=="string" and #namespace<=64 and namespace:match("^[%w_-]+$") then
        root=root.."/"..namespace
    end
    local marker=root.."/AutoLoad.json"
    local adapter=type(options.Adapter)=="table" and table.clone(options.Adapter) or {}
    local storage=type(options.Storage)=="table" and options.Storage or nil
    local env=getfenv and getfenv(0) or {}
    local shared=env
    if type(env.getgenv)=="function" then
        local ok,value=pcall(env.getgenv)
        if ok and type(value)=="table" then shared=value end
    end
    local unavailable={}
    if not storage then
        local read,write,list,remove,exists,mkdir=env.readfile,env.writefile,env.listfiles,env.delfile,env.isfolder,env.makefolder
        if type(read)=="function" and type(write)=="function" and type(list)=="function" and type(remove)=="function" and type(exists)=="function" and type(mkdir)=="function" then
            storage={Read=read,Write=write,List=list,Delete=remove,MakeFolder=function(path) if not exists(path) then mkdir(path) end end}
        end
    end
    local supported=false
    if storage then
        supported=pcall(function()
            for _,path in ipairs({"ScriptCenter","ScriptCenter/Config",gameRoot,root}) do storage.MakeFolder(path) end
            assert(type(storage.List(root))=="table")
        end)
    end
    local controls,apply,translations={},{},{}
    local language="ไทย"
    local busy=false
    local activeName=nil
    local autoName=nil
    local pendingFlags=nil
    local function message(value)
        self:Notify({Title="ScriptCenter",Content=tostring(value),Duration=4})
    end
    local function translate(element,th,en)
        table.insert(translations,{Element=element,TH=th,EN=en})
        return element
    end
    local function group(th,en)
        return translate(tab:CreateCard({Name=th}),th,en)
    end
    local function setLanguage(value)
        language=value
        for _,item in ipairs(translations) do item.Element:SetText(value=="English" and item.EN or item.TH) end
        ctx.Title.Text=value=="English" and "Settings" or "ตั้งค่า"
        if self.SetHomeLanguage then self:SetHomeLanguage(value) end
        for _,item in ipairs(translations) do
            if item.ButtonTH and item.Element.SetButtonText then item.Element:SetButtonText(value=="English" and item.ButtonEN or item.ButtonTH) end
        end
        if type(options.OnLanguage)=="function" then pcall(options.OnLanguage,value) end
        return true
    end
    local function action(name,callback)
        return function(value)
            local ok,result=pcall(callback,value)
            if not ok or result==false then
                message(name..": ไม่รองรับ / unavailable")
                return false
            end
            return true
        end
    end
    local function add(parent,kind,key,th,en,opts,callback)
        opts.Name=th; opts.Flag="SC.Settings."..key
        if callback then
            apply[key]=action(th,callback)
            opts.Callback=function(value)
                if busy then return false end
                if not apply[key](value) then return false end
                controls[key].LastApplied=value
                return true
            end
        end
        local e=parent[kind](parent,opts)
        controls[key]={Element=e,LastApplied=e:GetValue(),Default=e:GetValue()}
        translate(e,th,en)
        return e
    end
    local function adapterControl(parent,kind,key,th,en,opts,fn)
        local available=type(fn)=="function"
        local e=add(parent,kind,key,th,en,opts,available and fn or function() return false end)
        if not available then unavailable[key]=true; e:SetDisabled(true); e:SetDescription("ไม่รองรับ / unavailable") end
        return e
    end
    -- ============================================================
    -- ภาษา UI
    -- ============================================================
    local lang=group("ภาษา","Language")
    add(lang,"CreateDropdown","Language","ภาษา UI","UI language",{Options={"ไทย","English"},Default="ไทย"},setLanguage)
    -- ============================================================
    -- ประสิทธิภาพเกมและโหมดแสดงผล
    -- ============================================================
    local perf=group("ประสิทธิภาพเกม","Game performance")
    local modes={"ปกติ","ลื่น","จอดำเห็น UI","จอดำหมด"}
    local displayMode=modes[1]
    local player=game:GetService("Players").LocalPlayer
    local playerGui=player and player:FindFirstChildOfClass("PlayerGui")
    local scriptGui=ctx.Page:FindFirstAncestorWhichIsA("ScreenGui")
    local lighting=game:GetService("Lighting")
    local rendering=adapter.SetRendering
    if type(rendering)~="function" then
        rendering=function(enabled) game:GetService("RunService"):Set3dRenderingEnabled(enabled); return true end
    end
    local overlay, guiConnection, effectConnection, guiRemoved, effectRemoved
    local hidden, effects={},{}
    local originalQuality, originalShadows, graphicsSettings
    local renderDisabled=false
    local function isBlack(mode) return mode==modes[3] or mode==modes[4] end
    local function restoreGui()
        if guiConnection then guiConnection:Disconnect(); guiConnection=nil end
        if guiRemoved then guiRemoved:Disconnect(); guiRemoved=nil end
        for gui,enabled in pairs(hidden) do
            pcall(function() gui.Enabled=enabled end)
        end
        table.clear(hidden)
    end
    local function hideGui(gui)
        if not gui:IsA("ScreenGui") or gui==scriptGui or gui==overlay or gui.Name=="SCUI_Signature" then return end
        if hidden[gui]~=nil then return end
        local ok,value=pcall(function() return gui.Enabled end)
        if ok then
            hidden[gui]=value
            pcall(function() gui.Enabled=false end)
        end
    end
    local function hideGameGui()
        if not playerGui then return false end
        guiConnection=playerGui.ChildAdded:Connect(hideGui)
        guiRemoved=playerGui.ChildRemoved:Connect(function(gui)
            local enabled=hidden[gui]
            if enabled~=nil then hidden[gui]=nil; pcall(function() gui.Enabled=enabled end) end
        end)
        for _,gui in ipairs(playerGui:GetChildren()) do hideGui(gui) end
        return true
    end
    local function restoreGraphics()
        if effectConnection then effectConnection:Disconnect(); effectConnection=nil end
        if effectRemoved then effectRemoved:Disconnect(); effectRemoved=nil end
        for effect,enabled in pairs(effects) do pcall(function() effect.Enabled=enabled end) end
        table.clear(effects)
        if originalShadows~=nil then pcall(function() lighting.GlobalShadows=originalShadows end); originalShadows=nil end
        if graphicsSettings and originalQuality~=nil then pcall(function() graphicsSettings.SavedQualityLevel=originalQuality end) end
        graphicsSettings=nil; originalQuality=nil
    end
    local function reduceEffect(effect)
        if not effect:IsA("PostEffect") or effects[effect]~=nil then return end
        local ok,enabled=pcall(function() return effect.Enabled end)
        if ok then effects[effect]=enabled; pcall(function() effect.Enabled=false end) end
    end
    local function lowGraphics()
        local ok=pcall(function()
            graphicsSettings=UserSettings():GetService("UserGameSettings")
            originalQuality=graphicsSettings.SavedQualityLevel
            graphicsSettings.SavedQualityLevel=Enum.SavedQualitySetting.QualityLevel1
        end)
        if not ok then restoreGraphics(); return false end
        pcall(function() originalShadows=lighting.GlobalShadows; lighting.GlobalShadows=false end)
        effectConnection=lighting.ChildAdded:Connect(reduceEffect)
        effectRemoved=lighting.ChildRemoved:Connect(function(effect)
            local enabled=effects[effect]
            if enabled~=nil then effects[effect]=nil; pcall(function() effect.Enabled=enabled end) end
        end)
        for _,effect in ipairs(lighting:GetChildren()) do reduceEffect(effect) end
        return true
    end
    local function ensureOverlay()
        if overlay and overlay.Parent then return true end
        if not playerGui then return false end
        local ok=pcall(function()
            overlay=Instance.new("ScreenGui")
            overlay.Name="SC_GameBackground"
            overlay.ResetOnSpawn=false
            overlay.IgnoreGuiInset=true
            overlay.DisplayOrder=-2147483648
            overlay.Enabled=false
            local frame=Instance.new("Frame")
            frame.Size=UDim2.fromScale(1,1)
            frame.BackgroundColor3=Color3.new(0,0,0)
            frame.BorderSizePixel=0
            frame.Active=false
            frame.Parent=overlay
            overlay.Parent=playerGui
        end)
        if not ok and overlay then overlay:Destroy(); overlay=nil end
        return ok
    end
    local function setRender(enabled)
        local ok,result=pcall(rendering,enabled)
        if not ok or result==false then return false end
        renderDisabled=not enabled
        return true
    end
    local function resetDisplay()
        local restored=not renderDisabled or setRender(true)
        restoreGui()
        restoreGraphics()
        if overlay then overlay.Enabled=false end
        return restored
    end
    local function activateMode(mode)
        if mode==modes[1] then return true end
        if mode==modes[2] then return lowGraphics() end
        if not isBlack(mode) or not ensureOverlay() then return false end
        if not setRender(false) then return false end
        overlay.Enabled=true
        if mode==modes[4] and not hideGameGui() then return false end
        return true
    end
    local function setDisplay(mode)
        if not table.find(modes,mode) then return false end
        if mode==displayMode then return true end
        local previous=displayMode
        if not resetDisplay() then return false end
        local ok,result=pcall(activateMode,mode)
        if ok and result==true then displayMode=mode; return true end
        if resetDisplay() then
            displayMode=modes[1]
            local restored,value=pcall(activateMode,previous)
            if restored and value==true then displayMode=previous else resetDisplay() end
        end
        return false
    end
    add(perf,"CreateDropdown","DisplayMode","การแสดงผล","Display mode",{Options=modes,Default=modes[1]},setDisplay)
    scope:Add(function()
        if renderDisabled then pcall(rendering,true) end
        restoreGui(); restoreGraphics()
        if overlay then pcall(function() overlay:Destroy() end); overlay=nil end
    end)
    local cap=adapter.SetFPSCap
    local originalCap
    if type(env.getfpscap)=="function" then local ok,v=pcall(env.getfpscap); if ok and type(v)=="number" then originalCap=v end end
    if type(env.setfpscap)=="function" and originalCap~=nil and type(cap)~="function" then
        scope:Add(function() pcall(env.setfpscap,originalCap) end)
    end
    if type(cap)~="function" and type(env.setfpscap)=="function" then
        cap=function(v) if v=="Auto" then env.setfpscap(0) else env.setfpscap(tonumber(v)) end; return true end
    end
    adapterControl(perf,"CreateDropdown","FPS","จำกัด FPS","FPS limit",{Options={"Auto","15","30","45","60","120"},Default="Auto"},cap)
    -- ============================================================
    -- การแสดงผล UI
    -- ============================================================
    local ui=group("การแสดงผล UI","UI appearance")
    local initialSize=self:GetSize()
    if not table.find({"Auto","Large","Medium","Small","Compact"},initialSize) then initialSize="Auto" end
    add(ui,"CreateDropdown","Size","ขนาด UI","UI size",{Options={"Auto","Large","Medium","Small","Compact"},Default=initialSize},function(v) return self:SetSize(v) end)
    add(ui,"CreateSlider","Opacity","ความทึบ UI (%)","UI opacity (%)",{Min=40,Max=100,Step=5,Default=100},function(v) return self:SetOpacity(v) end)
    add(ui,"CreateDropdown","Capsule","รูปแบบแคปซูล","Capsule style",{Options={"Logo only","Full"},Default=self._capsuleMode=="Logo only" and "Logo only" or "Full"},function(v) return self:SetCapsuleMode(v) end)
    -- ============================================================
    -- ระบบจัดเก็บ Config และ AutoLoad
    -- ============================================================
    local cfg=group("จัดการการตั้งค่า","Configuration")
    local automation=group("การทำงานอัตโนมัติ","Automation")
    local input=translate(cfg:CreateInput({Name="ชื่อการตั้งค่า",Placeholder="Farm",MaxLength=80}),"ชื่อการตั้งค่า","Configuration name")
    local selectFile
    local function validName(name)
        local stem=(type(name)=="string" and name:lower():match("^([^%.]+)")) or ""
        if stem=="con" or stem=="nul" or stem=="prn" or stem=="aux" or stem:match("^com[1-9]$") or stem:match("^lpt[1-9]$") then return false end
        return type(name)=="string" and name~="—" and #name>0 and #name<=80 and name==name:match("^%s*(.-)%s*$") and not name:find('[\\/:*?"<>|%c]') and not name:find('%.%.',1) and name:sub(-1)~="." and name:lower()~="autoload" and name:lower()~="con" and name:lower()~="nul" and name:lower()~="prn" and name:lower()~="aux" and not name:lower():match("^[cl][op][mt][1-9]$")
    end
    local function path(name) assert(validName(name),"Invalid config name"); return root.."/"..name..".json" end
    local function names()
        local result={"—"}
        if supported then
            local ok,files=pcall(storage.List,root)
            if ok and type(files)=="table" then
                local seen={}
                for _,file in ipairs(files) do
                    if #result>=501 then break end
                    if type(file)=="string" then
                        local base=file:match("([^/\\]+)%.json$")
                        if validName(base) and not seen[base:lower()] then seen[base:lower()]=true; table.insert(result,base) end
                    end
                end
            end
        end
        table.sort(result,function(a,b) if a=="—" then return b~="—" elseif b=="—" then return false else return a:lower()<b:lower() end end)
        return result
    end
    local function snapshot()
        local values={}
        for key,item in pairs(controls) do if key~="AutoLoad" then values[key]=item.Element:GetValue() end end
        local flags=self:GetConfigValues()
        for key,value in pairs(pendingFlags or {}) do if flags[key]==nil then flags[key]=value end end
        for key in pairs(flags) do
            if type(key)=="string" and key:lower():gsub("[^%w]","")=="scriptkey" then flags[key]=nil end
        end
        return {Schema=1,Settings=values,Flags=flags}
    end
    local function writeJson(file,data)
        if not supported then return false end
        local ok=pcall(function()
            local encoded=http:JSONEncode(data)
            assert(#encoded<=1048576,"Config too large")
            local hadOld,old=pcall(storage.Read,file)
            if hadOld and type(old)=="string" then
                local backed=storage.Write(file..".bak",old)
                assert(backed~=false,"Backup failed")
            end
            local wrote,err=pcall(function()
                assert(storage.Write(file,encoded)~=false,"Write failed")
                assert(storage.Read(file)==encoded,"Verification failed")
            end)
            if not wrote then
                if hadOld and type(old)=="string" then pcall(storage.Write,file,old) end
                error(err)
            end
            pcall(storage.Delete,file..".bak")
        end)
        return ok
    end
    local function readJson(file)
        if not supported then return nil end
        local ok,data=pcall(function() local raw=storage.Read(file); assert(type(raw)=="string" and #raw<=1048576,"Invalid config size"); return http:JSONDecode(raw) end)
        if ok and type(data)=="table" then return data end
        local recovered,backup=pcall(function() local raw=storage.Read(file..".bak"); assert(type(raw)=="string" and #raw<=1048576); return http:JSONDecode(raw) end)
        return recovered and type(backup)=="table" and backup or nil
    end
    local function setAuto(name)
        if not supported then return false end
        if name and not validName(name) then return false end
        if not writeJson(marker,{Name=name or ""}) then return false end
        autoName=name
        return true
    end
    local function loadConfig(name)
        if busy then message("กำลังโหลดการตั้งค่า"); return false end
        for _,item in pairs(controls) do
            if item.Element._callbackRunning or item.Element._restoring then message("กรุณารอการตั้งค่าปัจจุบัน"); return false end
        end
        local data=readJson(path(name))
        if not data or data.Schema~=1 or type(data.Settings)~="table" then message("ไฟล์เสียหรืออ่านไม่ได้"); return false end
        busy=true
        local failed={}
        local completed,loadError=pcall(function()
        local order={"Language","Size","Opacity","Capsule","FPS","DisplayMode","AutoRun","Rejoin","AFK"}
        local extras={}
        for key in pairs(controls) do if key~="AutoLoad" and not table.find(order,key) then table.insert(extras,key) end end
        table.sort(extras)
        for _,key in ipairs(extras) do table.insert(order,key) end
        for _,key in ipairs(order) do
            local value=data.Settings[key]
            if key=="DisplayMode" and value==nil then
                if data.Settings.HideGame==true then
                    value=(data.Settings.HideMode=="ปิดเกมและ UI" or data.Settings.HideMode=="Game and UI") and modes[4] or modes[3]
                elseif data.Settings.Graphics=="Low" then value=modes[2]
                else value=modes[1] end
            end
            local item=controls[key]
            if item and value==nil then value=item.Default end
            if item and value~=nil and key~="AutoLoad" and not unavailable[key] then
                local old=item.Element:GetValue()
                local ok=item.Element:SetValue(value,true)
                if ok then
                    local normalized=item.Element:GetValue()
                    if not apply[key] or apply[key](normalized) then item.LastApplied=normalized else item.Element:SetValue(old,true); table.insert(failed,key) end
                else table.insert(failed,key) end
            end
        end
        end)
        busy=false
        if not completed then message("โหลดไม่สำเร็จ: "..tostring(loadError)); return false end
        pendingFlags=type(data.Flags)=="table" and data.Flags or nil
        activeName=name
        if controls.AutoLoad then controls.AutoLoad.Element:SetValue(autoName==name,true) end
        self:ApplySavedConfig()
        if #failed>0 then message("โหลดบางส่วนไม่สำเร็จ: "..table.concat(failed,", ")); return false end
        return true
    end
    -- Call again after creating script controls to restore flags that were not registered yet.
    function self:ApplySavedConfig()
        if not self:IsAlive() or not pendingFlags then return false end
        for flag,value in pairs(pendingFlags) do
            if type(flag)=="string" and flag:sub(1,1)~="@" and flag:sub(1,12)~="SC.Settings." then
                local restored
                if self.RestoreValue then restored=self:RestoreValue(flag,value) else restored=self:SetValue(flag,value,false) end
                if restored then pendingFlags[flag]=nil end
            else pendingFlags[flag]=nil end
        end
        if next(pendingFlags) then return false,"Some flags are pending or failed" end
        pendingFlags=nil
        return true
    end
    local createButton=translate(cfg:CreateButton({Name="สร้างการตั้งค่า",ButtonText="+ Create",Callback=function()
        local name=input:GetValue():match("^%s*(.-)%s*$")
        if not validName(name) then message("ชื่อไฟล์ไม่ถูกต้อง"); return end
        local existingNames=names()
        if #existingNames>=501 then message("จำนวนไฟล์ถึงขีดจำกัด"); return end
        for _,existing in ipairs(existingNames) do if existing:lower()==name:lower() then message("ชื่อซ้ำ"); return end end
        if not writeJson(path(name),snapshot()) then message("สร้างไฟล์ไม่สำเร็จ"); return end
        activeName=name; selectFile:Refresh(names(),false); selectFile:SetValue(name,true); input:SetValue("",true)
        if controls.AutoLoad then controls.AutoLoad.Element:SetValue(autoName==name,true) end
        message("สร้างการตั้งค่าแล้ว")
    end}),"สร้างการตั้งค่า","Create configuration")
    selectFile=translate(cfg:CreateDropdown({Name="เลือกการตั้งค่า",Options=names(),Default="—",Callback=function(name)
        if name=="—" then activeName=nil; pendingFlags=nil; controls.AutoLoad.Element:SetValue(false,true); return end
        if not loadConfig(name) then selectFile:SetValue(activeName or "—",true) end
    end}),"เลือกการตั้งค่า","Select configuration")
    local saveButton=translate(cfg:CreateButton({Name="บันทึกการตั้งค่า",ButtonText="Save",Callback=function()
        if not activeName then message("เลือกการตั้งค่าก่อน"); return end
        message(writeJson(path(activeName),snapshot()) and "บันทึกแล้ว" or "บันทึกไม่สำเร็จ")
    end}),"บันทึกการตั้งค่า","Save configuration")
    local deleteButton=translate(cfg:CreateButton({Name="ลบการตั้งค่า",ButtonText="Delete",Callback=function()
        local name=activeName
        if not name then message("เลือกการตั้งค่าก่อน"); return end
        self:Confirm({Title="ลบการตั้งค่า?",Content=name,ConfirmText="ลบ",CancelText="ยกเลิก",Callback=function()
            if activeName~=name then return end
            if autoName==name and not setAuto(nil) then message("ยกเลิก AutoLoad ไม่สำเร็จ"); return end
            local removed,result=pcall(storage.Delete,path(name))
            if not removed or result==false then message("ลบไม่สำเร็จ"); return end
            pcall(storage.Delete,path(name)..".bak")
            activeName=nil; pendingFlags=nil; selectFile:Refresh(names(),false); selectFile:SetValue("—",true); controls.AutoLoad.Element:SetValue(false,true); message("ลบแล้ว")
        end})
    end}),"ลบการตั้งค่า","Delete configuration")
    for _,item in ipairs(translations) do
        if item.Element==createButton then item.ButtonTH,item.ButtonEN="+ สร้าง","+ Create"
        elseif item.Element==saveButton then item.ButtonTH,item.ButtonEN="บันทึก","Save"
        elseif item.Element==deleteButton then item.ButtonTH,item.ButtonEN="ลบ","Delete" end
    end
    if self.ArrangeConfigRow then
        self:ArrangeConfigRow(cfg,{input,createButton},{.68,.32},{false,true})
        self:ArrangeConfigRow(cfg,{saveButton,deleteButton},{.5,.5},{true,true})
    end
    local auto=add(automation,"CreateToggle","AutoLoad","ใช้การตั้งค่านี้อัตโนมัติ","Auto-load selected configuration",{Default=false},function(v)
        if not activeName then return false end
        return setAuto(v and activeName or nil)
    end)
    if not supported then
        for _,e in ipairs({input,createButton,selectFile,saveButton,deleteButton,auto}) do e:SetDisabled(true) end
        cfg:SetDescription("พื้นที่จัดเก็บไม่รองรับ / Storage unavailable")
    end
    local player=game:GetService("Players").LocalPlayer
    -- ============================================================
    -- ระบบเชื่อมต่อใหม่และการทำงานอัตโนมัติ
    -- ============================================================
    local teleport=game:GetService("TeleportService")
    local reconnectScope,afkScope
    local function stop(child)
        if child then child:Destroy() end
    end
    local function getOverlay()
        local ok,overlay=pcall(function()
            local gui=game:GetService("CoreGui"):FindFirstChild("RobloxPromptGui")
            return gui and gui:FindFirstChild("promptOverlay")
        end)
        return ok and overlay or nil
    end
    if not adapter.SetAutoRejoin and player and getOverlay() then
        adapter.SetAutoRejoin=function(enabled)
            if not enabled then stop(reconnectScope); reconnectScope=nil; return true end
            if reconnectScope and reconnectScope.Alive then return true end
            local overlay=getOverlay()
            if not overlay then return false end
            local child=scope:Child("Rejoin")
            reconnectScope=child
            local prompt, attempts, waiting, inFlight = nil, 0, false, false
            local generation=0
            local delays={3,6,12,24,45,60}
            local transient={ [266]=true,[277]=true,[279]=true }
            local function retryable(node)
                if not node or node.Parent~=overlay or node.Name~="ErrorPrompt" then return false end
                for _,item in ipairs(node:GetDescendants()) do
                    if item:IsA("TextLabel") or item:IsA("TextButton") then
                        local code=tonumber(item.Text:match("[Ee]rror%s*[Cc]ode%s*:%s*(%d+)") or item.Text:match("รหัสข้อผิดพลาด%s*:%s*(%d+)"))
                        if code then return transient[code]==true end
                    end
                end
                return false
            end
            local retry
            local function failed()
                generation+=1
                inFlight=false; waiting=false
                retry()
            end
            retry=function()
                if not child.Alive or waiting or inFlight or not retryable(prompt) then return end
                if attempts>=#delays then
                    message("Auto Rejoin: ถึงจำนวนครั้งที่กำหนด / retry limit")
                    return
                end
                waiting=true; attempts+=1
                local token=generation
                child:Delay(delays[attempts],function()
                    if not child.Alive or token~=generation then return end
                    waiting=false
                    if not retryable(prompt) then return end
                    inFlight=true
                    local ok=pcall(function() teleport:Teleport(game.PlaceId,player) end)
                    if not child.Alive or token~=generation then return end
                    if not ok then failed(); return end
                    child:Delay(90,function()
                        if not child.Alive or token~=generation or not inFlight then return end
                        generation+=1; inFlight=false; waiting=false; prompt=nil
                        message("Auto Rejoin: หมดเวลารอ / timeout")
                    end)
                end)
            end
            child:Connect(teleport.TeleportInitFailed,function(who,result)
                if who~=player or not inFlight then return end
                local name=result.Name
                if name=="Failure" or name=="Flooded" or name=="GameFull" or name=="GameEnded" then failed()
                else generation+=1; inFlight=false; waiting=false; prompt=nil; message("Auto Rejoin: ไม่สามารถเข้าเกม / access unavailable") end
            end)
            child:Connect(player.OnTeleport,function(state)
                if state==Enum.TeleportState.Failed and inFlight then failed() end
            end)
            local function check(node)
                if node.Name~="ErrorPrompt" then return end
                child:Delay(.5,function()
                    if not retryable(node) or prompt==node or inFlight then return end
                    generation+=1; prompt=node; attempts=0; waiting=false
                    retry()
                end)
            end
            child:Connect(overlay.ChildAdded,check)
            for _,node in ipairs(overlay:GetChildren()) do check(node) end
            return true
        end
    end
    local gotVU,virtualUser=pcall(function() return game:GetService("VirtualUser") end)
    if not adapter.SetAFK and gotVU and virtualUser and player then
        adapter.SetAFK=function(enabled)
            if not enabled then stop(afkScope); afkScope=nil; return true end
            if afkScope and afkScope.Alive then return true end
            local child=scope:Child("AFK")
            afkScope=child
            child:Connect(player.Idled,function()
                local ok=pcall(function()
                    virtualUser:CaptureController()
                    virtualUser:ClickButton2(Vector2.new(0,0))
                end)
                if not ok then
                    stop(child); afkScope=nil
                    if controls.AFK then controls.AFK.Element:SetValue(false,true); controls.AFK.LastApplied=false end
                    message("Anti-AFK: ไม่รองรับ / unavailable")
                end
            end)
            return true
        end
    end
    adapterControl(automation,"CreateToggle","Rejoin","เข้าเซิร์ฟเวอร์ใหม่อัตโนมัติ","Auto rejoin",{Default=false},adapter.SetAutoRejoin)
    local autoRun=add(automation,"CreateToggle","AutoRun","รันสคริปต์ใหม่อัตโนมัติ","Auto run",{Default=false},function(enabled)
        local fn=adapter.SetAutoRun
        if type(fn)~="function" then
            if not enabled then return true end
            message("Auto Run: แอปยังไม่ได้เชื่อม Adapter / app adapter required")
            return false
        end
        return fn(enabled)==true
    end)
    autoRun:SetDescription("ต้องรองรับจากแอป / requires app support")
    -- ============================================================
    -- ระบบ AFK และคืนค่าก่อนปิด UI
    -- ============================================================
    local afk=group("AFK","AFK")
    adapterControl(afk,"CreateToggle","AFK","Anti-AFK","Anti-AFK",{Default=type(adapter.SetAFK)=="function"},adapter.SetAFK)
    for _,key in ipairs({"Rejoin","AutoRun","AFK"}) do
        local fn=({Rejoin=adapter.SetAutoRejoin,AutoRun=adapter.SetAutoRun,AFK=adapter.SetAFK})[key]
        if type(fn)=="function" then scope:Add(function() pcall(fn,false) end) end
    end
    if type(adapter.SetAFK)=="function" then
        local item=controls.AFK
        if not apply.AFK(true) then item.Element:SetValue(false,true); item.LastApplied=false end
    end
    if supported then
        local mark=readJson(marker)
        if mark and validName(mark.Name) and table.find(names(),mark.Name) then
            autoName=mark.Name
            if loadConfig(autoName) then selectFile:SetValue(autoName,true); auto:SetValue(true,true)
            else autoName=nil; auto:SetValue(false,true); selectFile:SetValue(activeName or "—",true) end
        end
    end
    setLanguage(language)
    self:ArrangeExtensionCards(tab,{lang,perf,ui,cfg,automation,afk})
    return tab
end


end
return Module
