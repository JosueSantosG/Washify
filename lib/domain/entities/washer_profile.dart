import 'package:equatable/equatable.dart';
import 'package:latlong2/latlong.dart';

class WasherProfile extends Equatable {
  final String id;
  final String name;
  final double rating;
  final LatLng location; // Fixed location for the MVP
  final bool doesDomicilio;
  final bool doesLocal;

  const WasherProfile({
    required this.id,
    required this.name,
    required this.rating,
    required this.location,
    required this.doesDomicilio,
    required this.doesLocal,
  });

  @override
  List<Object?> get props => [id, name, rating, location, doesDomicilio, doesLocal];
}
