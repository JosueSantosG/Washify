import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../domain/entities/washer_profile.dart';
import 'create_service_screen.dart';

class WasherDetailScreen extends StatelessWidget {
  final WasherProfile washer;

  const WasherDetailScreen({super.key, required this.washer});

  @override
  Widget build(BuildContext context) {
    // Convert latlong2 (Domain) to GoogleMaps LatLng (UI)
    final googleLocation = LatLng(washer.location.latitude, washer.location.longitude);

    return Scaffold(
      appBar: AppBar(title: Text(washer.name)),
      body: Column(
        children: [
          SizedBox(
            height: 300,
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: googleLocation,
                zoom: 15.0,
              ),
              zoomGesturesEnabled: false,
              scrollGesturesEnabled: false,
              tiltGesturesEnabled: false,
              rotateGesturesEnabled: false,
              zoomControlsEnabled: false,
              myLocationButtonEnabled: false,
              markers: {
                Marker(
                  markerId: const MarkerId('washer_loc'),
                  position: googleLocation,
                ),
              },
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(washer.name, style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 8),
                  Text('Rating: ${washer.rating} ⭐', style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: 16),
                  const Text('Services Offered:', style: TextStyle(fontWeight: FontWeight.bold)),
                  if (washer.doesLocal) const Chip(label: Text('Local (At Shop)')),
                  if (washer.doesDomicilio) const Chip(label: Text('Domicilio (At your place)')),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CreateServiceScreen(washer: washer),
                          ),
                        );
                      },
                      child: const Text('Book Service'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
