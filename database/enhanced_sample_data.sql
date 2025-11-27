-- =============================================
-- ENHANCED SAMPLE DATA FOR RECRUITMENT APP
-- More comprehensive data for testing all features
-- =============================================

-- Insert Categories (More categories)
INSERT INTO categories (name, description, color, icon) VALUES
('Công nghệ thông tin', 'Việc làm liên quan đến lập trình, phát triển phần mềm, IT', '#3B82F6', 'code'),
('Kinh doanh & Bán hàng', 'Việc làm kinh doanh, bán hàng, marketing, quản lý', '#10B981', 'trending-up'),
('Tài chính & Kế toán', 'Việc làm tài chính, kế toán, ngân hàng, bảo hiểm', '#F59E0B', 'calculator'),
('Giáo dục & Đào tạo', 'Việc làm giảng dạy, đào tạo, nghiên cứu', '#8B5CF6', 'book-open'),
('Y tế & Chăm sóc sức khỏe', 'Việc làm y tế, chăm sóc sức khỏe, dược phẩm', '#EF4444', 'heart'),
('Thiết kế & Sáng tạo', 'Việc làm thiết kế đồ họa, UI/UX, sáng tạo nội dung', '#EC4899', 'palette'),
('Bán lẻ & Dịch vụ', 'Việc làm bán lẻ, dịch vụ khách hàng, nhà hàng', '#F97316', 'shopping-cart'),
('Vận tải & Logistics', 'Việc làm vận tải, logistics, chuỗi cung ứng', '#84CC16', 'truck'),
('Bất động sản', 'Việc làm bất động sản, môi giới, phát triển dự án', '#06B6D4', 'home'),
('Truyền thông & Quảng cáo', 'Việc làm truyền thông, quảng cáo, PR, content', '#8B5CF6', 'megaphone');

-- Insert Users (Candidates) - 15 candidates
INSERT INTO users (name, email, password_hash, role, phone, created_at) VALUES
('Nguyễn Minh Tuấn', 'tuan.nguyen@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0912345678', NOW()),
('Trần Thị Hương', 'huong.tran@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0987654321', NOW()),
('Lê Văn Đức', 'duc.le@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0901234567', NOW()),
('Phạm Thị Mai', 'mai.pham@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0976543210', NOW()),
('Hoàng Minh Quang', 'quang.hoang@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0945678901', NOW()),
('Vũ Thị Lan', 'lan.vu@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0934567890', NOW()),
('Đỗ Văn Hùng', 'hung.do@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0923456789', NOW()),
('Bùi Thị Nga', 'nga.bui@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0912345679', NOW()),
('Ngô Văn Tài', 'tai.ngo@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0901234568', NOW()),
('Lý Thị Hoa', 'hoa.ly@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0998765432', NOW()),
('Trịnh Văn Nam', 'nam.trinh@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0987654323', NOW()),
('Đinh Thị Thu', 'thu.dinh@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0976543211', NOW()),
('Phan Văn Long', 'long.phan@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0965432109', NOW()),
('Võ Thị Hạnh', 'hanh.vo@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0954321098', NOW()),
('Cao Văn Sơn', 'son.cao@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0943210987', NOW());

-- Insert Users (Employers) - 10 employers
INSERT INTO users (name, email, password_hash, role, phone, created_at) VALUES
('Nguyễn Văn An', 'an.nguyen@techcorp.vn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0911111111', NOW()),
('Trần Thị Bình', 'binh.tran@fintech.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0922222222', NOW()),
('Lê Văn Cường', 'cuong.le@healthcare.vn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0933333333', NOW()),
('Phạm Thị Dung', 'dung.pham@education.vn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0944444444', NOW()),
('Hoàng Văn Em', 'em.hoang@retail.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0955555555', NOW()),
('Vũ Thị Phương', 'phuong.vu@design.vn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0966666666', NOW()),
('Đỗ Văn Giang', 'giang.do@logistics.vn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0977777777', NOW()),
('Bùi Thị Hoa', 'hoa.bui@realestate.vn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0988888888', NOW()),
('Ngô Văn Khoa', 'khoa.ngo@media.vn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0999999999', NOW()),
('Lý Thị Linh', 'linh.ly@startup.vn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0900000000', NOW());

-- Insert Companies (More companies)
INSERT INTO companies (name, description, website, logo_url, address, phone, email, industry, size, founded_year, created_at) VALUES
('TechCorp Vietnam', 'Công ty công nghệ hàng đầu Việt Nam, chuyên phát triển phần mềm và ứng dụng di động', 'https://techcorp.vn', '/uploads/logos/techcorp.png', 'Tầng 15, Tòa nhà Landmark 72, Phường Phú Mỹ, Quận 7, TP.HCM', '028-1234-5678', 'info@techcorp.vn', 'Công nghệ thông tin', 'large', 2015, NOW()),
('FinTech Solutions', 'Công ty fintech chuyên cung cấp giải pháp thanh toán và ngân hàng số', 'https://fintech.com', '/uploads/logos/fintech.png', 'Tầng 8, Tòa nhà Bitexco, Quận 1, TP.HCM', '028-2345-6789', 'contact@fintech.com', 'Tài chính', 'medium', 2018, NOW()),
('HealthCare Plus', 'Bệnh viện tư nhân chuyên khoa tim mạch và nội tiết', 'https://healthcareplus.vn', '/uploads/logos/healthcare.png', '123 Đường Lê Văn Việt, Quận 9, TP.HCM', '028-3456-7890', 'info@healthcareplus.vn', 'Y tế', 'large', 2010, NOW()),
('EduTech Academy', 'Trung tâm đào tạo công nghệ và kỹ năng số', 'https://edutech.vn', '/uploads/logos/edutech.png', '456 Đường Nguyễn Thị Minh Khai, Quận 3, TP.HCM', '028-4567-8901', 'hello@edutech.vn', 'Giáo dục', 'small', 2020, NOW()),
('RetailMax Corporation', 'Chuỗi siêu thị và cửa hàng tiện ích trên toàn quốc', 'https://retailmax.vn', '/uploads/logos/retailmax.png', '789 Đường Cách Mạng Tháng 8, Quận 10, TP.HCM', '028-5678-9012', 'hr@retailmax.vn', 'Bán lẻ', 'enterprise', 2005, NOW()),
('DesignStudio Pro', 'Studio thiết kế chuyên nghiệp cho thương hiệu và sản phẩm', 'https://designstudio.vn', '/uploads/logos/designstudio.png', '321 Đường Nguyễn Huệ, Quận 1, TP.HCM', '028-6789-0123', 'info@designstudio.vn', 'Thiết kế', 'medium', 2017, NOW()),
('LogiTech Vietnam', 'Công ty logistics và vận tải hàng đầu Việt Nam', 'https://logitech.vn', '/uploads/logos/logitech.png', '654 Đường Võ Văn Tần, Quận 3, TP.HCM', '028-7890-1234', 'contact@logitech.vn', 'Vận tải', 'large', 2012, NOW()),
('RealEstate Plus', 'Công ty bất động sản chuyên nghiệp', 'https://realestateplus.vn', '/uploads/logos/realestate.png', '987 Đường Lê Lợi, Quận 1, TP.HCM', '028-8901-2345', 'info@realestateplus.vn', 'Bất động sản', 'medium', 2016, NOW()),
('MediaGroup Vietnam', 'Tập đoàn truyền thông và quảng cáo', 'https://mediagroup.vn', '/uploads/logos/mediagroup.png', '147 Đường Pasteur, Quận 3, TP.HCM', '028-9012-3456', 'hr@mediagroup.vn', 'Truyền thông', 'large', 2014, NOW()),
('StartupHub Vietnam', 'Vườn ươm khởi nghiệp và đầu tư', 'https://startuphub.vn', '/uploads/logos/startuphub.png', '258 Đường Điện Biên Phủ, Quận Bình Thạnh, TP.HCM', '028-0123-4567', 'hello@startuphub.vn', 'Công nghệ', 'small', 2021, NOW());

-- Insert Profiles (Candidates) - More detailed profiles
INSERT INTO profiles (user_id, headline, education, experience, skills, phone, address, linkedin, github, created_at, updated_at) VALUES
(1, 'Senior Flutter Developer', 'Đại học Bách Khoa Hà Nội - Công nghệ thông tin', '5 năm kinh nghiệm phát triển ứng dụng di động, đã phát triển hơn 20 ứng dụng thành công trên App Store và Google Play', 'Flutter, Dart, Firebase, REST API, Git, Agile', '0912345678', '123 Nguyễn Huệ, Quận 1, TP.HCM', 'https://linkedin.com/in/tuan-nguyen', 'https://github.com/tuannguyen', NOW(), NOW()),
(2, 'UI/UX Designer & Product Manager', 'Đại học Mỹ thuật Công nghiệp - Thiết kế đồ họa', '4 năm kinh nghiệm thiết kế UI/UX, chuyên về thiết kế giao diện người dùng cho web và mobile', 'Figma, Adobe XD, Sketch, Photoshop, User Research, Prototyping', '0987654321', '456 Lê Lợi, Hoàn Kiếm, Hà Nội', 'https://linkedin.com/in/huong-tran', 'https://dribbble.com/huongtran', NOW(), NOW()),
(3, 'Full-stack Developer & Tech Lead', 'Đại học Công nghệ - Khoa học máy tính', '6 năm kinh nghiệm phát triển web và backend, có kinh nghiệm dẫn dắt team và thiết kế kiến trúc hệ thống', 'Node.js, React, Python, MySQL, MongoDB, Docker, AWS', '0901234567', '789 Lê Duẩn, Hải Châu, Đà Nẵng', 'https://linkedin.com/in/duc-le', 'https://github.com/ducle', NOW(), NOW()),
(4, 'Data Scientist & AI Engineer', 'Đại học Quốc gia Hà Nội - Toán học ứng dụng', '3 năm kinh nghiệm khoa học dữ liệu, chuyên về machine learning, deep learning và phân tích dữ liệu lớn', 'Python, TensorFlow, PyTorch, Scikit-learn, SQL, Pandas', '0976543210', '321 Võ Văn Tần, Quận 3, TP.HCM', 'https://linkedin.com/in/mai-pham', 'https://github.com/maipham', NOW(), NOW()),
(5, 'DevOps Engineer & Cloud Architect', 'Đại học Công nghệ Thông tin - Hệ thống thông tin', '4 năm kinh nghiệm DevOps, chuyên về AWS, Docker, Kubernetes và các công nghệ cloud', 'AWS, Docker, Kubernetes, Terraform, Jenkins, Linux, Bash', '0945678901', '654 Kim Mã, Ba Đình, Hà Nội', 'https://linkedin.com/in/quang-hoang', 'https://github.com/quanghoang', NOW(), NOW()),
(6, 'Marketing Manager & Digital Strategist', 'Đại học Kinh tế Quốc dân - Marketing', '5 năm kinh nghiệm marketing digital, chuyên về SEO, SEM, social media marketing', 'Google Ads, Facebook Ads, SEO, Content Marketing, Analytics', '0934567890', '789 Trần Hưng Đạo, Quận 5, TP.HCM', 'https://linkedin.com/in/lan-vu', 'https://twitter.com/lanvu', NOW(), NOW()),
(7, 'Sales Director & Business Development', 'Đại học Thương mại - Quản trị kinh doanh', '7 năm kinh nghiệm bán hàng và phát triển kinh doanh, có kinh nghiệm quản lý team sales', 'Sales Management, CRM, Negotiation, Business Development', '0923456789', '456 Lê Văn Sỹ, Quận 3, TP.HCM', 'https://linkedin.com/in/hung-do', 'https://twitter.com/hungdo', NOW(), NOW()),
(8, 'Accountant & Financial Analyst', 'Đại học Kinh tế - Kế toán', '4 năm kinh nghiệm kế toán và phân tích tài chính, có chứng chỉ CPA', 'QuickBooks, Excel, Financial Analysis, Tax Planning', '0912345679', '321 Nguyễn Thị Minh Khai, Quận 1, TP.HCM', 'https://linkedin.com/in/nga-bui', 'https://twitter.com/ngabui', NOW(), NOW()),
(9, 'Teacher & Education Specialist', 'Đại học Sư phạm - Giáo dục tiểu học', '6 năm kinh nghiệm giảng dạy và phát triển chương trình giáo dục', 'Curriculum Development, Teaching Methods, Student Assessment', '0901234568', '654 Lê Duẩn, Quận 1, TP.HCM', 'https://linkedin.com/in/tai-ngo', 'https://twitter.com/taingo', NOW(), NOW()),
(10, 'Nurse & Healthcare Coordinator', 'Đại học Y Hà Nội - Điều dưỡng', '5 năm kinh nghiệm điều dưỡng và quản lý chăm sóc bệnh nhân', 'Patient Care, Medical Records, Healthcare Management', '0998765432', '987 Đường 3/2, Quận 10, TP.HCM', 'https://linkedin.com/in/hoa-ly', 'https://twitter.com/hoaly', NOW(), NOW()),
(11, 'Graphic Designer & Brand Specialist', 'Đại học Mỹ thuật - Thiết kế đồ họa', '3 năm kinh nghiệm thiết kế đồ họa và xây dựng thương hiệu', 'Photoshop, Illustrator, InDesign, Brand Identity', '0987654323', '147 Đường Lê Văn Việt, Quận 9, TP.HCM', 'https://linkedin.com/in/nam-trinh', 'https://dribbble.com/namtrinh', NOW(), NOW()),
(12, 'Customer Service Manager', 'Đại học Kinh tế - Quản trị kinh doanh', '4 năm kinh nghiệm dịch vụ khách hàng và quản lý team support', 'Customer Service, Team Management, CRM, Communication', '0976543211', '258 Đường Cách Mạng Tháng 8, Quận 10, TP.HCM', 'https://linkedin.com/in/thu-dinh', 'https://twitter.com/thudinh', NOW(), NOW()),
(13, 'Logistics Coordinator & Supply Chain', 'Đại học Giao thông Vận tải - Logistics', '5 năm kinh nghiệm logistics và quản lý chuỗi cung ứng', 'Supply Chain Management, Inventory Control, Transportation', '0965432109', '369 Đường Võ Văn Tần, Quận 3, TP.HCM', 'https://linkedin.com/in/long-phan', 'https://twitter.com/longphan', NOW(), NOW()),
(14, 'Real Estate Agent & Property Manager', 'Đại học Kinh tế - Bất động sản', '6 năm kinh nghiệm môi giới bất động sản và quản lý tài sản', 'Property Management, Real Estate Sales, Market Analysis', '0954321098', '741 Đường Nguyễn Huệ, Quận 1, TP.HCM', 'https://linkedin.com/in/hanh-vo', 'https://twitter.com/hanhvo', NOW(), NOW()),
(15, 'Content Creator & Social Media Manager', 'Đại học Báo chí - Truyền thông', '3 năm kinh nghiệm sáng tạo nội dung và quản lý mạng xã hội', 'Content Creation, Social Media Marketing, Video Editing', '0943210987', '852 Đường Pasteur, Quận 3, TP.HCM', 'https://linkedin.com/in/son-cao', 'https://twitter.com/soncao', NOW(), NOW());

-- Insert Jobs (More jobs - 20 jobs)
INSERT INTO jobs (company_id, category_id, title, description, requirements, benefits, location, salary_min, salary_max, employment_type, experience_level, remote_option, urgent, featured, status, created_at, updated_at) VALUES
(1, 1, 'Senior Flutter Developer - Mobile App Development', 'Chúng tôi đang tìm kiếm một Senior Flutter Developer có kinh nghiệm để tham gia vào team phát triển ứng dụng di động. Bạn sẽ chịu trách nhiệm phát triển và duy trì các ứng dụng mobile chất lượng cao.', 'Tối thiểu 3 năm kinh nghiệm phát triển ứng dụng mobile với Flutter, Thành thạo Dart programming language, Kinh nghiệm với state management', 'Lương cạnh tranh: 25-35 triệu VNĐ/tháng, Thưởng hiệu suất hàng quý, Bảo hiểm sức khỏe và tai nạn', 'TP.HCM', 25000000, 35000000, 'full_time', 'senior', 'partial', 0, 1, 'active', NOW(), NOW()),
(2, 3, 'Senior Backend Developer - FinTech Platform', 'Chúng tôi đang tìm kiếm một Senior Backend Developer để tham gia vào việc phát triển nền tảng fintech hàng đầu Việt Nam.', 'Tối thiểu 4 năm kinh nghiệm phát triển backend, Thành thạo Node.js, Express.js hoặc NestJS, Kinh nghiệm với database (PostgreSQL, MongoDB)', 'Lương cạnh tranh: 30-45 triệu VNĐ/tháng, Thưởng hiệu suất và cổ phiếu công ty, Bảo hiểm sức khỏe cao cấp', 'TP.HCM', 30000000, 45000000, 'full_time', 'senior', 'full', 1, 1, 'active', NOW(), NOW()),
(3, 5, 'Bác sĩ Tim mạch - Chuyên khoa Nội', 'Bệnh viện HealthCare Plus đang tìm kiếm một Bác sĩ Tim mạch có kinh nghiệm để tham gia vào đội ngũ y bác sĩ chuyên khoa.', 'Bằng Bác sĩ Y khoa từ trường đại học uy tín, Chứng chỉ hành nghề y khoa hợp lệ, Chuyên khoa Tim mạch được công nhận', 'Lương cạnh tranh: 40-60 triệu VNĐ/tháng, Thưởng hiệu suất và ca đêm, Bảo hiểm sức khỏe và tai nạn cao cấp', 'TP.HCM', 40000000, 60000000, 'full_time', 'senior', 'no', 1, 0, 'active', NOW(), NOW()),
(4, 4, 'Giảng viên Công nghệ Thông tin - Chuyên ngành AI/ML', 'EduTech Academy đang tìm kiếm một Giảng viên Công nghệ Thông tin chuyên về AI/ML để tham gia vào đội ngũ giảng dạy.', 'Bằng Thạc sĩ hoặc Tiến sĩ về Công nghệ Thông tin, Kinh nghiệm giảng dạy tối thiểu 2 năm, Thành thạo Python, R, và các công cụ AI/ML', 'Lương cạnh tranh: 20-30 triệu VNĐ/tháng, Thưởng hiệu suất giảng dạy, Bảo hiểm sức khỏe và tai nạn', 'TP.HCM', 20000000, 30000000, 'full_time', 'mid', 'partial', 0, 0, 'active', NOW(), NOW()),
(5, 2, 'Trưởng phòng Kinh doanh - Chuỗi siêu thị', 'RetailMax Corporation đang tìm kiếm một Trưởng phòng Kinh doanh có kinh nghiệm để phụ trách việc phát triển kinh doanh và mở rộng thị trường.', 'Bằng Cử nhân Kinh doanh, Marketing hoặc tương đương, Tối thiểu 5 năm kinh nghiệm kinh doanh, Kinh nghiệm quản lý team tối thiểu 2 năm', 'Lương cạnh tranh: 35-50 triệu VNĐ/tháng, Thưởng doanh số và hiệu suất, Bảo hiểm sức khỏe và tai nạn', 'Hà Nội', 35000000, 50000000, 'full_time', 'senior', 'no', 0, 1, 'active', NOW(), NOW()),
(6, 6, 'Senior UI/UX Designer - Digital Products', 'DesignStudio Pro đang tìm kiếm một Senior UI/UX Designer để thiết kế các sản phẩm số cho khách hàng.', 'Tối thiểu 4 năm kinh nghiệm thiết kế UI/UX, Thành thạo Figma, Adobe XD, Sketch, Kinh nghiệm với user research và prototyping', 'Lương cạnh tranh: 22-32 triệu VNĐ/tháng, Thưởng dự án, Bảo hiểm sức khỏe', 'TP.HCM', 22000000, 32000000, 'full_time', 'senior', 'partial', 0, 1, 'active', NOW(), NOW()),
(7, 8, 'Logistics Manager - Supply Chain Operations', 'LogiTech Vietnam đang tìm kiếm một Logistics Manager để quản lý hoạt động chuỗi cung ứng.', 'Bằng Cử nhân Logistics hoặc tương đương, Tối thiểu 5 năm kinh nghiệm logistics, Kinh nghiệm quản lý team và dự án', 'Lương cạnh tranh: 28-40 triệu VNĐ/tháng, Thưởng hiệu suất, Bảo hiểm sức khỏe', 'TP.HCM', 28000000, 40000000, 'full_time', 'senior', 'no', 0, 0, 'active', NOW(), NOW()),
(8, 9, 'Real Estate Sales Manager - Property Development', 'RealEstate Plus đang tìm kiếm một Real Estate Sales Manager để phụ trách bán hàng và phát triển dự án bất động sản.', 'Bằng Cử nhân Bất động sản hoặc tương đương, Tối thiểu 4 năm kinh nghiệm bán hàng bất động sản, Kinh nghiệm quản lý team sales', 'Lương cạnh tranh: 25-35 triệu VNĐ/tháng, Hoa hồng cao, Bảo hiểm sức khỏe', 'TP.HCM', 25000000, 35000000, 'full_time', 'mid', 'no', 0, 0, 'active', NOW(), NOW()),
(9, 10, 'Content Marketing Manager - Digital Media', 'MediaGroup Vietnam đang tìm kiếm một Content Marketing Manager để phụ trách chiến lược nội dung và marketing.', 'Bằng Cử nhân Marketing hoặc tương đương, Tối thiểu 3 năm kinh nghiệm content marketing, Kinh nghiệm với social media và SEO', 'Lương cạnh tranh: 20-30 triệu VNĐ/tháng, Thưởng hiệu suất, Bảo hiểm sức khỏe', 'TP.HCM', 20000000, 30000000, 'full_time', 'mid', 'partial', 0, 0, 'active', NOW(), NOW()),
(10, 1, 'Full Stack Developer - Startup Environment', 'StartupHub Vietnam đang tìm kiếm một Full Stack Developer để tham gia vào việc phát triển các sản phẩm startup.', 'Tối thiểu 2 năm kinh nghiệm full stack development, Thành thạo React, Node.js, MongoDB, Kinh nghiệm với startup environment', 'Lương cạnh tranh: 18-28 triệu VNĐ/tháng, Cổ phiếu công ty, Bảo hiểm sức khỏe', 'TP.HCM', 18000000, 28000000, 'full_time', 'junior', 'full', 0, 0, 'active', NOW(), NOW()),
(1, 1, 'React Native Developer - Cross Platform', 'TechCorp Vietnam đang tìm kiếm một React Native Developer để phát triển ứng dụng cross-platform.', 'Tối thiểu 2 năm kinh nghiệm React Native, Thành thạo JavaScript, TypeScript, Kinh nghiệm với Redux và state management', 'Lương cạnh tranh: 20-30 triệu VNĐ/tháng, Thưởng dự án, Bảo hiểm sức khỏe', 'TP.HCM', 20000000, 30000000, 'full_time', 'mid', 'partial', 0, 0, 'active', NOW(), NOW()),
(2, 3, 'Financial Analyst - Investment Banking', 'FinTech Solutions đang tìm kiếm một Financial Analyst để phân tích tài chính và đầu tư.', 'Bằng Cử nhân Tài chính hoặc tương đương, Tối thiểu 3 năm kinh nghiệm phân tích tài chính, Thành thạo Excel và các công cụ phân tích', 'Lương cạnh tranh: 25-35 triệu VNĐ/tháng, Thưởng hiệu suất, Bảo hiểm sức khỏe', 'TP.HCM', 25000000, 35000000, 'full_time', 'mid', 'no', 0, 0, 'active', NOW(), NOW()),
(3, 5, 'Điều dưỡng viên - Khoa Nội', 'HealthCare Plus đang tìm kiếm một Điều dưỡng viên để chăm sóc bệnh nhân tại khoa nội.', 'Bằng Điều dưỡng từ trường đại học uy tín, Chứng chỉ hành nghề điều dưỡng, Tối thiểu 2 năm kinh nghiệm chăm sóc bệnh nhân', 'Lương cạnh tranh: 12-18 triệu VNĐ/tháng, Thưởng ca đêm, Bảo hiểm sức khỏe', 'TP.HCM', 12000000, 18000000, 'full_time', 'junior', 'no', 0, 0, 'active', NOW(), NOW()),
(4, 4, 'Giảng viên Tiếng Anh - Trung tâm Ngoại ngữ', 'EduTech Academy đang tìm kiếm một Giảng viên Tiếng Anh để giảng dạy tại trung tâm ngoại ngữ.', 'Bằng Cử nhân Tiếng Anh hoặc tương đương, Chứng chỉ IELTS 7.0 trở lên, Kinh nghiệm giảng dạy tiếng Anh tối thiểu 1 năm', 'Lương cạnh tranh: 15-25 triệu VNĐ/tháng, Thưởng hiệu suất, Bảo hiểm sức khỏe', 'TP.HCM', 15000000, 25000000, 'full_time', 'junior', 'no', 0, 0, 'active', NOW(), NOW()),
(5, 2, 'Nhân viên Bán hàng - Siêu thị', 'RetailMax Corporation đang tìm kiếm nhân viên bán hàng cho các siêu thị trong hệ thống.', 'Tốt nghiệp THPT trở lên, Kinh nghiệm bán hàng ưu tiên, Kỹ năng giao tiếp tốt, Nhiệt tình và trách nhiệm', 'Lương cạnh tranh: 8-12 triệu VNĐ/tháng, Thưởng doanh số, Bảo hiểm sức khỏe', 'Hà Nội', 8000000, 12000000, 'full_time', 'entry', 'no', 0, 0, 'active', NOW(), NOW()),
(6, 6, 'Graphic Designer - Brand Identity', 'DesignStudio Pro đang tìm kiếm một Graphic Designer để thiết kế brand identity cho khách hàng.', 'Tối thiểu 2 năm kinh nghiệm thiết kế đồ họa, Thành thạo Photoshop, Illustrator, InDesign, Kinh nghiệm với brand identity', 'Lương cạnh tranh: 15-25 triệu VNĐ/tháng, Thưởng dự án, Bảo hiểm sức khỏe', 'TP.HCM', 15000000, 25000000, 'full_time', 'junior', 'partial', 0, 0, 'active', NOW(), NOW()),
(7, 8, 'Nhân viên Kho - Logistics', 'LogiTech Vietnam đang tìm kiếm nhân viên kho để quản lý hàng hóa và xuất nhập kho.', 'Tốt nghiệp THPT trở lên, Kinh nghiệm làm việc tại kho ưu tiên, Kỹ năng sử dụng máy tính cơ bản, Trách nhiệm và cẩn thận', 'Lương cạnh tranh: 10-15 triệu VNĐ/tháng, Thưởng hiệu suất, Bảo hiểm sức khỏe', 'TP.HCM', 10000000, 15000000, 'full_time', 'entry', 'no', 0, 0, 'active', NOW(), NOW()),
(8, 9, 'Môi giới Bất động sản - Sales Agent', 'RealEstate Plus đang tìm kiếm môi giới bất động sản để bán hàng và tư vấn khách hàng.', 'Tốt nghiệp THPT trở lên, Kinh nghiệm bán hàng ưu tiên, Kỹ năng giao tiếp và thuyết phục tốt, Nhiệt tình và trách nhiệm', 'Lương cạnh tranh: 12-20 triệu VNĐ/tháng, Hoa hồng cao, Bảo hiểm sức khỏe', 'TP.HCM', 12000000, 20000000, 'full_time', 'entry', 'no', 0, 0, 'active', NOW(), NOW()),
(9, 10, 'Social Media Specialist - Digital Marketing', 'MediaGroup Vietnam đang tìm kiếm một Social Media Specialist để quản lý mạng xã hội và marketing.', 'Tối thiểu 2 năm kinh nghiệm social media marketing, Thành thạo Facebook, Instagram, TikTok, Kinh nghiệm với content creation', 'Lương cạnh tranh: 15-25 triệu VNĐ/tháng, Thưởng hiệu suất, Bảo hiểm sức khỏe', 'TP.HCM', 15000000, 25000000, 'full_time', 'junior', 'partial', 0, 0, 'active', NOW(), NOW()),
(10, 1, 'Frontend Developer - Web Applications', 'StartupHub Vietnam đang tìm kiếm một Frontend Developer để phát triển các ứng dụng web.', 'Tối thiểu 2 năm kinh nghiệm frontend development, Thành thạo React, Vue.js, HTML, CSS, JavaScript, Kinh nghiệm với responsive design', 'Lương cạnh tranh: 18-28 triệu VNĐ/tháng, Cổ phiếu công ty, Bảo hiểm sức khỏe', 'TP.HCM', 18000000, 28000000, 'full_time', 'junior', 'full', 0, 0, 'active', NOW(), NOW());

-- Insert Applications (More applications)
INSERT INTO applications (candidate_id, job_id, cover_letter, status, applied_at, created_at) VALUES
(1, 1, 'Kính gửi Quý Công ty, Tôi là Nguyễn Minh Tuấn, một Senior Flutter Developer với 5 năm kinh nghiệm...', 'pending', NOW(), NOW()),
(2, 1, 'Kính gửi Quý Công ty, Tôi là Trần Thị Hương, một UI/UX Designer với 4 năm kinh nghiệm...', 'pending', NOW(), NOW()),
(3, 2, 'Kính gửi Quý Công ty, Tôi là Lê Văn Đức, một Full-stack Developer với 6 năm kinh nghiệm...', 'shortlisted', NOW(), NOW()),
(4, 3, 'Kính gửi Quý Bệnh viện, Tôi là Phạm Thị Mai, một Data Scientist với 3 năm kinh nghiệm...', 'pending', NOW(), NOW()),
(5, 4, 'Kính gửi Quý Trung tâm, Tôi là Hoàng Minh Quang, một DevOps Engineer với 4 năm kinh nghiệm...', 'reviewed', NOW(), NOW()),
(6, 5, 'Kính gửi Quý Công ty, Tôi là Vũ Thị Lan, một Marketing Manager với 5 năm kinh nghiệm...', 'pending', NOW(), NOW()),
(7, 6, 'Kính gửi Quý Công ty, Tôi là Đỗ Văn Hùng, một Sales Director với 7 năm kinh nghiệm...', 'interview', NOW(), NOW()),
(8, 7, 'Kính gửi Quý Công ty, Tôi là Bùi Thị Nga, một Accountant với 4 năm kinh nghiệm...', 'pending', NOW(), NOW()),
(9, 8, 'Kính gửi Quý Công ty, Tôi là Ngô Văn Tài, một Teacher với 6 năm kinh nghiệm...', 'rejected', NOW(), NOW()),
(10, 9, 'Kính gửi Quý Công ty, Tôi là Lý Thị Hoa, một Nurse với 5 năm kinh nghiệm...', 'pending', NOW(), NOW()),
(11, 10, 'Kính gửi Quý Công ty, Tôi là Trịnh Văn Nam, một Graphic Designer với 3 năm kinh nghiệm...', 'pending', NOW(), NOW()),
(12, 11, 'Kính gửi Quý Công ty, Tôi là Đinh Thị Thu, một Customer Service Manager với 4 năm kinh nghiệm...', 'pending', NOW(), NOW()),
(13, 12, 'Kính gửi Quý Công ty, Tôi là Phan Văn Long, một Logistics Coordinator với 5 năm kinh nghiệm...', 'pending', NOW(), NOW()),
(14, 13, 'Kính gửi Quý Công ty, Tôi là Võ Thị Hạnh, một Real Estate Agent với 6 năm kinh nghiệm...', 'pending', NOW(), NOW()),
(15, 14, 'Kính gửi Quý Công ty, Tôi là Cao Văn Sơn, một Content Creator với 3 năm kinh nghiệm...', 'pending', NOW(), NOW());

-- Insert Notifications (More notifications)
INSERT INTO notifications (user_id, title, message, type, data, read_at, created_at) VALUES
(1, 'Ứng tuyển thành công', 'Đơn ứng tuyển của bạn cho vị trí Senior Flutter Developer đã được gửi thành công.', 'application_status', '{"job_id": 1, "status": "pending"}', NULL, NOW()),
(2, 'Ứng tuyển thành công', 'Đơn ứng tuyển của bạn cho vị trí Senior Flutter Developer đã được gửi thành công.', 'application_status', '{"job_id": 1, "status": "pending"}', NULL, NOW()),
(3, 'Ứng tuyển được chọn', 'Chúc mừng! Đơn ứng tuyển của bạn đã được chọn vào vòng tiếp theo.', 'application_status', '{"job_id": 2, "status": "shortlisted"}', NULL, NOW()),
(4, 'Ứng tuyển thành công', 'Đơn ứng tuyển của bạn cho vị trí Bác sĩ Tim mạch đã được gửi thành công.', 'application_status', '{"job_id": 3, "status": "pending"}', NULL, NOW()),
(5, 'Ứng tuyển đã được xem xét', 'Đơn ứng tuyển của bạn đã được xem xét. Chúng tôi sẽ thông báo kết quả sớm nhất.', 'application_status', '{"job_id": 4, "status": "reviewed"}', NULL, NOW()),
(6, 'Ứng tuyển thành công', 'Đơn ứng tuyển của bạn cho vị trí Trưởng phòng Kinh doanh đã được gửi thành công.', 'application_status', '{"job_id": 5, "status": "pending"}', NULL, NOW()),
(7, 'Mời phỏng vấn', 'Chúc mừng! Bạn đã được mời phỏng vấn cho vị trí Senior UI/UX Designer.', 'interview', '{"job_id": 6, "interview_date": "2024-01-15 14:00:00"}', NULL, NOW()),
(8, 'Ứng tuyển thành công', 'Đơn ứng tuyển của bạn cho vị trí Logistics Manager đã được gửi thành công.', 'application_status', '{"job_id": 7, "status": "pending"}', NULL, NOW()),
(9, 'Ứng tuyển bị từ chối', 'Rất tiếc, đơn ứng tuyển của bạn cho vị trí Real Estate Sales Manager đã bị từ chối.', 'application_status', '{"job_id": 8, "status": "rejected"}', NULL, NOW()),
(10, 'Ứng tuyển thành công', 'Đơn ứng tuyển của bạn cho vị trí Content Marketing Manager đã được gửi thành công.', 'application_status', '{"job_id": 9, "status": "pending"}', NULL, NOW());

-- Insert News (More news articles)
INSERT INTO news (title, summary, content, author, category, tags, status, published_at, created_at) VALUES
('Xu hướng tuyển dụng IT 2024: AI và Cloud Computing lên ngôi', 'Thị trường tuyển dụng IT Việt Nam năm 2024 chứng kiến sự bùng nổ của các vị trí liên quan đến AI, Machine Learning và Cloud Computing.', '<h2>Thị trường tuyển dụng IT Việt Nam 2024</h2><p>Năm 2024, thị trường tuyển dụng IT Việt Nam tiếp tục phát triển mạnh mẽ với sự bùng nổ của các công nghệ mới...</p>', 'DT - TOP CV', 'trends', '["IT", "Xu hướng", "Công nghệ"]', 'published', NOW(), NOW()),
('Kỹ năng mềm quan trọng nhất trong tuyển dụng 2024', 'Kỹ năng mềm ngày càng trở nên quan trọng trong tuyển dụng. Theo khảo sát mới nhất, 85% nhà tuyển dụng coi kỹ năng mềm quan trọng hơn kỹ năng kỹ thuật.', '<h2>Tầm quan trọng của kỹ năng mềm</h2><p>Trong bối cảnh thị trường lao động cạnh tranh ngày càng gay gắt...</p>', 'HR Expert', 'skills', '["Kỹ năng mềm", "Tuyển dụng", "Phát triển bản thân"]', 'published', NOW(), NOW()),
('Remote Work: Xu hướng làm việc mới sau COVID-19', 'Làm việc từ xa đã trở thành xu hướng mới trong thị trường lao động. 70% công ty Việt Nam đã áp dụng mô hình hybrid work.', '<h2>Xu hướng Remote Work tại Việt Nam</h2><p>Sau đại dịch COVID-19, làm việc từ xa đã trở thành xu hướng mới...</p>', 'Workplace Expert', 'trends', '["Remote Work", "Hybrid Work", "Xu hướng"]', 'published', NOW(), NOW()),
('Cách viết CV hiệu quả cho người mới bắt đầu', 'CV là ấn tượng đầu tiên của bạn với nhà tuyển dụng. Một CV tốt cần ngắn gọn, rõ ràng, và thể hiện được điểm mạnh của bạn.', '<h2>Bí quyết viết CV thu hút nhà tuyển dụng</h2><p>CV là công cụ quan trọng nhất trong quá trình tìm việc...</p>', 'Career Coach', 'skills', '["CV", "Tuyển dụng", "Kỹ năng"]', 'published', NOW(), NOW()),
('Top 10 công ty công nghệ tốt nhất để làm việc tại Việt Nam', 'Danh sách các công ty công nghệ hàng đầu Việt Nam với môi trường làm việc tốt nhất, lương cao và cơ hội phát triển.', '<h2>Những công ty công nghệ đáng mơ ước</h2><p>Việt Nam đang trở thành trung tâm công nghệ của Đông Nam Á...</p>', 'Tech Reporter', 'news', '["Công ty công nghệ", "Môi trường làm việc", "Việt Nam"]', 'published', NOW(), NOW()),
('Kỹ năng cần thiết cho Flutter Developer', 'Flutter đang trở thành framework phổ biến cho phát triển mobile app. Để trở thành Flutter Developer giỏi, bạn cần nắm vững những kỹ năng gì?', '<h2>Những kỹ năng quan trọng mà một Flutter Developer cần có</h2><p>Flutter đang trở thành framework phổ biến cho phát triển mobile app...</p>', 'Tech Expert', 'skills', '["Flutter", "Mobile", "Kỹ năng"]', 'published', NOW(), NOW()),
('Xu hướng lương IT Việt Nam 2024', 'Báo cáo chi tiết về mức lương trong ngành IT Việt Nam năm 2024, so sánh theo vị trí, kinh nghiệm và địa phương.', '<h2>Mức lương IT Việt Nam 2024</h2><p>Ngành IT Việt Nam tiếp tục là một trong những ngành có mức lương cao nhất...</p>', 'Salary Expert', 'trends', '["Lương", "IT", "Việt Nam"]', 'published', NOW(), NOW()),
('Cách chuẩn bị phỏng vấn xin việc hiệu quả', 'Phỏng vấn là bước quan trọng nhất trong quá trình tìm việc. Làm thế nào để chuẩn bị và thể hiện tốt nhất trong buổi phỏng vấn?', '<h2>Bí quyết phỏng vấn thành công</h2><p>Phỏng vấn là cơ hội để bạn thể hiện bản thân và chứng minh năng lực...</p>', 'Interview Coach', 'skills', '["Phỏng vấn", "Tuyển dụng", "Kỹ năng"]', 'published', NOW(), NOW());

-- Insert Saved Jobs (More saved jobs)
INSERT INTO saved_jobs (user_id, job_id, saved_at) VALUES
(1, 2, NOW()),
(1, 4, NOW()),
(1, 6, NOW()),
(2, 1, NOW()),
(2, 3, NOW()),
(3, 2, NOW()),
(3, 5, NOW()),
(4, 3, NOW()),
(4, 7, NOW()),
(5, 4, NOW()),
(5, 8, NOW()),
(6, 5, NOW()),
(6, 9, NOW()),
(7, 6, NOW()),
(7, 10, NOW()),
(8, 7, NOW()),
(8, 11, NOW()),
(9, 8, NOW()),
(9, 12, NOW()),
(10, 9, NOW()),
(10, 13, NOW());

-- Insert Job Searches (More job searches)
INSERT INTO job_searches (user_id, keyword, location, category_id, salary_min, salary_max, employment_type, experience_level, results_count, searched_at) VALUES
(1, 'flutter developer', 'TP.HCM', 1, 20000000, 40000000, 'full_time', 'senior', 5, NOW()),
(2, 'ui ux designer', 'Hà Nội', 6, 15000000, 30000000, 'full_time', 'mid', 3, NOW()),
(3, 'backend developer', 'Đà Nẵng', 1, 25000000, 45000000, 'full_time', 'senior', 4, NOW()),
(4, 'data scientist', 'TP.HCM', 1, 20000000, 35000000, 'full_time', 'mid', 2, NOW()),
(5, 'devops engineer', 'Hà Nội', 1, 25000000, 40000000, 'full_time', 'senior', 3, NOW()),
(6, 'marketing manager', 'TP.HCM', 2, 18000000, 30000000, 'full_time', 'mid', 4, NOW()),
(7, 'sales director', 'Hà Nội', 2, 30000000, 50000000, 'full_time', 'senior', 2, NOW()),
(8, 'accountant', 'TP.HCM', 3, 12000000, 20000000, 'full_time', 'mid', 3, NOW()),
(9, 'teacher', 'Đà Nẵng', 4, 10000000, 18000000, 'full_time', 'junior', 2, NOW()),
(10, 'nurse', 'TP.HCM', 5, 10000000, 15000000, 'full_time', 'junior', 1, NOW());

-- Update job statistics
UPDATE jobs SET 
    views_count = FLOOR(RAND() * 100) + 50,
    applications_count = FLOOR(RAND() * 20) + 5
WHERE id IN (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20);

-- Success message
SELECT 'Enhanced sample data imported successfully!' as message;
SELECT 'Total records: 15 candidates, 10 employers, 10 companies, 20 jobs, 15 applications, 10 notifications, 8 news articles' as info;
