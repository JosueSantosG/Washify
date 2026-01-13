import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/datasources/mock_data_source.dart';
import 'data/repositories/mock_auth_repository.dart';
import 'data/repositories/mock_service_repository.dart';
import 'data/repositories/mock_washer_repository.dart';
import 'presentation/providers/auth_provider.dart';
import 'presentation/providers/service_provider.dart';
import 'presentation/providers/washer_list_provider.dart';
import 'presentation/providers/washer_profile_provider.dart';
import 'presentation/screens/login_screen.dart';
import 'presentation/theme.dart';

void main() {
  // Dependency Injection Setup
  final dataSource = MockDataSource();

  final authRepository = MockAuthRepository(dataSource);
  final serviceRepository = MockServiceRepository(dataSource);
  final washerRepository = MockWasherRepository(dataSource);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider(authRepository)),
        ChangeNotifierProvider(create: (_) => ServiceProvider(serviceRepository)),
        ChangeNotifierProvider(create: (_) => WasherListProvider(washerRepository)),
        ChangeNotifierProvider(create: (_) => WasherProfileProvider(washerRepository)),
      ],
      child: const WashApp(),
    ),
  );
}

class WashApp extends StatelessWidget {
  const WashApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WashApp MVP',
      theme: AppTheme.lightTheme,
      home: const LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
