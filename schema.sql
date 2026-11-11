-- ============================================================
-- Cloudflare D1 Database Schema & Seed Data
-- Portfolio: นายธนากร อิ่มเพ็ง (Mr. Thanakorn Impheng)
-- SPU ICT Year 2 Student
-- ============================================================

-- 1. Profiles Table
CREATE TABLE IF NOT EXISTS profiles (
  id TEXT PRIMARY KEY DEFAULT 'primary',
  name_th TEXT NOT NULL,
  name_en TEXT NOT NULL,
  title_th TEXT NOT NULL,
  title_en TEXT NOT NULL,
  university_th TEXT NOT NULL,
  university_en TEXT NOT NULL,
  faculty_th TEXT NOT NULL,
  faculty_en TEXT NOT NULL,
  gpax TEXT NOT NULL,
  phone TEXT NOT NULL,
  email TEXT NOT NULL,
  location_th TEXT,
  location_en TEXT,
  bio_th TEXT,
  bio_en TEXT,
  avatar_url TEXT,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Educations Table
CREATE TABLE IF NOT EXISTS educations (
  id TEXT PRIMARY KEY,
  degree_th TEXT NOT NULL,
  degree_en TEXT NOT NULL,
  major_th TEXT NOT NULL,
  major_en TEXT NOT NULL,
  institution_th TEXT NOT NULL,
  institution_en TEXT NOT NULL,
  period_th TEXT,
  period_en TEXT,
  gpax TEXT,
  highlights TEXT, -- JSON array of courses
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Skills Table
CREATE TABLE IF NOT EXISTS skills (
  id TEXT PRIMARY KEY,
  category TEXT NOT NULL, -- Languages, Frontend, Backend, Tools
  name TEXT NOT NULL,
  proficiency INTEGER DEFAULT 80,
  icon TEXT
);

-- 4. Work Experiences Table
CREATE TABLE IF NOT EXISTS experiences (
  id TEXT PRIMARY KEY,
  role_th TEXT NOT NULL,
  role_en TEXT NOT NULL,
  company_th TEXT NOT NULL,
  company_en TEXT NOT NULL,
  period_th TEXT NOT NULL,
  period_en TEXT NOT NULL,
  description_th TEXT,
  description_en TEXT,
  tags TEXT, -- JSON array of tags
  sort_order INTEGER DEFAULT 0
);

-- 5. Projects Table (Full CRUD)
CREATE TABLE IF NOT EXISTS projects (
  id TEXT PRIMARY KEY,
  title_th TEXT NOT NULL,
  title_en TEXT NOT NULL,
  category TEXT NOT NULL, -- Full-Stack, Frontend, Backend
  desc_th TEXT,
  desc_en TEXT,
  tags TEXT, -- JSON array string
  demo_url TEXT,
  github_url TEXT,
  image_url TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 6. Certifications Table (PDF Attachment CRUD)
CREATE TABLE IF NOT EXISTS certificates (
  id TEXT PRIMARY KEY,
  name_th TEXT NOT NULL,
  name_en TEXT NOT NULL,
  issuer_th TEXT NOT NULL,
  issuer_en TEXT NOT NULL,
  issue_date TEXT,
  credential_id TEXT,
  pdf_url TEXT,
  pdf_name TEXT,
  pdf_size TEXT,
  skills TEXT, -- JSON array string
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- SEED DATA
-- ============================================================

INSERT OR REPLACE INTO profiles (
  id, name_th, name_en, title_th, title_en, university_th, university_en,
  faculty_th, faculty_en, gpax, phone, email, location_th, location_en,
  bio_th, bio_en, avatar_url
) VALUES (
  'primary',
  'นายธนากร อิ่มเพ็ง',
  'Mr. Thanakorn Impheng',
  'Full-Stack Web Developer & นักศึกษา ICT',
  'Full-Stack Web Developer & ICT Student',
  'มหาวิทยาลัยศรีปทุม (บางเขน)',
  'Sripatum University (Bangkhen)',
  'เทคโนโลยีสารสนเทศและการสื่อสาร (ICT) ชั้นปีที่ 2',
  'Information and Communication Technology (ICT), 2nd Year',
  '3.82',
  '084-102-9555',
  'thanakorn.imp@gmail.com',
  'กรุงเทพมหานคร, ประเทศไทย',
  'Bangkok, Thailand',
  'นักศึกษาชั้นปีที่ 2 สาขา ICT มหาวิทยาลัยศรีปทุม มุ่งมั่นพัฒนาตนเองในสายงาน Full-Stack Web Development และ Cloud Solutions พร้อมนำเทคโนโลยีใหม่ๆ มาแก้ไขปัญหาอย่างสร้างสรรค์',
  'A passionate 2nd-year ICT undergraduate at Sripatum University specializing in modern Full-Stack Web Development and Cloud Computing architectures.',
  'assets/images/profile.jpg'
);

INSERT OR REPLACE INTO projects (id, title_th, title_en, category, desc_th, desc_en, tags, demo_url, github_url, image_url)
VALUES 
(
  'proj-1',
  'SPU ICT Student Portal & Activity Hub',
  'SPU ICT Student Portal & Activity Hub',
  'Full-Stack',
  'ระบบจัดการกิจกรรมและลงทะเบียนสำหรับนักศึกษาคณะ ICT มหาวิทยาลัยศรีปทุม รองรับระบบเช็คชื่อด้วย QR Code',
  'Comprehensive student activity registration and attendance management web portal for SPU ICT students with QR Code check-ins.',
  '["React", "Node.js", "Tailwind CSS", "Cloudflare D1", "REST API"]',
  'https://ict.spu.ac.th',
  'https://github.com/thanakorn-spu/spu-activity-portal',
  'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?auto=format&fit=crop&w=800&q=80'
),
(
  'proj-2',
  'ICT Asset & Computer Lab Tracking System',
  'ICT Asset & Computer Lab Tracking System',
  'Backend',
  'ระบบบริหารจัดการและตรวจนับครุภัณฑ์คอมพิวเตอร์ในห้องปฏิบัติการคอมพิวเตอร์ มี API ตรวจสอบสถานะอุปกรณ์',
  'Robust backend system for tracking computer lab inventory, maintenance history, and hardware diagnostic reporting.',
  '["Express.js", "PostgreSQL", "Cloudflare Workers", "JWT Auth", "Docker"]',
  '',
  'https://github.com/thanakorn-spu/lab-asset-api',
  'https://images.unsplash.com/photo-1558494949-ef010cbdcc31?auto=format&fit=crop&w=800&q=80'
),
(
  'proj-3',
  'Smart Campus Cafe & Order Web App',
  'Smart Campus Cafe & Order Web App',
  'Frontend',
  'เว็บแอปพลิเคชันสั่งเครื่องดื่มและขนมในโรงอาหารมหาวิทยาลัย ดีไซน์แบบ Minimalist Modern ใช้งานง่ายบนมือถือ',
  'Fast, sleek mobile-first cafeteria ordering interface with dynamic cart calculation and order status tracking.',
  '["Vue.js 3", "Tailwind CSS", "Pinia", "Vite", "PWA"]',
  'https://smart-cafe.pages.dev',
  'https://github.com/thanakorn-spu/smart-cafe-web',
  'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?auto=format&fit=crop&w=800&q=80'
),
(
  'proj-4',
  'Serverless Task & Kanban Board',
  'Serverless Task & Kanban Board',
  'Full-Stack',
  'กระดานจัดการงานแบบ Kanban พร้อมฟังก์ชัน Drag & Drop ขับเคลื่อนด้วย Cloudflare Pages และ D1 Database',
  'Lightning-fast serverless Kanban board featuring drag-and-drop task workflow, powered by Cloudflare Pages and D1 SQL.',
  '["JavaScript", "Cloudflare Pages", "D1 SQL", "Tailwind CSS", "HTML5 DnD"]',
  'https://kanban-board.pages.dev',
  'https://github.com/thanakorn-spu/cloudflare-kanban',
  'https://images.unsplash.com/photo-1618401471353-b98afee0b2eb?auto=format&fit=crop&w=800&q=80'
);

INSERT OR REPLACE INTO certificates (id, name_th, name_en, issuer_th, issuer_en, issue_date, credential_id, pdf_url, pdf_name, pdf_size, skills)
VALUES
(
  'cert-1',
  'Cloudflare Developer Associate: Serverless & D1',
  'Cloudflare Developer Associate: Serverless & D1',
  'Cloudflare Developer Community & Academy',
  'Cloudflare Developer Community & Academy',
  '2025-09-10',
  'CF-DEV-2025-8841',
  'assets/sample-cert.pdf',
  'cloudflare-cert-2025.pdf',
  '18.4 KB',
  '["Cloudflare Workers", "Pages", "D1 Database", "R2 Storage"]'
),
(
  'cert-2',
  'Modern Full-Stack Web Development Bootcamp',
  'Modern Full-Stack Web Development Bootcamp',
  'คณะเทคโนโลยีสารสนเทศและการสื่อสาร (ICT) มหาวิทยาลัยศรีปทุม',
  'Faculty of ICT, Sripatum University',
  '2025-06-25',
  'SPU-ICT-FSW-2025-042',
  'assets/sample-cert.pdf',
  'spu-fullstack-bootcamp.pdf',
  '24.6 KB',
  '["React", "Express.js", "SQL & Database", "REST APIs"]'
),
(
  'cert-3',
  'Essential Python for Information Technology',
  'Essential Python for Information Technology',
  'สถาบันส่งเสริมการวิจัยและพัฒนาเทคโนโลยีสารสนเทศ',
  'Institute of Information Technology Research',
  '2024-12-18',
  'PY-ICT-2024-9120',
  'assets/sample-cert.pdf',
  'python-cert-2024.pdf',
  '15.2 KB',
  '["Python 3", "Data Structures", "Automation Scripts", "Algorithms"]'
);
