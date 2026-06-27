-- ============================================================
-- SAIGON DANCE UNIVERSITY - Database Schema
-- ============================================================
--
-- ERD RELATIONSHIPS:
--
--  faculty (1) ──< category (N)
--  category (1) ──< department (N)
--  category (1) ──< teacher (N)
--  category (1) ──< course (N)
--  course (1) ──< schedule_item (N)
--  student (N) >── faculty (1)
--  student (1) ──< schedule_item (N)   [via student_course enrollment]
--  student (1) ──< scholarship_application (N)
--  scholarship_application (1) ──< application_major (N)
--  application_major (N) >── category (1)
--  province (1) ──< high_school (N)
--  news_item (standalone)
--  video_item (standalone)
--
-- ============================================================

-- Khoa (Faculty)
CREATE TABLE IF NOT EXISTS faculty (
    id          SERIAL PRIMARY KEY,
    name        VARCHAR(150) NOT NULL,
    description TEXT,
    image_url   TEXT,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Ngành đào tạo (Category / Major)
CREATE TABLE IF NOT EXISTS category (
    id              SERIAL PRIMARY KEY,
    faculty_id      INT NOT NULL REFERENCES faculty(id) ON DELETE CASCADE,
    name            VARCHAR(150) NOT NULL,
    description     TEXT,
    intro_content   TEXT,
    criteria_content TEXT,
    image_url       TEXT,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Bộ môn (Department – sub-unit inside a category)
CREATE TABLE IF NOT EXISTS department (
    id          SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES category(id) ON DELETE CASCADE,
    name        VARCHAR(150) NOT NULL,
    description TEXT,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Giảng viên (Teacher)
CREATE TABLE IF NOT EXISTS teacher (
    id          SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES category(id) ON DELETE CASCADE,
    name        VARCHAR(150) NOT NULL,
    title       VARCHAR(100),
    email       VARCHAR(150),
    avatar_url  TEXT,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Sinh viên (Student)
CREATE TABLE IF NOT EXISTS student (
    id          SERIAL PRIMARY KEY,
    faculty_id  INT REFERENCES faculty(id) ON DELETE SET NULL,
    student_code VARCHAR(20) NOT NULL UNIQUE,
    full_name   VARCHAR(150) NOT NULL,
    email       VARCHAR(150),
    phone       VARCHAR(20),
    dob         DATE,
    address     TEXT,
    avatar_url  TEXT,
    zalo_id     VARCHAR(100),
    created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Môn học (Course)
CREATE TABLE IF NOT EXISTS course (
    id          SERIAL PRIMARY KEY,
    category_id INT REFERENCES category(id) ON DELETE SET NULL,
    code        VARCHAR(20) NOT NULL UNIQUE,
    name        VARCHAR(200) NOT NULL,
    credits     SMALLINT NOT NULL DEFAULT 3,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Lịch học (Schedule Item)
CREATE TABLE IF NOT EXISTS schedule_item (
    id          SERIAL PRIMARY KEY,
    course_id   INT NOT NULL REFERENCES course(id) ON DELETE CASCADE,
    student_id  INT REFERENCES student(id) ON DELETE SET NULL,
    lesson      VARCHAR(200),
    scheduled_date DATE NOT NULL,
    start_time  TIME NOT NULL,
    end_time    TIME NOT NULL,
    room        VARCHAR(50),
    created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Tin tức (News)
CREATE TABLE IF NOT EXISTS news_item (
    id              SERIAL PRIMARY KEY,
    title           VARCHAR(300) NOT NULL,
    description     TEXT,
    content         TEXT,
    image_url       TEXT,
    published_at    TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Video (Video)
CREATE TABLE IF NOT EXISTS video_item (
    id          SERIAL PRIMARY KEY,
    title       VARCHAR(300),
    thumbnail_url TEXT,
    video_url   TEXT,
    views       INT NOT NULL DEFAULT 0,
    published_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Tỉnh / Thành phố (Province)
CREATE TABLE IF NOT EXISTS province (
    id      SERIAL PRIMARY KEY,
    name    VARCHAR(100) NOT NULL UNIQUE
);

-- Trường THPT (High School)
CREATE TABLE IF NOT EXISTS high_school (
    id          SERIAL PRIMARY KEY,
    province_id INT NOT NULL REFERENCES province(id) ON DELETE CASCADE,
    name        VARCHAR(200) NOT NULL
);

-- Đơn xét tuyển / Học bổng (Scholarship Application)
CREATE TABLE IF NOT EXISTS scholarship_application (
    id              SERIAL PRIMARY KEY,
    student_id      INT REFERENCES student(id) ON DELETE SET NULL,
    full_name       VARCHAR(150) NOT NULL,
    dob             DATE,
    cccd            VARCHAR(20),
    email           VARCHAR(150),
    province_id     INT REFERENCES province(id) ON DELETE SET NULL,
    high_school_id  INT REFERENCES high_school(id) ON DELETE SET NULL,
    contact_address TEXT,
    status          VARCHAR(30) NOT NULL DEFAULT 'pending',  -- pending | approved | rejected
    submitted_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Ngành đăng ký trong đơn (Application ↔ Category)
CREATE TABLE IF NOT EXISTS application_major (
    id              SERIAL PRIMARY KEY,
    application_id  INT NOT NULL REFERENCES scholarship_application(id) ON DELETE CASCADE,
    category_id     INT NOT NULL REFERENCES category(id) ON DELETE CASCADE,
    priority        SMALLINT NOT NULL DEFAULT 1,
    UNIQUE (application_id, priority)
);

-- Indexes for common lookups
CREATE INDEX IF NOT EXISTS idx_category_faculty    ON category(faculty_id);
CREATE INDEX IF NOT EXISTS idx_department_category ON department(category_id);
CREATE INDEX IF NOT EXISTS idx_teacher_category    ON teacher(category_id);
CREATE INDEX IF NOT EXISTS idx_course_category     ON course(category_id);
CREATE INDEX IF NOT EXISTS idx_schedule_course     ON schedule_item(course_id);
CREATE INDEX IF NOT EXISTS idx_schedule_student    ON schedule_item(student_id);
CREATE INDEX IF NOT EXISTS idx_schedule_date       ON schedule_item(scheduled_date);
CREATE INDEX IF NOT EXISTS idx_news_published      ON news_item(published_at DESC);
CREATE INDEX IF NOT EXISTS idx_video_published     ON video_item(published_at DESC);
CREATE INDEX IF NOT EXISTS idx_hs_province         ON high_school(province_id);
CREATE INDEX IF NOT EXISTS idx_app_major_app       ON application_major(application_id);
