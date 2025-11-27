-- Kiểm tra company của user_id 22
USE recruitment_app;

SELECT 'USER 22 INFO' as info;
SELECT id, name, email, role FROM users WHERE id = 22;

SELECT 'COMPANY INFO' as info;
SELECT id, name, user_id FROM companies WHERE user_id = 22;

SELECT 'ALL COMPANIES' as info;
SELECT id, name, user_id FROM companies LIMIT 10;
