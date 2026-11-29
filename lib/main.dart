import 'package:flutter/material.dart';
import 'widgets/metric_spark_tile.dart';

void main() {
  runApp(const UiSandboxApp());
}

class UiSandboxApp extends StatelessWidget {
  const UiSandboxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter UI Sandbox',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF3B82F6),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: const Color(0xFF3B82F6),
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      home: const SandboxGalleryPage(),
    );
  }
}

class SandboxGalleryPage extends StatelessWidget {
  const SandboxGalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adaptive Surface Gallery')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          MetricSparkTile(
            title: 'Frame Budget Stability',
            value: '99.4%',
            deltaLabel: '+1.2%',
            samples: [94, 95, 96.4, 97.1, 98.0, 98.8, 99.4],
          ),
          SizedBox(height: 12),
          MetricSparkTile(
            title: 'Raster Thread P95',
            value: '6.8 ms',
            deltaLabel: '-0.9 ms',
            samples: [8.4, 8.1, 7.9, 7.5, 7.2, 7.0, 6.8],
          ),
        ],
      ),
    );
  }
}
