/// -------------- App Routes --------------------------
/// Defines navigation routes as static string constants for use in navigation and analytics
library;

class AppRoutes {
  static const String splash = '/';

  static const String language = 'language';

  /// Core Feature Routes
  static const String home = 'home';
  static const String prices = 'prices';
  static const String searchPrices = 'search-prices';
  static const String newsSummary = 'news-summary';
  static const String allNews = 'all-news';
  static const String selectPreferredCrop = 'select-watchlist';
  static const String search = 'search';
  static const String updateWatchlist = 'update-watchlist';

  /// Settings and Support Routes
  static const String profile = 'profile';
  static const String accountSetting = 'setting';
  static const String support = 'support';
  static const String notifications = 'notifications';

  /// Utility and Error Routes
  static const String webView = 'web-view';
  static const String networkError = 'network-error';
  static const String noInternet = 'no-internet';
}
