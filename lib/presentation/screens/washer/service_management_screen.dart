import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/enums.dart';
import '../../domain/entities/wash_service.dart';
import '../../providers/auth_provider.dart';
import '../../providers/service_provider.dart';
import 'washer_map_screen.dart';

class ServiceManagementScreen extends StatelessWidget {
  final String serviceId;

  const ServiceManagementScreen({super.key, required this.serviceId});

  void _updateStatus(BuildContext context, ServiceStatus status, String serviceId) {
    final user = context.read<AuthProvider>().user;
    if (user != null) {
      context.read<ServiceProvider>().updateStatus(serviceId, status, user.id, user.role);
      // We do NOT pop here anymore, so the user can see the status change reflected immediately.
      // Except for reject/cancel which might remove it from the list or move it to history.
      if (status == ServiceStatus.cancelled) {
         Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Service')),
      body: Consumer<ServiceProvider>(
        builder: (context, provider, child) {
          WashService service;
          try {
            service = provider.services.firstWhere((s) => s.id == serviceId);
          } catch (_) {
             return const Center(child: Text("Service not found or removed"));
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Client: ${service.clientName}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Text('Service: ${service.serviceType.name}'),
                Text('Type: ${service.washType.name}'),
                if (service.addressText != null)
                  Text('Address: ${service.addressText}'),
                const SizedBox(height: 20),
                Text('Status: ${service.status.name.toUpperCase()}',
                     style: const TextStyle(fontSize: 18, color: Colors.blue)),

                const Spacer(),

                if (service.status == ServiceStatus.requested) ...[
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _updateStatus(context, ServiceStatus.accepted, service.id),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                      child: const Text('Accept Request', style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _updateStatus(context, ServiceStatus.cancelled, service.id),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                      child: const Text('Reject Request', style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ] else if (service.status == ServiceStatus.accepted) ...[
                  if (service.serviceType == ServiceType.domicilio)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.map),
                        label: const Text('Navigate to Client'),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => WasherMapScreen(service: service),
                            ),
                          );
                        },
                      ),
                    )
                  else
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => _updateStatus(context, ServiceStatus.en_servicio, service.id),
                        child: const Text('Start Washing'),
                      ),
                    ),
                ] else if (service.status == ServiceStatus.en_camino) ...[
                   SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => _updateStatus(context, ServiceStatus.en_servicio, service.id),
                        child: const Text('Arrived & Start Washing'),
                      ),
                    ),
                ] else if (service.status == ServiceStatus.en_servicio) ...[
                   SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => _updateStatus(context, ServiceStatus.finalized, service.id),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                        child: const Text('Finish Service', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                ] else if (service.status == ServiceStatus.finalized) ...[
                  const Center(child: Text('Service Completed', style: TextStyle(color: Colors.green, fontSize: 18))),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
