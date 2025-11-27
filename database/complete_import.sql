-- =============================================
-- COMPLETE IMPORT SCRIPT WITH DATA CLEARING
-- =============================================

-- Step 1: Clear existing data
-- Disable foreign key checks temporarily
SET FOREIGN_KEY_CHECKS = 0;

-- Clear all tables in correct order (respecting foreign keys)
-- First clear tables that reference other tables
DELETE FROM job_searches;
DELETE FROM saved_jobs;
DELETE FROM notifications;
DELETE FROM news;
DELETE FROM applications;  -- References jobs and users
DELETE FROM jobs;          -- References companies and categories
DELETE FROM profiles;      -- References users
DELETE FROM companies;
DELETE FROM users;
DELETE FROM categories;

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;

-- Reset auto increment counters
ALTER TABLE users AUTO_INCREMENT = 1;
ALTER TABLE companies AUTO_INCREMENT = 1;
ALTER TABLE categories AUTO_INCREMENT = 1;
ALTER TABLE jobs AUTO_INCREMENT = 1;
ALTER TABLE applications AUTO_INCREMENT = 1;
ALTER TABLE profiles AUTO_INCREMENT = 1;
ALTER TABLE notifications AUTO_INCREMENT = 1;
ALTER TABLE news AUTO_INCREMENT = 1;
ALTER TABLE saved_jobs AUTO_INCREMENT = 1;
ALTER TABLE job_searches AUTO_INCREMENT = 1;

-- Step 2: Insert sample data
-- Insert Categories
INSERT INTO categories (name, description, color, icon) VALUES
('Công nghệ thông tin', 'Việc làm liên quan đến lập trình, phát triển phần mềm, IT', '#3B82F6', 'code'),
('Kinh doanh & Bán hàng', 'Việc làm kinh doanh, bán hàng, marketing, quản lý', '#10B981', 'trending-up'),
('Tài chính & Kế toán', 'Việc làm tài chính, kế toán, ngân hàng, bảo hiểm', '#F59E0B', 'calculator'),
('Giáo dục & Đào tạo', 'Việc làm giảng dạy, đào tạo, nghiên cứu', '#8B5CF6', 'book-open'),
('Y tế & Chăm sóc sức khỏe', 'Việc làm y tế, chăm sóc sức khỏe, dược phẩm', '#EF4444', 'heart');

-- Insert Users (Candidates)
INSERT INTO users (name, email, password_hash, role, phone, created_at) VALUES
('Nguyễn Minh Tuấn', 'tuan.nguyen@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0912345678', NOW()),
('Trần Thị Hương', 'huong.tran@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0987654321', NOW()),
('Lê Văn Đức', 'duc.le@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0901234567', NOW()),
('Phạm Thị Mai', 'mai.pham@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0976543210', NOW()),
('Hoàng Minh Quang', 'quang.hoang@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0945678901', NOW());

-- Insert Users (Employers)
INSERT INTO users (name, email, password_hash, role, phone, created_at) VALUES
('Nguyễn Văn An', 'an.nguyen@techcorp.vn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0911111111', NOW()),
('Trần Thị Bình', 'binh.tran@fintech.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0922222222', NOW()),
('Lê Văn Cường', 'cuong.le@healthcare.vn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0933333333', NOW()),
('Phạm Thị Dung', 'dung.pham@education.vn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0944444444', NOW()),
('Hoàng Văn Em', 'em.hoang@retail.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0955555555', NOW());

-- Insert Companies
INSERT INTO companies (name, description, website, logo_url, address, phone, email, industry, size, founded_year, created_at) VALUES
('TechCorp Vietnam', 'Công ty công nghệ hàng đầu Việt Nam, chuyên phát triển phần mềm và ứng dụng di động', 'https://techcorp.vn', '/uploads/logos/techcorp.png', 'Tầng 15, Tòa nhà Landmark 72, Phường Phú Mỹ, Quận 7, TP.HCM', '028-1234-5678', 'info@techcorp.vn', 'Công nghệ thông tin', 'large', 2015, NOW()),
('FinTech Solutions', 'Công ty fintech chuyên cung cấp giải pháp thanh toán và ngân hàng số', 'https://fintech.com', '/uploads/logos/fintech.png', 'Tầng 8, Tòa nhà Bitexco, Quận 1, TP.HCM', '028-2345-6789', 'contact@fintech.com', 'Tài chính', 'medium', 2018, NOW()),
('HealthCare Plus', 'Bệnh viện tư nhân chuyên khoa tim mạch và nội tiết', 'https://healthcareplus.vn', '/uploads/logos/healthcare.png', '123 Đường Lê Văn Việt, Quận 9, TP.HCM', '028-3456-7890', 'info@healthcareplus.vn', 'Y tế', 'large', 2010, NOW()),
('EduTech Academy', 'Trung tâm đào tạo công nghệ và kỹ năng số', 'https://edutech.vn', '/uploads/logos/edutech.png', '456 Đường Nguyễn Thị Minh Khai, Quận 3, TP.HCM', '028-4567-8901', 'hello@edutech.vn', 'Giáo dục', 'small', 2020, NOW()),
('RetailMax Corporation', 'Chuỗi siêu thị và cửa hàng tiện ích trên toàn quốc', 'https://retailmax.vn', '/uploads/logos/retailmax.png', '789 Đường Cách Mạng Tháng 8, Quận 10, TP.HCM', '028-5678-9012', 'hr@retailmax.vn', 'Bán lẻ', 'enterprise', 2005, NOW());

-- Insert Profiles (Candidates)
INSERT INTO profiles (user_id, headline, education, experience, skills, phone, address, linkedin, github, created_at, updated_at) VALUES
(1, 'Senior Flutter Developer', 'Đại học Bách Khoa Hà Nội - Công nghệ thông tin', '5 năm kinh nghiệm phát triển ứng dụng di động, đã phát triển hơn 20 ứng dụng thành công trên App Store và Google Play', 'Flutter, Dart, Firebase, REST API, Git, Agile', '0912345678', '123 Nguyễn Huệ, Quận 1, TP.HCM', 'https://linkedin.com/in/tuan-nguyen', 'https://github.com/tuannguyen', NOW(), NOW()),
(2, 'UI/UX Designer & Product Manager', 'Đại học Mỹ thuật Công nghiệp - Thiết kế đồ họa', '4 năm kinh nghiệm thiết kế UI/UX, chuyên về thiết kế giao diện người dùng cho web và mobile', 'Figma, Adobe XD, Sketch, Photoshop, User Research, Prototyping', '0987654321', '456 Lê Lợi, Hoàn Kiếm, Hà Nội', 'https://linkedin.com/in/huong-tran', 'https://dribbble.com/huongtran', NOW(), NOW()),
(3, 'Full-stack Developer & Tech Lead', 'Đại học Công nghệ - Khoa học máy tính', '6 năm kinh nghiệm phát triển web và backend, có kinh nghiệm dẫn dắt team và thiết kế kiến trúc hệ thống', 'Node.js, React, Python, MySQL, MongoDB, Docker, AWS', '0901234567', '789 Lê Duẩn, Hải Châu, Đà Nẵng', 'https://linkedin.com/in/duc-le', 'https://github.com/ducle', NOW(), NOW()),
(4, 'Data Scientist & AI Engineer', 'Đại học Quốc gia Hà Nội - Toán học ứng dụng', '3 năm kinh nghiệm khoa học dữ liệu, chuyên về machine learning, deep learning và phân tích dữ liệu lớn', 'Python, TensorFlow, PyTorch, Scikit-learn, SQL, Pandas', '0976543210', '321 Võ Văn Tần, Quận 3, TP.HCM', 'https://linkedin.com/in/mai-pham', 'https://github.com/maipham', NOW(), NOW()),
(5, 'DevOps Engineer & Cloud Architect', 'Đại học Công nghệ Thông tin - Hệ thống thông tin', '4 năm kinh nghiệm DevOps, chuyên về AWS, Docker, Kubernetes và các công nghệ cloud', 'AWS, Docker, Kubernetes, Terraform, Jenkins, Linux, Bash', '0945678901', '654 Kim Mã, Ba Đình, Hà Nội', 'https://linkedin.com/in/quang-hoang', 'https://github.com/quanghoang', NOW(), NOW());

-- Insert Jobs
INSERT INTO jobs (company_id, category_id, title, description, requirements, benefits, location, salary_min, salary_max, employment_type, experience_level, remote_option, urgent, featured, status, created_at, updated_at) VALUES
(1, 1, 'Senior Flutter Developer - Mobile App Development', 
'Chúng tôi đang tìm kiếm một Senior Flutter Developer có kinh nghiệm để tham gia vào team phát triển ứng dụng di động. Bạn sẽ chịu trách nhiệm phát triển và duy trì các ứng dụng mobile chất lượng cao, làm việc với team đa chức năng để tạo ra trải nghiệm người dùng tuyệt vời.

**Trách nhiệm chính:**
- Phát triển ứng dụng mobile sử dụng Flutter framework
- Tối ưu hóa hiệu suất ứng dụng và trải nghiệm người dùng
- Làm việc với API và tích hợp các dịch vụ backend
- Tham gia vào quá trình code review và đảm bảo chất lượng code
- Hợp tác với team UI/UX để triển khai thiết kế chính xác
- Debug và fix các lỗi trong ứng dụng
- Cập nhật và duy trì ứng dụng trên App Store và Google Play',

'**Yêu cầu bắt buộc:**
- Tối thiểu 3 năm kinh nghiệm phát triển ứng dụng mobile với Flutter
- Thành thạo Dart programming language
- Kinh nghiệm với state management (Provider, Bloc, hoặc Riverpod)
- Hiểu biết về RESTful API và JSON
- Kinh nghiệm với Firebase (Authentication, Firestore, Cloud Functions)
- Kinh nghiệm với Git và version control
- Có portfolio các ứng dụng đã phát triển

**Yêu cầu ưu tiên:**
- Kinh nghiệm với native development (iOS/Android)
- Kinh nghiệm với CI/CD pipeline
- Kinh nghiệm với testing (Unit test, Widget test)
- Kinh nghiệm với payment integration
- Kinh nghiệm với push notifications',

'**Quyền lợi:**
- Lương cạnh tranh: 25-35 triệu VNĐ/tháng
- Thưởng hiệu suất hàng quý
- Bảo hiểm sức khỏe và tai nạn
- Nghỉ phép có lương 15 ngày/năm
- Đào tạo và phát triển kỹ năng
- Môi trường làm việc năng động, sáng tạo
- Làm việc từ xa 2 ngày/tuần
- Tham gia các sự kiện công nghệ và conference
- Cơ hội thăng tiến trong công ty',

'TP.HCM', 25000000, 35000000, 'full_time', 'senior', 'partial', 0, 1, 'active', NOW(), NOW()),

(2, 3, 'Senior Backend Developer - FinTech Platform',
'Chúng tôi đang tìm kiếm một Senior Backend Developer để tham gia vào việc phát triển nền tảng fintech hàng đầu Việt Nam. Bạn sẽ làm việc với các công nghệ hiện đại nhất để xây dựng hệ thống thanh toán và ngân hàng số an toàn, bảo mật.

**Trách nhiệm chính:**
- Phát triển và duy trì các microservices backend
- Thiết kế và triển khai API RESTful và GraphQL
- Tích hợp với các hệ thống ngân hàng và thanh toán
- Đảm bảo bảo mật và tuân thủ các quy định tài chính
- Tối ưu hóa hiệu suất và khả năng mở rộng hệ thống
- Làm việc với team DevOps để triển khai CI/CD
- Tham gia vào quá trình code review và mentoring junior developers',

'**Yêu cầu bắt buộc:**
- Tối thiểu 4 năm kinh nghiệm phát triển backend
- Thành thạo Node.js, Express.js hoặc NestJS
- Kinh nghiệm với database (PostgreSQL, MongoDB)
- Hiểu biết về microservices architecture
- Kinh nghiệm với message queues (Redis, RabbitMQ)
- Kinh nghiệm với Docker và containerization
- Hiểu biết về security best practices
- Kinh nghiệm với Git và version control

**Yêu cầu ưu tiên:**
- Kinh nghiệm với fintech hoặc banking domain
- Kinh nghiệm với AWS hoặc cloud platforms
- Kinh nghiệm với Kubernetes
- Kinh nghiệm với monitoring và logging tools
- Kinh nghiệm với payment gateway integration
- Chứng chỉ AWS hoặc cloud computing',

'**Quyền lợi:**
- Lương cạnh tranh: 30-45 triệu VNĐ/tháng
- Thưởng hiệu suất và cổ phiếu công ty
- Bảo hiểm sức khỏe cao cấp
- Nghỉ phép có lương 20 ngày/năm
- Đào tạo và phát triển kỹ năng chuyên sâu
- Môi trường làm việc quốc tế
- Làm việc từ xa hoàn toàn
- Tham gia các khóa học và conference quốc tế
- Cơ hội thăng tiến nhanh chóng',

'TP.HCM', 30000000, 45000000, 'full_time', 'senior', 'full', 1, 1, 'active', NOW(), NOW()),

(3, 5, 'Bác sĩ Tim mạch - Chuyên khoa Nội',
'Bệnh viện HealthCare Plus đang tìm kiếm một Bác sĩ Tim mạch có kinh nghiệm để tham gia vào đội ngũ y bác sĩ chuyên khoa. Bạn sẽ chịu trách nhiệm khám, chẩn đoán và điều trị các bệnh lý tim mạch cho bệnh nhân.

**Trách nhiệm chính:**
- Khám và chẩn đoán các bệnh lý tim mạch
- Thực hiện các thủ thuật tim mạch can thiệp
- Tư vấn và điều trị cho bệnh nhân nội trú và ngoại trú
- Tham gia vào các ca phẫu thuật tim mạch
- Hướng dẫn và đào tạo bác sĩ trẻ
- Tham gia nghiên cứu khoa học và hội nghị chuyên môn
- Cập nhật kiến thức y khoa mới nhất',

'**Yêu cầu bắt buộc:**
- Bằng Bác sĩ Y khoa từ trường đại học uy tín
- Chứng chỉ hành nghề y khoa hợp lệ
- Chuyên khoa Tim mạch được công nhận
- Tối thiểu 5 năm kinh nghiệm thực hành
- Kinh nghiệm với các thủ thuật tim mạch can thiệp
- Khả năng làm việc dưới áp lực cao
- Kỹ năng giao tiếp tốt với bệnh nhân và đồng nghiệp

**Yêu cầu ưu tiên:**
- Kinh nghiệm làm việc tại bệnh viện quốc tế
- Chứng chỉ chuyên khoa quốc tế
- Kinh nghiệm nghiên cứu khoa học
- Thành thạo tiếng Anh
- Kinh nghiệm với các thiết bị y tế hiện đại',

'**Quyền lợi:**
- Lương cạnh tranh: 40-60 triệu VNĐ/tháng
- Thưởng hiệu suất và ca đêm
- Bảo hiểm sức khỏe và tai nạn cao cấp
- Nghỉ phép có lương 25 ngày/năm
- Đào tạo chuyên môn liên tục
- Môi trường làm việc chuyên nghiệp
- Cơ hội tham gia hội nghị quốc tế
- Hỗ trợ nghiên cứu khoa học
- Cơ hội thăng tiến trong ngành y',

'TP.HCM', 40000000, 60000000, 'full_time', 'senior', 'no', 1, 0, 'active', NOW(), NOW()),

(4, 4, 'Giảng viên Công nghệ Thông tin - Chuyên ngành AI/ML',
'EduTech Academy đang tìm kiếm một Giảng viên Công nghệ Thông tin chuyên về AI/ML để tham gia vào đội ngũ giảng dạy. Bạn sẽ chịu trách nhiệm đào tạo và hướng dẫn sinh viên về các công nghệ trí tuệ nhân tạo và machine learning.

**Trách nhiệm chính:**
- Giảng dạy các môn học về AI, Machine Learning, Deep Learning
- Phát triển chương trình đào tạo và giáo trình
- Hướng dẫn sinh viên thực hiện các dự án thực tế
- Nghiên cứu và cập nhật kiến thức công nghệ mới
- Tham gia vào các hoạt động nghiên cứu khoa học
- Tư vấn và hỗ trợ sinh viên trong học tập
- Tham gia vào các sự kiện và hội thảo công nghệ',

'**Yêu cầu bắt buộc:**
- Bằng Thạc sĩ hoặc Tiến sĩ về Công nghệ Thông tin
- Kinh nghiệm giảng dạy tối thiểu 2 năm
- Thành thạo Python, R, và các công cụ AI/ML
- Kinh nghiệm với TensorFlow, PyTorch, Scikit-learn
- Hiểu biết sâu về các thuật toán machine learning
- Kỹ năng giao tiếp và thuyết trình tốt
- Khả năng truyền đạt kiến thức phức tạp

**Yêu cầu ưu tiên:**
- Kinh nghiệm làm việc trong ngành công nghiệp
- Có các công trình nghiên cứu được công bố
- Chứng chỉ giảng dạy hoặc sư phạm
- Thành thạo tiếng Anh
- Kinh nghiệm với các dự án AI thực tế
- Có mạng lưới chuyên gia trong ngành',

'**Quyền lợi:**
- Lương cạnh tranh: 20-30 triệu VNĐ/tháng
- Thưởng hiệu suất giảng dạy
- Bảo hiểm sức khỏe và tai nạn
- Nghỉ phép có lương 30 ngày/năm
- Đào tạo và phát triển chuyên môn
- Môi trường học thuật năng động
- Cơ hội nghiên cứu và xuất bản
- Tham gia các hội nghị quốc tế
- Cơ hội hợp tác với doanh nghiệp',

'TP.HCM', 20000000, 30000000, 'full_time', 'mid', 'partial', 0, 0, 'active', NOW(), NOW()),

(5, 2, 'Trưởng phòng Kinh doanh - Chuỗi siêu thị',
'RetailMax Corporation đang tìm kiếm một Trưởng phòng Kinh doanh có kinh nghiệm để phụ trách việc phát triển kinh doanh và mở rộng thị trường cho chuỗi siêu thị. Bạn sẽ chịu trách nhiệm lãnh đạo team kinh doanh và đạt được các mục tiêu doanh số.

**Trách nhiệm chính:**
- Lãnh đạo và quản lý team kinh doanh
- Phát triển chiến lược kinh doanh và marketing
- Tìm kiếm và phát triển các đối tác kinh doanh mới
- Quản lý ngân sách và đạt mục tiêu doanh số
- Phân tích thị trường và đối thủ cạnh tranh
- Xây dựng mối quan hệ với khách hàng lớn
- Tham gia vào các cuộc đàm phán hợp đồng quan trọng
- Báo cáo kết quả kinh doanh cho ban lãnh đạo',

'**Yêu cầu bắt buộc:**
- Bằng Cử nhân Kinh doanh, Marketing hoặc tương đương
- Tối thiểu 5 năm kinh nghiệm kinh doanh
- Kinh nghiệm quản lý team tối thiểu 2 năm
- Kinh nghiệm trong ngành bán lẻ hoặc FMCG
- Kỹ năng lãnh đạo và quản lý nhân sự
- Kỹ năng giao tiếp và đàm phán xuất sắc
- Khả năng phân tích dữ liệu và báo cáo
- Thành thạo các công cụ Microsoft Office

**Yêu cầu ưu tiên:**
- Kinh nghiệm với chuỗi siêu thị hoặc retail
- Chứng chỉ quản lý hoặc lãnh đạo
- Thành thạo tiếng Anh
- Kinh nghiệm với CRM và sales tools
- Kinh nghiệm làm việc đa văn hóa
- Có mạng lưới quan hệ trong ngành',

'**Quyền lợi:**
- Lương cạnh tranh: 35-50 triệu VNĐ/tháng
- Thưởng doanh số và hiệu suất
- Bảo hiểm sức khỏe và tai nạn
- Nghỉ phép có lương 20 ngày/năm
- Đào tạo và phát triển kỹ năng lãnh đạo
- Môi trường làm việc chuyên nghiệp
- Cơ hội thăng tiến trong tập đoàn
- Tham gia các khóa học quản lý
- Cơ hội làm việc với các thương hiệu quốc tế',

'Hà Nội', 35000000, 50000000, 'full_time', 'senior', 'no', 0, 1, 'active', NOW(), NOW());

-- Insert Applications
INSERT INTO applications (candidate_id, job_id, cover_letter, status, applied_at, created_at) VALUES
(1, 1, 'Kính gửi Quý Công ty,

Tôi là Nguyễn Minh Tuấn, một Senior Flutter Developer với 5 năm kinh nghiệm phát triển ứng dụng di động. Tôi rất quan tâm đến vị trí Senior Flutter Developer tại TechCorp Vietnam.

Với kinh nghiệm phát triển hơn 20 ứng dụng thành công trên App Store và Google Play, tôi tự tin có thể đóng góp tích cực vào sự phát triển của công ty. Tôi thành thạo Flutter, Dart, Firebase và các công nghệ mobile hiện đại.

Tôi đặc biệt quan tâm đến việc phát triển các ứng dụng có tác động tích cực đến cuộc sống người dùng và mong muốn được làm việc trong môi trường năng động, sáng tạo như TechCorp Vietnam.

Xin chân thành cảm ơn và mong nhận được phản hồi từ Quý công ty.

Trân trọng,
Nguyễn Minh Tuấn', 'pending', NOW(), NOW()),

(2, 1, 'Kính gửi Quý Công ty,

Tôi là Trần Thị Hương, một UI/UX Designer với 4 năm kinh nghiệm thiết kế giao diện người dùng. Mặc dù vị trí này yêu cầu Flutter Developer, nhưng tôi tin rằng kinh nghiệm thiết kế UI/UX của tôi có thể đóng góp giá trị cho team phát triển.

Tôi có kinh nghiệm làm việc chặt chẽ với các developer để đảm bảo thiết kế được triển khai chính xác và tạo ra trải nghiệm người dùng tuyệt vời. Tôi cũng có hiểu biết cơ bản về Flutter và có thể học nhanh các công nghệ mới.

Tôi mong muốn được chuyển đổi sang vai trò developer để có thể tạo ra các sản phẩm hoàn chỉnh từ thiết kế đến triển khai.

Xin chân thành cảm ơn.

Trân trọng,
Trần Thị Hương', 'pending', NOW(), NOW()),

(3, 2, 'Kính gửi Quý Công ty,

Tôi là Lê Văn Đức, một Full-stack Developer với 6 năm kinh nghiệm phát triển web và backend. Tôi rất quan tâm đến vị trí Senior Backend Developer tại FinTech Solutions.

Với kinh nghiệm phát triển các hệ thống tài chính và thanh toán, tôi hiểu rõ tầm quan trọng của bảo mật và hiệu suất trong lĩnh vực fintech. Tôi thành thạo Node.js, microservices architecture và các công nghệ backend hiện đại.

Tôi đã có kinh nghiệm tích hợp với các hệ thống ngân hàng và thanh toán, cũng như đảm bảo tuân thủ các quy định tài chính. Tôi tin rằng có thể đóng góp tích cực vào sự phát triển của nền tảng fintech.

Xin chân thành cảm ơn.

Trân trọng,
Lê Văn Đức', 'shortlisted', NOW(), NOW()),

(4, 3, 'Kính gửi Quý Bệnh viện,

Tôi là Phạm Thị Mai, một Data Scientist với 3 năm kinh nghiệm trong lĩnh vực y tế và chăm sóc sức khỏe. Mặc dù vị trí này yêu cầu Bác sĩ Tim mạch, nhưng tôi tin rằng kinh nghiệm phân tích dữ liệu y tế của tôi có thể đóng góp giá trị cho bệnh viện.

Tôi có kinh nghiệm phân tích dữ liệu bệnh nhân, dự đoán nguy cơ bệnh tật và tối ưu hóa quy trình điều trị. Tôi cũng có hiểu biết về các bệnh lý tim mạch thông qua việc phân tích dữ liệu y tế.

Tôi mong muốn được chuyển đổi sang vai trò lâm sàng để có thể áp dụng kiến thức khoa học dữ liệu vào thực tế điều trị bệnh nhân.

Xin chân thành cảm ơn.

Trân trọng,
Phạm Thị Mai', 'pending', NOW(), NOW()),

(5, 4, 'Kính gửi Quý Trung tâm,

Tôi là Hoàng Minh Quang, một DevOps Engineer với 4 năm kinh nghiệm trong lĩnh vực công nghệ. Tôi rất quan tâm đến vị trí Giảng viên Công nghệ Thông tin tại EduTech Academy.

Với kinh nghiệm làm việc với các công nghệ cloud và containerization, tôi có thể chia sẻ kiến thức thực tế về DevOps và cloud computing cho sinh viên. Tôi cũng có kinh nghiệm mentoring và đào tạo team members.

Tôi đặc biệt quan tâm đến việc đào tạo thế hệ trẻ về các công nghệ hiện đại và mong muốn được đóng góp vào sự phát triển giáo dục công nghệ tại Việt Nam.

Xin chân thành cảm ơn.

Trân trọng,
Hoàng Minh Quang', 'reviewed', NOW(), NOW());

-- Insert Notifications
INSERT INTO notifications (user_id, title, message, type, data, read_at, created_at) VALUES
(1, 'Ứng tuyển thành công', 'Đơn ứng tuyển của bạn cho vị trí Senior Flutter Developer đã được gửi thành công. Chúng tôi sẽ liên hệ với bạn trong thời gian sớm nhất.', 'application', '{"job_id": 1, "status": "pending"}', NULL, NOW()),
(2, 'Ứng tuyển thành công', 'Đơn ứng tuyển của bạn cho vị trí Senior Flutter Developer đã được gửi thành công. Chúng tôi sẽ liên hệ với bạn trong thời gian sớm nhất.', 'application', '{"job_id": 1, "status": "pending"}', NULL, NOW()),
(3, 'Ứng tuyển được chọn', 'Chúc mừng! Đơn ứng tuyển của bạn cho vị trí Senior Backend Developer đã được chọn vào vòng tiếp theo. Chúng tôi sẽ liên hệ để sắp xếp phỏng vấn.', 'application', '{"job_id": 2, "status": "shortlisted"}', NULL, NOW()),
(4, 'Ứng tuyển thành công', 'Đơn ứng tuyển của bạn cho vị trí Bác sĩ Tim mạch đã được gửi thành công. Chúng tôi sẽ liên hệ với bạn trong thời gian sớm nhất.', 'application', '{"job_id": 3, "status": "pending"}', NULL, NOW()),
(5, 'Ứng tuyển đã được xem xét', 'Đơn ứng tuyển của bạn cho vị trí Giảng viên Công nghệ Thông tin đã được xem xét. Chúng tôi sẽ thông báo kết quả trong thời gian sớm nhất.', 'application', '{"job_id": 4, "status": "reviewed"}', NULL, NOW());

-- Insert News
INSERT INTO news (title, summary, content, author, category, image_url, published_at, created_at) VALUES
('Xu hướng tuyển dụng IT 2024: AI và Cloud Computing lên ngôi', 
'Thị trường tuyển dụng IT Việt Nam năm 2024 chứng kiến sự bùng nổ của các vị trí liên quan đến AI, Machine Learning và Cloud Computing. Nhu cầu nhân lực tăng 40% so với năm trước.',
'<h2>Thị trường tuyển dụng IT Việt Nam 2024</h2>
<p>Năm 2024, thị trường tuyển dụng IT Việt Nam tiếp tục phát triển mạnh mẽ với sự bùng nổ của các công nghệ mới. Theo báo cáo mới nhất từ Vietnam IT Market Report, nhu cầu nhân lực IT tăng 40% so với năm 2023.</p>

<h3>Xu hướng nổi bật</h3>
<ul>
<li><strong>AI và Machine Learning:</strong> Tăng 60% nhu cầu tuyển dụng</li>
<li><strong>Cloud Computing:</strong> Tăng 45% nhu cầu tuyển dụng</li>
<li><strong>DevOps và Security:</strong> Tăng 35% nhu cầu tuyển dụng</li>
<li><strong>Mobile Development:</strong> Tăng 25% nhu cầu tuyển dụng</li>
</ul>

<h3>Mức lương trung bình</h3>
<p>Mức lương trung bình trong ngành IT Việt Nam năm 2024:</p>
<ul>
<li>Junior Developer: 15-25 triệu VNĐ/tháng</li>
<li>Mid-level Developer: 25-40 triệu VNĐ/tháng</li>
<li>Senior Developer: 40-60 triệu VNĐ/tháng</li>
<li>Tech Lead: 60-100 triệu VNĐ/tháng</li>
</ul>

<h3>Kỹ năng được săn đón</h3>
<p>Các kỹ năng được các nhà tuyển dụng săn đón nhất:</p>
<ol>
<li>Python và Machine Learning</li>
<li>AWS, Azure, Google Cloud</li>
<li>Docker và Kubernetes</li>
<li>React, Vue.js, Angular</li>
<li>Node.js và Microservices</li>
</ol>',
'Admin', 'Công nghệ', '/uploads/news/it-trends-2024.jpg', NOW(), NOW()),

('Kỹ năng mềm quan trọng nhất trong tuyển dụng 2024',
'Kỹ năng mềm ngày càng trở nên quan trọng trong tuyển dụng. Theo khảo sát mới nhất, 85% nhà tuyển dụng coi kỹ năng mềm quan trọng hơn kỹ năng kỹ thuật.',
'<h2>Tầm quan trọng của kỹ năng mềm</h2>
<p>Trong bối cảnh thị trường lao động cạnh tranh ngày càng gay gắt, kỹ năng mềm đã trở thành yếu tố quyết định trong việc tuyển dụng. Theo khảo sát của Vietnam HR Association, 85% nhà tuyển dụng coi kỹ năng mềm quan trọng hơn kỹ năng kỹ thuật.</p>

<h3>Top 10 kỹ năng mềm được săn đón</h3>
<ol>
<li><strong>Giao tiếp hiệu quả:</strong> Khả năng truyền đạt ý tưởng rõ ràng</li>
<li><strong>Làm việc nhóm:</strong> Hợp tác và hỗ trợ đồng nghiệp</li>
<li><strong>Giải quyết vấn đề:</strong> Tư duy phản biện và sáng tạo</li>
<li><strong>Lãnh đạo:</strong> Dẫn dắt và truyền cảm hứng</li>
<li><strong>Thích ứng:</strong> Linh hoạt với thay đổi</li>
<li><strong>Quản lý thời gian:</strong> Tổ chức và ưu tiên công việc</li>
<li><strong>Lắng nghe tích cực:</strong> Hiểu và phản hồi hiệu quả</li>
<li><strong>Đàm phán:</strong> Thuyết phục và thỏa thuận</li>
<li><strong>Quản lý stress:</strong> Kiểm soát áp lực công việc</li>
<li><strong>Học hỏi liên tục:</strong> Cập nhật kiến thức mới</li>
</ol>

<h3>Cách phát triển kỹ năng mềm</h3>
<p>Để phát triển kỹ năng mềm, bạn có thể:</p>
<ul>
<li>Tham gia các khóa đào tạo kỹ năng mềm</li>
<li>Thực hành trong công việc hàng ngày</li>
<li>Tham gia các hoạt động nhóm và cộng đồng</li>
<li>Tìm kiếm feedback từ đồng nghiệp và cấp trên</li>
<li>Đọc sách và tài liệu về phát triển bản thân</li>
</ul>',
'HR Expert', 'Kỹ năng', '/uploads/news/soft-skills-2024.jpg', NOW(), NOW()),

('Remote Work: Xu hướng làm việc mới sau COVID-19',
'Làm việc từ xa đã trở thành xu hướng mới trong thị trường lao động. 70% công ty Việt Nam đã áp dụng mô hình hybrid work.',
'<h2>Xu hướng Remote Work tại Việt Nam</h2>
<p>Sau đại dịch COVID-19, làm việc từ xa đã trở thành xu hướng mới trong thị trường lao động Việt Nam. Theo khảo sát của Vietnam Remote Work Association, 70% công ty Việt Nam đã áp dụng mô hình hybrid work.</p>

<h3>Lợi ích của Remote Work</h3>
<ul>
<li><strong>Tiết kiệm chi phí:</strong> Giảm chi phí đi lại và văn phòng</li>
<li><strong>Tăng năng suất:</strong> Môi trường làm việc thoải mái hơn</li>
<li><strong>Cân bằng cuộc sống:</strong> Linh hoạt thời gian làm việc</li>
<li><strong>Mở rộng tài năng:</strong> Tuyển dụng từ mọi nơi</li>
<li><strong>Giảm stress:</strong> Tránh tắc đường và áp lực</li>
</ul>

<h3>Thách thức của Remote Work</h3>
<ul>
<li><strong>Giao tiếp:</strong> Khó khăn trong việc trao đổi thông tin</li>
<li><strong>Quản lý:</strong> Khó kiểm soát hiệu suất làm việc</li>
<li><strong>Văn hóa công ty:</strong> Khó duy trì văn hóa tập thể</li>
<li><strong>Kỹ thuật:</strong> Cần đầu tư vào công nghệ</li>
<li><strong>Bảo mật:</strong> Rủi ro về an ninh thông tin</li>
</ul>

<h3>Tips để Remote Work hiệu quả</h3>
<ol>
<li>Thiết lập không gian làm việc riêng</li>
<li>Lập lịch làm việc cố định</li>
<li>Sử dụng công cụ giao tiếp hiệu quả</li>
<li>Tham gia các cuộc họp trực tuyến</li>
<li>Duy trì kết nối với đồng nghiệp</li>
</ol>',
'Workplace Expert', 'Xu hướng', '/uploads/news/remote-work-2024.jpg', NOW(), NOW());

-- Update job statistics
UPDATE jobs SET 
    views_count = FLOOR(RAND() * 100) + 50,
    applications_count = FLOOR(RAND() * 20) + 5
WHERE id IN (1, 2, 3, 4, 5);

-- Insert some saved jobs
INSERT INTO saved_jobs (user_id, job_id, created_at) VALUES
(1, 2, NOW()),
(1, 4, NOW()),
(2, 1, NOW()),
(3, 2, NOW()),
(4, 3, NOW()),
(5, 4, NOW());

-- Insert some job searches
INSERT INTO job_searches (user_id, keywords, location, category_id, salary_min, salary_max, created_at) VALUES
(1, 'flutter developer', 'TP.HCM', 1, 20000000, 40000000, NOW()),
(2, 'ui ux designer', 'Hà Nội', 1, 15000000, 30000000, NOW()),
(3, 'backend developer', 'Đà Nẵng', 1, 25000000, 45000000, NOW()),
(4, 'data scientist', 'TP.HCM', 1, 20000000, 35000000, NOW()),
(5, 'devops engineer', 'Hà Nội', 1, 25000000, 40000000, NOW());
