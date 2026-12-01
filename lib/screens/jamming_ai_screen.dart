import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import '../services/gemini_service.dart';

class JammingAiScreen extends StatefulWidget {
  const JammingAiScreen({super.key});

  @override
  State<JammingAiScreen> createState() => _JammingAiScreenState();
}

class _JammingAiScreenState extends State<JammingAiScreen> {
  final GeminiService _geminiService = GeminiService();
  final TextEditingController _promptController = TextEditingController();

  final List<String> _moods = [
    'Indie Melankolis',
    'Rock Riff',
    'Blues Santai',
    'Pop Akustik',
    'Metal / Heavy',
  ];

  String _selectedMood = 'Indie Melankolis';
  String _aiResult = '';
  bool _isGenerating = false;

  Future<void> _generateIdea() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _isGenerating = true;
      _aiResult = '';
    });

    try {
      final stream = _geminiService.generateJammingIdeaStream(
        mood: _selectedMood,
        customPrompt: _promptController.text.trim(),
      );

      await for (final partialText in stream) {
        if (!mounted) return;
        setState(() {
          _aiResult = partialText;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isGenerating = false;
        });
      }
    }
  }

  void _copyResult() {
    if (_aiResult.isEmpty) return;
    Clipboard.setData(ClipboardData(text: _aiResult));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Hasil progresi & lirik berhasil disalin ke clipboard!'),
        backgroundColor: AppColors.tealAccent,
      ),
    );
  }

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jamming AI'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '1. Pilih Suasana (Mood) Lagu',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: AppColors.fretboardDark,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _moods.map((mood) {
                final isSelected = _selectedMood == mood;
                return ChoiceChip(
                  label: Text(mood),
                  selected: isSelected,
                  selectedColor: AppColors.amberAccent,
                  labelStyle: TextStyle(
                    color: AppColors.fretboardDark,
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                  onSelected: _isGenerating
                      ? null
                      : (_) {
                          setState(() {
                            _selectedMood = mood;
                          });
                        },
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            const Text(
              '2. Tema atau Catatan Tambahan (Opsional)',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: AppColors.fretboardDark,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _promptController,
              enabled: !_isGenerating,
              maxLines: 2,
              decoration: const InputDecoration(
                hintText:
                    'Contoh: Lagu tentang perjalanan pulang malam hari, tempo sedang...',
              ),
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: _isGenerating ? null : _generateIdea,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.fretboardDark,
                foregroundColor: AppColors.amberAccent,
              ),
              icon: _isGenerating
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.amberAccent,
                      ),
                    )
                  : const Icon(Icons.auto_awesome),
              label: Text(
                _isGenerating
                    ? 'Meracik Ide...'
                    : 'Racik Ide dengan Gemini',
              ),
            ),
            const SizedBox(height: 24),
            if (_aiResult.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.amberAccent, width: 1.5),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Hasil Racikan Gemini AI',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: AppColors.fretboardDark,
                          ),
                        ),
                        IconButton(
                          onPressed: _copyResult,
                          tooltip: 'Salin Hasil',
                          icon: const Icon(
                            Icons.copy_rounded,
                            color: AppColors.tealAccent,
                          ),
                        ),
                      ],
                    ),
                    const Divider(),
                    const SizedBox(height: 6),
                    SelectableText(
                      _aiResult,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.55,
                        color: AppColors.fretboardDark,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}