import '../entities/washer_profile.dart';

abstract class WasherRepository {
  Future<List<WasherProfile>> getAvailableWashers();
  Future<WasherProfile?> getWasherById(String id);
  Future<void> updateWasherProfile(WasherProfile profile);
}
