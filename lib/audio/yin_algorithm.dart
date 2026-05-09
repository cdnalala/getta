import 'dart:math';

class YINAlgorithm {
  static const double DEFAULT_THRESHOLD = 0.15;
  static const double MIN_FREQUENCY = 65.41;
  static const double MAX_FREQUENCY = 1320.0;

  static double detectPitch(List<double> audioData, double sampleRate) {
    if (audioData.isEmpty) return 0.0;

    final int bufferSize = audioData.length;
    final List<double> yinBuffer = List.filled(bufferSize ~/ 2, 0.0);

    for (int tau = 1; tau < yinBuffer.length; tau++) {
      double diff = 0.0;
      for (int i = 0; i < yinBuffer.length; i++) {
        final double delta = audioData[i] - audioData[i + tau];
        diff += delta * delta;
      }
      yinBuffer[tau] = diff;
    }

    double runningSum = 0.0;
    yinBuffer[0] = 1.0;
    for (int tau = 1; tau < yinBuffer.length; tau++) {
      runningSum += yinBuffer[tau];
      if (runningSum > 0) {
        yinBuffer[tau] *= tau / runningSum;
      }
    }

    int tauEstimate = -1;
    for (int tau = 1; tau < yinBuffer.length; tau++) {
      if (yinBuffer[tau] < DEFAULT_THRESHOLD) {
        while (tau + 1 < yinBuffer.length && yinBuffer[tau + 1] < yinBuffer[tau]) {
          tau++;
        }
        tauEstimate = tau;
        break;
      }
    }

    if (tauEstimate == -1) {
      tauEstimate = yinBuffer.indexOf(yinBuffer.reduce(min));
    }

    if (tauEstimate > 0 && tauEstimate < yinBuffer.length - 1) {
      final double y0 = yinBuffer[tauEstimate - 1];
      final double y1 = yinBuffer[tauEstimate];
      final double y2 = yinBuffer[tauEstimate + 1];
      final double delta = (y2 - y0) / (2 * (2 * y1 - y2 - y0));
      tauEstimate = tauEstimate + delta.round();
    }

    final double frequency = sampleRate / tauEstimate;

    if (frequency < MIN_FREQUENCY || frequency > MAX_FREQUENCY) {
      return 0.0;
    }

    return frequency;
  }
}
