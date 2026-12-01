import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/guitar_data.dart';

class DetailDiagramScreen extends StatelessWidget {
  final GuitarItem item;

  const DetailDiagramScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final allFrets = item.fretPositions
        .expand((s) => s)
        .where((f) => f > 0)
        .toList();
    final int minFret = allFrets.isEmpty
        ? 1
        : (allFrets.reduce((a, b) => a < b ? a : b) >= 5 ? 5 : 1);

    return Scaffold(
      appBar: AppBar(
        title: Text(item.name),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.amberAccent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    item.type,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.fretboardDark,
                      fontSize: 13,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.borderLight),
                  ),
                  child: Text(
                    'Level: ${item.difficulty}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.fretboardDark,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Nada Penyusun: ${item.notes}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.fretboardDark,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              item.description,
              style: const TextStyle(
                color: AppColors.textMuted,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),

            // Kartu Diagram Fretboard Presisi
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
              decoration: BoxDecoration(
                color: AppColors.fretboardDark,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.fretboardDark.withValues(alpha: 0.18),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'Diagram Posisi Jari',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Senar 6 (Kiri) ke Senar 1 (Kanan)',
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    height: 300,
                    child: CustomPaint(
                      painter: _FretboardPainter(
                        fretPositions: item.fretPositions,
                        minFret: minFret,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Divider(color: Colors.white12),
                  const SizedBox(height: 8),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _LegendItem(
                        badge: 'X',
                        badgeColor: Colors.redAccent,
                        label: 'Senar Mati',
                      ),
                      _LegendItem(
                        badge: 'O',
                        badgeColor: Colors.greenAccent,
                        label: 'Open String',
                      ),
                      _LegendItem(
                        badge: '●',
                        badgeColor: AppColors.amberAccent,
                        label: 'Posisi Fret',
                      ),
                    ],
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

class _LegendItem extends StatelessWidget {
  final String badge;
  final Color badgeColor;
  final String label;

  const _LegendItem({
    required this.badge,
    required this.badgeColor,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          badge,
          style: TextStyle(
            color: badgeColor,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class _FretboardPainter extends CustomPainter {
  final List<List<int>> fretPositions;
  final int minFret;

  _FretboardPainter({
    required this.fretPositions,
    required this.minFret,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const List<String> stringNames = ['E', 'A', 'D', 'G', 'B', 'e'];
    const int fretCount = 4;

    const double leftGutter = 38.0;
    const double rightPad = 14.0;
    const double topHeader = 58.0;
    const double bottomPad = 10.0;

    final double boardLeft = leftGutter;
    final double boardRight = size.width - rightPad;
    final double boardTop = topHeader;
    final double boardBottom = size.height - bottomPad;
    final double boardWidth = boardRight - boardLeft;
    final double boardHeight = boardBottom - boardTop;

    const double sideInset = 20.0;
    final double usableSpan = boardWidth - (sideInset * 2);

    double stringX(int i) => boardLeft + sideInset + (usableSpan / 5) * i;
    final double rowHeight = boardHeight / fretCount;
    double fretCenterY(int row) => boardTop + rowHeight * (row + 0.5);

    // 1. Latar kayu fretboard gelap
    final boardRect = Rect.fromLTRB(boardLeft, boardTop, boardRight, boardBottom);
    final boardPaint = Paint()..color = const Color(0xFF0F172A);
    canvas.drawRRect(
      RRect.fromRectAndRadius(boardRect, const Radius.circular(8)),
      boardPaint,
    );

    // 2. Inlay dot dekoratif pada fret 3, 5, 7, 9
    final inlayPaint = Paint()..color = Colors.white.withValues(alpha: 0.08);
    for (int row = 0; row < fretCount; row++) {
      final int currentFret = minFret + row;
      if ([3, 5, 7, 9, 15, 17].contains(currentFret)) {
        canvas.drawCircle(
          Offset(boardLeft + boardWidth / 2, fretCenterY(row)),
          9,
          inlayPaint,
        );
      }
    }

    // 3. Label nomor fret di sisi kiri
    for (int row = 0; row < fretCount; row++) {
      final int currentFret = minFret + row;
      final bool isStartBadge = row == 0 && minFret > 1;
      final String label = isStartBadge ? '${currentFret}fr' : '$currentFret';

      _drawCenteredText(
        canvas,
        text: label,
        center: Offset(leftGutter / 2, fretCenterY(row)),
        style: TextStyle(
          color: isStartBadge ? AppColors.amberAccent : Colors.white60,
          fontWeight: isStartBadge ? FontWeight.bold : FontWeight.w500,
          fontSize: 13,
        ),
      );
    }

    // 4. Garis fret horizontal (metal fret wire)
    final fretWirePaint = Paint()
      ..color = Colors.white24
      ..strokeWidth = 2.0;

    for (int row = 1; row <= fretCount; row++) {
      final double y = boardTop + rowHeight * row;
      canvas.drawLine(Offset(boardLeft, y), Offset(boardRight, y), fretWirePaint);
    }

    // 5. Nut di bagian paling atas fretboard
    if (minFret == 1) {
      final nutPaint = Paint()..color = const Color(0xFFFEF3C7);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(boardLeft, boardTop - 3, boardWidth, 6),
          const Radius.circular(3),
        ),
        nutPaint,
      );
    } else {
      canvas.drawLine(
        Offset(boardLeft, boardTop),
        Offset(boardRight, boardTop),
        fretWirePaint,
      );
    }

    // 6. Header nama senar (E A D G B e) & tanda X / O di atas nut
    for (int i = 0; i < 6; i++) {
      final double x = stringX(i);
      _drawCenteredText(
        canvas,
        text: stringNames[i],
        center: Offset(x, 14),
        style: const TextStyle(
          color: AppColors.amberAccent,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      );

      final positions = fretPositions[i];
      if (positions.contains(-1)) {
        _drawCenteredText(
          canvas,
          text: 'X',
          center: Offset(x, 38),
          style: const TextStyle(
            color: Colors.redAccent,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        );
      } else if (positions.contains(0)) {
        final openCirclePaint = Paint()
          ..color = Colors.greenAccent
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0;
        canvas.drawCircle(Offset(x, 38), 6, openCirclePaint);
      }
    }

    // 7. Ke-6 senar vertikal lurus dengan ketebalan realistis (senar 6 lebih tebal)
    const List<double> stringThickness = [3.0, 2.6, 2.2, 1.8, 1.5, 1.2];
    for (int i = 0; i < 6; i++) {
      final double x = stringX(i);
      final stringPaint = Paint()
        ..color = const Color(0xFFCBD5E1)
        ..strokeWidth = stringThickness[i];
      canvas.drawLine(
        Offset(x, boardTop),
        Offset(x, boardBottom),
        stringPaint,
      );
    }

    // 8. Titik posisi jari pada senar
    final shadowPaint = Paint()..color = Colors.black.withValues(alpha: 0.45);
    final dotPaint = Paint()..color = AppColors.amberAccent;
    final ringPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.65)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    for (int i = 0; i < 6; i++) {
      for (final int fret in fretPositions[i]) {
        if (fret >= minFret && fret < minFret + fretCount) {
          final int row = fret - minFret;
          final Offset center = Offset(stringX(i), fretCenterY(row));

          canvas.drawCircle(center.translate(0, 2), 14, shadowPaint);
          canvas.drawCircle(center, 14, dotPaint);
          canvas.drawCircle(center, 14, ringPaint);

          _drawCenteredText(
            canvas,
            text: '$fret',
            center: center,
            style: const TextStyle(
              color: AppColors.fretboardDark,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          );
        }
      }
    }
  }

  void _drawCenteredText(
    Canvas canvas, {
    required String text,
    required Offset center,
    required TextStyle style,
  }) {
    final textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    )..layout();

    final offset = Offset(
      center.dx - textPainter.width / 2,
      center.dy - textPainter.height / 2,
    );
    textPainter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant _FretboardPainter oldDelegate) {
    return oldDelegate.fretPositions != fretPositions ||
        oldDelegate.minFret != minFret;
  }
}