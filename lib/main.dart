import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:demo_sensor/explorer_tool.dart';
import 'package:demo_sensor/light_meter.dart';
import 'package:demo_sensor/motion_tracker.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Khóa xoay màn hình để test cảm biến dễ hơn (portrait)
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]).then((_) => runApp(const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chương 20 - Sensors',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const _HomeScreen(),
    );
  }
}

class _HomeScreen extends StatelessWidget {
  const _HomeScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sensors & Thực địa")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "3 bài thực hành cảm biến (MEMS) chạy trên thiết bị thật. "
            "Nhớ cấp quyền Location/Motion và test ngoài trời khi cần.",
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 16),
          _FeatureCard(
            title: "Motion Tracker - Shake Counter",
            description: "UserAccelerometer, phát hiện lắc/nhảy, đổi màu nền.",
            icon: Icons.vibration,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const MotionTracker()),
            ),
          ),
          _FeatureCard(
            title: "Explorer Tool - GPS + La bàn",
            description: "Xin quyền vị trí, đọc GPS và hiển thị bản đồ OSM.",
            icon: Icons.explore,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ExplorerTool()),
            ),
          ),
          _FeatureCard(
            title: "Light Meter - Đo Lux",
            description: "Đo cường độ sáng, đổi giao diện sáng/tối tự động.",
            icon: Icons.light_mode,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const LightMeter()),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            "Gợi ý chụp ảnh báo cáo:\n"
            "• Motion: lắc/nhảy > 10 lần, chụp màn hình + ảnh bạn cầm máy.\n"
            "• Explorer: ra ngoài trời, chụp tọa độ + cảnh check-in.\n"
            "• Light: chụp LUX thấp (tối) và cao (sáng) + nguồn sáng.",
            style: TextStyle(color: Colors.black54),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String description;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
          child: Icon(
            icon,
            color: Theme.of(context).colorScheme.onSecondaryContainer,
          ),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
