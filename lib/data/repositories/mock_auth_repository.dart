import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/mock_data_source.dart';

class MockAuthRepository implements AuthRepository {
  final MockDataSource _dataSource;
  User? _currentUser;

  MockAuthRepository(this._dataSource);

  @override
  Future<User?> login(String email, String password) async {
    final user = await _dataSource.login(email, password);
    _currentUser = user;
    return user;
  }

  @override
  Future<void> logout() async {
    _currentUser = null;
  }

  @override
  User? getCurrentUser() {
    return _currentUser;
  }
}
