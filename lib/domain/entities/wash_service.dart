import 'package:equatable/equatable.dart';
import 'package:latlong2/latlong.dart';
import '../../core/enums.dart';

class WashService extends Equatable {
  final String id;
  final String clientId;
  final String washerId;
  final String washerName; // Denormalized for simpler UI
  final String clientName; // Denormalized for simpler UI
  final ServiceType serviceType;
  final WashType washType;
  final ServiceStatus status;
  final DateTime scheduledTime;
  final LatLng? addressLocation; // Only for domicilio
  final String? addressText;

  const WashService({
    required this.id,
    required this.clientId,
    required this.washerId,
    required this.washerName,
    required this.clientName,
    required this.serviceType,
    required this.washType,
    required this.status,
    required this.scheduledTime,
    this.addressLocation,
    this.addressText,
  });

  WashService copyWith({
    ServiceStatus? status,
  }) {
    return WashService(
      id: id,
      clientId: clientId,
      washerId: washerId,
      washerName: washerName,
      clientName: clientName,
      serviceType: serviceType,
      washType: washType,
      status: status ?? this.status,
      scheduledTime: scheduledTime,
      addressLocation: addressLocation,
      addressText: addressText,
    );
  }

  @override
  List<Object?> get props => [
        id,
        clientId,
        washerId,
        washerName,
        clientName,
        serviceType,
        washType,
        status,
        scheduledTime,
        addressLocation,
        addressText
      ];
}
