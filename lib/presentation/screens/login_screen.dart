import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/enums.dart';
import '../providers/auth_provider.dart';
import 'client/client_home_screen.dart';
import 'washer/washer_home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _login() async {
    final success = await context.read<AuthProvider>().login(
          _emailController.text,
          _passwordController.text,
        );

    if (success && mounted) {
      final user = context.read<AuthProvider>().user;
      if (user?.role == UserRole.client) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const ClientHomeScreen()),
        );
      } else if (user?.role == UserRole.washer) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const WasherHomeScreen()),
        );
      }
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login failed. Check credentials.')),
      );
    }
  }

  void _fillClient() {
    _emailController.text = 'cliente@test.com';
    _passwordController.text = 'password';
  }

  void _fillWasher() {
    _emailController.text = 'lavador@test.com';
    _passwordController.text = 'password';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.local_car_wash, size: 80, color: Colors.blue),
              const SizedBox(height: 24),
              const Text('WashApp MVP', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 48),
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _passwordController,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
              const SizedBox(height: 24),
              if (context.watch<AuthProvider>().isLoading)
                const CircularProgressIndicator()
              else
                ElevatedButton(
                  onPressed: _login,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  child: const Text('Login'),
                ),
              const SizedBox(height: 24),
              const Text('Demo Credentials:', style: TextStyle(color: Colors.grey)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(onPressed: _fillClient, child: const Text('Fill Client')),
                  TextButton(onPressed: _fillWasher, child: const Text('Fill Washer')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
