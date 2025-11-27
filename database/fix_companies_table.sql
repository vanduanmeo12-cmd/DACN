-- Thêm cột user_id vào bảng companies
USE recruitment_app;

-- Thêm cột user_id
ALTER TABLE companies ADD COLUMN user_id INT NULL AFTER id;

-- Thêm foreign key constraint
ALTER TABLE companies ADD CONSTRAINT fk_companies_user_id 
FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE;

-- Cập nhật dữ liệu mẫu: gán company cho employer users
UPDATE companies c 
JOIN users u ON u.role = 'employer' 
SET c.user_id = u.id 
WHERE c.id = u.id - 1; -- Giả sử company_id = user_id - 1

-- Kiểm tra kết quả
SELECT 'UPDATED COMPANIES' as info;
SELECT id, name, user_id FROM companies WHERE user_id IS NOT NULL;
