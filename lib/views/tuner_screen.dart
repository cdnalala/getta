import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_vibrate/flutter_vibrate.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:guitarpitch/audio/audio_processor.dart';
import 'package:guitarpitch/providers/tuner_provider.dart';
import 'package:guitarpitch/widgets/guitar_head.dart';
import 'package:guitarpitch/widgets/tuner_dial.dart';
import 'package:guitarpitch/widgets/spectrum_display.dart';
import 'package:guitarpitch/theme/app_theme.dart';
import 'package:guitarpitch/data/instrument_config.dart';

class TunerScreen extends ConsumerStatefulWidget {
  const TunerScreen({super.key});

  @override
  ConsumerState<TunerScreen> createState() => _TunerScreenState();
}

class _TunerScreenState extends ConsumerState<TunerScreen> {
  AudioProcessor? _audioProcessor;
  bool _hasPermission = false;
  bool _showTunedNotification = false;
  final AudioPlayer _player = AudioPlayer();

  @override
  void initState() {
    super.initState();
    _checkPermission();
  }

  @override
  void dispose() {
    _audioProcessor?.stop();
    _player.dispose();
    super.dispose();
  }

  Future<void> _checkPermission() async {
    final status = await Permission.microphone.request();
    setState(() {
      _hasPermission = status.isGranted;
    });
    if (_hasPermission) {
      _startListening();
    }
  }

  void _startListening() {
    _audioProcessor = AudioProcessor((frequency, spectrum) {
      ref.read(tunerProvider.notifier).updateFrequency(frequency);
      ref.read(tunerProvider.notifier).updateSpectrum(spectrum);
      ref.read(tunerProvider.notifier).setRecording(true);
      
      final tuner = ref.read(tunerProvider);
      if (tuner.isTuned && !_showTunedNotification) {
        _showTunedNotification = true;
        _playTunedSound();
        Vibrate.vibrate();
        Future.delayed(const Duration(seconds: 2), () {
          setState(() => _showTunedNotification = false);
        });
      } else if (!tuner.isTuned) {
        _showTunedNotification = false;
      }
    });
    _audioProcessor?.start();
  }

  Future<void> _playTunedSound() async {
    await _player.play(AssetSource('sounds/tuned.wav'));
  }

  void _showSettings() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const SettingsPanel(),
    );
  }

  void _showTuningMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const TuningPanel(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tuner = ref.watch(tunerProvider);
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        elevation: 0,
        title: const Text('GuitarPitch'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: _showSettings,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  _buildNoteDisplay(tuner),
                  const SizedBox(height: 10),
                  _buildFrequencyDisplay(tuner),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(flex: 2, child: const GuitarHead()),
                      Expanded(child: const TunerDial()),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: Column(
                children: [
                  const SpectrumDisplay(),
                  const SizedBox(height: 16),
                  _buildControlButtons(tuner),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _showTunedNotification
          ? FloatingActionButton(
              backgroundColor: AppTheme.green,
              child: const Icon(Icons.check, color: Colors.black),
              onPressed: () {},
            )
          : null,
    );
  }

  Widget _buildNoteDisplay(TunerModel tuner) {
    return Text(
      tuner.currentNote,
      style: TextStyle(
        fontSize: 48,
        fontWeight: FontWeight.bold,
        color: tuner.centsOffset < -5 ? AppTheme.red : 
               tuner.centsOffset > 5 ? AppTheme.orange : AppTheme.green,
      ),
    );
  }

  Widget _buildFrequencyDisplay(TunerModel tuner) {
    return Text(
      tuner.detectedFrequency > 0
          ? '${tuner.detectedFrequency.toStringAsFixed(2)} Hz'
          : '-- Hz',
      style: TextStyle(
        fontSize: 20,
        color: AppTheme.textSecondary,
      ),
    );
  }

  Widget _buildControlButtons(TunerModel tuner) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildModeButton(TuningMode.auto, 'Auto', tuner.tuningMode),
            const SizedBox(width: 8),
            _buildModeButton(TuningMode.manual, 'Manual', tuner.tuningMode),
            const SizedBox(width: 8),
            _buildModeButton(TuningMode.precision, 'Precision', tuner.tuningMode),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildStringButtons(tuner),
            const SizedBox(width: 12),
            IconButton(
              icon: const Icon(Icons.music_note),
              color: AppTheme.textSecondary,
              onPressed: _showTuningMenu,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.mic,
              color: _hasPermission && tuner.isRecording ? AppTheme.green : AppTheme.red,
            ),
            const SizedBox(width: 8),
            Text(
              _hasPermission ? 'Mic On' : 'No Mic Access',
              style: TextStyle(
                color: _hasPermission ? AppTheme.green : AppTheme.red,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildModeButton(TuningMode mode, String label, TuningMode currentMode) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: currentMode == mode ? AppTheme.green : AppTheme.surface,
        foregroundColor: currentMode == mode ? Colors.black : AppTheme.textPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      onPressed: () => ref.read(tunerProvider.notifier).setTuningMode(mode),
      child: Text(label),
    );
  }

  Widget _buildStringButtons(TunerModel tuner) {
    return Row(
      children: tuner.currentStrings.asMap().entries.map((entry) {
        final index = entry.key;
        final note = entry.value;
        final isActive = tuner.currentStringIndex == index;
        
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: isActive ? AppTheme.green : AppTheme.surface,
              foregroundColor: isActive ? Colors.black : AppTheme.textPrimary,
              shape: const CircleBorder(),
              padding: const EdgeInsets.all(12),
            ),
            onPressed: () => ref.read(tunerProvider.notifier).selectString(index),
            child: Text(note[0]),
          ),
        );
      }).toList(),
    );
  }
}

class SettingsPanel extends ConsumerWidget {
  const SettingsPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tuner = ref.watch(tunerProvider);
    
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text('Settings', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _buildReferencePitchSection(tuner),
          const SizedBox(height: 16),
          _buildInstrumentSection(tuner),
        ],
      ),
    );
  }

  Widget _buildReferencePitchSection(TunerModel tuner) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Reference Pitch'),
        const SizedBox(height: 8),
        Row(
          children: [
            _buildPitchButton(440.0, tuner.referencePitch),
            _buildPitchButton(432.0, tuner.referencePitch),
            _buildPitchButton(442.0, tuner.referencePitch),
          ],
        ),
      ],
    );
  }

  Widget _buildPitchButton(double pitch, double currentPitch) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: pitch == currentPitch ? AppTheme.green : AppTheme.background,
          foregroundColor: pitch == currentPitch ? Colors.black : AppTheme.textPrimary,
        ),
        onPressed: () => ref.read(tunerProvider.notifier).setReferencePitch(pitch),
        child: Text('A4=$pitch'),
      ),
    );
  }

  Widget _buildInstrumentSection(TunerModel tuner) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Instrument'),
        const SizedBox(height: 8),
        Row(
          children: InstrumentData.instruments.map((instrument) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: instrument.name == tuner.currentInstrument
                      ? AppTheme.green
                      : AppTheme.background,
                  foregroundColor: instrument.name == tuner.currentInstrument
                      ? Colors.black
                      : AppTheme.textPrimary,
                ),
                onPressed: () => ref.read(tunerProvider.notifier).setInstrument(instrument.name),
                child: Text(instrument.name),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class TuningPanel extends ConsumerWidget {
  const TuningPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tuner = ref.watch(tunerProvider);
    final tunings = InstrumentData.getTuningsForInstrument(tuner.currentInstrument);
    
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text('Tunings', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: tunings.length,
              itemBuilder: (context, index) {
                final tuning = tunings[index];
                return ListTile(
                  title: Text(tuning.name),
                  subtitle: Text(tuning.strings.join(' - ')),
                  trailing: tuner.currentTuning == tuning.name
                      ? const Icon(Icons.check, color: AppTheme.green)
                      : null,
                  onTap: () {
                    ref.read(tunerProvider.notifier).setTuning(tuning);
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
