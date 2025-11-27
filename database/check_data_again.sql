-- Kiểm tra dữ liệu sau khi thêm cột
USE recruitment_app;

SELECT 'USERS (EMPLOYERS)' as info;
SELECT id, name, email, role FROM users WHERE role = 'employer' LIMIT 5;

SELECT 'COMPANIES' as info;
SELECT id, name, user_id FROM companies LIMIT 5;

SELECT 'JOBS' as info;
SELECT id, title, company_id FROM jobs LIMIT 5;
