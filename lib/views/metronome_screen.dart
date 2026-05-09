import 'package:flutter/material.dart';
import 'package:flutter_vibrate/flutter_vibrate.dart';
import 'package:audioplayers/audioplayers.dart';

class MetronomeScreen extends StatefulWidget {
  const MetronomeScreen({super.key});

  @override
  State<MetronomeScreen> createState() => _MetronomeScreenState();
}

class _MetronomeScreenState extends State<MetronomeScreen> {
  int _bpm = 120;
  int _beatsPerMeasure = 4;
  int _currentBeat = 0;
  bool _isPlaying = false;
  late Timer _timer;
  final AudioPlayer _player = AudioPlayer();

  final List<String> rhythms = ['4/4', '3/4', '6/8', '2/4'];

  @override
  void dispose() {
    _stop();
    _player.dispose();
    super.dispose();
  }

  void _start() {
    _isPlaying = true;
    _currentBeat = 0;
    _timer = Timer.periodic(
      Duration(milliseconds: 60000 ~/ _bpm),
      (timer) => _tick(),
    );
    setState(() {});
  }

  void _stop() {
    _isPlaying = false;
    _timer.cancel();
    setState(() {});
  }

  void _tick() {
    setState(() {
      _currentBeat = (_currentBeat + 1) % _beatsPerMeasure;
    });
    
    if (_currentBeat == 0) {
      _playSound(800);
      Vibrate.vibrate();
    } else {
      _playSound(400);
    }
  }

  Future<void> _playSound(double frequency) async {
    await _player.play(AssetSource('sounds/click.wav'));
  }

  void _setRhythm(String rhythm) {
    switch (rhythm) {
      case '4/4':
        _beatsPerMeasure = 4;
        break;
      case '3/4':
        _beatsPerMeasure = 3;
        break;
      case '6/8':
        _beatsPerMeasure = 6;
        break;
      case '2/4':
        _beatsPerMeasure = 2;
        break;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        title: const Text('Metronome'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '$_bpm BPM',
                    style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  Slider(
                    min: 40,
                    max: 240,
                    value: _bpm.toDouble(),
                    onChanged: (value) => setState(() => _bpm = value.toInt()),
                    activeColor: const Color(0xFF34C759),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: rhythms.map((rhythm) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _beatsPerMeasure == int.parse(rhythm.split('/')[0])
                          ? const Color(0xFF34C759)
                          : const Color(0xFF1E1E1E),
                      foregroundColor: _beatsPerMeasure == int.parse(rhythm.split('/')[0])
                          ? Colors.black
                          : Colors.white,
                    ),
                    onPressed: () => _setRhythm(rhythm),
                    child: Text(rhythm),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_beatsPerMeasure, (index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: _currentBeat == index && _isPlaying
                          ? const Color(0xFF34C759)
                          : const Color(0xFF1E1E1E),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: TextStyle(
                          color: _currentBeat == index && _isPlaying ? Colors.black : Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: _isPlaying ? const Color(0xFFFF3B30) : const Color(0xFF34C759),
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              onPressed: _isPlaying ? _stop : _start,
              child: Text(
                _isPlaying ? 'Stop' : 'Start',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
