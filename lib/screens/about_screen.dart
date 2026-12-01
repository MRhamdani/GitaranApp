import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang Aplikasi'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.fretboardDark,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.music_note_rounded,
                size: 48,
                color: AppColors.amberAccent,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Gitaran v1.0',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.fretboardDark,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Aplikasi asisten latihan gitar dan generator ide lagu berbasis Gemini AI untuk membantu musisi mengatasi kebuntuan kreatif.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textMuted, height: 1.5),
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: const Column(
                children: [
                  Text(
                    'UTS Pemrograman Mobile 2',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text('Teknik Informatika — Universitas Teknologi Bandung'),
                  Divider(height: 24),
                  // Ganti Nama dan NPM sesuai data dirimu
                  Text(
                    'Copyright by Muhammad Rhamdani - 24552011055',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.amberDark,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
              icon: const Icon(Icons.logout),
              label: const Text('Keluar Akun'),
            ),
          ],
        ),
      ),
    );
  }
}