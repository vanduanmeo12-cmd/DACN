-- =============================================
-- COMPREHENSIVE SAMPLE DATA PART 4 - APPLICATIONS & NEWS (SAFE VERSION)
-- =============================================

-- Insert Applications (Using job_id from 1-10, assuming jobs exist)
INSERT INTO applications (candidate_id, job_id, cover_letter, status, applied_at) VALUES

(1, 1, 'Kính gửi Quý Công ty,

Tôi là Nguyễn Minh Tuấn, một Senior Flutter Developer với 5 năm kinh nghiệm phát triển ứng dụng di động. Tôi rất quan tâm đến vị trí này.

Với kinh nghiệm phát triển hơn 20 ứng dụng thành công trên App Store và Google Play, tôi tự tin có thể đóng góp tích cực vào sự phát triển của công ty. Tôi thành thạo Flutter, Dart, Firebase và các công nghệ mobile hiện đại.

Trong vai trò hiện tại tại một công ty công nghệ, tôi đã:
- Phát triển ứng dụng e-commerce với hơn 100,000 users
- Tối ưu hóa hiệu suất ứng dụng, giảm 40% thời gian load
- Dẫn dắt team 5 developers và quản lý dự án từ A-Z
- Thực hiện code review và mentoring junior developers

Tôi đặc biệt quan tâm đến việc phát triển các ứng dụng có tác động tích cực đến cuộc sống người dùng.

Xin chân thành cảm ơn và mong nhận được phản hồi từ Quý công ty.

Trân trọng,
Nguyễn Minh Tuấn', 'pending', NOW()),

(2, 2, 'Kính gửi Quý Công ty,

Tôi là Trần Thị Hương, một UI/UX Designer với 4 năm kinh nghiệm thiết kế giao diện người dùng. Tôi rất quan tâm đến vị trí này.

Tôi có kinh nghiệm làm việc chặt chẽ với các developer để đảm bảo thiết kế được triển khai chính xác và tạo ra trải nghiệm người dùng tuyệt vời.

Trong vai trò hiện tại tại một studio thiết kế, tôi đã:
- Thiết kế giao diện cho hơn 30 ứng dụng mobile
- Làm việc với team development để đảm bảo design consistency
- Thực hiện user research và usability testing
- Tạo ra design system và component library

Tôi mong muốn được đóng góp vào sự phát triển của công ty.

Xin chân thành cảm ơn.

Trân trọng,
Trần Thị Hương', 'pending', NOW()),

(3, 3, 'Kính gửi Quý Công ty,

Tôi là Lê Văn Đức, một Full-stack Developer với 6 năm kinh nghiệm phát triển web và backend. Tôi rất quan tâm đến vị trí này.

Với kinh nghiệm phát triển các hệ thống tài chính và thanh toán, tôi hiểu rõ tầm quan trọng của bảo mật và hiệu suất.

Trong vai trò hiện tại tại một ngân hàng, tôi đã:
- Phát triển hệ thống thanh toán với hơn 1 triệu transactions/ngày
- Thiết kế và triển khai microservices architecture
- Thực hiện security audits và penetration testing
- Tối ưu hóa database performance, giảm 60% query time

Tôi tin rằng có thể đóng góp tích cực vào sự phát triển của công ty.

Xin chân thành cảm ơn.

Trân trọng,
Lê Văn Đức', 'shortlisted', NOW()),

(4, 4, 'Kính gửi Quý Công ty,

Tôi là Phạm Thị Mai, một Data Scientist với 3 năm kinh nghiệm trong lĩnh vực y tế và chăm sóc sức khỏe. Tôi rất quan tâm đến vị trí này.

Tôi có kinh nghiệm phân tích dữ liệu bệnh nhân, dự đoán nguy cơ bệnh tật và tối ưu hóa quy trình điều trị.

Trong vai trò hiện tại tại một trung tâm y tế, tôi đã:
- Phân tích dữ liệu của hơn 50,000 bệnh nhân
- Phát triển model dự đoán nguy cơ tim mạch với độ chính xác 85%
- Tối ưu hóa quy trình điều trị, giảm 30% thời gian chờ đợi
- Thực hiện research và publish 3 papers về medical AI

Tôi mong muốn được đóng góp vào sự phát triển của công ty.

Xin chân thành cảm ơn.

Trân trọng,
Phạm Thị Mai', 'pending', NOW()),

(5, 5, 'Kính gửi Quý Công ty,

Tôi là Hoàng Minh Quang, một DevOps Engineer với 4 năm kinh nghiệm trong lĩnh vực công nghệ. Tôi rất quan tâm đến vị trí này.

Với kinh nghiệm làm việc với các công nghệ cloud và containerization, tôi có thể chia sẻ kiến thức thực tế về DevOps và cloud computing.

Trong vai trò hiện tại tại một công ty công nghệ, tôi đã:
- Triển khai hơn 50 hệ thống trên cloud
- Quản lý infrastructure cho hơn 20 dự án
- Thực hiện CI/CD pipeline và automation
- Mentoring 5 junior DevOps engineers

Tôi đặc biệt quan tâm đến việc đóng góp vào sự phát triển của công ty.

Xin chân thành cảm ơn.

Trân trọng,
Hoàng Minh Quang', 'reviewed', NOW());

-- Insert Notifications (More detailed notifications)
INSERT INTO notifications (user_id, title, message, type, data, read_at, created_at) VALUES
(1, 'Ứng tuyển thành công', 'Đơn ứng tuyển của bạn đã được gửi thành công. Chúng tôi sẽ liên hệ với bạn trong thời gian sớm nhất để sắp xếp phỏng vấn.', 'application_status', '{"job_id": 1, "status": "pending"}', NULL, NOW()),
(2, 'Ứng tuyển thành công', 'Đơn ứng tuyển của bạn đã được gửi thành công. Chúng tôi sẽ liên hệ với bạn trong thời gian sớm nhất để sắp xếp phỏng vấn.', 'application_status', '{"job_id": 2, "status": "pending"}', NULL, NOW()),
(3, 'Ứng tuyển được chọn', 'Chúc mừng! Đơn ứng tuyển của bạn đã được chọn vào vòng tiếp theo. Chúng tôi sẽ liên hệ để sắp xếp phỏng vấn trong tuần tới.', 'application_status', '{"job_id": 3, "status": "shortlisted", "next_step": "Interview"}', NULL, NOW()),
(4, 'Ứng tuyển thành công', 'Đơn ứng tuyển của bạn đã được gửi thành công. Chúng tôi sẽ liên hệ với bạn trong thời gian sớm nhất để sắp xếp phỏng vấn.', 'application_status', '{"job_id": 4, "status": "pending"}', NULL, NOW()),
(5, 'Ứng tuyển đã được xem xét', 'Đơn ứng tuyển của bạn đã được xem xét. Chúng tôi sẽ thông báo kết quả trong thời gian sớm nhất.', 'application_status', '{"job_id": 5, "status": "reviewed"}', NULL, NOW());

-- Insert News (More comprehensive news articles)
INSERT INTO news (title, summary, content, author, category, tags, status, published_at, created_at) VALUES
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
<li><strong>Blockchain và Web3:</strong> Tăng 80% nhu cầu tuyển dụng</li>
</ul>

<h3>Mức lương trung bình</h3>
<p>Mức lương trung bình trong ngành IT Việt Nam năm 2024:</p>
<ul>
<li>Junior Developer: 15-25 triệu VNĐ/tháng</li>
<li>Mid-level Developer: 25-40 triệu VNĐ/tháng</li>
<li>Senior Developer: 40-60 triệu VNĐ/tháng</li>
<li>Tech Lead: 60-100 triệu VNĐ/tháng</li>
<li>CTO: 100-200 triệu VNĐ/tháng</li>
</ul>',
'DT - TOP CV', 'trends', '["IT", "Xu hướng", "Công nghệ", "AI", "Cloud Computing"]', 'published', NOW(), NOW()),

('Kỹ năng mềm quan trọng nhất trong tuyển dụng 2024',
'Kỹ năng mềm ngày càng trở nên quan trọng trong tuyển dụng. Theo khảo sát mới nhất, 85% nhà tuyển dụng coi kỹ năng mềm quan trọng hơn kỹ năng kỹ thuật.',
'<h2>Tầm quan trọng của kỹ năng mềm</h2>
<p>Trong bối cảnh thị trường lao động cạnh tranh ngày càng gay gắt, kỹ năng mềm đã trở thành yếu tố quyết định trong việc tuyển dụng. Theo khảo sát của Vietnam HR Association, 85% nhà tuyển dụng coi kỹ năng mềm quan trọng hơn kỹ năng kỹ thuật.</p>

<h3>Top 10 kỹ năng mềm được săn đón</h3>
<ol>
<li><strong>Giao tiếp hiệu quả:</strong> Khả năng truyền đạt ý tưởng rõ ràng và lắng nghe tích cực</li>
<li><strong>Làm việc nhóm:</strong> Hợp tác và hỗ trợ đồng nghiệp để đạt mục tiêu chung</li>
<li><strong>Giải quyết vấn đề:</strong> Tư duy phản biện và sáng tạo trong việc tìm giải pháp</li>
<li><strong>Lãnh đạo:</strong> Dẫn dắt và truyền cảm hứng cho team</li>
<li><strong>Thích ứng:</strong> Linh hoạt với thay đổi và học hỏi nhanh</li>
</ol>',
'HR Expert', 'skills', '["Kỹ năng mềm", "Tuyển dụng", "Phát triển bản thân", "Giao tiếp", "Teamwork"]', 'published', NOW(), NOW()),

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
</ul>',
'Workplace Expert', 'trends', '["Remote Work", "Hybrid Work", "Xu hướng", "COVID-19", "Làm việc từ xa"]', 'published', NOW(), NOW());
