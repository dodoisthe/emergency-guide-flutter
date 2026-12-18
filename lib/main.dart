import 'package:flutter/material.dart';
import 'package:flutter_app/home_screen.dart';

void main() {
  runApp(const EmergencyGuideApp());
}

class EmergencyGuideApp extends StatelessWidget {
  const EmergencyGuideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ຄູ່ມືສຸກເສີນຕາມສະຖານທີ່',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
