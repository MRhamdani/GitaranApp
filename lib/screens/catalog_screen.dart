import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/guitar_data.dart';
import 'detail_diagram_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  String _filter = 'Semua';

  @override
  Widget build(BuildContext context) {
    final filteredList = _filter == 'Semua'
        ? guitarCatalog
        : guitarCatalog.where((item) => item.type == _filter).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Chord & Scale'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: ['Semua', 'Chord', 'Scale'].map((category) {
                final isSelected = _filter == category;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    selectedColor: AppColors.amberAccent,
                    onSelected: (_) {
                      setState(() {
                        _filter = category;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredList.length,
              itemBuilder: (context, index) {
                final item = filteredList[index];
                final isChord = item.type == 'Chord';
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: const BorderSide(color: AppColors.borderLight),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: isChord
                            ? AppColors.fretboardDark
                            : AppColors.tealAccent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        isChord ? Icons.music_note : Icons.linear_scale,
                        color: AppColors.amberAccent,
                      ),
                    ),
                    title: Text(
                      item.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        '${item.type} • ${item.difficulty}\nNada: ${item.notes}',
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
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
              },
            ),
          ),
        ],
      ),
    );
  }
}