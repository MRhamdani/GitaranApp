import 'dart:async';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/guitar_data.dart';

class GeminiService {
  static const String _apiKey = 'MASUKKAN_API_KEY_GEMINI_KAMU_DI_SINI';

  Stream<String> generateJammingIdeaStream({
    required String mood,
    required String customPrompt,
  }) {
    final controller = StreamController<String>();
    bool isCompleted = false;
    bool hasReceivedFirstChunk = false;

    void finishWithFallback() {
      if (isCompleted || controller.isClosed) return;
      isCompleted = true;
      controller.add(getFallbackJammingIdea(mood));
      controller.close();
    }

    // Batas waktu mutlak 5 detik untuk respons pertama dari server
    final hardTimeout = Timer(const Duration(seconds: 5), () {
      if (!hasReceivedFirstChunk) {
        finishWithFallback();
      }
    });

    () async {
      if (_apiKey.isEmpty ||
          _apiKey == 'MASUKKAN_API_KEY_GEMINI_KAMU_DI_SINI') {
        hardTimeout.cancel();
        if (!controller.isClosed) {
          isCompleted = true;
          controller.add(
            'API Key belum diatur.\n\n'
            'Silakan buka file lib/services/gemini_service.dart dan masukkan API Key Gemini dari Google AI Studio.',
          );
          await controller.close();
        }
        return;
      }

      try {
        final model = GenerativeModel(
          model: 'gemini-3.8-flash',
          apiKey: _apiKey,
          generationConfig: GenerationConfig(
            maxOutputTokens: 350,
            temperature: 0.7,
          ),
        );

        final prompt = '''
Kamu adalah pelatih gitar untuk aplikasi "Gitaran".
Mood lagu: "$mood".
Catatan: "${customPrompt.isEmpty ? 'Bebas dan enak dimainkan' : customPrompt}".

Jawab singkat dalam bahasa Indonesia dengan format ini:
1. PROGRESI CHORD:
(4-6 chord + pola strumming singkat)

2. SARAN SCALE:
(1 scale cocok + tips singkat)
''';

        final responseStream =
            model.generateContentStream([Content.text(prompt)]);

        final buffer = StringBuffer();
        await for (final chunk in responseStream) {
          if (isCompleted || controller.isClosed) break;

          if (chunk.text != null && chunk.text!.isNotEmpty) {
            if (!hasReceivedFirstChunk) {
              hasReceivedFirstChunk = true;
              hardTimeout.cancel();
            }
            buffer.write(chunk.text);
            controller.add(buffer.toString());
          }
        }

        hardTimeout.cancel();
        if (!isCompleted && !controller.isClosed) {
          if (buffer.isEmpty) {
            finishWithFallback();
          } else {
            isCompleted = true;
            await controller.close();
          }
        }
      } catch (e) {
        hardTimeout.cancel();
        if (isCompleted || controller.isClosed) return;

        final errorMsg = e.toString().toLowerCase();
        final shouldUseFallback = errorMsg.contains('503') ||
            errorMsg.contains('unavailable') ||
            errorMsg.contains('high demand') ||
            errorMsg.contains('try again later') ||
            errorMsg.contains('overloaded') ||
            errorMsg.contains('429') ||
            errorMsg.contains('socketexception') ||
            errorMsg.contains('clientexception');

        if (shouldUseFallback) {
          finishWithFallback();
        } else {
          isCompleted = true;
          controller.add(
            'Terjadi kendala saat menghubungi Gemini AI.\n'
            'Pastikan koneksi internet aktif dan API Key valid.\n\nDetail: $e',
          );
          await controller.close();
        }
      }
    }();

    return controller.stream;
  }
}