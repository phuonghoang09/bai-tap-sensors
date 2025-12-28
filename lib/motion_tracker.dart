import 'dart:math';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

class MotionTracker extends StatefulWidget {
  const MotionTracker({super.key});

  @override
  State<MotionTracker> createState() => _MotionTrackerState();
}

class _MotionTrackerState extends State<MotionTracker> {
  // Biến đếm số lần lắc
  int _shakeCount = 0;
  // Ngưỡng rung lắc (m/s2)
  double _shakeThreshold = 5.0;
  DateTime _lastShakeTime = DateTime.now();

  // Màu nền thay đổi theo cường độ
  Color _bgColor = Colors.blueGrey;
  bool _useUserAccelerometer = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(title: const Text("Motion Tracker - Shake to Count")),
      body: StreamBuilder<dynamic>(
        stream: _useUserAccelerometer
            ? userAccelerometerEventStream()
            : accelerometerEventStream(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  "Đang chờ cảm biến...\nNếu dùng emulator có thể không hỗ trợ.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            );
          }

          final event = snapshot.data!;
          // Tính tổng gia tốc (Pythagoras 3D): Căn bậc 2 của tổng bình phương 3 trục
          // Công thức: a = sqrt(x^2 + y^2 + z^2)
          double acceleration = sqrt(
            event.x * event.x + event.y * event.y + event.z * event.z,
          );

          // Logic phát hiện lắc
          if (acceleration > _shakeThreshold) {
            final now = DateTime.now();
            // Debounce 500ms: Bỏ qua các dao động dư chấn ngay sau cú lắc chính
            if (now.difference(_lastShakeTime).inMilliseconds > 300) {
              _lastShakeTime = now;
              // Cập nhật trạng thái
              WidgetsBinding.instance.addPostFrameCallback((_) {
                setState(() {
                  _shakeCount++;
                  _bgColor = Colors
                      .primaries[Random().nextInt(Colors.primaries.length)];
                });
              });
            }
          }

          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(Icons.vibration, size: 80, color: Colors.white),
                  const SizedBox(height: 12),
                  Text(
                    "SHAKE COUNT: $_shakeCount",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Gia tốc hiện tại: ${acceleration.toStringAsFixed(2)} m/s²",
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    color: Colors.black26,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Chọn nguồn cảm biến",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SwitchListTile(
                            value: _useUserAccelerometer,
                            contentPadding: EdgeInsets.zero,
                            title: const Text(
                              "UserAccelerometer (khử trọng lực)",
                              style: TextStyle(color: Colors.white),
                            ),
                            subtitle: const Text(
                              "Tắt để dùng Accelerometer (có trọng lực) nếu máy thiếu UserAccelerometer.",
                              style: TextStyle(color: Colors.white54),
                            ),
                            onChanged: (v) => setState(() {
                              _useUserAccelerometer = v;
                            }),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Ngưỡng phát hiện: ${_shakeThreshold.toStringAsFixed(1)} m/s²",
                            style: const TextStyle(color: Colors.white),
                          ),
                          Slider(
                            min: 2,
                            max: 15,
                            divisions: 26,
                            value: _shakeThreshold,
                            label: _shakeThreshold.toStringAsFixed(1),
                            onChanged: (v) =>
                                setState(() => _shakeThreshold = v),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            "Tip: Nếu vẫn chưa đếm, tắt UserAccelerometer và kéo ngưỡng về 2–5 m/s².",
                            style: TextStyle(
                              color: Colors.white54,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () => setState(() => _shakeCount = 0),
                    icon: const Icon(Icons.refresh),
                    label: const Text("Reset count"),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Hướng dẫn nhanh:\n"
                    "1) Nếu không đếm, tắt switch để dùng Accelerometer.\n"
                    "2) Kéo ngưỡng xuống 2–4 m/s² rồi lắc tay nhẹ.\n"
                    "3) Chờ 0.3s giữa các cú lắc (debounce).",
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
