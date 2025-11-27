-- =============================================
-- CLEAR EXISTING DATA BEFORE IMPORT
-- =============================================

-- Disable foreign key checks temporarily
SET FOREIGN_KEY_CHECKS = 0;

-- Clear all tables in correct order (respecting foreign keys)
-- First clear tables that reference other tables
DELETE FROM job_searches;
DELETE FROM saved_jobs;
DELETE FROM notifications;
DELETE FROM news;
DELETE FROM applications;  -- References jobs and users
DELETE FROM jobs;          -- References companies and categories
DELETE FROM profiles;      -- References users
DELETE FROM companies;
DELETE FROM users;
DELETE FROM categories;

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;

-- Reset auto increment counters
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
