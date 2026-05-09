class InstrumentConfig {
  final String name;
  final List<String> strings;
  final String defaultTuning;

  InstrumentConfig({
    required this.name,
    required this.strings,
    required this.defaultTuning,
  });
}

class TuningTemplate {
  final String name;
  final String instrument;
  final List<String> strings;

  TuningTemplate({
    required this.name,
    required this.instrument,
    required this.strings,
  });
}

class InstrumentData {
  static const List<InstrumentConfig> instruments = [
    InstrumentConfig(
      name: 'Guitar',
      strings: ['E2', 'A2', 'D3', 'G3', 'B3', 'E4'],
      defaultTuning: 'Standard EADGBE',
    ),
    InstrumentConfig(
      name: 'Ukulele',
      strings: ['G4', 'C4', 'E4', 'A4'],
      defaultTuning: 'Standard GCEA',
    ),
    InstrumentConfig(
      name: 'Bass',
      strings: ['E1', 'A1', 'D2', 'G2'],
      defaultTuning: 'Standard EADG',
    ),
    InstrumentConfig(
      name: 'Violin',
      strings: ['G3', 'D4', 'A4', 'E5'],
      defaultTuning: 'Standard GDAE',
    ),
  ];

  static const List<TuningTemplate> guitarTunings = [
    TuningTemplate(
      name: 'Standard EADGBE',
      instrument: 'Guitar',
      strings: ['E2', 'A2', 'D3', 'G3', 'B3', 'E4'],
    ),
    TuningTemplate(
      name: 'Half Step Down',
      instrument: 'Guitar',
      strings: ['D#2', 'G#2', 'C#3', 'F#3', 'A#3', 'D#4'],
    ),
    TuningTemplate(
      name: 'Drop D',
      instrument: 'Guitar',
      strings: ['D2', 'A2', 'D3', 'G3', 'B3', 'E4'],
    ),
    TuningTemplate(
      name: 'Open G',
      instrument: 'Guitar',
      strings: ['D2', 'G2', 'D3', 'G3', 'B3', 'D4'],
    ),
    TuningTemplate(
      name: 'DADGAD',
      instrument: 'Guitar',
      strings: ['D2', 'A2', 'D3', 'G3', 'A3', 'D4'],
    ),
    TuningTemplate(
      name: 'Open D',
      instrument: 'Guitar',
      strings: ['D2', 'A2', 'D3', 'F#3', 'A3', 'D4'],
    ),
    TuningTemplate(
      name: 'Open A',
      instrument: 'Guitar',
      strings: ['E2', 'A2', 'C#3', 'E3', 'A3', 'E4'],
    ),
    TuningTemplate(
      name: 'Open C',
      instrument: 'Guitar',
      strings: ['C2', 'G2', 'C3', 'E3', 'G3', 'C4'],
    ),
    TuningTemplate(
      name: 'Drop C',
      instrument: 'Guitar',
      strings: ['C2', 'G2', 'C3', 'F3', 'A3', 'D4'],
    ),
    TuningTemplate(
      name: 'Double Drop D',
      instrument: 'Guitar',
      strings: ['D2', 'A2', 'D3', 'G3', 'B3', 'D4'],
    ),
    TuningTemplate(
      name: 'F# Standard',
      instrument: 'Guitar',
      strings: ['F#2', 'B2', 'E3', 'A3', 'C#4', 'F#4'],
    ),
    TuningTemplate(
      name: 'B Standard',
      instrument: 'Guitar',
      strings: ['B1', 'F#2', 'B2', 'E3', 'G#3', 'C#4'],
    ),
  ];

  static const List<TuningTemplate> ukuleleTunings = [
    TuningTemplate(
      name: 'Standard GCEA',
      instrument: 'Ukulele',
      strings: ['G4', 'C4', 'E4', 'A4'],
    ),
    TuningTemplate(
      name: 'Soprano',
      instrument: 'Ukulele',
      strings: ['G4', 'C4', 'E4', 'A4'],
    ),
    TuningTemplate(
      name: 'Concert',
      instrument: 'Ukulele',
      strings: ['G4', 'C4', 'E4', 'A4'],
    ),
    TuningTemplate(
      name: 'Tenor',
      instrument: 'Ukulele',
      strings: ['G4', 'C4', 'E4', 'A4'],
    ),
    TuningTemplate(
      name: 'Baritone',
      instrument: 'Ukulele',
      strings: ['D3', 'G3', 'B3', 'E4'],
    ),
  ];

  static const List<TuningTemplate> bassTunings = [
    TuningTemplate(
      name: 'Standard EADG',
      instrument: 'Bass',
      strings: ['E1', 'A1', 'D2', 'G2'],
    ),
    TuningTemplate(
      name: '5-String Standard',
      instrument: 'Bass',
      strings: ['B0', 'E1', 'A1', 'D2', 'G2'],
    ),
    TuningTemplate(
      name: 'Drop D',
      instrument: 'Bass',
      strings: ['D1', 'A1', 'D2', 'G2'],
    ),
    TuningTemplate(
      name: 'Half Step Down',
      instrument: 'Bass',
      strings: ['D#1', 'G#1', 'C#2', 'F#2'],
    ),
  ];

  static const List<TuningTemplate> violinTunings = [
    TuningTemplate(
      name: 'Standard GDAE',
      instrument: 'Violin',
      strings: ['G3', 'D4', 'A4', 'E5'],
    ),
    TuningTemplate(
      name: 'Viola',
      instrument: 'Violin',
      strings: ['C3', 'G3', 'D4', 'A4'],
    ),
    TuningTemplate(
      name: 'Cello',
      instrument: 'Violin',
      strings: ['C2', 'G2', 'D3', 'A3'],
    ),
  ];

  static List<TuningTemplate> getTuningsForInstrument(String instrument) {
    switch (instrument) {
      case 'Guitar':
        return guitarTunings;
      case 'Ukulele':
        return ukuleleTunings;
      case 'Bass':
        return bassTunings;
      case 'Violin':
        return violinTunings;
      default:
        return guitarTunings;
    }
  }
}
