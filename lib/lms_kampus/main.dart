import 'package:flutter/material.dart';
import 'package:uts_mobile_seminar_kampus/seminar/beranda.dart';
import 'lms_kampus.dart';

void main() {
  runApp(const UtsMobileApp());
}

class UtsMobileApp extends StatelessWidget {
  const UtsMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UTS Pemrograman Mobile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4338CA),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F3FF),
        useMaterial3: true,
      ),
      home: const MenuUtsPage(),
    );
  }
}

class MenuUtsPage extends StatelessWidget {
  const MenuUtsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UTS Pemrograman Mobile'),
        backgroundColor: const Color(0xFF4338CA),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Pilih Tampilan Soal UTS',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E1B4B),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Departemen Informatika UISI • IF13AM13',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 28),
            _buildMenuCard(
              context: context,
              judul: 'Soal 2 • LMS Kampus',
              subjudul: '5 Tampilan (Offline, Loading & Kelas Tersimpan)',
              ikon: Icons.school_rounded,
              tujuan: const LmsKampusPage(),
            ),
            const SizedBox(height: 16),
            _buildMenuCard(
              context: context,
              judul: 'Soal 3 • Seminar Kampus',
              subjudul: '4 Tampilan (Beranda, Pilih Tiket, Periksa & Berhasil)',
              ikon: Icons.event_available_rounded,
              tujuan: const BerandaPage(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required BuildContext context,
    required String judul,
    required String subjudul,
    required IconData ikon,
    required Widget tujuan,
  }) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFEDE9FE),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(ikon, color: const Color(0xFF4338CA), size: 28),
        ),
        title: Text(
          judul,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(subjudul, style: const TextStyle(fontSize: 12)),
        ),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => tujuan),
          );
        },
      ),
    );
  }
}