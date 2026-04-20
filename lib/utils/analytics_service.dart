class AnalyticsService {
  static final AnalyticsService _instance = AnalyticsService._internal();
  factory AnalyticsService() => _instance;
  
  AnalyticsService._internal() {
    _seedDummyDataIfNeeded();
  }

  // Pure Dart In-Memory State Mapping (Zero CocoaPod Native iOS dependencies required!)
  int _totalViews = 0;
  int _totalShares = 0;
  int _qrScans = 0;
  String? _lastSharedDate;

  // Track the trailing 7 days
  final List<int> _weeklyViews = [0, 0, 0, 0, 0, 0, 0];
  bool _hasSeeded = false;

  void _seedDummyDataIfNeeded() {
    if (!_hasSeeded) {
      // Seed trailing 5 days (index 5 to 1) backwards to make chart look active
      for (int i = 1; i <= 5; i++) {
        _weeklyViews[6 - i] = 5 + i * 2;
      }
      _totalViews = 45; 
      _hasSeeded = true;
    }
  }

  Future<void> incrementView() async {
    _totalViews++;
    // We increment the very last index (today) in our rolling 7-day array
    _weeklyViews[6]++;
  }

  Future<void> incrementShare() async {
    _totalShares++;
    _lastSharedDate = DateTime.now().toIso8601String();
  }

  Future<void> incrementScan() async {
    _qrScans++;
  }

  Future<Map<String, dynamic>> fetchDashboardData() async {
    // Artificial slight delay to mimic async database reading for aesthetic loading spinner UI
    await Future.delayed(const Duration(milliseconds: 300));
    return {
      'views': _totalViews,
      'shares': _totalShares,
      'scans': _qrScans,
      'lastShared': _lastSharedDate,
    };
  }

  Future<List<int>> fetchWeeklyViews() async {
    return List<int>.from(_weeklyViews);
  }
}
