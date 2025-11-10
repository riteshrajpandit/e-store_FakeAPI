/// Application-wide constants
class AppConstants {
  // App Info
  static const String appName = 'eStore';
  static const String appVersion = '1.0.0';

  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Pagination
  static const int itemsPerPage = 20;

  // Cache
  static const Duration cacheValidDuration = Duration(hours: 1);
}
