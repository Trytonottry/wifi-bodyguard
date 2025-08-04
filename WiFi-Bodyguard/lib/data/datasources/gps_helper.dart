import 'package:geolocator/geolocator.dart';

class GpsHelper {
  static Future<Position?> current() async {
    if (!await Geolocator.isLocationServiceEnabled()) return null;
    if (await Geolocator.checkPermission() == LocationPermission.denied) {
      await Geolocator.requestPermission();
    }
    return Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium);
  }
}