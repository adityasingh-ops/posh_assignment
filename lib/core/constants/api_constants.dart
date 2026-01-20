/// API-related constants
class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // Endpoints
  static const String searchByName = '/search.php';
  static const String filterByArea = '/filter.php';
  static const String filterByCategory = '/filter.php';
  static const String lookupById = '/lookup.php';
  static const String listCategories = '/categories.php';
  static const String listAreas = '/list.php';

  // Query Parameters
  static const String queryName = 's';
  static const String queryArea = 'a';
  static const String queryCategory = 'c';
  static const String queryId = 'i';
  static const String queryAreaList = 'a';

  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
