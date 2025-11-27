-- Cập nhật bảng profiles để thêm các trường mới
USE recruitment_app;

-- Thêm các cột mới vào bảng profiles nếu chưa có
ALTER TABLE profiles 
ADD COLUMN IF NOT EXISTS phone VARCHAR(20) NULL,
ADD COLUMN IF NOT EXISTS address TEXT NULL,
ADD COLUMN IF NOT EXISTS linkedin VARCHAR(255) NULL,
ADD COLUMN IF NOT EXISTS github VARCHAR(255) NULL;

-- Cập nhật dữ liệu mẫu
UPDATE profiles SET 
    phone = '0123456789',
    address = 'Hà Nội, Việt Nam',
    linkedin = 'https://linkedin.com/in/demo',
    github = 'https://github.com/demo'
WHERE user_id = 1;

UPDATE profiles SET 
    phone = '0987654321',
    address = 'TP.HCM, Việt Nam',
    linkedin = 'https://linkedin.com/in/employer',
    github = 'https://github.com/employer'
WHERE user_id = 2;
