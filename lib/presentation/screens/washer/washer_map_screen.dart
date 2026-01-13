import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import '../../core/enums.dart';
import '../../domain/entities/wash_service.dart';
import '../../providers/auth_provider.dart';
import '../../providers/service_provider.dart';

class WasherMapScreen extends StatelessWidget {
  final WashService service;

  const WasherMapScreen({super.key, required this.service});

  void _setStatusEnCamino(BuildContext context) {
    final user = context.read<AuthProvider>().user;
    if (user != null) {
      context.read<ServiceProvider>().updateStatus(service.id, ServiceStatus.en_camino, user.id, user.role);
      Navigator.pop(context); // Back to details
    }
  }

  @override
  Widget build(BuildContext context) {
    // Fallback location if null (CDMX center)
    final targetLocation = service.addressLocation ?? LatLng(19.432608, -99.133209);

    return Scaffold(
      appBar: AppBar(title: const Text('Navigation')),
      body: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: targetLocation,
              initialZoom: 15.0,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.washapp',
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: targetLocation,
                    width: 80,
                    height: 80,
                    child: const Icon(Icons.location_on, color: Colors.blue, size: 40),
                  ),
                ],
              ),
            ],
          ),
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: ElevatedButton(
              onPressed: () => _setStatusEnCamino(context),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                backgroundColor: Colors.blue,
              ),
              child: const Text('Confirm: I am on my way', style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ),
        ],
      ),
    );
  }
}
