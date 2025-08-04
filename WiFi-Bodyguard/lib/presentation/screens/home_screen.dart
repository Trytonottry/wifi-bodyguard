import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:workmanager/workmanager.dart';
import 'risk_map_screen.dart';
import 'risk_list_screen.dart';
import '../../services/background_scanner.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    _requestPermissions();
    Workmanager().initialize(callbackDispatcher, isInDebugMode: false);
    Workmanager().registerPeriodicTask(
      'wifi_scan',
      'scan',
      frequency: const Duration(minutes: 15),
    );
  }

  Future<void> _requestPermissions() async {
    await [
      Permission.locationWhenInUse,
      Permission.nearbyWifiDevices,
    ].request();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('WiFi Bodyguard')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.map),
              label: const Text('Карта рисков'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RiskMapScreen()),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              icon: const Icon(Icons.list),
              label: const Text('Список рисков'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RiskListScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}