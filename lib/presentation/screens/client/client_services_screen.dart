import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/enums.dart';
import '../../providers/auth_provider.dart';
import '../../providers/service_provider.dart';

class ClientServicesScreen extends StatefulWidget {
  const ClientServicesScreen({super.key});

  @override
  State<ClientServicesScreen> createState() => _ClientServicesScreenState();
}

class _ClientServicesScreenState extends State<ClientServicesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _refresh();
    });
  }

  Future<void> _refresh() async {
    final user = context.read<AuthProvider>().user;
    if (user != null) {
      await context.read<ServiceProvider>().loadServicesForClient(user.id);
    }
  }

  void _showRatingDialog(String serviceId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rate Service'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('How was your experience?'),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.star, color: Colors.amber),
                Icon(Icons.star, color: Colors.amber),
                Icon(Icons.star, color: Colors.amber),
                Icon(Icons.star, color: Colors.amber),
                Icon(Icons.star_border),
              ],
            )
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Services')),
      body: Consumer<ServiceProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading && provider.services.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.services.isEmpty) {
            return const Center(child: Text('No active services.'));
          }
          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.builder(
              itemCount: provider.services.length,
              itemBuilder: (context, index) {
                final service = provider.services[index];
                final isFinished = service.status == ServiceStatus.finalized;

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(service.washerName),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Status: ${service.status.name.toUpperCase()}',
                             style: TextStyle(
                               fontWeight: FontWeight.bold,
                               color: isFinished ? Colors.green : Colors.blue
                             )),
                        Text('${service.washType.name} - ${service.serviceType.name}'),
                        Text(service.scheduledTime.toString()),
                      ],
                    ),
                    trailing: isFinished
                      ? IconButton(
                          icon: const Icon(Icons.star),
                          onPressed: () => _showRatingDialog(service.id),
                        )
                      : const Icon(Icons.refresh), // Visual indicator that status might update
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
