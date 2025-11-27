-- =============================================
-- COMPREHENSIVE SAMPLE DATA FOR RECRUITMENT APP
-- Realistic and detailed data like real-world scenarios
-- =============================================

-- Insert Categories (More comprehensive categories)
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
('Truyền thông & Quảng cáo', 'Việc làm truyền thông, quảng cáo, PR, content', '#8B5CF6', 'megaphone'),
('Pháp lý & Tư vấn', 'Việc làm luật sư, tư vấn pháp lý, compliance', '#6366F1', 'scale'),
('Nông nghiệp & Thực phẩm', 'Việc làm nông nghiệp, chế biến thực phẩm, F&B', '#22C55E', 'leaf');

-- Insert Users (Candidates) - 20 candidates with diverse backgrounds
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
('Cao Văn Sơn', 'son.cao@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0943210987', NOW()),
('Lương Thị Minh', 'minh.luong@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0932109876', NOW()),
('Hồ Văn Thành', 'thanh.ho@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0921098765', NOW()),
('Đặng Thị Linh', 'linh.dang@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0910987654', NOW()),
('Tôn Văn Hải', 'hai.ton@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0909876543', NOW()),
('Nguyễn Thị Kim', 'kim.nguyen@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'candidate', '0998765432', NOW());

-- Insert Users (Employers) - 15 employers from different industries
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
('Lý Thị Linh', 'linh.ly@startup.vn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0900000000', NOW()),
('Trịnh Văn Mạnh', 'manh.trinh@legal.vn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0911111112', NOW()),
('Đinh Thị Nga', 'nga.dinh@agriculture.vn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0922222223', NOW()),
('Phan Văn Oanh', 'oanh.phan@manufacturing.vn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0933333334', NOW()),
('Võ Thị Phượng', 'phuong.vo@consulting.vn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0944444445', NOW()),
('Cao Văn Quang', 'quang.cao@energy.vn', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'employer', '0955555556', NOW());

-- Insert Companies (15 companies with detailed information)
INSERT INTO companies (name, description, website, logo_url, address, phone, email, industry, size, founded_year, created_at) VALUES
('TechCorp Vietnam', 'Công ty công nghệ hàng đầu Việt Nam, chuyên phát triển phần mềm và ứng dụng di động. Với hơn 500 nhân viên và văn phòng tại 3 thành phố lớn, chúng tôi đã phục vụ hơn 1000 khách hàng trong và ngoài nước.', 'https://techcorp.vn', '/uploads/logos/techcorp.png', 'Tầng 15, Tòa nhà Landmark 72, Phường Phú Mỹ, Quận 7, TP.HCM', '028-1234-5678', 'info@techcorp.vn', 'Công nghệ thông tin', 'large', 2015, NOW()),
('FinTech Solutions', 'Công ty fintech chuyên cung cấp giải pháp thanh toán và ngân hàng số. Chúng tôi đã phát triển hơn 50 sản phẩm fintech và phục vụ hơn 2 triệu người dùng trên toàn quốc.', 'https://fintech.com', '/uploads/logos/fintech.png', 'Tầng 8, Tòa nhà Bitexco, Quận 1, TP.HCM', '028-2345-6789', 'contact@fintech.com', 'Tài chính', 'medium', 2018, NOW()),
('HealthCare Plus', 'Bệnh viện tư nhân chuyên khoa tim mạch và nội tiết với 200 giường bệnh và đội ngũ y bác sĩ giàu kinh nghiệm. Chúng tôi đã điều trị hơn 50,000 bệnh nhân và thực hiện hơn 10,000 ca phẫu thuật.', 'https://healthcareplus.vn', '/uploads/logos/healthcare.png', '123 Đường Lê Văn Việt, Quận 9, TP.HCM', '028-3456-7890', 'info@healthcareplus.vn', 'Y tế', 'large', 2010, NOW()),
('EduTech Academy', 'Trung tâm đào tạo công nghệ và kỹ năng số hàng đầu Việt Nam. Chúng tôi đã đào tạo hơn 10,000 học viên và có hơn 100 giảng viên chuyên nghiệp.', 'https://edutech.vn', '/uploads/logos/edutech.png', '456 Đường Nguyễn Thị Minh Khai, Quận 3, TP.HCM', '028-4567-8901', 'hello@edutech.vn', 'Giáo dục', 'small', 2020, NOW()),
('RetailMax Corporation', 'Chuỗi siêu thị và cửa hàng tiện ích trên toàn quốc với hơn 200 cửa hàng và 5,000 nhân viên. Chúng tôi phục vụ hơn 1 triệu khách hàng mỗi tháng.', 'https://retailmax.vn', '/uploads/logos/retailmax.png', '789 Đường Cách Mạng Tháng 8, Quận 10, TP.HCM', '028-5678-9012', 'hr@retailmax.vn', 'Bán lẻ', 'enterprise', 2005, NOW()),
('DesignStudio Pro', 'Studio thiết kế chuyên nghiệp cho thương hiệu và sản phẩm. Chúng tôi đã thiết kế hơn 500 thương hiệu và sản phẩm cho các công ty lớn trong và ngoài nước.', 'https://designstudio.vn', '/uploads/logos/designstudio.png', '321 Đường Nguyễn Huệ, Quận 1, TP.HCM', '028-6789-0123', 'info@designstudio.vn', 'Thiết kế', 'medium', 2017, NOW()),
('LogiTech Vietnam', 'Công ty logistics và vận tải hàng đầu Việt Nam với hơn 1000 xe tải và 300 nhân viên. Chúng tôi phục vụ hơn 500 khách hàng trên toàn quốc.', 'https://logitech.vn', '/uploads/logos/logitech.png', '654 Đường Võ Văn Tần, Quận 3, TP.HCM', '028-7890-1234', 'contact@logitech.vn', 'Vận tải', 'large', 2012, NOW()),
('RealEstate Plus', 'Công ty bất động sản chuyên nghiệp với hơn 20 năm kinh nghiệm. Chúng tôi đã bán và cho thuê hơn 10,000 bất động sản và có hơn 200 nhân viên.', 'https://realestateplus.vn', '/uploads/logos/realestate.png', '987 Đường Lê Lợi, Quận 1, TP.HCM', '028-8901-2345', 'info@realestateplus.vn', 'Bất động sản', 'medium', 2016, NOW()),
('MediaGroup Vietnam', 'Tập đoàn truyền thông và quảng cáo với hơn 15 năm kinh nghiệm. Chúng tôi đã thực hiện hơn 1000 chiến dịch quảng cáo và có hơn 300 nhân viên.', 'https://mediagroup.vn', '/uploads/logos/mediagroup.png', '147 Đường Pasteur, Quận 3, TP.HCM', '028-9012-3456', 'hr@mediagroup.vn', 'Truyền thông', 'large', 2014, NOW()),
('StartupHub Vietnam', 'Vườn ươm khởi nghiệp và đầu tư với hơn 100 startup đang được ươm tạo. Chúng tôi đã đầu tư hơn 50 tỷ VNĐ vào các startup tiềm năng.', 'https://startuphub.vn', '/uploads/logos/startuphub.png', '258 Đường Điện Biên Phủ, Quận Bình Thạnh, TP.HCM', '028-0123-4567', 'hello@startuphub.vn', 'Công nghệ', 'small', 2021, NOW()),
('LegalConsult Vietnam', 'Công ty tư vấn pháp lý chuyên nghiệp với hơn 50 luật sư và chuyên gia pháp lý. Chúng tôi đã tư vấn cho hơn 1000 doanh nghiệp và cá nhân.', 'https://legalconsult.vn', '/uploads/logos/legalconsult.png', '369 Đường Nguyễn Thị Minh Khai, Quận 1, TP.HCM', '028-1234-5679', 'info@legalconsult.vn', 'Pháp lý', 'medium', 2019, NOW()),
('AgriTech Solutions', 'Công ty công nghệ nông nghiệp với hơn 10 năm kinh nghiệm. Chúng tôi đã phát triển hơn 20 sản phẩm công nghệ nông nghiệp và phục vụ hơn 1000 nông dân.', 'https://agritech.vn', '/uploads/logos/agritech.png', '741 Đường Lê Văn Việt, Quận 9, TP.HCM', '028-2345-6780', 'contact@agritech.vn', 'Nông nghiệp', 'small', 2018, NOW()),
('Manufacturing Corp', 'Công ty sản xuất hàng đầu Việt Nam với hơn 5 nhà máy và 2000 nhân viên. Chúng tôi sản xuất hơn 100 sản phẩm và xuất khẩu đến 30 quốc gia.', 'https://manufacturing.vn', '/uploads/logos/manufacturing.png', '852 Đường Cách Mạng Tháng 8, Quận 10, TP.HCM', '028-3456-7891', 'hr@manufacturing.vn', 'Sản xuất', 'enterprise', 2008, NOW()),
('Consulting Group', 'Công ty tư vấn quản lý và chiến lược với hơn 100 chuyên gia tư vấn. Chúng tôi đã tư vấn cho hơn 500 doanh nghiệp và tổ chức.', 'https://consulting.vn', '/uploads/logos/consulting.png', '963 Đường Pasteur, Quận 3, TP.HCM', '028-4567-8902', 'info@consulting.vn', 'Tư vấn', 'medium', 2015, NOW()),
('Energy Solutions', 'Công ty năng lượng tái tạo với hơn 20 dự án năng lượng mặt trời và gió. Chúng tôi đã cung cấp năng lượng sạch cho hơn 100,000 hộ gia đình.', 'https://energy.vn', '/uploads/logos/energy.png', '159 Đường Điện Biên Phủ, Quận Bình Thạnh, TP.HCM', '028-5678-9013', 'contact@energy.vn', 'Năng lượng', 'large', 2017, NOW());
