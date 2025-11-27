-- =============================================
-- SIMPLE CLEAR DATA SCRIPT
-- =============================================

-- Disable foreign key checks
SET FOREIGN_KEY_CHECKS = 0;

-- Clear all data using DELETE (safer than TRUNCATE with foreign keys)
DELETE FROM job_searches;
DELETE FROM saved_jobs;
DELETE FROM notifications;
DELETE FROM news;
DELETE FROM applications;
DELETE FROM jobs;
DELETE FROM profiles;
DELETE FROM companies;
DELETE FROM users;
DELETE FROM categories;

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;

-- Reset auto increment
ALTER TABLE users AUTO_INCREMENT = 1;
ALTER TABLE companies AUTO_INCREMENT = 1;
ALTER TABLE categories AUTO_INCREMENT = 1;
ALTER TABLE jobs AUTO_INCREMENT = 1;
ALTER TABLE applications AUTO_INCREMENT = 1;
ALTER TABLE profiles AUTO_INCREMENT = 1;
ALTER TABLE notifications AUTO_INCREMENT = 1;
ALTER TABLE news AUTO_INCREMENT = 1;
ALTER TABLE saved_jobs AUTO_INCREMENT = 1;
ALTER TABLE job_searches AUTO_INCREMENT = 1;

-- Show success message
SELECT 'All data cleared successfully!' as message;
