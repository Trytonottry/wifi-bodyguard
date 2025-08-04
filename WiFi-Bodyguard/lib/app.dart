import 'package:flutter/material.dart';
import 'presentation/screens/home_screen.dart';

class WifiBodyguardApp extends StatelessWidget {
  const WifiBodyguardApp({super.key});

  @override
  Widget build(BuildContext context) =>
      MaterialApp(title: 'WiFi Bodyguard', home: const HomeScreen());
}