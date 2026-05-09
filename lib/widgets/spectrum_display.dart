import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:guitarpitch/providers/tuner_provider.dart';
import 'package:guitarpitch/theme/app_theme.dart';

class SpectrumDisplay extends ConsumerWidget {
  const SpectrumDisplay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tuner = ref.watch(tunerProvider);
    final spectrum = tuner.spectrum;
    
    return Container(
      height: 80,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: CustomPaint(
        painter: SpectrumPainter(spectrum),
      ),
    );
  }
}

class SpectrumPainter extends CustomPainter {
  final List<double> spectrum;
  
  SpectrumPainter(this.spectrum);

  @override
  void paint(Canvas canvas, Size size) {
    if (spectrum.isEmpty) return;
    
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [AppTheme.green, AppTheme.green.withOpacity(0.3)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    
    final path = Path();
    path.moveTo(0, size.height);
    
    final step = size.width / spectrum.length;
    double maxValue = spectrum.reduce((a, b) => a > b ? a : b);
    if (maxValue == 0) maxValue = 1;
    
    for (int i = 0; i < spectrum.length; i++) {
      final x = i * step;
      final y = size.height - (spectrum[i] / maxValue) * size.height * 0.9;
      path.lineTo(x, y);
    }
    
    path.lineTo(size.width, size.height);
    path.close();
    
    canvas.drawPath(path, paint);
    
    final gridPaint = Paint()
      ..color = Colors.grey[800]!
      ..strokeWidth = 1;
    
    for (int i = 0; i <= 4; i++) {
      final y = size.height * (i / 4);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
