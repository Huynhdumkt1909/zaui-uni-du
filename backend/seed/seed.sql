-- ============================================================
-- Seed data cho Saigon Dance University
-- ============================================================

-- Faculty
INSERT INTO faculty (name, description) VALUES
  ('Dược học', 'Khoa Dược học đào tạo dược sĩ, nghiên cứu và sản xuất thuốc'),
  ('Y khoa', 'Khoa Y khoa đào tạo bác sĩ đa khoa'),
  ('Y học dự phòng', 'Đào tạo cán bộ y tế dự phòng, kiểm soát dịch bệnh'),
  ('Điều dưỡng', 'Đào tạo điều dưỡng viên chuyên nghiệp'),
  ('Kỹ thuật xét nghiệm y học', 'Đào tạo kỹ thuật viên xét nghiệm'),
  ('Kỹ thuật phục hồi chức năng', 'Đào tạo kỹ thuật viên phục hồi chức năng'),
  ('Quản lý bệnh viện', 'Đào tạo quản lý hệ thống y tế và bệnh viện'),
  ('Răng Hàm Mặt', 'Đào tạo bác sĩ nha khoa'),
  ('Y học cổ truyền', 'Đào tạo bác sĩ y học cổ truyền'),
  ('Hóa dược', 'Đào tạo chuyên ngành hóa dược')
ON CONFLICT DO NOTHING;

-- Categories (1 category per faculty for simplicity, expandable)
INSERT INTO category (faculty_id, name, description, intro_content, criteria_content) VALUES
  (1, 'Dược học',                 'Ngành đào tạo dược sĩ', 'Ngành Dược học đòi hỏi kiến thức vững vàng về hóa học và sinh học...', 'Xét tuyển theo điểm thi THPT quốc gia tổ hợp B00 (Toán, Hóa, Sinh)'),
  (1, 'Hóa dược',                 'Ngành nghiên cứu hóa học dược phẩm', 'Hóa dược kết hợp hóa học hữu cơ và dược lý học...', 'Xét tuyển theo điểm thi THPT quốc gia tổ hợp A00'),
  (2, 'Y khoa',                   'Ngành đào tạo bác sĩ đa khoa', 'Y khoa là ngành đào tạo bác sĩ toàn diện...', 'Xét tuyển theo tổ hợp B00 với điểm chuẩn cao'),
  (3, 'Y học dự phòng',           'Kiểm soát và phòng chống dịch bệnh', 'Y học dự phòng hướng đến sức khỏe cộng đồng...', 'Xét tuyển theo tổ hợp B00'),
  (4, 'Điều dưỡng',               'Chăm sóc người bệnh', 'Điều dưỡng viên đóng vai trò quan trọng trong chăm sóc...', 'Xét tuyển theo tổ hợp B00'),
  (5, 'Kỹ thuật xét nghiệm y học','Phân tích mẫu bệnh phẩm', 'Ngành KTXN sử dụng các kỹ thuật phân tích hiện đại...', 'Xét tuyển theo tổ hợp B00'),
  (6, 'Kỹ thuật phục hồi chức năng','Phục hồi vận động và chức năng', 'KYPHCN giúp bệnh nhân lấy lại khả năng vận động...', 'Xét tuyển theo tổ hợp B00'),
  (7, 'Quản lý bệnh viện',        'Quản trị hệ thống y tế', 'QLBV kết hợp quản trị và kiến thức y tế...', 'Xét tuyển theo tổ hợp A00 hoặc D01'),
  (8, 'Răng Hàm Mặt',            'Nha khoa tổng quát', 'RHM đào tạo bác sĩ nha khoa toàn diện...', 'Xét tuyển theo tổ hợp B00 điểm chuẩn rất cao'),
  (9, 'Y học cổ truyền',          'Đông y và y học dân tộc', 'YHCT kết hợp y lý cổ truyền và y học hiện đại...', 'Xét tuyển theo tổ hợp B00')
ON CONFLICT DO NOTHING;

-- Departments
INSERT INTO department (category_id, name, description) VALUES
  (1, 'Bộ môn Dược lý',      'Nghiên cứu tác dụng dược lý của thuốc'),
  (1, 'Bộ môn Bào chế',      'Pha chế và sản xuất dạng bào chế'),
  (1, 'Bộ môn Kiểm nghiệm',  'Kiểm tra chất lượng thuốc'),
  (3, 'Nội khoa',             'Bộ môn y nội khoa'),
  (3, 'Ngoại khoa',           'Bộ môn y ngoại khoa'),
  (3, 'Sản phụ khoa',         'Bộ môn sản và phụ khoa')
ON CONFLICT DO NOTHING;

-- Teachers
INSERT INTO teacher (category_id, name, title, email) VALUES
  (1, 'PGS.TS. Nguyễn Văn An',   'Phó Giáo sư, Tiến sĩ', 'nguyenvanan@saigondance.edu.vn'),
  (1, 'TS. Trần Thị Bình',        'Tiến sĩ',               'tranthibibh@saigondance.edu.vn'),
  (3, 'GS.TS. Lê Văn Cường',     'Giáo sư, Tiến sĩ',      'levancuong@saigondance.edu.vn'),
  (3, 'ThS. Phạm Minh Đức',       'Thạc sĩ',               'phamminhduc@saigondance.edu.vn')
ON CONFLICT DO NOTHING;

-- Courses
INSERT INTO course (category_id, code, name, credits) VALUES
  (1, 'DUOC101', 'Dược lý học đại cương',   4),
  (1, 'DUOC102', 'Bào chế học',              3),
  (1, 'DUOC103', 'Kiểm nghiệm thuốc',        3),
  (3, 'YK101',   'Giải phẫu học',            4),
  (3, 'YK102',   'Sinh lý học',              4),
  (3, 'YK103',   'Bệnh học nội khoa',        5),
  (1, 'MATH001', 'Toán cao cấp',             3),
  (1, 'CHEM001', 'Hóa hữu cơ',              3)
ON CONFLICT DO NOTHING;

-- Students
INSERT INTO student (faculty_id, student_code, full_name, email, address) VALUES
  (1, 'MTDH5895', 'Nguyễn Đặng Bình Minh', 'binhminhnd@student.saigondance.edu.vn', 'Nguyễn Văn Linh, Bình Chánh, TP. Hồ Chí Minh'),
  (3, 'MTDH5900', 'Trần Văn Hùng',         'hungtv@student.saigondance.edu.vn',     'Quận 1, TP. Hồ Chí Minh')
ON CONFLICT DO NOTHING;

-- Schedule Items
INSERT INTO schedule_item (course_id, student_id, lesson, scheduled_date, start_time, end_time, room) VALUES
  (7, 1, 'Ánh xạ tuyến tính',    CURRENT_DATE + 1, '09:00', '12:00', 'DH125'),
  (7, 1, 'Tích phân suy rộng',   '2025-07-22',     '09:00', '12:00', 'DH122'),
  (7, 1, 'Giới hạn của dãy số',  '2025-07-25',     '09:00', '12:00', 'DH122'),
  (7, 1, 'Giới hạn của dãy số',  '2025-07-26',     '09:00', '12:00', 'DH122'),
  (1, 1, 'Cơ chế tác dụng thuốc','2025-07-28',     '13:00', '16:00', 'DH201')
ON CONFLICT DO NOTHING;

-- News
INSERT INTO news_item (title, description, content) VALUES
  ('Bộ Giáo dục: 27 điểm khối A00 ngang 25,5 điểm D01',
   '(Dân trí) - Bộ Giáo dục và Đào tạo vừa công bố bách phân vị tổng điểm một số tổ hợp truyền thống...',
   'Nội dung chi tiết bài viết về điểm chuẩn các tổ hợp thi...'),
  ('Học viện Báo chí và Tuyên truyền công bố bảng quy đổi, điểm sàn xét tuyển',
   '(Dân trí) - Học viện Báo chí và Tuyên truyền vừa công bố bảng quy đổi điểm...',
   'Nội dung chi tiết về điểm sàn xét tuyển các ngành...'),
  ('Trường Đại học Dược Sài Gòn tuyển sinh năm 2025',
   'Thông tin tuyển sinh và chỉ tiêu năm học 2025-2026...',
   'Chi tiết thông tin tuyển sinh...')
ON CONFLICT DO NOTHING;

-- Videos
INSERT INTO video_item (title, thumbnail_url, views) VALUES
  ('Giới thiệu ngành Dược học 2025', NULL, 234),
  ('Tour tham quan khuôn viên trường', NULL, 234),
  ('Sinh viên chia sẻ kinh nghiệm học tập', NULL, 234)
ON CONFLICT DO NOTHING;

-- Provinces
INSERT INTO province (name) VALUES
  ('Hà Nội'), ('TP. Hồ Chí Minh'), ('Đà Nẵng'), ('Hải Phòng'), ('Cần Thơ')
ON CONFLICT DO NOTHING;

-- High Schools
INSERT INTO high_school (province_id, name)
SELECT p.id, hs.name
FROM (VALUES
  ('Hà Nội',        'THPT Chu Văn An'),
  ('Hà Nội',        'THPT Trần Phú'),
  ('Hà Nội',        'THPT Kim Liên'),
  ('Hà Nội',        'THPT Nguyễn Gia Thiều'),
  ('TP. Hồ Chí Minh','THPT Lê Hồng Phong'),
  ('TP. Hồ Chí Minh','THPT Nguyễn Thị Minh Khai'),
  ('TP. Hồ Chí Minh','THPT Trần Đại Nghĩa'),
  ('TP. Hồ Chí Minh','THPT Gia Định'),
  ('Đà Nẵng',       'THPT Phan Châu Trinh'),
  ('Đà Nẵng',       'THPT Trần Phú'),
  ('Đà Nẵng',       'THPT Nguyễn Thượng Hiền'),
  ('Hải Phòng',     'THPT Thái Phiên'),
  ('Hải Phòng',     'THPT Trần Nguyên Hãn'),
  ('Hải Phòng',     'THPT Lê Quý Đôn'),
  ('Cần Thơ',       'THPT Châu Văn Liêm'),
  ('Cần Thơ',       'THPT Phan Ngọc Hiển'),
  ('Cần Thơ',       'THPT Thốt Nốt')
) AS hs(province_name, name)
JOIN province p ON p.name = hs.province_name
ON CONFLICT DO NOTHING;
