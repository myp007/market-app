class ApiEndpoints {
  static const String config = '/api/config';
  // Base URL - Replace with actual server IP for emulator/device
  // Android Emulator: 10.0.2.2
  // iOS Simulator: 127.0.0.1
  static const String baseUrl = 'http://13.215.143.138:8081';

  // Auth
  static const String login = '/api/auth/login';
  static const String register = '/api/auth/register';
  static const String logout = '/api/auth/logout';
  static const String userInfo = '/api/auth/info';

  // Market
  static const String markets = '/api/markets';
  static const String openMarkets = '/api/markets/open';
  
  // Events
  static const String events = '/api/events';
  
  // Categories
  static const String categories = '/api/categories/root';
  static const String hierarchy = '/api/categories/hierarchy';
}
