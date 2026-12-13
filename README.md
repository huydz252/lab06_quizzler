# Lab 6: Quizzler

## Nội dung đã thực hiện

Class Question và QuizBrain, 10 câu đúng/sai; biểu tượng kết quả từng câu; hộp thoại tổng kết và nút Làm lại xóa điểm, quay về câu đầu.

## Chạy ứng dụng

Yêu cầu Flutter stable (Dart >= 3.10). Mở terminal ngay trong thư mục này:

```powershell
flutter pub get
flutter run -d chrome
```

Android: mở emulator hoặc nối điện thoại và bật USB debugging, chạy `flutter devices`, sau đó:

```powershell
flutter run -d <device_id>
```

```powershell
flutter analyze
flutter build web
flutter build apk --debug
```

Mã nguồn chính: `lib/`. Cấu hình dependency và assets: `pubspec.yaml`. Đây là một dự án Flutter độc lập, không phụ thuộc các lab khác.

## Kiểm thử

```powershell
flutter test
```
