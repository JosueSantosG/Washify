import 'package:flutter/foundation.dart';
import '../../domain/entities/washer_profile.dart';
import '../../domain/repositories/washer_repository.dart';

class WasherProfileProvider extends ChangeNotifier {
  final WasherRepository _repository;
  WasherProfile? _profile;
  bool _isLoading = false;

  WasherProfileProvider(this._repository);

  WasherProfile? get profile => _profile;
  bool get isLoading => _isLoading;

  Future<void> loadProfile(String id) async {
    _isLoading = true;
    notifyListeners();
    try {
      _profile = await _repository.getWasherById(id);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateProfile(WasherProfile profile) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _repository.updateWasherProfile(profile);
      _profile = profile;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
