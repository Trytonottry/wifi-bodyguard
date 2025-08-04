import 'package:tflite_flutter/tflite_flutter.dart';
import 'dart:typed_data';

class MlClassifier {
  late Interpreter _interpreter;

  MlClassifier._(this._interpreter);

  static Future<MlClassifier> load() async {
    final interpreter =
        await Interpreter.fromAsset('lib/data/ml/wifi_risk_model.tflite');
    return MlClassifier._(interpreter);
  }

  /// Вход: вектор [bssidHash, ssidHash, freq, level, crypto, ...]
  Future<double> predict(Float32List features) async {
    final input = [features];
    final output = Float32List(1);
    _interpreter.run(input, output.reshape([1, 1]));
    return output[0]; // 0..1 вероятность риска
  }
}