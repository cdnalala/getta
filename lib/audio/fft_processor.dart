import 'dart:math';

class FFTProcessor {
  static List<double> computeFFT(List<double> data) {
    int n = data.length;
    if (n == 0) return [];

    n = _nextPowerOfTwo(n);
    final List<double> real = List.filled(n, 0.0);
    final List<double> imag = List.filled(n, 0.0);

    for (int i = 0; i < data.length; i++) {
      real[i] = data[i];
    }

    _fft(real, imag, n, true);

    final List<double> magnitude = List.filled(n ~/ 2, 0.0);
    for (int i = 0; i < n ~/ 2; i++) {
      magnitude[i] = sqrt(real[i] * real[i] + imag[i] * imag[i]);
    }

    return magnitude;
  }

  static int _nextPowerOfTwo(int n) {
    int result = 1;
    while (result < n) {
      result <<= 1;
    }
    return result;
  }

  static void _fft(List<double> real, List<double> imag, int n, bool invert) {
    for (int i = 1, j = 0; i < n; i++) {
      int bit = n >> 1;
      for (; j >= bit; bit >>= 1) {
        j -= bit;
      }
      j += bit;
      if (i < j) {
        final double temp = real[i];
        real[i] = real[j];
        real[j] = temp;
        final double tempImag = imag[i];
        imag[i] = imag[j];
        imag[j] = tempImag;
      }
    }

    for (int len = 2; len <= n; len <<= 1) {
      final double angle = 2 * pi / len * (invert ? -1 : 1);
      final double wlenReal = cos(angle);
      final double wlenImag = sin(angle);
      for (int i = 0; i < n; i += len) {
        double wReal = 1.0;
        double wImag = 0.0;
        for (int j = 0; j < len ~/ 2; j++) {
          final double uReal = real[i + j];
          final double uImag = imag[i + j];
          final double vReal = real[i + j + len ~/ 2] * wReal - imag[i + j + len ~/ 2] * wImag;
          final double vImag = real[i + j + len ~/ 2] * wImag + imag[i + j + len ~/ 2] * wReal;
          real[i + j] = uReal + vReal;
          imag[i + j] = uImag + vImag;
          real[i + j + len ~/ 2] = uReal - vReal;
          imag[i + j + len ~/ 2] = uImag - vImag;
          final double tempReal = wReal;
          wReal = tempReal * wlenReal - wImag * wlenImag;
          wImag = tempReal * wlenImag + wImag * wlenReal;
        }
      }
    }

    if (invert) {
      for (int i = 0; i < n; i++) {
        real[i] /= n;
        imag[i] /= n;
      }
    }
  }

  static double findFundamentalFrequency(List<double> magnitude, double sampleRate) {
    if (magnitude.isEmpty) return 0.0;

    double maxMagnitude = 0.0;
    int maxIndex = 0;

    for (int i = 1; i < magnitude.length; i++) {
      if (magnitude[i] > maxMagnitude) {
        maxMagnitude = magnitude[i];
        maxIndex = i;
      }
    }

    if (maxIndex > 0 && maxIndex < magnitude.length - 1) {
      final double left = magnitude[maxIndex - 1];
      final double center = magnitude[maxIndex];
      final double right = magnitude[maxIndex + 1];
      final double delta = (right - left) / (2 * (2 * center - right - left));
      final double interpolatedIndex = maxIndex + delta;
      return interpolatedIndex * sampleRate / (2 * magnitude.length);
    }

    return maxIndex * sampleRate / (2 * magnitude.length);
  }
}
