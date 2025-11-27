-- =============================================
-- COMPLETE DATABASE SCHEMA FOR RECRUITMENT APP
-- =============================================

-- Drop existing database if exists
DROP DATABASE IF EXISTS recruitment_app;

-- Create database
CREATE DATABASE recruitment_app CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE recruitment_app;

-- =============================================
-- 1. USERS TABLE (Updated)
-- =============================================
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20) NULL,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('candidate', 'employer', 'admin') NOT NULL DEFAULT 'candidate',
    status ENUM('active', 'inactive', 'suspended') NOT NULL DEFAULT 'active',
    avatar_url VARCHAR(500) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_role (role),
    INDEX idx_status (status)
);

-- =============================================
-- 2. PROFILES TABLE (Updated)
-- =============================================
CREATE TABLE profiles (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    headline VARCHAR(255) NULL,
    education TEXT NULL,
    experience TEXT NULL,
    skills TEXT NULL,
    cv_url VARCHAR(500) NULL,
    phone VARCHAR(20) NULL,
    address VARCHAR(255) NULL,
    linkedin VARCHAR(255) NULL,
    github VARCHAR(255) NULL,
    avatar_url VARCHAR(500) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_profile (user_id)
);

-- =============================================
-- 3. COMPANIES TABLE
-- =============================================
CREATE TABLE companies (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    description TEXT NULL,
    website VARCHAR(255) NULL,
    logo_url VARCHAR(500) NULL,
    address VARCHAR(255) NULL,
    phone VARCHAR(20) NULL,
    email VARCHAR(255) NULL,
    size ENUM('startup', 'small', 'medium', 'large', 'enterprise') NULL,
    industry VARCHAR(100) NULL,
    founded_year INT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_name (name),
    INDEX idx_industry (industry)
);

-- =============================================
-- 4. CATEGORIES TABLE
-- =============================================
CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT NULL,
    icon VARCHAR(100) NULL,
    color VARCHAR(7) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_name (name)
);

-- =============================================
-- 5. JOBS TABLE
-- =============================================
CREATE TABLE jobs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    company_id INT NOT NULL,
    category_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    requirements TEXT NULL,
    benefits TEXT NULL,
    location VARCHAR(255) NOT NULL,
    salary_min INT NULL,
    salary_max INT NULL,
    salary_currency VARCHAR(3) DEFAULT 'VND',
    employment_type ENUM('full_time', 'part_time', 'contract', 'internship', 'freelance') NOT NULL DEFAULT 'full_time',
    experience_level ENUM('entry', 'junior', 'mid', 'senior', 'lead', 'executive') NULL,
    remote_option ENUM('no', 'partial', 'full') DEFAULT 'no',
    status ENUM('active', 'paused', 'closed', 'draft') NOT NULL DEFAULT 'draft',
    featured BOOLEAN DEFAULT FALSE,
    urgent BOOLEAN DEFAULT FALSE,
    application_deadline DATE NULL,
    views_count INT DEFAULT 0,
    applications_count INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (company_id) REFERENCES companies(id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT,
    INDEX idx_title (title),
    INDEX idx_location (location),
    INDEX idx_status (status),
    INDEX idx_employment_type (employment_type),
    INDEX idx_experience_level (experience_level),
    INDEX idx_created_at (created_at),
    INDEX idx_featured (featured),
    INDEX idx_urgent (urgent)
);

-- =============================================
-- 6. APPLICATIONS TABLE
-- =============================================
CREATE TABLE applications (
    id INT PRIMARY KEY AUTO_INCREMENT,
    job_id INT NOT NULL,
    candidate_id INT NOT NULL,
    status ENUM('pending', 'reviewed', 'shortlisted', 'interview', 'rejected', 'hired') NOT NULL DEFAULT 'pending',
    cover_letter TEXT NULL,
    cv_url VARCHAR(500) NULL,
    expected_salary INT NULL,
    available_from DATE NULL,
    interview_date DATETIME NULL,
    interview_location VARCHAR(255) NULL,
    interview_notes TEXT NULL,
    rejection_reason TEXT NULL,
    applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (job_id) REFERENCES jobs(id) ON DELETE CASCADE,
    FOREIGN KEY (candidate_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_job_candidate (job_id, candidate_id),
    INDEX idx_status (status),
    INDEX idx_applied_at (applied_at),
    INDEX idx_interview_date (interview_date)
);

-- =============================================
-- 7. SAVED_JOBS TABLE
-- =============================================
CREATE TABLE saved_jobs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    job_id INT NOT NULL,
    saved_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (job_id) REFERENCES jobs(id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_job (user_id, job_id),
    INDEX idx_user_id (user_id),
    INDEX idx_saved_at (saved_at)
);

-- =============================================
-- 8. NOTIFICATIONS TABLE
-- =============================================
CREATE TABLE notifications (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    type ENUM('application_status', 'job_match', 'interview', 'news', 'system') NOT NULL,
    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    data JSON NULL,
    read_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_type (type),
    INDEX idx_read_at (read_at),
    INDEX idx_created_at (created_at)
);

-- =============================================
-- 9. NEWS TABLE
-- =============================================
CREATE TABLE news (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    summary TEXT NULL,
    author VARCHAR(100) NOT NULL,
    category ENUM('news', 'skills', 'trends', 'recruitment') NOT NULL,
    featured_image VARCHAR(500) NULL,
    tags JSON NULL,
    views_count INT DEFAULT 0,
    status ENUM('draft', 'published', 'archived') NOT NULL DEFAULT 'draft',
    published_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_category (category),
    INDEX idx_status (status),
    INDEX idx_published_at (published_at),
    INDEX idx_created_at (created_at)
);

-- =============================================
-- 10. JOB_SEARCHES TABLE (For analytics)
-- =============================================
CREATE TABLE job_searches (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NULL,
    keyword VARCHAR(255) NULL,
    category_id INT NULL,
    location VARCHAR(255) NULL,
    salary_min INT NULL,
    salary_max INT NULL,
    employment_type VARCHAR(50) NULL,
    experience_level VARCHAR(50) NULL,
    results_count INT DEFAULT 0,
    searched_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL,
    INDEX idx_user_id (user_id),
    INDEX idx_keyword (keyword),
    INDEX idx_searched_at (searched_at)
);

-- =============================================
-- 11. BANNERS TABLE
-- =============================================
CREATE TABLE banners (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    description TEXT NULL,
    image_url VARCHAR(500) NOT NULL,
    link_url VARCHAR(500) NULL,
    position ENUM('top', 'middle', 'bottom') NOT NULL DEFAULT 'top',
    order_index INT DEFAULT 0,
    status ENUM('active', 'inactive') NOT NULL DEFAULT 'active',
    start_date DATE NULL,
    end_date DATE NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_position (position),
    INDEX idx_status (status),
    INDEX idx_order (order_index)
);

-- =============================================
-- 12. REPORTS TABLE
-- =============================================
CREATE TABLE reports (
    id INT PRIMARY KEY AUTO_INCREMENT,
    reporter_id INT NOT NULL,
    reported_type ENUM('job', 'company', 'user') NOT NULL,
    reported_id INT NOT NULL,
    reason ENUM('spam', 'inappropriate', 'fake', 'other') NOT NULL,
    description TEXT NULL,
    status ENUM('pending', 'reviewed', 'resolved', 'dismissed') NOT NULL DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (reporter_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_reported_type (reported_type),
    INDEX idx_status (status),
    INDEX idx_created_at (created_at)
);

-- =============================================
-- INSERT SEED DATA
-- =============================================

-- Insert categories
INSERT INTO categories (name, description, icon, color) VALUES
('Công nghệ', 'Việc làm trong lĩnh vực công nghệ thông tin', 'computer', '#667eea'),
('Kinh doanh', 'Việc làm kinh doanh và quản lý', 'business', '#764ba2'),
('Marketing', 'Việc làm marketing và quảng cáo', 'campaign', '#f093fb'),
('Design', 'Việc làm thiết kế và sáng tạo', 'palette', '#ff9a9e'),
('Kế toán', 'Việc làm kế toán và tài chính', 'account_balance', '#4ecdc4');

-- Insert sample companies
INSERT INTO companies (name, description, website, address, phone, email, size, industry, founded_year) VALUES
('TechCorp Vietnam', 'Công ty công nghệ hàng đầu Việt Nam', 'https://techcorp.vn', 'Hà Nội, Việt Nam', '024-1234-5678', 'contact@techcorp.vn', 'large', 'Technology', 2010),
('DesignStudio', 'Studio thiết kế chuyên nghiệp', 'https://designstudio.com', 'TP.HCM, Việt Nam', '028-8765-4321', 'hello@designstudio.com', 'medium', 'Design', 2015),
('WebCorp', 'Công ty phát triển web', 'https://webcorp.vn', 'Đà Nẵng, Việt Nam', '0236-1111-2222', 'info@webcorp.vn', 'small', 'Technology', 2018);

-- Insert sample jobs
INSERT INTO jobs (company_id, category_id, title, description, requirements, benefits, location, salary_min, salary_max, employment_type, experience_level, status, featured) VALUES
(1, 1, 'Flutter Developer', 'Phát triển ứng dụng mobile với Flutter framework', 'Kinh nghiệm 2-3 năm với Flutter, Dart, Firebase', 'Lương cạnh tranh, bảo hiểm đầy đủ, môi trường năng động', 'Hà Nội', 15000000, 25000000, 'full_time', 'mid', 'active', TRUE),
(1, 1, 'Backend Developer', 'Phát triển hệ thống backend với Node.js', 'Kinh nghiệm với Node.js, MongoDB, Redis', 'Lương hấp dẫn, thưởng dự án, đào tạo kỹ năng', 'Hà Nội', 12000000, 20000000, 'full_time', 'junior', 'active', FALSE),
(2, 4, 'UI/UX Designer', 'Thiết kế giao diện người dùng cho web và mobile', 'Kinh nghiệm với Figma, Adobe Creative Suite', 'Lương cạnh tranh, cơ hội sáng tạo, team trẻ', 'TP.HCM', 10000000, 18000000, 'full_time', 'mid', 'active', TRUE),
(3, 1, 'Full Stack Developer', 'Phát triển full-stack với React và Node.js', 'Kinh nghiệm với React, Node.js, MySQL', 'Lương hấp dẫn, remote work, thưởng performance', 'Đà Nẵng', 13000000, 22000000, 'full_time', 'mid', 'active', FALSE);

-- Insert sample news
INSERT INTO news (title, content, summary, author, category, tags, status, published_at) VALUES
('Xu hướng việc làm IT năm 2024', 'Năm 2024 đánh dấu sự phát triển mạnh mẽ của AI, Machine Learning và các công nghệ mới. Các công ty đang tìm kiếm nhân tài có kỹ năng về AI, blockchain, và cloud computing...', 'Các xu hướng công nghệ và việc làm hot nhất trong năm 2024', 'DT - TOP CV', 'trends', '["IT", "Xu hướng", "Công nghệ"]', 'published', NOW()),
('Kỹ năng cần thiết cho Flutter Developer', 'Flutter đang trở thành framework phổ biến cho phát triển mobile app. Để trở thành Flutter Developer giỏi, bạn cần nắm vững Dart, hiểu về state management, và có kinh nghiệm với các package phổ biến...', 'Những kỹ năng quan trọng mà một Flutter Developer cần có', 'DT - TOP CV', 'skills', '["Flutter", "Mobile", "Kỹ năng"]', 'published', NOW()),
('Cách viết CV hiệu quả', 'CV là ấn tượng đầu tiên của bạn với nhà tuyển dụng. Một CV tốt cần ngắn gọn, rõ ràng, và thể hiện được điểm mạnh của bạn...', 'Bí quyết viết CV thu hút nhà tuyển dụng', 'DT - TOP CV', 'news', '["CV", "Tuyển dụng", "Kỹ năng"]', 'published', NOW());

-- Insert sample admin user
INSERT INTO users (name, email, password_hash, role, status) VALUES
('Admin System', 'admin@dt-topcv.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin', 'active');

-- =============================================
-- CREATE VIEWS FOR COMMON QUERIES
-- =============================================

-- View for job listings with company info
CREATE VIEW job_listings AS
SELECT 
    j.id,
    j.title,
    j.description,
    j.location,
    j.salary_min,
    j.salary_max,
    j.employment_type,
    j.experience_level,
    j.created_at,
    c.name as company_name,
    c.logo_url as company_logo,
    cat.name as category_name,
    cat.color as category_color
FROM jobs j
JOIN companies c ON j.company_id = c.id
JOIN categories cat ON j.category_id = cat.id
WHERE j.status = 'active';

-- View for application details
CREATE VIEW application_details AS
SELECT 
    a.id,
    a.status,
    a.applied_at,
    a.interview_date,
    j.title as job_title,
    c.name as company_name,
    u.name as candidate_name,
    u.email as candidate_email
FROM applications a
JOIN jobs j ON a.job_id = j.id
JOIN companies c ON j.company_id = c.id
JOIN users u ON a.candidate_id = u.id;

-- =============================================
-- CREATE STORED PROCEDURES
-- =============================================

DELIMITER //

-- Procedure to get job statistics
CREATE PROCEDURE GetJobStats()
BEGIN
    SELECT 
        COUNT(*) as total_jobs,
        COUNT(CASE WHEN status = 'active' THEN 1 END) as active_jobs,
        COUNT(CASE WHEN featured = TRUE THEN 1 END) as featured_jobs,
        AVG(salary_min) as avg_min_salary,
        AVG(salary_max) as avg_max_salary
    FROM jobs;
END //

-- Procedure to get user statistics
CREATE PROCEDURE GetUserStats()
BEGIN
    SELECT 
        COUNT(*) as total_users,
        COUNT(CASE WHEN role = 'candidate' THEN 1 END) as candidates,
        COUNT(CASE WHEN role = 'employer' THEN 1 END) as employers,
        COUNT(CASE WHEN status = 'active' THEN 1 END) as active_users
    FROM users;
END //

DELIMITER ;

-- =============================================
-- CREATE TRIGGERS
-- =============================================

-- Trigger to update job applications count
DELIMITER //
CREATE TRIGGER update_job_applications_count
AFTER INSERT ON applications
FOR EACH ROW
BEGIN
    UPDATE jobs 
    SET applications_count = applications_count + 1 
    WHERE id = NEW.job_id;
END //

CREATE TRIGGER update_job_applications_count_delete
AFTER DELETE ON applications
FOR EACH ROW
BEGIN
    UPDATE jobs 
    SET applications_count = applications_count - 1 
    WHERE id = OLD.job_id;
END //
DELIMITER ;

-- =============================================
-- CREATE INDEXES FOR PERFORMANCE
-- =============================================

-- Composite indexes for common queries
CREATE INDEX idx_jobs_company_status ON jobs(company_id, status);
CREATE INDEX idx_jobs_category_status ON jobs(category_id, status);
CREATE INDEX idx_jobs_location_status ON jobs(location, status);
CREATE INDEX idx_applications_candidate_status ON applications(candidate_id, status);
CREATE INDEX idx_applications_job_status ON applications(job_id, status);
CREATE INDEX idx_notifications_user_read ON notifications(user_id, read_at);

-- =============================================
-- GRANT PERMISSIONS (if needed)
-- =============================================
-- GRANT ALL PRIVILEGES ON recruitment_app.* TO 'recruitment_user'@'localhost' IDENTIFIED BY 'recruitment_password';
-- FLUSH PRIVILEGES;
