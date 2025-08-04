import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../data/datasources/database_helper.dart';
import '../../domain/entities/ap_risk.dart';

class RiskMapScreen extends StatefulWidget {
  const RiskMapScreen({super.key});

  @override
  State<RiskMapScreen> createState() => _RiskMapScreenState();
}

class _RiskMapScreenState extends State<RiskMapScreen> {
  late GoogleMapController _mapCtrl;
  final Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _loadMarkers();
  }

  Future<void> _loadMarkers() async {
    final risks = await DatabaseHelper.fetchRisks();
    setState(() {
      _markers.clear();
      for (final r in risks) {
        _markers.add(Marker(
          markerId: MarkerId(r.bssid),
          position: LatLng(r.lat, r.lng),
          icon: BitmapDescriptor.defaultMarkerWithHue(
              r.risk > 0.9 ? BitmapDescriptor.hueRed : BitmapDescriptor.hueOrange),
          infoWindow: InfoWindow(
              title: r.ssid, snippet: 'Risk ${(r.risk * 100).toStringAsFixed(0)}%'),
        ));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Карта рисков')),
      body: GoogleMap(
        initialCameraPosition:
            const CameraPosition(target: LatLng(55.75, 37.61), zoom: 12),
        myLocationEnabled: true,
        markers: _markers,
        onMapCreated: (c) => _mapCtrl = c,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _loadMarkers,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}