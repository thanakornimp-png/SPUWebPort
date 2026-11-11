# 🚀 คู่มือการ Upload Web ขึ้น Cloudflare & การสร้าง Database & Domain "Thanakorn.imp"

---

## 🌐 1. การตั้งค่าชื่อโดเมน "Thanakorn.imp"

ระบบโดเมนแบ่งออกเป็น 2 รูปแบบตามการใช้งานจริง:

### แบบที่ 1: ใช้งานบนเครื่องของคุณทันที (Localhost: thanakorn.imp)
เนื่องจากนามสกุล `.imp` เป็น TLD เฉพาะบุคคล (ย่อมาจาก Impheng) ที่ ICANN ยังไม่ได้เปิดจดทะเบียนสาธารณะบนอินเทอร์เน็ต เราสามารถทำให้เครื่องของคุณพิมพ์ **`http://thanakorn.imp:8080`** แล้วเข้าเว็บพอร์ตโฟลิโอของคุณได้ทันที!
1. เข้าไปที่โฟลเดอร์ `c:\SPUWebPort`
2. คลิกขวาที่ไฟล์ **[`setup-domain-hosts.bat`](file:///c:/SPUWebPort/setup-domain-hosts.bat)** แล้วเลือก **"Run as administrator" (เรียกใช้ในฐานะผู้ดูแลระบบ)**
3. เปิดเบราว์เซอร์แล้วพิมพ์:  
   👉 **`http://thanakorn.imp:8080`**

### แบบที่ 2: ใช้งานออนไลน์ทั่วโลกผ่าน Cloudflare (Public Domain ฟรี 100%)
เมื่อ Upload ขึ้น Cloudflare Pages คุณจะได้รับโดเมนอย่างเป็นทางการพร้อม HTTPS ฟรีทันที:
- 🔗 **`https://thanakorn-imp.pages.dev`**
- (และหากคุณต้องการใช้โดเมนจริง เช่น `thanakorn.me`, `thanakorn.com` สามารถกดผูก Custom Domain ในหน้า Cloudflare Pages ได้ฟรีตลอดชีพ)

---

## 🗄️ 2. การสร้างฐานข้อมูล (Database)

โปรเจกต์นี้รองรับฐานข้อมูล **2 รูปแบบพร้อมใช้งาน**:

### 1) Local Database (พร้อมใช้งานแล้วในเครื่องตอนนี้)
ไฟล์ **[`database.sqlite`](file:///c:/SPUWebPort/database.sqlite)** ได้ถูกสร้างและใส่ข้อมูลเริ่มต้น (Seed Data) ให้เรียบร้อยแล้ว:
- ตาราง `profiles`: ข้อมูลนายธนากร อิ่มเพ็ง, GPAX: 3.82, เบอร์โทร: 084-102-9555
- ตาราง `projects`: ผลงาน 4 ชิ้น (SPU Student Portal, ICT Asset Tracking, Smart Cafe, Kanban Board)
- ตาราง `certificates`: ใบรับรอง 3 ใบ (Cloudflare Associate, Full-Stack Bootcamp, Python)
- ตาราง `educations`, `skills`, `experiences`

### 2) Cloudflare D1 Database (บนคลาวด์)
สร้างและรันคำสั่ง SQL ผ่านไฟล์ **[`schema.sql`](file:///c:/SPUWebPort/schema.sql)** ได้ 2 วิธี:
- **วิธี CLI**: รัน `deploy-cloudflare.bat` (จะสร้าง Database ชื่อ `spu-portfolio-db` ให้อัตโนมัติ)
- **วิธีผ่านหน้าเว็บ Cloudflare Dashboard**:
  1. ไปที่เมนู **Workers & Pages** > **D1 SQL Database** > คลิก **Create database**
  2. ตั้งชื่อว่า `spu-portfolio-db`
  3. ไปที่แท็บ **Console** แล้วก๊อปปี้โค้ดในไฟล์ [`schema.sql`](file:///c:/SPUWebPort/schema.sql) ไปวางแล้วกด **Execute**

---

## ☁️ 3. วิธี Upload Web ขึ้น Cloudflare Pages

คุณสามารถเลือกได้ 2 วิธีที่สะดวกที่สุด:

### วิธีที่ A: ผ่านหน้าเว็บ Cloudflare Dashboard (ง่ายที่สุด ไม่ต้องลงโปรแกรม)
1. ไปที่ [dash.cloudflare.com](https://dash.cloudflare.com) แล้วล็อกอิน
2. ไปที่เมนูซ้ายมือ: **Workers & Pages** > **Create application** > เลือกแท็บ **Pages**
3. เลือก **Upload assets**
4. ตั้งชื่อ Project Name: **`thanakorn-imp`**
5. ลากโฟลเดอร์ `c:\SPUWebPort` ไปวางในหน้าเว็บ แล้วกด **Deploy site**
6. เว็บไซต์ของคุณจะออนไลน์ทันทีที่: **`https://thanakorn-imp.pages.dev`**

### วิธีที่ B: ผ่านคำสั่งอัตโนมัติ (CLI)
ดับเบิลคลิกไฟล์ **[`deploy-cloudflare.bat`](file:///c:/SPUWebPort/deploy-cloudflare.bat)** ในโฟลเดอร์โปรเจกต์ ระบบจะเข้าสู่ระบบ สร้าง D1 Database และ Deploy ให้โดยอัตโนมัติ
