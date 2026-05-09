import 'package:flutter/material.dart';
import 'package:guitarpitch/theme/app_theme.dart';

class ChordsScreen extends StatelessWidget {
  const ChordsScreen({super.key});

  final List<Chord> chords = const [
    Chord(name: 'C Major', notes: ['C', 'E', 'G'], fingers: [1, 2, 3]),
    Chord(name: 'G Major', notes: ['G', 'B', 'D'], fingers: [3, 2, 1]),
    Chord(name: 'D Major', notes: ['D', 'F#', 'A'], fingers: [1, 2, 3]),
    Chord(name: 'A Minor', notes: ['A', 'C', 'E'], fingers: [2, 3, 1]),
    Chord(name: 'E Minor', notes: ['E', 'G', 'B'], fingers: [3, 2, 1]),
    Chord(name: 'F Major', notes: ['F', 'A', 'C'], fingers: [1, 2, 4]),
    Chord(name: 'B Minor', notes: ['B', 'D', 'F#'], fingers: [3, 2, 1]),
    Chord(name: 'A Major', notes: ['A', 'C#', 'E'], fingers: [2, 3, 4]),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        title: const Text('Chord Library'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.2,
          ),
          itemCount: chords.length,
          itemBuilder: (context, index) {
            final chord = chords[index];
            return Padding(
              padding: const EdgeInsets.all(8),
              child: Card(
                color: AppTheme.surface,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Text(
                        chord.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: chord.notes.map((note) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              color: AppTheme.green,
                              child: Text(
                                note,
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 8),
                      _buildFretboard(chord.fingers),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFretboard(List<int> fingers) {
    return Container(
      height: 80,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFF8B5A2B),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Row(
            children: List.generate(6, (stringIndex) {
              return Expanded(
                child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Colors.black.withOpacity(0.3)),
                    ),
                  ),
                  child: Stack(
                    children: [
                      for (int fret = 0; fret < 4; fret++)
                        Positioned(
                          bottom: fret * 15,
                          left: 0,
                          right: 0,
                          child: Container(
                            height: 1,
                            color: Colors.black.withOpacity(0.5),
                          ),
                        ),
                      if (stringIndex < fingers.length)
                        Positioned(
                          bottom: (fingers[stringIndex] - 1) * 15 + 5,
                          left: 5,
                          right: 5,
                          child: Container(
                            height: 10,
                            decoration: const BoxDecoration(
                              color: Color(0xFFFF9500),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class Chord {
  final String name;
  final List<String> notes;
  final List<int> fingers;

  const Chord({
    required this.name,
    required this.notes,
    required this.fingers,
  });
}
