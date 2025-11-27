# duan_mobile_app

A new Flutter project.

Hướng dẫn chạy dự án APP TUYỂN DỤNG TRỰC TUYẾN (Flutter + PHP + MySQL)

Thư mục tạo thêm:
- backend_php_api/: API PHP (MVC + JWT)
- flutter_app/: Ứng dụng Flutter
- database/recruitment_app.sql: Script MySQL (khởi tạo + seed)

1) Backend (XAMPP)
- Copy thư mục backend_php_api/ vào htdocs (vd: C:\xampp\htdocs\backend_php_api)
- Đổi tên file .env.example thành .env và cập nhật thông số DB/JWT
- Mở phpMyAdmin, Import database/recruitment_app.sql
- Truy cập thử: http://localhost/backend_php_api/api/jobs

2) Flutter
- Mở thư mục flutter_app/ trong VS Code
- Chạy: flutter pub get
- Cập nhật API base URL nếu cần trong lib/core/constants.dart
- Chạy: flutter run

Tài khoản mẫu (seed):
- Admin: admin@demo.com / admin123
- Ứng viên: cuong@demo.com / admin123
- Nhà tuyển dụng: mai@demo.com / admin123

Các API chính:
- POST /api/auth/register, POST /api/auth/login, GET /api/auth/me
- GET/POST/PUT/DELETE /api/jobs, GET /api/jobs/{id}
- POST /api/applications, GET /api/applications (employer/admin)
- POST /api/upload (multipart form-data file)

Lưu ý:
- Bật mod_rewrite trong Apache.
- Nếu dùng cổng khác, chỉnh AppConstants.apiBaseUrl.


## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
