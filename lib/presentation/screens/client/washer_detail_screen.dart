import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../../domain/entities/washer_profile.dart';
import 'create_service_screen.dart';

class WasherDetailScreen extends StatelessWidget {
  final WasherProfile washer;

  const WasherDetailScreen({super.key, required this.washer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(washer.name)),
      body: Column(
        children: [
          SizedBox(
            height: 300,
            child: FlutterMap(
              options: MapOptions(
                initialCenter: washer.location,
                initialZoom: 15.0,
                interactionOptions: const InteractionOptions(
                  flags: InteractiveFlag.none, // Static map
                ),
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.washapp',
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: washer.location,
                      width: 80,
                      height: 80,
                      child: const Icon(Icons.location_on, color: Colors.red, size: 40),
                    ),
                  ],
                ),
              ],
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
