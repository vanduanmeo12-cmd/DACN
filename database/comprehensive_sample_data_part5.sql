-- =============================================
-- COMPREHENSIVE SAMPLE DATA PART 5 - FINAL DATA (SAFE VERSION)
-- =============================================

-- Insert Saved Jobs (Using only job_id 1-5 for safety)
INSERT INTO saved_jobs (user_id, job_id, saved_at) VALUES
(1, 1, NOW()),
(1, 2, NOW()),
(1, 3, NOW()),
(2, 1, NOW()),
(2, 4, NOW()),
(2, 5, NOW()),
(3, 2, NOW()),
(3, 3, NOW()),
(3, 4, NOW()),
(4, 1, NOW()),
(4, 3, NOW()),
(4, 5, NOW()),
(5, 2, NOW()),
(5, 4, NOW()),
(5, 5, NOW()),
(6, 1, NOW()),
(6, 3, NOW()),
(6, 4, NOW()),
(7, 2, NOW()),
(7, 3, NOW()),
(7, 5, NOW()),
(8, 1, NOW()),
(8, 2, NOW()),
(8, 4, NOW()),
(9, 3, NOW()),
(9, 4, NOW()),
(9, 5, NOW()),
(10, 1, NOW()),
(10, 2, NOW()),
(10, 3, NOW());

-- Insert Job Searches (Analytics data)
INSERT INTO job_searches (user_id, keyword, category_id, location, salary_min, salary_max, employment_type, experience_level, results_count, searched_at) VALUES
(1, 'flutter developer', 1, 'Hà Nội', 15000000, 30000000, 'full_time', 'mid', 15, NOW()),
(2, 'ui ux designer', 4, 'TP.HCM', 12000000, 25000000, 'full_time', 'junior', 8, NOW()),
(3, 'backend developer', 1, 'Đà Nẵng', 18000000, 35000000, 'full_time', 'senior', 12, NOW()),
(4, 'data scientist', 1, 'Hà Nội', 20000000, 40000000, 'full_time', 'mid', 6, NOW()),
(5, 'devops engineer', 1, 'TP.HCM', 16000000, 32000000, 'full_time', 'mid', 9, NOW()),
(6, 'marketing manager', 2, 'Hà Nội', 10000000, 20000000, 'full_time', 'senior', 20, NOW()),
(7, 'sales director', 2, 'TP.HCM', 15000000, 30000000, 'full_time', 'senior', 18, NOW()),
(8, 'accountant', 3, 'Đà Nẵng', 8000000, 15000000, 'full_time', 'junior', 25, NOW()),
(9, 'teacher', 4, 'Hà Nội', 7000000, 12000000, 'full_time', 'entry', 30, NOW()),
(10, 'nurse', 5, 'TP.HCM', 6000000, 10000000, 'full_time', 'entry', 35, NOW()),
(11, 'flutter', 1, 'Hà Nội', 15000000, 30000000, 'full_time', 'mid', 15, NOW()),
(12, 'react', 1, 'TP.HCM', 14000000, 28000000, 'full_time', 'mid', 18, NOW()),
(13, 'python', 1, 'Đà Nẵng', 16000000, 32000000, 'full_time', 'senior', 14, NOW()),
(14, 'java', 1, 'Hà Nội', 17000000, 34000000, 'full_time', 'senior', 16, NOW()),
(15, 'javascript', 1, 'TP.HCM', 13000000, 26000000, 'full_time', 'mid', 22, NOW());

-- Update job statistics (Set realistic view and application counts)
UPDATE jobs SET views_count = FLOOR(RAND() * 1000) + 100 WHERE id <= 5;
UPDATE jobs SET applications_count = FLOOR(RAND() * 50) + 5 WHERE id <= 5;

-- Insert additional news articles
INSERT INTO news (title, summary, content, author, category, tags, status, published_at, created_at) VALUES
('Cách viết CV hiệu quả cho ngành IT', 
'CV là ấn tượng đầu tiên của bạn với nhà tuyển dụng. Một CV tốt cần ngắn gọn, rõ ràng, và thể hiện được điểm mạnh của bạn.',
'<h2>Bí quyết viết CV thu hút nhà tuyển dụng</h2>
<p>CV là ấn tượng đầu tiên của bạn với nhà tuyển dụng. Một CV tốt cần ngắn gọn, rõ ràng, và thể hiện được điểm mạnh của bạn.</p>

<h3>Những điều cần lưu ý khi viết CV</h3>
<ul>
<li><strong>Thông tin cá nhân:</strong> Đầy đủ và chính xác</li>
<li><strong>Kinh nghiệm làm việc:</strong> Liệt kê theo thứ tự thời gian</li>
<li><strong>Học vấn:</strong> Trình độ học vấn và chứng chỉ</li>
<li><strong>Kỹ năng:</strong> Kỹ năng chuyên môn và kỹ năng mềm</li>
<li><strong>Dự án:</strong> Các dự án đã tham gia</li>
</ul>

<h3>Lỗi thường gặp khi viết CV</h3>
<ul>
<li>Thông tin không chính xác</li>
<li>CV quá dài hoặc quá ngắn</li>
<li>Không có mục tiêu nghề nghiệp rõ ràng</li>
<li>Thiếu thông tin liên hệ</li>
<li>Không cập nhật thông tin mới nhất</li>
</ul>',
'Career Expert', 'news', '["CV", "Tuyển dụng", "Kỹ năng", "Viết CV", "IT"]', 'published', NOW(), NOW()),

('Phỏng vấn xin việc: Những câu hỏi thường gặp', 
'Phỏng vấn xin việc là bước quan trọng trong quá trình tuyển dụng. Hãy chuẩn bị kỹ lưỡng để có thể trả lời tốt các câu hỏi của nhà tuyển dụng.',
'<h2>Chuẩn bị cho buổi phỏng vấn</h2>
<p>Phỏng vấn xin việc là bước quan trọng trong quá trình tuyển dụng. Hãy chuẩn bị kỹ lưỡng để có thể trả lời tốt các câu hỏi của nhà tuyển dụng.</p>

<h3>Câu hỏi thường gặp trong phỏng vấn</h3>
<ol>
<li><strong>Hãy giới thiệu về bản thân:</strong> Chuẩn bị câu trả lời ngắn gọn, súc tích</li>
<li><strong>Tại sao bạn muốn làm việc tại công ty này:</strong> Nghiên cứu về công ty</li>
<li><strong>Điểm mạnh và điểm yếu của bạn:</strong> Thành thật và tích cực</li>
<li><strong>Kinh nghiệm làm việc:</strong> Kể về các dự án đã tham gia</li>
<li><strong>Mục tiêu nghề nghiệp:</strong> Có kế hoạch rõ ràng</li>
</ol>

<h3>Tips để phỏng vấn thành công</h3>
<ul>
<li>Đến đúng giờ</li>
<li>Ăn mặc phù hợp</li>
<li>Chuẩn bị câu hỏi cho nhà tuyển dụng</li>
<li>Thể hiện sự tự tin</li>
<li>Lắng nghe cẩn thận</li>
</ul>',
'Interview Coach', 'skills', '["Phỏng vấn", "Tuyển dụng", "Kỹ năng", "Chuẩn bị", "Thành công"]', 'published', NOW(), NOW()),

('Lương thưởng trong ngành IT Việt Nam 2024', 
'Ngành IT Việt Nam đang có mức lương cạnh tranh và tăng trưởng mạnh. Hãy tìm hiểu về mức lương trung bình trong ngành.',
'<h2>Mức lương IT Việt Nam 2024</h2>
<p>Ngành IT Việt Nam đang có mức lương cạnh tranh và tăng trưởng mạnh. Theo khảo sát mới nhất, mức lương trung bình trong ngành IT tăng 15% so với năm 2023.</p>

<h3>Mức lương theo vị trí</h3>
<ul>
<li><strong>Junior Developer:</strong> 12-20 triệu VNĐ/tháng</li>
<li><strong>Mid-level Developer:</strong> 20-35 triệu VNĐ/tháng</li>
<li><strong>Senior Developer:</strong> 35-60 triệu VNĐ/tháng</li>
<li><strong>Tech Lead:</strong> 60-100 triệu VNĐ/tháng</li>
<li><strong>CTO:</strong> 100-200 triệu VNĐ/tháng</li>
</ul>

<h3>Yếu tố ảnh hưởng đến lương</h3>
<ul>
<li>Kinh nghiệm làm việc</li>
<li>Kỹ năng chuyên môn</li>
<li>Vị trí địa lý</li>
<li>Quy mô công ty</li>
<li>Ngành nghề</li>
</ul>

<h3>Tips để đàm phán lương</h3>
<ul>
<li>Nghiên cứu thị trường</li>
<li>Chuẩn bị lý lẽ thuyết phục</li>
<li>Thể hiện giá trị của bản thân</li>
<li>Linh hoạt trong đàm phán</li>
<li>Xem xét các quyền lợi khác</li>
</ul>',
'Salary Expert', 'trends', '["Lương", "IT", "Việt Nam", "2024", "Đàm phán"]', 'published', NOW(), NOW());
