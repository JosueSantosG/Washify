import 'package:latlong2/latlong.dart';
import 'package:uuid/uuid.dart';
import '../../core/enums.dart';
import '../../domain/entities/wash_service.dart';
import '../../domain/repositories/service_repository.dart';
import '../datasources/mock_data_source.dart';

class MockServiceRepository implements ServiceRepository {
  final MockDataSource _dataSource;

  MockServiceRepository(this._dataSource);

  @override
  Future<WashService> createService({
    required String clientId,
    required String washerId,
    required String washerName,
    required String clientName,
    required ServiceType serviceType,
    required WashType washType,
    required DateTime scheduledTime,
    LatLng? location,
    String? address,
  }) async {
    final service = WashService(
      id: const Uuid().v4(),
      clientId: clientId,
      washerId: washerId,
      washerName: washerName,
      clientName: clientName,
      serviceType: serviceType,
      washType: washType,
      status: ServiceStatus.requested,
      scheduledTime: scheduledTime,
      addressLocation: location,
      addressText: address,
    );
    return await _dataSource.createService(service);
  }

  @override
  Future<List<WashService>> getServicesForClient(String clientId) async {
    return await _dataSource.getServicesForClient(clientId);
  }

  @override
  Future<List<WashService>> getServicesForWasher(String washerId) async {
    return await _dataSource.getServicesForWasher(washerId);
  }

  @override
  Future<void> updateServiceStatus(String serviceId, ServiceStatus newStatus) async {
    // Basic validation could be here or in domain logic.
    // For MVP, we pass it to data source which simulates backend update.
    // Ideally we fetch the service first to check validity.

    // Simulate fetching for validation
    // In a real app, the backend enforces this. Here we enforce it in Repository/DataSource.

    await _dataSource.updateServiceStatus(serviceId, newStatus);
  }
}
