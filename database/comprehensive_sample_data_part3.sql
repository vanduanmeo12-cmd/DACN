-- =============================================
-- COMPREHENSIVE SAMPLE DATA PART 3 - JOBS
-- =============================================

-- Insert Jobs (25 detailed jobs with comprehensive descriptions)
INSERT INTO jobs (company_id, category_id, title, description, requirements, benefits, location, salary_min, salary_max, employment_type, experience_level, remote_option, urgent, featured, status) VALUES

(1, 1, 'Senior Flutter Developer - Mobile App Development', 
'Chúng tôi đang tìm kiếm một Senior Flutter Developer có kinh nghiệm để tham gia vào team phát triển ứng dụng di động. Bạn sẽ chịu trách nhiệm phát triển và duy trì các ứng dụng mobile chất lượng cao, làm việc với team đa chức năng để tạo ra trải nghiệm người dùng tuyệt vời.

**Trách nhiệm chính:**
- Phát triển ứng dụng mobile sử dụng Flutter framework
- Tối ưu hóa hiệu suất ứng dụng và trải nghiệm người dùng
- Làm việc với API và tích hợp các dịch vụ backend
- Tham gia vào quá trình code review và đảm bảo chất lượng code
- Hợp tác với team UI/UX để triển khai thiết kế chính xác
- Debug và fix các lỗi trong ứng dụng
- Cập nhật và duy trì ứng dụng trên App Store và Google Play
- Tham gia vào quá trình thiết kế kiến trúc ứng dụng
- Hướng dẫn và mentoring junior developers
- Tham gia vào các cuộc họp planning và retrospective

**Môi trường làm việc:**
- Làm việc với team 15+ developers
- Sử dụng Agile/Scrum methodology
- Có cơ hội tham gia các dự án lớn với hơn 1 triệu users
- Được đào tạo và phát triển kỹ năng liên tục',

'**Yêu cầu bắt buộc:**
- Tối thiểu 3 năm kinh nghiệm phát triển ứng dụng mobile với Flutter
- Thành thạo Dart programming language
- Kinh nghiệm với state management (Provider, Bloc, hoặc Riverpod)
- Hiểu biết về RESTful API và JSON
- Kinh nghiệm với Firebase (Authentication, Firestore, Cloud Functions)
- Kinh nghiệm với Git và version control
- Có portfolio các ứng dụng đã phát triển
- Kỹ năng giao tiếp tiếng Anh tốt
- Có kinh nghiệm làm việc nhóm

**Yêu cầu ưu tiên:**
- Kinh nghiệm với native development (iOS/Android)
- Kinh nghiệm với CI/CD pipeline
- Kinh nghiệm với testing (Unit test, Widget test)
- Kinh nghiệm với payment integration
- Kinh nghiệm với push notifications
- Kinh nghiệm với microservices architecture
- Có kinh nghiệm mentoring junior developers
- Kinh nghiệm với performance optimization',

'**Quyền lợi:**
- Lương cạnh tranh: 25-35 triệu VNĐ/tháng
- Thưởng hiệu suất hàng quý (lên đến 3 tháng lương)
- Bảo hiểm sức khỏe và tai nạn cho cả gia đình
- Nghỉ phép có lương 15 ngày/năm
- Đào tạo và phát triển kỹ năng (budget 10 triệu VNĐ/năm)
- Môi trường làm việc năng động, sáng tạo
- Làm việc từ xa 2 ngày/tuần
- Tham gia các sự kiện công nghệ và conference
- Cơ hội thăng tiến trong công ty
- Laptop và thiết bị làm việc hiện đại
- Phụ cấp ăn trưa và gửi xe
- Thưởng dự án và cổ phiếu công ty',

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
- Tham gia vào quá trình code review và mentoring junior developers
- Thiết kế database và tối ưu hóa queries
- Thực hiện security audits và penetration testing
- Tham gia vào quá trình disaster recovery planning

**Môi trường làm việc:**
- Làm việc với team 20+ backend developers
- Sử dụng microservices architecture
- Có cơ hội làm việc với các công nghệ cutting-edge
- Được đào tạo về fintech và banking domain',

'**Yêu cầu bắt buộc:**
- Tối thiểu 4 năm kinh nghiệm phát triển backend
- Thành thạo Node.js, Express.js hoặc NestJS
- Kinh nghiệm với database (PostgreSQL, MongoDB)
- Hiểu biết về microservices architecture
- Kinh nghiệm với message queues (Redis, RabbitMQ)
- Kinh nghiệm với Docker và containerization
- Hiểu biết về security best practices
- Kinh nghiệm với Git và version control
- Kỹ năng giao tiếp tiếng Anh tốt
- Có kinh nghiệm làm việc nhóm

**Yêu cầu ưu tiên:**
- Kinh nghiệm với fintech hoặc banking domain
- Kinh nghiệm với AWS hoặc cloud platforms
- Kinh nghiệm với Kubernetes
- Kinh nghiệm với monitoring và logging tools
- Kinh nghiệm với payment gateway integration
- Chứng chỉ AWS hoặc cloud computing
- Kinh nghiệm với blockchain và cryptocurrency
- Kinh nghiệm với compliance và regulatory requirements',

'**Quyền lợi:**
- Lương cạnh tranh: 30-45 triệu VNĐ/tháng
- Thưởng hiệu suất và cổ phiếu công ty
- Bảo hiểm sức khỏe cao cấp cho cả gia đình
- Nghỉ phép có lương 20 ngày/năm
- Đào tạo và phát triển kỹ năng chuyên sâu (budget 15 triệu VNĐ/năm)
- Môi trường làm việc quốc tế
- Làm việc từ xa hoàn toàn
- Tham gia các khóa học và conference quốc tế
- Cơ hội thăng tiến nhanh chóng
- Laptop và thiết bị làm việc hiện đại
- Phụ cấp ăn trưa và gửi xe
- Thưởng dự án và performance bonus',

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
- Cập nhật kiến thức y khoa mới nhất
- Tham gia vào các chương trình tầm soát tim mạch
- Tư vấn dinh dưỡng và lối sống cho bệnh nhân
- Tham gia vào các hoạt động cộng đồng về sức khỏe tim mạch

**Môi trường làm việc:**
- Làm việc tại bệnh viện hiện đại với 200 giường bệnh
- Có cơ hội làm việc với các thiết bị y tế tiên tiến
- Được đào tạo và phát triển chuyên môn liên tục
- Có cơ hội tham gia các nghiên cứu khoa học',

'**Yêu cầu bắt buộc:**
- Bằng Bác sĩ Y khoa từ trường đại học uy tín
- Chứng chỉ hành nghề y khoa hợp lệ
- Chuyên khoa Tim mạch được công nhận
- Tối thiểu 5 năm kinh nghiệm thực hành
- Kinh nghiệm với các thủ thuật tim mạch can thiệp
- Khả năng làm việc dưới áp lực cao
- Kỹ năng giao tiếp tốt với bệnh nhân và đồng nghiệp
- Có kinh nghiệm làm việc nhóm
- Thành thạo tiếng Anh

**Yêu cầu ưu tiên:**
- Kinh nghiệm làm việc tại bệnh viện quốc tế
- Chứng chỉ chuyên khoa quốc tế
- Kinh nghiệm nghiên cứu khoa học
- Kinh nghiệm với các thiết bị y tế hiện đại
- Kinh nghiệm với telemedicine
- Có các công trình nghiên cứu được công bố
- Kinh nghiệm với medical device integration',

'**Quyền lợi:**
- Lương cạnh tranh: 40-60 triệu VNĐ/tháng
- Thưởng hiệu suất và ca đêm
- Bảo hiểm sức khỏe và tai nạn cao cấp cho cả gia đình
- Nghỉ phép có lương 25 ngày/năm
- Đào tạo chuyên môn liên tục (budget 20 triệu VNĐ/năm)
- Môi trường làm việc chuyên nghiệp
- Cơ hội tham gia hội nghị quốc tế
- Hỗ trợ nghiên cứu khoa học
- Cơ hội thăng tiến trong ngành y
- Phụ cấp ăn trưa và gửi xe
- Thưởng dự án và performance bonus
- Cơ hội hợp tác với các bệnh viện quốc tế',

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
- Tham gia vào các sự kiện và hội thảo công nghệ
- Phát triển các khóa học online và offline
- Tham gia vào các dự án hợp tác với doanh nghiệp
- Hướng dẫn sinh viên thực tập và tốt nghiệp

**Môi trường làm việc:**
- Làm việc tại trung tâm đào tạo hiện đại
- Có cơ hội làm việc với các công nghệ mới nhất
- Được đào tạo và phát triển chuyên môn liên tục
- Có cơ hội hợp tác với các doanh nghiệp lớn',

'**Yêu cầu bắt buộc:**
- Bằng Thạc sĩ hoặc Tiến sĩ về Công nghệ Thông tin
- Kinh nghiệm giảng dạy tối thiểu 2 năm
- Thành thạo Python, R, và các công cụ AI/ML
- Kinh nghiệm với TensorFlow, PyTorch, Scikit-learn
- Hiểu biết sâu về các thuật toán machine learning
- Kỹ năng giao tiếp và thuyết trình tốt
- Khả năng truyền đạt kiến thức phức tạp
- Có kinh nghiệm làm việc nhóm
- Thành thạo tiếng Anh

**Yêu cầu ưu tiên:**
- Kinh nghiệm làm việc trong ngành công nghiệp
- Có các công trình nghiên cứu được công bố
- Chứng chỉ giảng dạy hoặc sư phạm
- Kinh nghiệm với các dự án AI thực tế
- Có mạng lưới chuyên gia trong ngành
- Kinh nghiệm với online teaching
- Có kinh nghiệm mentoring sinh viên
- Kinh nghiệm với industry partnerships',

'**Quyền lợi:**
- Lương cạnh tranh: 20-30 triệu VNĐ/tháng
- Thưởng hiệu suất giảng dạy
- Bảo hiểm sức khỏe và tai nạn cho cả gia đình
- Nghỉ phép có lương 30 ngày/năm
- Đào tạo và phát triển chuyên môn (budget 15 triệu VNĐ/năm)
- Môi trường học thuật năng động
- Cơ hội nghiên cứu và xuất bản
- Tham gia các hội nghị quốc tế
- Cơ hội hợp tác với doanh nghiệp
- Phụ cấp ăn trưa và gửi xe
- Thưởng dự án và performance bonus
- Cơ hội thăng tiến trong ngành giáo dục',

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
- Báo cáo kết quả kinh doanh cho ban lãnh đạo
- Phát triển các chương trình khuyến mãi và marketing
- Tham gia vào các hoạt động mở rộng thị trường

**Môi trường làm việc:**
- Làm việc tại trụ sở chính với hơn 200 cửa hàng
- Có cơ hội làm việc với các thương hiệu quốc tế
- Được đào tạo và phát triển kỹ năng lãnh đạo
- Có cơ hội thăng tiến trong tập đoàn',

'**Yêu cầu bắt buộc:**
- Bằng Cử nhân Kinh doanh, Marketing hoặc tương đương
- Tối thiểu 5 năm kinh nghiệm kinh doanh
- Kinh nghiệm quản lý team tối thiểu 2 năm
- Kinh nghiệm trong ngành bán lẻ hoặc FMCG
- Kỹ năng lãnh đạo và quản lý nhân sự
- Kỹ năng giao tiếp và đàm phán xuất sắc
- Khả năng phân tích dữ liệu và báo cáo
- Thành thạo các công cụ Microsoft Office
- Có kinh nghiệm làm việc nhóm
- Thành thạo tiếng Anh

**Yêu cầu ưu tiên:**
- Kinh nghiệm với chuỗi siêu thị hoặc retail
- Chứng chỉ quản lý hoặc lãnh đạo
- Kinh nghiệm với CRM và sales tools
- Kinh nghiệm làm việc đa văn hóa
- Có mạng lưới quan hệ trong ngành
- Kinh nghiệm với digital marketing
- Có kinh nghiệm với supply chain management
- Kinh nghiệm với customer relationship management',

'**Quyền lợi:**
- Lương cạnh tranh: 35-50 triệu VNĐ/tháng
- Thưởng doanh số và hiệu suất
- Bảo hiểm sức khỏe và tai nạn cho cả gia đình
- Nghỉ phép có lương 20 ngày/năm
- Đào tạo và phát triển kỹ năng lãnh đạo (budget 20 triệu VNĐ/năm)
- Môi trường làm việc chuyên nghiệp
- Cơ hội thăng tiến trong tập đoàn
- Tham gia các khóa học quản lý
- Cơ hội làm việc với các thương hiệu quốc tế
- Phụ cấp ăn trưa và gửi xe
- Thưởng dự án và performance bonus
- Cơ hội tham gia các chương trình đào tạo quốc tế',

'Hà Nội', 35000000, 50000000, 'full_time', 'senior', 'no', 0, 1, 'active');
