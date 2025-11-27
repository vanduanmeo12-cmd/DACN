# HƯỚNG DẪN SETUP DATABASE HOÀN CHỈNH

## 🗄️ **BƯỚC 1: TẠO DATABASE MỚI**

### **1.1. Mở XAMPP Control Panel**
- Khởi động Apache và MySQL
- Mở phpMyAdmin: http://localhost/phpmyadmin

### **1.2. Import Database Schema**
```sql
-- Chạy file complete_schema.sql trong phpMyAdmin
-- Hoặc copy toàn bộ nội dung file database/complete_schema.sql và chạy
```

### **1.3. Kiểm tra Database**
Sau khi import, bạn sẽ có các bảng:
- ✅ `users` - Người dùng
- ✅ `profiles` - Hồ sơ cá nhân  
- ✅ `companies` - Công ty
- ✅ `categories` - Danh mục việc làm
- ✅ `jobs` - Việc làm
- ✅ `applications` - Đơn ứng tuyển
- ✅ `saved_jobs` - Việc làm đã lưu
- ✅ `notifications` - Thông báo
- ✅ `news` - Tin tức
- ✅ `job_searches` - Lịch sử tìm kiếm
- ✅ `banners` - Banner quảng cáo
- ✅ `reports` - Báo cáo

## 🔧 **BƯỚC 2: CẤU HÌNH BACKEND**

### **2.1. Copy Controllers mới**
Đảm bảo các file controller đã được tạo:
- ✅ `JobController.php`
- ✅ `NewsController.php` 
- ✅ `NotificationController.php`

### **2.2. Test API Endpoints**
```bash
# Test database connection
curl http://localhost/backend_php_api/test

# Test jobs API
curl http://localhost/backend_php_api/api/jobs

# Test news API  
curl http://localhost/backend_php_api/api/news

# Test categories
curl http://localhost/backend_php_api/api/categories
```

## 📱 **BƯỚC 3: CẬP NHẬT FLUTTER APP**

### **3.1. Cập nhật JobProvider**
```dart
// Trong lib/providers/job_provider.dart
// Thay đổi từ mock data sang API calls thực
```

### **3.2. Cập nhật các Screen**
- ✅ `SavedJobsScreen` - Sử dụng API `/api/jobs/saved`
- ✅ `ApplicationHistoryScreen` - Sử dụng API `/api/jobs/applications`  
- ✅ `NewsScreen` - Sử dụng API `/api/news`

### **3.3. Test Flutter App**
```bash
cd flutter_app
flutter clean
flutter pub get
flutter run -d windows
```

## 🎯 **BƯỚC 4: KIỂM TRA CHỨC NĂNG**

### **4.1. Đăng nhập và tạo dữ liệu test**
1. Đăng ký tài khoản mới
2. Tạo hồ sơ cá nhân
3. Tìm kiếm việc làm
4. Lưu việc làm
5. Ứng tuyển việc làm

### **4.2. Kiểm tra database**
```sql
-- Kiểm tra dữ liệu đã được lưu
SELECT * FROM users;
SELECT * FROM profiles;
SELECT * FROM applications;
SELECT * FROM saved_jobs;
SELECT * FROM notifications;
```

## 🚀 **BƯỚC 5: PHÁT TRIỂN NHÀ TUYỂN DỤNG**

### **5.1. Tạo Employer Dashboard**
- Xem danh sách việc làm đã đăng
- Quản lý ứng viên
- Cập nhật trạng thái ứng tuyển
- Thống kê và báo cáo

### **5.2. Tạo Admin Panel**
- Quản lý người dùng
- Quản lý công ty
- Quản lý tin tức
- Thống kê tổng quan

## 📊 **BƯỚC 6: MONITORING VÀ OPTIMIZATION**

### **6.1. Database Performance**
```sql
-- Tạo indexes cho performance
CREATE INDEX idx_jobs_status_created ON jobs(status, created_at);
CREATE INDEX idx_applications_candidate_status ON applications(candidate_id, status);
CREATE INDEX idx_notifications_user_read ON notifications(user_id, read_at);
```

### **6.2. API Monitoring**
- Log tất cả API calls
- Monitor response times
- Track error rates
- Set up alerts

## ✅ **CHECKLIST HOÀN THÀNH**

- [ ] Database schema đã import thành công
- [ ] Tất cả controllers đã được tạo
- [ ] API endpoints hoạt động
- [ ] Flutter app kết nối được với API
- [ ] Dữ liệu được lưu vào database thực
- [ ] Các chức năng hoạt động bình thường
- [ ] Không còn mock data

## 🆘 **TROUBLESHOOTING**

### **Lỗi thường gặp:**

1. **Database connection failed**
   - Kiểm tra XAMPP MySQL đang chạy
   - Kiểm tra credentials trong Database.php

2. **API 404 Not Found**
   - Kiểm tra .htaccess file
   - Kiểm tra routes trong index.php

3. **CORS errors**
   - Kiểm tra CORS headers trong index.php
   - Kiểm tra API base URL trong Flutter

4. **Data not saving**
   - Kiểm tra database permissions
   - Kiểm tra foreign key constraints
   - Kiểm tra API response codes

**Sau khi hoàn thành, app sẽ có đầy đủ chức năng với database thực thay vì mock data!** 🎉
