import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:guitarpitch/providers/tuner_provider.dart';
import 'package:guitarpitch/theme/app_theme.dart';

class GuitarHead extends ConsumerWidget {
  const GuitarHead({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tuner = ref.watch(tunerProvider);
    final strings = tuner.currentStrings;
    
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.maxWidth;
        return Stack(
          alignment: Alignment.center,
          children: [
            _buildHeadstock(size),
            ..._buildStrings(size, strings),
            ..._buildTuningPegs(size, strings, tuner.currentStringIndex, tuner.centsOffset),
          ],
        );
      },
    );
  }

  Widget _buildHeadstock(double size) {
    return Container(
      width: size * 0.85,
      height: size * 0.45,
      decoration: BoxDecoration(
        color: const Color(0xFF8B5A2B),
        borderRadius: BorderRadius.circular(size * 0.15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Center(
        child: Container(
          width: size * 0.15,
          height: size * 0.25,
          decoration: const BoxDecoration(
            color: Color(0xFF3D2914),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildStrings(double size, List<String> strings) {
    final isSixString = strings.length == 6;
    final stringCount = strings.length;
    final spacing = size * 0.6 / (stringCount - 1);
    final startX = size * 0.2;
    
    return List.generate(stringCount, (index) {
      final x = startX + (index * spacing);
      final isLeft = isSixString ? index < 3 : index < stringCount / 2;
      
      return Positioned(
        left: isLeft ? x : null,
        right: isLeft ? null : size - x - size * 0.03,
        top: size * 0.15,
        bottom: 0,
        child: Container(
          width: size * 0.03,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.grey[300]!,
                Colors.grey[400]!,
                Colors.grey[300]!,
              ],
            ),
            borderRadius: BorderRadius.circular(size * 0.015),
          ),
        ),
      );
    });
  }

  List<Widget> _buildTuningPegs(double size, List<String> strings, int activeString, double cents) {
    final isSixString = strings.length == 6;
    final stringCount = strings.length;
    final spacing = size * 0.6 / (stringCount - 1);
    final startX = size * 0.2;
    final pegSize = size * 0.12;
    
    return List.generate(stringCount, (index) {
      final x = startX + (index * spacing);
      final isLeft = isSixString ? index < 3 : index < stringCount / 2;
      final isActive = activeString == index;
      
      Color color = Colors.grey[600]!;
      if (isActive) {
        if (cents < -5) {
          color = AppTheme.red;
        } else if (cents > 5) {
          color = AppTheme.orange;
        } else {
          color = AppTheme.green;
        }
      }
      
      return Positioned(
        left: isLeft ? x - pegSize / 2 : null,
        right: isLeft ? null : size - x - pegSize / 2,
        top: isLeft ? size * 0.02 : size * 0.18,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: pegSize,
          height: pegSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: color,
                      blurRadius: 15,
                      spreadRadius: 5,
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: Text(
              strings[index][0],
              style: TextStyle(
                color: Colors.white,
                fontSize: size * 0.05,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );
    });
  }
}
