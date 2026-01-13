import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/enums.dart';
import '../../../domain/entities/washer_profile.dart';
import '../../providers/auth_provider.dart';
import '../../providers/service_provider.dart';

class CreateServiceScreen extends StatefulWidget {
  final WasherProfile washer;

  const CreateServiceScreen({super.key, required this.washer});

  @override
  State<CreateServiceScreen> createState() => _CreateServiceScreenState();
}

class _CreateServiceScreenState extends State<CreateServiceScreen> {
  final _formKey = GlobalKey<FormState>();
  ServiceType _selectedServiceType = ServiceType.local;
  WashType _selectedWashType = WashType.simple;
  DateTime _selectedDate = DateTime.now().add(const Duration(hours: 1));
  final _addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Default to available service
    if (widget.washer.doesLocal) {
      _selectedServiceType = ServiceType.local;
    } else if (widget.washer.doesDomicilio) {
      _selectedServiceType = ServiceType.domicilio;
    }
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      final user = context.read<AuthProvider>().user;
      if (user == null) return;

      final success = await context.read<ServiceProvider>().createService(
            clientId: user.id,
            washerId: widget.washer.id,
            washerName: widget.washer.name,
            clientName: user.name,
            serviceType: _selectedServiceType,
            washType: _selectedWashType,
            scheduledTime: _selectedDate,
            address: _selectedServiceType == ServiceType.domicilio ? _addressController.text : null,
          );

      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Service Request Sent!')),
        );
        Navigator.popUntil(context, (route) => route.isFirst);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book Service')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Text('Washer: ${widget.washer.name}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),

              const Text('Service Type'),
              DropdownButtonFormField<ServiceType>(
                value: _selectedServiceType,
                items: [
                  if (widget.washer.doesLocal)
                    const DropdownMenuItem(value: ServiceType.local, child: Text('Local (Go to shop)')),
                  if (widget.washer.doesDomicilio)
                    const DropdownMenuItem(value: ServiceType.domicilio, child: Text('Domicilio (Come to me)')),
                ],
                onChanged: (val) {
                  setState(() => _selectedServiceType = val!);
                },
              ),
              const SizedBox(height: 20),

              const Text('Wash Type'),
              DropdownButtonFormField<WashType>(
                value: _selectedWashType,
                items: WashType.values.map((type) {
                  return DropdownMenuItem(value: type, child: Text(type.name.toUpperCase()));
                }).toList(),
                onChanged: (val) {
                  setState(() => _selectedWashType = val!);
                },
              ),
              const SizedBox(height: 20),

              if (_selectedServiceType == ServiceType.domicilio) ...[
                const Text('Address'),
                TextFormField(
                  controller: _addressController,
                  decoration: const InputDecoration(hintText: 'Enter your address'),
                  validator: (value) {
                    if (_selectedServiceType == ServiceType.domicilio && (value == null || value.isEmpty)) {
                      return 'Address is required for Domicilio';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
              ],

              const Text('Date & Time'),
              ListTile(
                title: Text('${_selectedDate.toLocal()}'),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: _selectedDate,
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 30)),
                  );
                  if (date != null && mounted) {
                    final time = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.fromDateTime(_selectedDate),
                    );
                    if (time != null) {
                      setState(() {
                        _selectedDate = DateTime(
                          date.year, date.month, date.day, time.hour, time.minute
                        );
                      });
                    }
                  }
                },
              ),
              const SizedBox(height: 40),

              if (context.watch<ServiceProvider>().isLoading)
                const Center(child: CircularProgressIndicator())
              else
                ElevatedButton(
                  onPressed: _submit,
                  child: const Text('Confirm Booking'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
