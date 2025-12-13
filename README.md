📱 Weather Application with API Integration – Chapter 4

Tác giả: Phó Đức Tiến – TDMU

📌 Tổng quan

Weather Application là một ứng dụng Flutter đa nền tảng, được xây dựng nhằm giúp sinh viên thực hành kết nối API thời gian thực, xử lý bất đồng bộ (async/await), quản lý trạng thái, dịch vụ vị trí (GPS) và lưu cache offline.

Ứng dụng cho phép người dùng:

Xem thời tiết hiện tại theo vị trí GPS

Tìm kiếm thời tiết theo tên thành phố

Xem dự báo theo giờ và theo ngày

Hoạt động offline với dữ liệu cache

Tuỳ chỉnh cài đặt hiển thị

Ứng dụng được tổ chức theo kiến trúc rõ ràng:
models – services – providers – screens – widgets – utils – config,
áp dụng Provider cho state management và SharedPreferences cho lưu trữ cục bộ.

✨ Tính năng chính
🌤 Core Weather Features

Hiển thị:

Nhiệt độ hiện tại

Cảm giác nhiệt

Mô tả thời tiết

Độ ẩm, áp suất, tốc độ gió

Icon thời tiết từ OpenWeatherMap

Định dạng ngày giờ rõ ràng

📍 Location Services

Tự động lấy vị trí hiện tại bằng GPS

Xin quyền vị trí đúng chuẩn Android/iOS

Fallback sang tìm kiếm thủ công nếu từ chối quyền

🔎 Search & Forecast

Tìm kiếm thời tiết theo tên thành phố

Dự báo:

Theo giờ (Hourly Forecast – 24h)

Theo ngày (5-Day Forecast)

Chọn thành phố từ lịch sử tìm kiếm

🧠 State Management & Logic

Sử dụng Provider

Quản lý các trạng thái:

initial

loading

loaded

error

Xử lý lỗi:

Thành phố không tồn tại

Lỗi mạng

API key không hợp lệ

Timeout

💾 Offline & Caching

Cache dữ liệu thời tiết gần nhất

Hiển thị dữ liệu cache khi:

Mất mạng

API quá giới hạn request

Kiểm tra cache còn hiệu lực (30 phút)

🎨 UI/UX

Giao diện hiện đại, dễ đọc

Background thay đổi theo điều kiện thời tiết:

Sunny

Rainy

Cloudy

Night

Pull-to-refresh

Loading shimmer

Error screen thân thiện

⚙️ Settings

Đổi đơn vị nhiệt độ:

Celsius / Fahrenheit

Đổi đơn vị tốc độ gió

Bật/tắt tự động cập nhật

Clear dữ liệu cache

📁 Cấu trúc project
lib/
├── main.dart
├── config/
│   └── api_config.dart
├── models/
│   ├── weather_model.dart
│   └── forecast_model.dart
├── services/
│   ├── weather_service.dart
│   ├── location_service.dart
│   └── storage_service.dart
├── providers/
│   └── weather_provider.dart
├── screens/
│   ├── home_screen.dart
│   ├── search_screen.dart
│   ├── forecast_screen.dart
│   └── settings_screen.dart
├── widgets/
│   ├── current_weather_card.dart
│   ├── hourly_forecast_list.dart
│   ├── daily_forecast_section.dart
│   ├── loading_shimmer.dart
│   └── error_widget.dart
└── utils/
    ├── constants.dart
    ├── date_formatter.dart
    └── weather_icons.dart

📸 Screenshots

Tạo thư mục:

screenshots/
├── home_weather.png
├── hourly_forecast.png
├── daily_forecast.png
├── search_screen.png
├── settings_screen.png
├── loading_state.png
└── error_state.png

🚀 Cài đặt & Chạy dự án
Bước 1: Clone repository
git clone https://github.com/phoductien/flutter_weather_app_PhoDucTien.git
cd flutter_weather_app_PhoDucTien

Bước 2: Cài dependencies
flutter pub get

Bước 3: Tạo file .env
OPENWEATHER_API_KEY=your_api_key_here

Bước 4: Chạy ứng dụng
flutter run

🧪 Testing
Manual testing

Test có mạng / mất mạng

Test GPS bật / tắt

Test tìm thành phố hợp lệ & không hợp lệ

Test pull-to-refresh

Test cache offline

Unit test (khuyến khích)

Parse JSON weather

Xử lý lỗi API

Kiểm tra cache logic

📦 Dependencies chính

http – gọi REST API

provider – state management

geolocator & geocoding – GPS

shared_preferences – cache offline

flutter_dotenv – bảo mật API key

intl – format ngày giờ

cached_network_image – cache icon

🚀 Nộp bài
GitHub

Repo:
flutter_weather_app_PhoDucTien

Không commit:

.env

build/

.dart_tool/

E-learning

File ZIP:

WeatherApp_2224802010556_PhoDucTien.zip


Bao gồm:

lib/

pubspec.yaml

screenshots/

test/

🎯 Kết quả đạt được

Sau Chapter 4, sinh viên đạt được:

Thành thạo REST API trong Flutter

Hiểu async/await & Future

Làm việc với GPS & permission

State management bằng Provider

Xây dựng app offline-first

Quản lý API key an toàn

Viết ứng dụng Flutter chuẩn thực tế
