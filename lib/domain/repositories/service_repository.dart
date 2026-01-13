import '../entities/wash_service.dart';
import '../../core/enums.dart';
import 'package:latlong2/latlong.dart';

abstract class ServiceRepository {
  Future<List<WashService>> getServicesForClient(String clientId);
  Future<List<WashService>> getServicesForWasher(String washerId);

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
  });

  Future<void> updateServiceStatus(String serviceId, ServiceStatus newStatus);
}
