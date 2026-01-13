import 'package:flutter/foundation.dart';
import '../../domain/entities/washer_profile.dart';
import '../../domain/repositories/washer_repository.dart';

class WasherListProvider extends ChangeNotifier {
  final WasherRepository _washerRepository;
  List<WasherProfile> _washers = [];
  bool _isLoading = false;

  WasherListProvider(this._washerRepository);

  List<WasherProfile> get washers => _washers;
  bool get isLoading => _isLoading;

  Future<void> loadWashers() async {
    _isLoading = true;
    notifyListeners();

    try {
      _washers = await _washerRepository.getAvailableWashers();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
