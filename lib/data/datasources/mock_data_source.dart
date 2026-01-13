import 'package:latlong2/latlong.dart';
import '../../core/enums.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/washer_profile.dart';
import '../../domain/entities/wash_service.dart';
import 'package:uuid/uuid.dart';

class MockDataSource {
  static final MockDataSource _instance = MockDataSource._internal();

  factory MockDataSource() {
    return _instance;
  }

  MockDataSource._internal();

  // Simulated Latency
  final Duration latency = const Duration(seconds: 1);

  // Mock Data
  final List<User> users = [
    const User(
        id: 'user1',
        name: 'Carlos Cliente',
        email: 'cliente@test.com',
        role: UserRole.client),
    const User(
        id: 'washer1',
        name: 'Luis Lavador',
        email: 'lavador@test.com',
        role: UserRole.washer),
     const User(
        id: 'washer2',
        name: 'Ana Lavadora',
        email: 'ana@test.com',
        role: UserRole.washer),
  ];

  final List<WasherProfile> washers = [
    const WasherProfile(
      id: 'washer1',
      name: 'Luis Lavador',
      rating: 4.8,
      location: LatLng(19.432608, -99.133209), // CDMX Center
      doesDomicilio: true,
      doesLocal: true,
    ),
    const WasherProfile(
      id: 'washer2',
      name: 'Ana Lavadora',
      rating: 4.5,
      location: LatLng(19.427000, -99.167000), // CDMX Zona Rosa
      doesDomicilio: false,
      doesLocal: true,
    ),
  ];

  final List<WashService> services = [];

  // Methods
  Future<User?> login(String email, String password) async {
    await Future.delayed(latency);
    try {
      // Simple mock login logic
      return users.firstWhere((u) => u.email == email);
    } catch (e) {
      return null;
    }
  }

  Future<List<WasherProfile>> getWashers() async {
    await Future.delayed(latency);
    return washers;
  }

  Future<List<WashService>> getServicesForClient(String clientId) async {
    await Future.delayed(latency);
    return services.where((s) => s.clientId == clientId).toList();
  }

  Future<List<WashService>> getServicesForWasher(String washerId) async {
    await Future.delayed(latency);
    return services.where((s) => s.washerId == washerId).toList();
  }

  Future<WashService> createService(WashService service) async {
    await Future.delayed(latency);
    services.add(service);
    return service;
  }

  Future<void> updateServiceStatus(String serviceId, ServiceStatus status) async {
    await Future.delayed(latency);
    final index = services.indexWhere((s) => s.id == serviceId);
    if (index != -1) {
      services[index] = services[index].copyWith(status: status);
    }
  }

  Future<void> updateWasher(WasherProfile profile) async {
    await Future.delayed(latency);
    final index = washers.indexWhere((w) => w.id == profile.id);
    if (index != -1) {
      washers[index] = profile;
    }
  }
}
