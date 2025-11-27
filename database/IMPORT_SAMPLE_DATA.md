# 📊 HƯỚNG DẪN IMPORT DỮ LIỆU MẪU

## 🎯 **Tổng quan**
File này chứa 5 bản ghi mẫu thực tế cho cả ứng viên và nhà tuyển dụng với dữ liệu chi tiết và mô tả cụ thể.

## 📋 **Nội dung dữ liệu mẫu**

### 👥 **Ứng viên (5 người):**
1. **Nguyễn Minh Tuấn** - Senior Flutter Developer (5 năm kinh nghiệm)
2. **Trần Thị Hương** - UI/UX Designer & Product Manager (4 năm kinh nghiệm)
3. **Lê Văn Đức** - Full-stack Developer & Tech Lead (6 năm kinh nghiệm)
4. **Phạm Thị Mai** - Data Scientist & AI Engineer (3 năm kinh nghiệm)
5. **Hoàng Minh Quang** - DevOps Engineer & Cloud Architect (4 năm kinh nghiệm)

### 🏢 **Nhà tuyển dụng (5 công ty):**
1. **TechCorp Vietnam** - Công ty công nghệ hàng đầu
2. **FinTech Solutions** - Công ty fintech chuyên thanh toán số
3. **HealthCare Plus** - Bệnh viện tư nhân chuyên khoa tim mạch
4. **EduTech Academy** - Trung tâm đào tạo công nghệ
5. **RetailMax Corporation** - Chuỗi siêu thị và cửa hàng tiện ích

### 💼 **Việc làm (5 vị trí):**
1. **Senior Flutter Developer** - TechCorp Vietnam (25-35 triệu VNĐ)
2. **Senior Backend Developer** - FinTech Solutions (30-45 triệu VNĐ)
3. **Bác sĩ Tim mạch** - HealthCare Plus (40-60 triệu VNĐ)
4. **Giảng viên AI/ML** - EduTech Academy (20-30 triệu VNĐ)
5. **Trưởng phòng Kinh doanh** - RetailMax Corporation (35-50 triệu VNĐ)

### 📝 **Ứng tuyển (5 đơn):**
- Các ứng viên đã ứng tuyển vào các vị trí phù hợp
- Trạng thái: pending, shortlisted, reviewed
- Cover letter chi tiết cho từng ứng viên

### 📰 **Tin tức (3 bài):**
1. Xu hướng tuyển dụng IT 2024
2. Kỹ năng mềm quan trọng nhất
3. Remote Work sau COVID-19

## 🚀 **Cách import dữ liệu**

### **Bước 1: Chuẩn bị database**
```sql
-- Đảm bảo database đã được tạo
CREATE DATABASE IF NOT EXISTS recruitment_app;
USE recruitment_app;
```

### **Bước 2: Import schema trước**
```bash
# Import schema cơ sở dữ liệu
mysql -u root -p recruitment_app < complete_schema.sql
```

### **Bước 3: Import dữ liệu mẫu**
```bash
# Import dữ liệu mẫu
mysql -u root -p recruitment_app < sample_data.sql
```

### **Bước 4: Kiểm tra dữ liệu**
```sql
-- Kiểm tra số lượng bản ghi
SELECT 'Users' as table_name, COUNT(*) as count FROM users
UNION ALL
SELECT 'Companies', COUNT(*) FROM companies
UNION ALL
SELECT 'Jobs', COUNT(*) FROM jobs
UNION ALL
SELECT 'Applications', COUNT(*) FROM applications
UNION ALL
SELECT 'Profiles', COUNT(*) FROM profiles
UNION ALL
SELECT 'News', COUNT(*) FROM news
UNION ALL
SELECT 'Notifications', COUNT(*) FROM notifications;
```

## 🔐 **Thông tin đăng nhập mẫu**

### **Ứng viên:**
- **Email:** tuan.nguyen@email.com | **Password:** password
- **Email:** huong.tran@email.com | **Password:** password
- **Email:** duc.le@email.com | **Password:** password
- **Email:** mai.pham@email.com | **Password:** password
- **Email:** quang.hoang@email.com | **Password:** password

### **Nhà tuyển dụng:**
- **Email:** an.nguyen@techcorp.vn | **Password:** password
- **Email:** binh.tran@fintech.com | **Password:** password
- **Email:** cuong.le@healthcare.vn | **Password:** password
- **Email:** dung.pham@education.vn | **Password:** password
- **Email:** em.hoang@retail.com | **Password:** password

## 📊 **Dữ liệu chi tiết**

### **Mô tả công việc:**
- **Chi tiết trách nhiệm** - Mô tả cụ thể công việc cần làm
- **Yêu cầu bắt buộc** - Kỹ năng và kinh nghiệm cần thiết
- **Yêu cầu ưu tiên** - Kỹ năng bổ sung được đánh giá cao
- **Quyền lợi** - Lương, thưởng, phúc lợi chi tiết

### **Hồ sơ ứng viên:**
- **Tiêu đề nghề nghiệp** - Vị trí và cấp độ
- **Mô tả bản thân** - Kinh nghiệm và thành tích
- **Thông tin liên hệ** - Địa chỉ, phone, LinkedIn, GitHub
- **Mức lương mong muốn** - Từ hiện tại đến mong muốn

### **Cover letter:**
- **Thư xin việc cá nhân hóa** cho từng vị trí
- **Thể hiện kinh nghiệm** và sự phù hợp
- **Mong muốn phát triển** và đóng góp

## 🎨 **Tính năng đặc biệt**

### **Dữ liệu thực tế:**
- ✅ **Mô tả công việc chi tiết** - Không phải placeholder
- ✅ **Yêu cầu cụ thể** - Kỹ năng và kinh nghiệm thực tế
- ✅ **Quyền lợi hấp dẫn** - Lương và phúc lợi cạnh tranh
- ✅ **Cover letter cá nhân** - Thư xin việc thực tế
- ✅ **Thông tin công ty** - Mô tả và địa chỉ thực tế

### **Tương tác hoàn chỉnh:**
- ✅ **Ứng viên ứng tuyển** - Đã có đơn ứng tuyển
- ✅ **Nhà tuyển dụng xem xét** - Trạng thái khác nhau
- ✅ **Thông báo hệ thống** - Notification cho ứng viên
- ✅ **Tin tức cập nhật** - Bài viết về xu hướng tuyển dụng

## 🔄 **Workflow hoàn chỉnh**

1. **Ứng viên đăng nhập** → Xem việc làm → Ứng tuyển
2. **Nhà tuyển dụng đăng nhập** → Xem ứng tuyển → Cập nhật trạng thái
3. **Hệ thống gửi thông báo** → Ứng viên nhận được cập nhật
4. **Tương tác liên tục** → Phỏng vấn → Tuyển dụng

## 📱 **Test app với dữ liệu thực**

Sau khi import, bạn có thể:
- **Đăng nhập** với các tài khoản mẫu
- **Xem việc làm** với mô tả chi tiết
- **Ứng tuyển** và theo dõi trạng thái
- **Quản lý ứng viên** với thông tin đầy đủ
- **Đọc tin tức** về xu hướng tuyển dụng

## ⚠️ **Lưu ý quan trọng**

- **Password mặc định:** `password` (nên đổi trong production)
- **Dữ liệu chỉ để test** - Không sử dụng trong production
- **Backup database** trước khi import
- **Kiểm tra kết nối** database trước khi chạy

---

**🎉 Chúc bạn test app thành công với dữ liệu mẫu thực tế!**
