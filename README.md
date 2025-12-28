# Demo Sensors (Chương 20 - MEMS)
Ứng dụng Flutter thực hành 3 cảm biến trên thiết bị thật:
- **Motion Tracker**: đếm lắc/nhảy, có demo mode mô phỏng, tùy chỉnh ngưỡng.
- **Explorer Tool**: lấy GPS và hiển thị bản đồ OSM với marker vị trí hiện tại.
- **Light Meter**: đọc cảm biến ánh sáng (Lux), đổi giao diện sáng/tối.

## Yêu cầu thiết bị
- Bắt buộc chạy trên thiết bị thật (emulator thường không có cảm biến).
- Bật Location Service; máy cần có accelerometer/magnetometer/light sensor tùy tính năng.

## Cài đặt & chạy
```bash
flutter pub get
flutter run   # kết nối thiết bị thật
```

## Quyền hệ thống
- Android: `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`, `ACTIVITY_RECOGNITION`.
- iOS: `NSLocationWhenInUseUsageDescription`, `NSMotionUsageDescription`.

## Cách sử dụng nhanh
- **Motion Tracker**: mở màn, nếu không đếm hãy tắt UserAccelerometer để dùng Accelerometer, kéo ngưỡng 2–5 m/s² rồi lắc tay nhẹ; có nút Reset và DEMO mode.
- **Explorer Tool**: cấp quyền vị trí, chờ marker hiển thị trên bản đồ OSM; nút “Làm mới vị trí”.
- **Light Meter**: che cảm biến để thấy Lux thấp, ra ngoài sáng để Lux cao; giao diện đổi theo Lux.

## Báo cáo minh chứng (gợi ý)
- Motion: ảnh màn hình SHAKE COUNT > 10 + ảnh cầm máy lắc/nhảy.
- Explorer: ảnh màn hình tọa độ + bản đồ ngoài trời + ảnh cảnh thật.
- Light: ảnh Lux thấp (tối) & Lux cao (sáng) + ảnh nguồn sáng.
