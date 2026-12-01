import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';
import '../models/guitar_data.dart';
import 'detail_diagram_screen.dart';

class HomeScreen extends StatefulWidget {
  final Function(int) onNavigateTab;

  const HomeScreen({super.key, required this.onNavigateTab});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _userName = 'Guitarist';

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() {
        _userName = prefs.getString('user_name') ?? 'Guitarist';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gitaran'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.graphic_eq, color: AppColors.amberAccent),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Halo, $_userName!',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.fretboardDark,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Siap eksplorasi progresi chord dan riff hari ini?',
              style: TextStyle(color: AppColors.textMuted),
            ),
            const SizedBox(height: 20),

            // Kartu Sorotan Jamming AI
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.fretboardDark,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.amberAccent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'POWERED BY GEMINI AI',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: AppColors.fretboardDark,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Lagi Mentok Cari Ide Lagu?',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Pilih mood musikmu dan biarkan asisten AI meracik progresi chord, scale, dan pemantik lirik.',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () => widget.onNavigateTab(1),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.amberAccent,
                      foregroundColor: AppColors.fretboardDark,
                    ),
                    icon: const Icon(Icons.auto_awesome),
                    label: const Text('Mulai Jamming AI'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Kartu Tantangan Latihan Harian
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0x1AF59E0B),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.timer_outlined,
                      color: AppColors.amberDark,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Daily Riff (15 Menit)',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.fretboardDark,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Latih transisi Am7 ke Fmaj7 dengan tempo lambat 80 BPM.',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Referensi Populer',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AppColors.fretboardDark,
                  ),
                ),
                TextButton(
                  onPressed: () => widget.onNavigateTab(2),
                  child: const Text(
                    'Lihat Semua',
                    style: TextStyle(color: AppColors.amberDark),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...guitarCatalog.take(3).map((item) {
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: AppColors.borderLight),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.fretboardDark,
                    child: Text(
                      item.type == 'Chord' ? 'C' : 'S',
                      style: const TextStyle(
                        color: AppColors.amberAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text(
                    item.name,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text('Nada: ${item.notes}'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailDiagramScreen(item: item),
                      ),
                    );
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}