import 'package:connectivity_plus/connectivity_plus.dart';

/// Network connectivity checking service
class ConnectivityService {
  late final Connectivity _connectivity;
  bool _isHasInternet = false;
  bool _isChecking = false;

  Future<bool> get isHasInternet async {
    if (_isChecking) return _isHasInternet;

    final result = await _connectivity.checkConnectivity();
    _isHasInternet = !result.contains(ConnectivityResult.none);
    _isChecking = false;
    return _isHasInternet;
  }

  Future<bool> checkIsHasInternet() async {
    _isChecking = true;
    _isHasInternet = await isHasInternet;
    _isChecking = false;
    return _isHasInternet;
  }

  /// Check and return current connectivity status
  Future<void> checkConnectivity() async {
    final result = await _connectivity.checkConnectivity();
    _isHasInternet = !result.contains(ConnectivityResult.none);
  }
}
