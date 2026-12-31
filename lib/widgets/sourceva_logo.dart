import 'package:flutter/material.dart';

import 'package:sourceva/utils/app_colors.dart';

/// Reusable rounded vector logo mark for Sourceva.
class SourcevaLogo extends StatelessWidget {
  const SourcevaLogo({
    super.key,
    this.size = 96,
    this.inverted = false,
  });

  final double size;

  /// When true, renders a white badge with a dark-green mark (ideal on dark green).
  final bool inverted;

  @override
  Widget build(BuildContext context) {
    final backgroundColors = inverted
        ? const [AppColors.white, AppColors.softMint]
        : const [AppColors.darkGreen, AppColors.emeraldGreen];
    final markColor = inverted ? AppColors.darkGreen : AppColors.white;
    final accentColor = inverted ? AppColors.emeraldGreen : AppColors.lightGreen;
    final radius = size * 0.26;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: backgroundColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: (inverted ? Colors.black : AppColors.darkGreen)
                .withValues(alpha: inverted ? 0.22 : 0.2),
            blurRadius: size * 0.2,
            offset: Offset(0, size * 0.08),
          ),
        ],
      ),
      child: CustomPaint(
        painter: _SourcevaMarkPainter(
          markColor: markColor,
          accentColor: accentColor,
        ),
      ),
    );
  }
}

class _SourcevaMarkPainter extends CustomPainter {
  const _SourcevaMarkPainter({
    required this.markColor,
    required this.accentColor,
  });

  final Color markColor;
  final Color accentColor;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final barPaint = Paint()
      ..color = markColor
      ..style = PaintingStyle.fill;

    // Stylized geometric "S" monogram aligned with the Android launcher icon.
    final stroke = w * 0.135;
    final left = w * 0.29;
    final right = w * 0.71;
    final top = h * 0.24;
    final mid = h * 0.50;
    final bottom = h * 0.76;
    final corner = Radius.circular(stroke * 0.3);

    // Top horizontal bar
    canvas.drawRRect(
      RRect.fromLTRBR(left, top, right, top + stroke, corner),
      barPaint,
    );
    // Upper left vertical bar
    canvas.drawRRect(
      RRect.fromLTRBR(left, top, left + stroke, mid + stroke * 0.5, corner),
      barPaint,
    );
    // Middle horizontal bar
    canvas.drawRRect(
      RRect.fromLTRBR(
        left,
        mid - stroke * 0.5,
        right,
        mid + stroke * 0.5,
        corner,
      ),
      barPaint,
    );
    // Lower right vertical bar
    canvas.drawRRect(
      RRect.fromLTRBR(right - stroke, mid - stroke * 0.5, right, bottom, corner),
      barPaint,
    );
    // Bottom horizontal bar
    canvas.drawRRect(
      RRect.fromLTRBR(left, bottom - stroke, right, bottom, corner),
      barPaint,
    );

    // Subtle verification accent dot at top-right corner of the mark.
    final dotPaint = Paint()..color = accentColor;
    canvas.drawCircle(Offset(right - stroke * 0.1, top - stroke * 0.05), w * 0.048, dotPaint);
  }

  @override
  bool shouldRepaint(covariant _SourcevaMarkPainter oldDelegate) {
    return oldDelegate.markColor != markColor ||
        oldDelegate.accentColor != accentColor;
  }
}
