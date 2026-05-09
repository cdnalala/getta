import 'package:flutter_sound/flutter_sound.dart';
import 'package:guitarpitch/audio/yin_algorithm.dart';
import 'package:guitarpitch/audio/fft_processor.dart';

class AudioProcessor {
  FlutterSoundRecorder? _recorder;
  bool _isRecording = false;
  final Function(double, List<double>) _onPitchDetected;

  AudioProcessor(this._onPitchDetected);

  Future<void> start() async {
    if (_isRecording) return;

    _recorder = FlutterSoundRecorder();
    await _recorder!.openRecorder();
    await _recorder!.startRecorder(
      toFile: null,
      codec: Codec.pcm16,
      numChannels: 1,
      sampleRate: 44100,
    );

    _recorder!.onProgress!.listen((e) {
      if (e != null && e.data != null) {
        final List<double> audioData = _convertBytesToDouble(e.data!);
        final double yinPitch = YINAlgorithm.detectPitch(audioData, 44100);
        final List<double> spectrum = FFTProcessor.computeFFT(audioData);
        _onPitchDetected(yinPitch, spectrum);
      }
    });

    _isRecording = true;
  }

  Future<void> stop() async {
    if (!_isRecording || _recorder == null) return;

    await _recorder!.stopRecorder();
    await _recorder!.closeRecorder();
    _recorder = null;
    _isRecording = false;
  }

  bool isRecording() => _isRecording;

  List<double> _convertBytesToDouble(List<int> bytes) {
    final List<double> result = [];
    for (int i = 0; i < bytes.length; i += 2) {
      final int value = (bytes[i + 1] << 8) | bytes[i];
      final double normalized = value / 32768.0;
      result.add(normalized);
    }
    return result;
  }
}
