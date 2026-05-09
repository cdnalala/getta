import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:guitarpitch/data/instrument_config.dart';
import 'package:guitarpitch/utils/pitch_utils.dart';

final tunerProvider = StateNotifierProvider<TunerState, TunerModel>((ref) {
  return TunerState();
});

class TunerModel {
  final double detectedFrequency;
  final double centsOffset;
  final String currentNote;
  final int currentStringIndex;
  final List<String> currentStrings;
  final String currentInstrument;
  final String currentTuning;
  final TuningMode tuningMode;
  final List<double> spectrum;
  final bool isTuned;
  final bool isRecording;
  final double referencePitch;

  TunerModel({
    this.detectedFrequency = 0.0,
    this.centsOffset = 0.0,
    this.currentNote = '---',
    this.currentStringIndex = -1,
    this.currentStrings = const ['E2', 'A2', 'D3', 'G3', 'B3', 'E4'],
    this.currentInstrument = 'Guitar',
    this.currentTuning = 'Standard EADGBE',
    this.tuningMode = TuningMode.auto,
    this.spectrum = const [],
    this.isTuned = false,
    this.isRecording = false,
    this.referencePitch = 440.0,
  });

  TunerModel copyWith({
    double? detectedFrequency,
    double? centsOffset,
    String? currentNote,
    int? currentStringIndex,
    List<String>? currentStrings,
    String? currentInstrument,
    String? currentTuning,
    TuningMode? tuningMode,
    List<double>? spectrum,
    bool? isTuned,
    bool? isRecording,
    double? referencePitch,
  }) {
    return TunerModel(
      detectedFrequency: detectedFrequency ?? this.detectedFrequency,
      centsOffset: centsOffset ?? this.centsOffset,
      currentNote: currentNote ?? this.currentNote,
      currentStringIndex: currentStringIndex ?? this.currentStringIndex,
      currentStrings: currentStrings ?? this.currentStrings,
      currentInstrument: currentInstrument ?? this.currentInstrument,
      currentTuning: currentTuning ?? this.currentTuning,
      tuningMode: tuningMode ?? this.tuningMode,
      spectrum: spectrum ?? this.spectrum,
      isTuned: isTuned ?? this.isTuned,
      isRecording: isRecording ?? this.isRecording,
      referencePitch: referencePitch ?? this.referencePitch,
    );
  }
}

enum TuningMode {
  auto,
  manual,
  precision,
}

class TunerState extends StateNotifier<TunerModel> {
  TunerState() : super(TunerModel());

  void updateFrequency(double frequency) {
    if (frequency <= 0) {
      state = state.copyWith(
        detectedFrequency: 0,
        centsOffset: 0,
        currentNote: '---',
        currentStringIndex: -1,
        isTuned: false,
      );
      return;
    }

    final String note = PitchUtils.frequencyToNote(frequency);
    int stringIndex = -1;
    double cents = 0;

    if (state.tuningMode == TuningMode.auto) {
      stringIndex = PitchUtils.getStringIndex(frequency, state.currentStrings);
      if (stringIndex >= 0 && stringIndex < state.currentStrings.length) {
        final double targetFreq = PitchUtils.noteToFrequency(state.currentStrings[stringIndex]);
        cents = PitchUtils.calculateCents(frequency, targetFreq);
      }
    } else if (state.currentStringIndex >= 0) {
      final double targetFreq = PitchUtils.noteToFrequency(state.currentStrings[state.currentStringIndex]);
      cents = PitchUtils.calculateCents(frequency, targetFreq);
      stringIndex = state.currentStringIndex;
    }

    final bool isTuned = cents.abs() < 3;

    state = state.copyWith(
      detectedFrequency: frequency,
      centsOffset: cents,
      currentNote: note,
      currentStringIndex: stringIndex,
      isTuned: isTuned,
    );
  }

  void updateSpectrum(List<double> spectrum) {
    state = state.copyWith(spectrum: spectrum);
  }

  void setTuningMode(TuningMode mode) {
    state = state.copyWith(tuningMode: mode);
  }

  void selectString(int index) {
    state = state.copyWith(
      currentStringIndex: index,
      tuningMode: TuningMode.manual,
    );
  }

  void setInstrument(String instrument) {
    final config = InstrumentData.instruments.firstWhere(
      (i) => i.name == instrument,
      orElse: () => InstrumentData.instruments[0],
    );
    final tunings = InstrumentData.getTuningsForInstrument(instrument);
    state = state.copyWith(
      currentInstrument: instrument,
      currentStrings: config.strings,
      currentTuning: tunings.first.name,
      currentStringIndex: -1,
    );
  }

  void setTuning(TuningTemplate tuning) {
    state = state.copyWith(
      currentStrings: tuning.strings,
      currentTuning: tuning.name,
      currentStringIndex: -1,
    );
  }

  void setReferencePitch(double pitch) {
    state = state.copyWith(referencePitch: pitch);
  }

  void setRecording(bool recording) {
    state = state.copyWith(isRecording: recording);
  }

  void reset() {
    state = TunerModel(
      referencePitch: state.referencePitch,
      currentInstrument: state.currentInstrument,
      currentStrings: state.currentStrings,
      currentTuning: state.currentTuning,
    );
  }
}
