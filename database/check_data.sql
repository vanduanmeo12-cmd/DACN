-- Kiểm tra dữ liệu trong database
USE recruitment_app;

-- Kiểm tra users
SELECT 'USERS' as table_name, COUNT(*) as count FROM users;
SELECT 'CANDIDATES' as type, COUNT(*) as count FROM users WHERE role = 'candidate';
SELECT 'EMPLOYERS' as type, COUNT(*) as count FROM users WHERE role = 'employer';

-- Kiểm tra companies
SELECT 'COMPANIES' as table_name, COUNT(*) as count FROM companies;

-- Kiểm tra categories
SELECT 'CATEGORIES' as table_name, COUNT(*) as count FROM categories;

-- Kiểm tra jobs
SELECT 'JOBS' as table_name, COUNT(*) as count FROM jobs;
SELECT 'ACTIVE_JOBS' as type, COUNT(*) as count FROM jobs WHERE status = 'active';

-- Kiểm tra applications
SELECT 'APPLICATIONS' as table_name, COUNT(*) as count FROM applications;

-- Kiểm tra saved_jobs
SELECT 'SAVED_JOBS' as table_name, COUNT(*) as count FROM saved_jobs;

-- Hiển thị một vài jobs mẫu
SELECT 'SAMPLE_JOBS' as info;
SELECT id, title, company_id, status, created_at FROM jobs LIMIT 5;

-- Hiển thị một vài companies mẫu
SELECT 'SAMPLE_COMPANIES' as info;
SELECT id, name, industry FROM companies LIMIT 5;
