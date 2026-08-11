import 'dart:async';
import 'package:flutter/foundation.dart';

enum NetworkStatus { online, offline, checking }

class ConnectivityProvider extends ChangeNotifier {
  NetworkStatus _status = NetworkStatus.online;
  bool _isReconnecting = false;
  String _statusMessage = 'Connected to network';
  DateTime _lastChecked = DateTime.now();
  Timer? _autoRetryTimer;
  int _retryCount = 0;
  
  // Allow manual toggle for testing/simulation
  bool _simulatedOffline = false;

  NetworkStatus get status => _status;
  bool get isOnline => _status == NetworkStatus.online && !_simulatedOffline;
  bool get isOffline => !isOnline;
  bool get isReconnecting => _isReconnecting;
  String get statusMessage => _statusMessage;
  DateTime get lastChecked => _lastChecked;
  bool get isSimulatedOffline => _simulatedOffline;

  ConnectivityProvider() {
    _initConnectivity();
  }

  void _initConnectivity() {
    // Initial state setup
    _status = NetworkStatus.online;
    _statusMessage = 'Connected to network';
    _lastChecked = DateTime.now();
  }

  /// Explicitly trigger a network check and reconnection attempt
  Future<bool> checkConnectivity() async {
    if (_isReconnecting) return isOnline;

    _isReconnecting = true;
    _statusMessage = 'Checking connection status...';
    notifyListeners();

    // Simulate network probe
    await Future.delayed(const Duration(milliseconds: 1200));

    _lastChecked = DateTime.now();
    _isReconnecting = false;

    if (_simulatedOffline) {
      _status = NetworkStatus.offline;
      _statusMessage = 'No internet connection detected';
      _scheduleGracefulBackoffRetry();
    } else {
      _status = NetworkStatus.online;
      _statusMessage = 'Connection restored successfully';
      _retryCount = 0;
      _autoRetryTimer?.cancel();
    }

    notifyListeners();
    return isOnline;
  }

  /// Toggle simulated offline state for testing UI & preventing auto-reload loops
  void toggleSimulatedOffline() {
    _simulatedOffline = !_simulatedOffline;
    if (_simulatedOffline) {
      _status = NetworkStatus.offline;
      _statusMessage = 'Offline Mode - Automatic network reloads paused';
      _scheduleGracefulBackoffRetry();
    } else {
      _status = NetworkStatus.online;
      _statusMessage = 'Back Online - Syncing changes...';
      _autoRetryTimer?.cancel();
    }
    notifyListeners();
  }

  /// Graceful exponential backoff timer to avoid continuous aggressive reloads
  void _scheduleGracefulBackoffRetry() {
    _autoRetryTimer?.cancel();
    _retryCount++;
    // Cap backoff delay between 5 seconds and 30 seconds
    final delaySeconds = (_retryCount * 5).clamp(5, 30);
    
    _autoRetryTimer = Timer(Duration(seconds: delaySeconds), () {
      if (isOffline && !_isReconnecting) {
        checkConnectivity();
      }
    });
  }

  /// Force immediate retry without waiting for backoff timer
  Future<void> retryNow() async {
    _autoRetryTimer?.cancel();
    _retryCount = 0;
    await checkConnectivity();
  }

  @override
  void dispose() {
    _autoRetryTimer?.cancel();
    super.dispose();
  }
}
