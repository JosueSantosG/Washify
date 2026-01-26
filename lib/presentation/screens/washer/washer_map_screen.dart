import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:latlong2/latlong.dart' as latlong; // Alias to avoid conflict if any, though GoogleMap uses its own LatLng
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
    final latlong.LatLng domainLocation = service.addressLocation ?? const latlong.LatLng(19.432608, -99.133209);
    final googleLocation = LatLng(domainLocation.latitude, domainLocation.longitude);

    return Scaffold(
      appBar: AppBar(title: const Text('Navigation')),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: googleLocation,
              zoom: 15.0,
            ),
            markers: {
              Marker(
                markerId: const MarkerId('destination'),
                position: googleLocation,
              ),
            },
            myLocationButtonEnabled: true,
            myLocationEnabled: true, // Needs permission handling in real app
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
