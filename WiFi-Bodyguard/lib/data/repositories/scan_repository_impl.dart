import 'dart:async';
import 'package:geolocator/geolocator.dart';
import '../../domain/entities/ap_risk.dart';
import '../datasources/wifi_scanner.dart';
import '../datasources/ml_classifier.dart';
import '../datasources/database_helper.dart';
import '../datasources/gps_helper.dart';

class ScanRepositoryImpl {
  final WifiScanner _scanner;
  final MlClassifier _classifier;

  ScanRepositoryImpl(this._scanner, this._classifier);

  Stream<List<ApRisk>> risks() async* {
    yield* Stream.periodic(const Duration(seconds: 30), (_) async {
      return DatabaseHelper.fetchRisks();
    }).asyncMap((e) => e);
  }

  Future<void> performScan() async {
    final pos = await GpsHelper.current();
    await for (final aps in _scanner.scan()) {
      for (final ap in aps) {
        final features = _extractFeatures(ap);
        final risk = await _classifier.predict(features);
        if (risk > 0.7) {
          final model = ApRisk(
            bssid: ap.bssid,
            ssid: ap.ssid,
            risk: risk,
            lat: pos?.latitude ?? 0,
            lng: pos?.longitude ?? 0,
            ts: DateTime.now(),
          );
          await DatabaseHelper.insertRisk(model);
        }
      }
    }
  }

  Float32List _extractFeatures(WiFiAccessPoint ap) => /* то же, что было */;
}