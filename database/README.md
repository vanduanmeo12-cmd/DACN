# 🗄️ DATABASE SETUP & SAMPLE DATA

## 📁 **Files trong thư mục database:**

### 📋 **Schema & Structure:**
- `complete_schema.sql` - Schema hoàn chỉnh của database
- `recruitment_app.sql` - Schema cơ bản (deprecated)

### 📊 **Sample Data:**
- `sample_data.sql` - 5 bản ghi mẫu thực tế cho cả ứng viên và nhà tuyển dụng
- `IMPORT_SAMPLE_DATA.md` - Hướng dẫn chi tiết import dữ liệu

### 🚀 **Import Scripts:**
- `import_sample_data.bat` - Script Windows Batch
- `import_sample_data.ps1` - Script PowerShell

## 🎯 **Dữ liệu mẫu bao gồm:**

### 👥 **5 Ứng viên thực tế:**
1. **Nguyễn Minh Tuấn** - Senior Flutter Developer (5 năm kinh nghiệm)
2. **Trần Thị Hương** - UI/UX Designer & Product Manager (4 năm kinh nghiệm)  
3. **Lê Văn Đức** - Full-stack Developer & Tech Lead (6 năm kinh nghiệm)
4. **Phạm Thị Mai** - Data Scientist & AI Engineer (3 năm kinh nghiệm)
5. **Hoàng Minh Quang** - DevOps Engineer & Cloud Architect (4 năm kinh nghiệm)

### 🏢 **5 Nhà tuyển dụng thực tế:**
1. **TechCorp Vietnam** - Công ty công nghệ hàng đầu
2. **FinTech Solutions** - Công ty fintech chuyên thanh toán số
3. **HealthCare Plus** - Bệnh viện tư nhân chuyên khoa tim mạch
4. **EduTech Academy** - Trung tâm đào tạo công nghệ
5. **RetailMax Corporation** - Chuỗi siêu thị và cửa hàng tiện ích

### 💼 **5 Việc làm chi tiết:**
1. **Senior Flutter Developer** - TechCorp Vietnam (25-35 triệu VNĐ)
2. **Senior Backend Developer** - FinTech Solutions (30-45 triệu VNĐ)
3. **Bác sĩ Tim mạch** - HealthCare Plus (40-60 triệu VNĐ)
4. **Giảng viên AI/ML** - EduTech Academy (20-30 triệu VNĐ)
5. **Trưởng phòng Kinh doanh** - RetailMax Corporation (35-50 triệu VNĐ)

## 🚀 **Cách sử dụng:**

### **Option 1: Sử dụng script tự động**
```bash
# Windows Batch
./import_sample_data.bat

# PowerShell
./import_sample_data.ps1
```

### **Option 2: Import thủ công**
```bash
# 1. Import schema
mysql -u root -p recruitment_app < complete_schema.sql

# 2. Import sample data
mysql -u root -p recruitment_app < sample_data.sql
```

## 🔐 **Tài khoản test:**

### **Ứng viên:**
- `tuan.nguyen@email.com` / `password`
- `huong.tran@email.com` / `password`
- `duc.le@email.com` / `password`
- `mai.pham@email.com` / `password`
- `quang.hoang@email.com` / `password`

### **Nhà tuyển dụng:**
- `an.nguyen@techcorp.vn` / `password`
- `binh.tran@fintech.com` / `password`
- `cuong.le@healthcare.vn` / `password`
- `dung.pham@education.vn` / `password`
- `em.hoang@retail.com` / `password`

## ✨ **Đặc điểm dữ liệu:**

### **Mô tả công việc chi tiết:**
- ✅ Trách nhiệm cụ thể và rõ ràng
- ✅ Yêu cầu bắt buộc và ưu tiên
- ✅ Quyền lợi hấp dẫn và cạnh tranh
- ✅ Thông tin công ty đầy đủ

### **Hồ sơ ứng viên thực tế:**
- ✅ Kinh nghiệm và thành tích cụ thể
- ✅ Kỹ năng và công nghệ thành thạo
- ✅ Mục tiêu nghề nghiệp rõ ràng
- ✅ Thông tin liên hệ đầy đủ

### **Cover letter cá nhân hóa:**
- ✅ Thư xin việc cho từng vị trí cụ thể
- ✅ Thể hiện sự phù hợp và quan tâm
- ✅ Kinh nghiệm và thành tích nổi bật

### **Tương tác hoàn chỉnh:**
- ✅ Ứng viên đã ứng tuyển
- ✅ Nhà tuyển dụng đã xem xét
- ✅ Trạng thái khác nhau (pending, shortlisted, reviewed)
- ✅ Thông báo hệ thống tự động

## 📊 **Thống kê dữ liệu:**

| Bảng | Số lượng | Mô tả |
|------|----------|-------|
| Users | 10 | 5 ứng viên + 5 nhà tuyển dụng |
| Companies | 5 | Thông tin công ty đầy đủ |
| Jobs | 5 | Việc làm với mô tả chi tiết |
| Applications | 5 | Đơn ứng tuyển với cover letter |
| Profiles | 5 | Hồ sơ ứng viên chi tiết |
| News | 3 | Tin tức về xu hướng tuyển dụng |
| Notifications | 5 | Thông báo cho ứng viên |

## 🎯 **Mục đích sử dụng:**

- ✅ **Test app** với dữ liệu thực tế
- ✅ **Demo** cho khách hàng
- ✅ **Phát triển** tính năng mới
- ✅ **Training** team development
- ✅ **QA testing** các workflow

## ⚠️ **Lưu ý quan trọng:**

- **Chỉ dùng cho development/testing** - Không sử dụng trong production
- **Password mặc định** - Nên đổi trong production
- **Backup database** trước khi import
- **Kiểm tra kết nối** MySQL trước khi chạy

---

**🎉 Chúc bạn có trải nghiệm test app tuyệt vời với dữ liệu mẫu thực tế!**
