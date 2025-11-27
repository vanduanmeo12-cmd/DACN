-- Database: recruitment_app
CREATE DATABASE IF NOT EXISTS recruitment_app CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE recruitment_app;

-- Users
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  email VARCHAR(160) NOT NULL UNIQUE,
  phone VARCHAR(30) NULL,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('candidate','employer','admin') NOT NULL DEFAULT 'candidate',
  status ENUM('active','blocked','pending') NOT NULL DEFAULT 'active',
  created_at DATETIME NOT NULL,
  updated_at DATETIME NULL,
  INDEX (role),
  INDEX (status)
);

-- Profiles
CREATE TABLE IF NOT EXISTS profiles (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  avatar_url VARCHAR(255) NULL,
  headline VARCHAR(200) NULL,
  education TEXT NULL,
  experience TEXT NULL,
  skills TEXT NULL,
  cv_url VARCHAR(255) NULL,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Companies
CREATE TABLE IF NOT EXISTS companies (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(160) NOT NULL,
  description TEXT NULL,
  website VARCHAR(200) NULL,
  logo_url VARCHAR(255) NULL,
  owner_user_id INT NULL,
  created_at DATETIME NOT NULL,
  FOREIGN KEY (owner_user_id) REFERENCES users(id) ON DELETE SET NULL
);

-- Categories
CREATE TABLE IF NOT EXISTS categories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  slug VARCHAR(140) NOT NULL UNIQUE
);

-- Jobs
CREATE TABLE IF NOT EXISTS jobs (
  id INT AUTO_INCREMENT PRIMARY KEY,
  company_id INT NOT NULL,
  title VARCHAR(200) NOT NULL,
  description TEXT NULL,
  requirements TEXT NULL,
  location VARCHAR(160) NULL,
  salary_min INT DEFAULT 0,
  salary_max INT DEFAULT 0,
  category_id INT NULL,
  status ENUM('draft','published','closed') NOT NULL DEFAULT 'published',
  created_by INT NULL,
  created_at DATETIME NOT NULL,
  updated_at DATETIME NULL,
  INDEX (status),
  INDEX (category_id),
  FOREIGN KEY (company_id) REFERENCES companies(id) ON DELETE CASCADE,
  FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL,
  FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL
);

-- Applications
CREATE TABLE IF NOT EXISTS applications (
  id INT AUTO_INCREMENT PRIMARY KEY,
  job_id INT NOT NULL,
  user_id INT NOT NULL,
  status ENUM('applied','viewed','interview','rejected','hired') NOT NULL DEFAULT 'applied',
  note VARCHAR(500) NULL,
  created_at DATETIME NOT NULL,
  updated_at DATETIME NULL,
  INDEX (status),
  FOREIGN KEY (job_id) REFERENCES jobs(id) ON DELETE CASCADE,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Notifications
CREATE TABLE IF NOT EXISTS notifications (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  title VARCHAR(200) NOT NULL,
  message TEXT NOT NULL,
  is_read TINYINT(1) NOT NULL DEFAULT 0,
  created_at DATETIME NOT NULL,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Banners
CREATE TABLE IF NOT EXISTS banners (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(200) NOT NULL,
  image_url VARCHAR(255) NOT NULL,
  link_url VARCHAR(255) NULL,
  active TINYINT(1) NOT NULL DEFAULT 1
);

-- Reports
CREATE TABLE IF NOT EXISTS reports (
  id INT AUTO_INCREMENT PRIMARY KEY,
  reporter_user_id INT NOT NULL,
  target_type ENUM('job','user','company') NOT NULL,
  target_id INT NOT NULL,
  reason VARCHAR(300) NOT NULL,
  status ENUM('open','in_progress','resolved') NOT NULL DEFAULT 'open',
  created_at DATETIME NOT NULL,
  FOREIGN KEY (reporter_user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Seed data
INSERT INTO users(name,email,phone,password_hash,role,status,created_at) VALUES
('Admin','admin@demo.com',NULL,'$2y$10$2e4Qmc3fapmG2IhFJb9gW.K7qk3iQm3qXy7k4c5k8V0o7b7s5M2yG','admin','active',NOW()),
('Cường Candidate','cuong@demo.com','0900000001','$2y$10$2e4Qmc3fapmG2IhFJb9gW.K7qk3iQm3qXy7k4c5k8V0o7b7s5M2yG','candidate','active',NOW()),
('Mai Employer','mai@demo.com','0900000002','$2y$10$2e4Qmc3fapmG2IhFJb9gW.K7qk3iQm3qXy7k4c5k8V0o7b7s5M2yG','employer','active',NOW());

INSERT INTO companies(name,description,website,logo_url,owner_user_id,created_at) VALUES
('Tech A','Công ty công nghệ A','https://example.com',NULL,3,NOW());

INSERT INTO categories(name,slug) VALUES
('Lập trình','lap-trinh'),('Thiết kế','thiet-ke'),('Kinh doanh','kinh-doanh');

INSERT INTO jobs(company_id,title,description,requirements,location,salary_min,salary_max,category_id,status,created_by,created_at) VALUES
(1,'Flutter Developer','Phát triển ứng dụng Flutter','2+ năm Flutter, REST API','Hà Nội',1500,2500,1,'published',3,NOW()),
(1,'UI/UX Designer','Thiết kế UI/UX cho sản phẩm','Figma, prototyping','TP.HCM',1000,1800,2,'published',3,NOW());

INSERT INTO applications(job_id,user_id,status,created_at) VALUES
(1,2,'applied',NOW());

INSERT INTO banners(title,image_url,link_url,active) VALUES
('Chào mừng đến với Recruitment App','/static/banner1.png',NULL,1);

INSERT INTO notifications(user_id,title,message,is_read,created_at) VALUES
(2,'Ứng tuyển thành công','Bạn đã ứng tuyển Flutter Developer',0,NOW());

