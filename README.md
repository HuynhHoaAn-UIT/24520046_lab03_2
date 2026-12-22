# Lab03 · Bài 2 — Danh bạ

Ứng dụng hiển thị danh bạ từ SQLite bằng ListView. Nhấn giữ một liên hệ để xóa. Bốn liên hệ mẫu chỉ được thêm khi tạo bảng lần đầu.

## Chạy trên Windows

Bật một máy ảo Android, đợi hiện màn hình chính rồi mở `Chay.cmd`. Cần JDK 17 hoặc 21, Android SDK Platform 35 trở lên, Build-Tools và Platform-Tools. Nếu SDK ở vị trí riêng, đặt `ANDROID_HOME` theo thư mục SDK.

## Chạy trong Android Studio

Mở thư mục chứa `settings.gradle` bằng Android Studio hỗ trợ AGP 9.0.1. Dùng Gradle JDK 25, 21 hoặc 17. Cài Android SDK Platform 35, Build-Tools 36.0.0 và Platform-Tools trong SDK Manager. Lần Sync đầu cần Internet để tải Gradle 9.1.0 và các thư viện. Khi Sync xong, chọn `app`, chọn máy ảo Android API 24 trở lên và bấm Run.

Kiểm tra build trong PowerShell bằng `.\gradlew.bat :app:assembleDebug`.

Bản chạy qua `Chay.cmd` dùng gói riêng có đuôi `.demo` nên dữ liệu tách biệt với bản chạy trong Android Studio.
