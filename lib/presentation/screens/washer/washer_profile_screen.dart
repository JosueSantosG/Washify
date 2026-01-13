import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/washer_profile.dart';
import '../../providers/auth_provider.dart';
import '../../providers/washer_profile_provider.dart';

class WasherProfileScreen extends StatefulWidget {
  const WasherProfileScreen({super.key});

  @override
  State<WasherProfileScreen> createState() => _WasherProfileScreenState();
}

class _WasherProfileScreenState extends State<WasherProfileScreen> {
  final _nameController = TextEditingController();
  bool _doesLocal = false;
  bool _doesDomicilio = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = context.read<AuthProvider>().user;
      if (user != null) {
        context.read<WasherProfileProvider>().loadProfile(user.id).then((_) {
          final profile = context.read<WasherProfileProvider>().profile;
          if (profile != null) {
            _nameController.text = profile.name;
            setState(() {
              _doesLocal = profile.doesLocal;
              _doesDomicilio = profile.doesDomicilio;
            });
          }
        });
      }
    });
  }

  void _save() async {
    final provider = context.read<WasherProfileProvider>();
    final currentProfile = provider.profile;
    if (currentProfile != null) {
      final newProfile = WasherProfile(
        id: currentProfile.id,
        name: _nameController.text,
        rating: currentProfile.rating, // Keep existing rating
        location: currentProfile.location, // Keep existing location
        doesDomicilio: _doesDomicilio,
        doesLocal: _doesLocal,
      );

      await provider.updateProfile(newProfile);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile Updated')),
        );
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: Consumer<WasherProfileProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.profile == null) {
             return const Center(child: Text('Profile not found.'));
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Name'),
                ),
                const SizedBox(height: 20),
                CheckboxListTile(
                  title: const Text('Offers Local Service (At Shop)'),
                  value: _doesLocal,
                  onChanged: (val) => setState(() => _doesLocal = val!),
                ),
                CheckboxListTile(
                  title: const Text('Offers Domicilio Service (Mobile)'),
                  value: _doesDomicilio,
                  onChanged: (val) => setState(() => _doesDomicilio = val!),
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: _save,
                  child: const Text('Save Changes'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
