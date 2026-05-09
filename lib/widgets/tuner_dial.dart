import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:guitarpitch/providers/tuner_provider.dart';
import 'package:guitarpitch/theme/app_theme.dart';

class TunerDial extends ConsumerWidget {
  const TunerDial({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tuner = ref.watch(tunerProvider);
    final cents = tuner.centsOffset;
    final isTuned = tuner.isTuned;
    
    double angle = (cents / 50) * 90;
    angle = angle.clamp(-90, 90);
    
    Color needleColor = AppTheme.green;
    if (cents < -5) {
      needleColor = AppTheme.red;
    } else if (cents > 5) {
      needleColor = AppTheme.orange;
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.maxWidth;
        
        return Stack(
          alignment: Alignment.center,
          children: [
            _buildDialBackground(size),
            _buildScaleMarks(size),
            _buildNeedle(size, angle, needleColor, isTuned),
            _buildCenterIndicator(size),
            _buildCentsDisplay(size, cents),
          ],
        );
      },
    );
  }

  Widget _buildDialBackground(double size) {
    return Container(
      width: size,
      height: size * 0.6,
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(size * 0.3),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
    );
  }

  Widget _buildScaleMarks(double size) {
    final List<Widget> marks = [];
    const int totalMarks = 21;
    final double angleStep = 180 / (totalMarks - 1);
    
    for (int i = 0; i < totalMarks; i++) {
      final double angle = -90 + (i * angleStep);
      final bool isMajor = i % 5 == 0;
      final bool isCenter = i == 10;
      
      Color color = Colors.grey[600]!;
      if (isCenter) {
        color = AppTheme.green;
      } else if (i < 5) {
        color = AppTheme.red;
      } else if (i > 15) {
        color = AppTheme.orange;
      }
      
      marks.add(
        Transform.rotate(
          angle: angle * (3.14159 / 180),
          child: Positioned(
            left: size / 2 - (isMajor ? 3 : 1.5),
            top: size * 0.05,
            child: Container(
              width: isMajor ? 6 : 3,
              height: isMajor ? size * 0.08 : size * 0.04,
              color: color,
            ),
          ),
        ),
      );
    }
    
    return Stack(children: marks);
  }

  Widget _buildNeedle(double size, double angle, Color color, bool isTuned) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 50),
      curve: Curves.easeOut,
      child: Transform.rotate(
        angle: angle * (3.14159 / 180),
        child: Container(
          width: 3,
          height: size * 0.22,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [color, color.withOpacity(0.5)],
            ),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(2)),
            boxShadow: isTuned
                ? [
                    BoxShadow(
                      color: color,
                      blurRadius: 10,
                      spreadRadius: 3,
                    ),
                  ]
                : [],
          ),
        ),
      ),
    );
  }

  Widget _buildCenterIndicator(double size) {
    return Container(
      width: size * 0.08,
      height: size * 0.08,
      decoration: const BoxDecoration(
        color: AppTheme.green,
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.check,
        color: Colors.black,
        size: 16,
      ),
    );
  }

  Widget _buildCentsDisplay(double size, double cents) {
    return Positioned(
      bottom: size * 0.08,
      child: Text(
        cents == 0 ? '0' : '${cents >= 0 ? '+' : ''}${cents.toStringAsFixed(1)}',
        style: TextStyle(
          fontSize: size * 0.12,
          fontWeight: FontWeight.bold,
          color: cents < -5 ? AppTheme.red : cents > 5 ? AppTheme.orange : AppTheme.green,
        ),
      ),
    );
  }
}
