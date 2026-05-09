import 'dart:math';

class PitchUtils {
  static const String noteNames = 'C C# D D# E F F# G G# A A# B';
  static const List<double> standardFrequencies = [
    16.35, 17.32, 18.35, 19.45, 20.60, 21.83,
    23.12, 24.50, 25.96, 27.50, 29.14, 30.87
  ];

  static String frequencyToNote(double frequency) {
    if (frequency <= 0) return '---';
    
    final double c0 = 16.3516;
    final double halfSteps = 12 * log(frequency / c0) / log(2);
    final int noteIndex = (halfSteps.round() % 12 + 12) % 12;
    final int octave = (halfSteps ~/ 12) + 1;
    
    final List<String> notes = noteNames.split(' ');
    return '${notes[noteIndex]}$octave';
  }

  static double noteToFrequency(String note) {
    if (note.length < 2) return 0;
    
    final String noteName = note.substring(0, note.length - 1);
    final int octave = int.tryParse(note.substring(note.length - 1)) ?? 4;
    
    final List<String> notes = noteNames.split(' ');
    final int index = notes.indexOf(noteName);
    if (index == -1) return 0;
    
    return standardFrequencies[index] * pow(2, octave - 1);
  }

  static double calculateCents(double detectedFreq, double targetFreq) {
    if (detectedFreq <= 0 || targetFreq <= 0) return 0;
    return 1200 * log(detectedFreq / targetFreq) / log(2);
  }

  static int getStringIndex(double frequency, List<String> stringNotes) {
    double minDiff = double.infinity;
    int closestIndex = -1;
    
    for (int i = 0; i < stringNotes.length; i++) {
      final double targetFreq = noteToFrequency(stringNotes[i]);
      final double diff = (frequency - targetFreq).abs();
      if (diff < minDiff) {
        minDiff = diff;
        closestIndex = i;
      }
    }
    
    return closestIndex;
  }
}
