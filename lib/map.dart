import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'widgets/global_header.dart';

class MapPage extends StatelessWidget {
  const MapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --- HEADER DYNAMIQUE ---
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(70.0),
        child: GlobalHeader(),
      ),
      // --- GOOGLE MAP ---
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(33.5731, -7.5898), // Casablanca
          zoom: 12,
        ),
        markers: {
          Marker(
            markerId: MarkerId("marker1"),
            position: LatLng(33.5731, -7.5898),
            infoWindow: InfoWindow(title: "Marker Test"),
          ),
        },
        mapType: MapType.normal,
        zoomControlsEnabled: true,
        myLocationEnabled: true,
      ),
    );
  }
}
