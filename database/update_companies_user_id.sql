-- Cập nhật user_id cho companies
USE recruitment_app;

-- Cập nhật từng company với employer tương ứng
UPDATE companies SET user_id = 22 WHERE id = 1; -- TechCorp Vietnam -> Nguyễn Văn An
UPDATE companies SET user_id = 23 WHERE id = 2; -- FinTech Solutions -> Trần Thị Bình  
UPDATE companies SET user_id = 24 WHERE id = 3; -- HealthCare Plus -> Lê Văn Cường
UPDATE companies SET user_id = 25 WHERE id = 4; -- EduTech Academy -> Phạm Thị Dung
UPDATE companies SET user_id = 26 WHERE id = 5; -- RetailMax Corporation -> Hoàng Văn Em

-- Kiểm tra kết quả
SELECT 'UPDATED COMPANIES' as info;
SELECT c.id, c.name, c.user_id, u.name as user_name, u.email 
FROM companies c 
LEFT JOIN users u ON c.user_id = u.id 
WHERE c.user_id IS NOT NULL;
