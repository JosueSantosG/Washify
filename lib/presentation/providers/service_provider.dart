import 'package:flutter/foundation.dart';
import 'package:latlong2/latlong.dart';
import '../../core/enums.dart';
import '../../domain/entities/wash_service.dart';
import '../../domain/repositories/service_repository.dart';

class ServiceProvider extends ChangeNotifier {
  final ServiceRepository _serviceRepository;
  List<WashService> _services = [];
  bool _isLoading = false;

  ServiceProvider(this._serviceRepository);

  List<WashService> get services => _services;
  bool get isLoading => _isLoading;

  Future<void> loadServicesForClient(String clientId) async {
    _isLoading = true;
    notifyListeners();
    try {
      _services = await _serviceRepository.getServicesForClient(clientId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadServicesForWasher(String washerId) async {
    _isLoading = true;
    notifyListeners();
    try {
      _services = await _serviceRepository.getServicesForWasher(washerId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> createService({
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
    _isLoading = true;
    notifyListeners();
    try {
      await _serviceRepository.createService(
        clientId: clientId,
        washerId: washerId,
        washerName: washerName,
        clientName: clientName,
        serviceType: serviceType,
        washType: washType,
        scheduledTime: scheduledTime,
        location: location,
        address: address,
      );
      // Refresh list
      await loadServicesForClient(clientId);
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> updateStatus(String serviceId, ServiceStatus status, String currentUserId, UserRole role) async {
    // Optimistic update
    final index = _services.indexWhere((s) => s.id == serviceId);
    if (index != -1) {
      final oldStatus = _services[index].status;
      _services[index] = _services[index].copyWith(status: status);
      notifyListeners();

      try {
        await _serviceRepository.updateServiceStatus(serviceId, status);
      } catch (e) {
        // Revert on error
        _services[index] = _services[index].copyWith(status: oldStatus);
        notifyListeners();
      }
    }
  }
}
