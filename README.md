# Bài tập Flutter Lab 1–9

| Lab | Project | Mô tả |
| --- | --- | --- |
| 1 | [I Am Rich](lab01_i_am_rich/) | Hiển thị biểu tượng kim cương với bố cục Flutter cơ bản. |
| 2 | [MiCard](lab02_micard/) | Thẻ cá nhân với tên, lớp và email mẫu. Thay email mẫu nếu cần. |
| 3 | [Dicee](lab03_dicee/) | Bấm từng viên để tung riêng. Nút Tung xúc xắc tung cả hai viên. |
| 4 | [Magic 8 Ball](lab04_magic_8_ball/) | Chạm quả cầu để nhận một câu trả lời ngẫu nhiên. |
| 5 | [Xylophone](lab05_xylophone/) | Bảy phím phát bảy nốt với gói audioplayers. File WAV được tạo bằng Dart. |
| 6 | [Quizzler](lab06_quizzler/) | Quiz đúng/sai, đếm điểm và chơi lại. |
| 7 | [Destini](lab07_destini/) | Truyện có nhiều nhánh và kết thúc theo lựa chọn. |
| 8 | [BMI Calculator](lab08_bmi_calculator/) | Nhập chiều cao, cân nặng và xem BMI ở màn hình kết quả. |
| 9 | [Clima](lab09_clima/) | Tìm thời tiết hiện tại theo tên thành phố qua Open-Meteo. Cần kết nối Internet. |

## Chạy trên Chrome

Cài Flutter SDK và Chrome. Mở riêng thư mục của lab cần chạy trong VS Code, cài extension Flutter, chọn **Chrome (web)** và nhấn **F5**. Chạy `flutter pub get` trong Terminal của project nếu VS Code chưa tự tải thư viện.

Ví dụ chạy Lab 3 từ thư mục gốc của repo:

```powershell
cd lab03_dicee
flutter pub get
flutter run -d chrome
```

Mỗi lab chứa mã Dart, `pubspec.yaml` và cấu hình web. Để chạy trên Android, thêm cấu hình nền tảng bằng `flutter create --platforms=android .` trong thư mục lab và thiết lập Android SDK. Với Clima, thêm quyền `android.permission.INTERNET` vào manifest Android trước khi build bản phát hành.

## Demo và nộp bài

Khi quay Dicee, thử từng viên rồi bấm nút tung cả hai. Với Clima, tìm `Da Nang`. Với BMI, thử 170 cm và 65 kg để thấy kết quả 22.5. Repository này chứa mã nguồn. Video và ảnh chụp màn hình được nộp riêng theo hướng dẫn của lớp.
