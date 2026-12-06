import 'package:flutter/material.dart';
import 'beranda.dart';

void main() {
  runApp(const SeminarKampusApp());
}

class SeminarKampusApp extends StatelessWidget {
  const SeminarKampusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Seminar Kampus',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4338CA),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F3FF),
        useMaterial3: true,
      ),
      home: const BerandaPage(),
    );
  }
}