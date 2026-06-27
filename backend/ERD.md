# Sơ đồ quan hệ dữ liệu (ERD) - Saigon Dance University

```
┌──────────────┐        ┌──────────────────┐        ┌─────────────────┐
│   FACULTY    │        │    CATEGORY      │        │   DEPARTMENT    │
│──────────────│        │──────────────────│        │─────────────────│
│ id (PK)      │──1──<──│ id (PK)          │──1──<──│ id (PK)         │
│ name         │        │ faculty_id (FK)  │        │ category_id(FK) │
│ description  │        │ name             │        │ name            │
│ image_url    │        │ description      │        │ description     │
│ created_at   │        │ intro_content    │        │ created_at      │
└──────────────┘        │ criteria_content │        └─────────────────┘
       │                │ image_url        │
       │                │ created_at       │        ┌─────────────────┐
       │                └──────────────────┘        │    TEACHER      │
       │                        │                   │─────────────────│
       │                   1──<─┼──────────────────>│ id (PK)         │
       │                        │                   │ category_id(FK) │
       │                        │                   │ name            │
       │                        │                   │ title           │
       │                   1──<─┘                   │ email           │
       │                        │                   │ avatar_url      │
       │                        │                   │ created_at      │
       │                        ▼                   └─────────────────┘
       │                ┌─────────────────┐
       │                │     COURSE      │
       │                │─────────────────│
       │                │ id (PK)         │
       │                │ category_id(FK) │
       │                │ code (UNIQUE)   │
       │                │ name            │
       │                │ credits         │
       │                │ created_at      │
       │                └────────┬────────┘
       │                         │
       │                    1──<─┘
       │                         │
       │                         ▼
       │                ┌──────────────────────┐
       │                │    SCHEDULE_ITEM     │
       │                │──────────────────────│
       │                │ id (PK)              │
       │                │ course_id (FK)       │
       │                │ student_id (FK)  ────┼──┐
       │                │ lesson               │  │
       │                │ scheduled_date       │  │
       │                │ start_time           │  │
       │                │ end_time             │  │
       │                │ room                 │  │
       │                │ created_at           │  │
       │                └──────────────────────┘  │
       │                                          │
       1──<──────────────────────────────────────>│
       │                ┌──────────────────┐      │
       │                │     STUDENT      │<─────┘
       │                │──────────────────│
       └───────────────>│ id (PK)          │
                        │ faculty_id (FK)  │
                        │ student_code     │
                        │ full_name        │
                        │ email            │
                        │ phone            │
                        │ dob              │
                        │ address          │
                        │ avatar_url       │
                        │ zalo_id          │
                        │ created_at       │
                        └────────┬─────────┘
                                 │
                            1──<─┘
                                 │
                                 ▼
┌──────────────────┐    ┌──────────────────────────┐    ┌──────────────────┐
│    PROVINCE      │    │  SCHOLARSHIP_APPLICATION  │    │   HIGH_SCHOOL    │
│──────────────────│    │──────────────────────────│    │──────────────────│
│ id (PK)          │──1─│ id (PK)                   │    │ id (PK)          │
│ name (UNIQUE)    │    │ student_id (FK)           │    │ province_id (FK) │
└──────────────────┘    │ full_name                 │──1─│ name             │
         │              │ dob                       │    └──────────────────┘
    1──<─┘              │ cccd                      │
         │              │ email                     │
         └─────────────>│ province_id (FK)          │
                        │ high_school_id (FK)       │
                        │ contact_address           │
                        │ status                    │
                        │ submitted_at              │
                        └──────────────┬────────────┘
                                       │
                                  1──<─┘
                                       │
                                       ▼
                        ┌─────────────────────────┐
                        │    APPLICATION_MAJOR     │
                        │─────────────────────────│
                        │ id (PK)                 │
                        │ application_id (FK)     │──────> SCHOLARSHIP_APPLICATION
                        │ category_id (FK)        │──────> CATEGORY
                        │ priority                │
                        │ UNIQUE(application_id,  │
                        │        priority)        │
                        └─────────────────────────┘

┌──────────────────┐    ┌──────────────────┐
│    NEWS_ITEM     │    │   VIDEO_ITEM     │
│──────────────────│    │──────────────────│
│ id (PK)          │    │ id (PK)          │
│ title            │    │ title            │
│ description      │    │ thumbnail_url    │
│ content          │    │ video_url        │
│ image_url        │    │ views            │
│ published_at     │    │ published_at     │
│ created_at       │    │ created_at       │
└──────────────────┘    └──────────────────┘
```

## Bảng tóm tắt quan hệ

| Bảng cha         | Quan hệ | Bảng con                  | Khóa ngoại               |
|------------------|---------|---------------------------|--------------------------|
| faculty          | 1 → N   | category                  | category.faculty_id      |
| faculty          | 1 → N   | student                   | student.faculty_id       |
| category         | 1 → N   | department                | department.category_id   |
| category         | 1 → N   | teacher                   | teacher.category_id      |
| category         | 1 → N   | course                    | course.category_id       |
| category         | N ← M   | scholarship_application   | qua application_major    |
| course           | 1 → N   | schedule_item             | schedule_item.course_id  |
| student          | 1 → N   | schedule_item             | schedule_item.student_id |
| student          | 1 → N   | scholarship_application   | application.student_id   |
| province         | 1 → N   | high_school               | high_school.province_id  |
| province         | 1 → N   | scholarship_application   | application.province_id  |
| high_school      | 1 → N   | scholarship_application   | application.high_school_id|
| scholarship_app  | 1 → N   | application_major         | application_major.app_id |

## API Endpoints

| Method | Endpoint                              | Mô tả                                  |
|--------|---------------------------------------|----------------------------------------|
| GET    | /api/categories                       | Danh sách ngành + khoa                 |
| GET    | /api/categories/:id                   | Chi tiết ngành (intro, giảng viên...)  |
| GET    | /api/schedule?studentId=&date=        | Lịch học sinh viên                     |
| GET    | /api/profile?studentId=               | Thông tin sinh viên                    |
| GET    | /api/news?limit=&offset=              | Danh sách tin tức                      |
| GET    | /api/news/:id                         | Chi tiết tin tức                       |
| GET    | /api/videos?limit=                    | Danh sách video                        |
| GET    | /api/scholarship/provinces            | Danh sách tỉnh/thành                   |
| GET    | /api/scholarship/high-schools?provinceId= | Danh sách trường THPT theo tỉnh   |
| GET    | /api/scholarship/majors               | Danh sách ngành xét tuyển             |
| POST   | /api/scholarship/apply                | Nộp đơn xét tuyển / học bổng         |
| GET    | /api/scholarship/applications         | Xem tất cả đơn (admin)               |
