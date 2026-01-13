import '../../domain/entities/washer_profile.dart';
import '../../domain/repositories/washer_repository.dart';
import '../datasources/mock_data_source.dart';

class MockWasherRepository implements WasherRepository {
  final MockDataSource _dataSource;

  MockWasherRepository(this._dataSource);

  @override
  Future<List<WasherProfile>> getAvailableWashers() async {
    return await _dataSource.getWashers();
  }

  @override
  Future<WasherProfile?> getWasherById(String id) async {
    final washers = await _dataSource.getWashers();
    try {
      return washers.firstWhere((w) => w.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> updateWasherProfile(WasherProfile profile) async {
    await _dataSource.updateWasher(profile);
  }
}
