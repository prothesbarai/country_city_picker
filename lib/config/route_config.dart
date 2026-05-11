class RouteConfig {
  //https://countriesnow.space/api/v0.1/countries
  static const String groupBy = "/api/";
  static const String apiVersion = "v0.1";
  static String baseUrl = "https://countriesnow.space";
  static String  baseUrlGroupByWithVersion = "$baseUrl$groupBy$apiVersion";
  static String get countryCityFindAPI => "$baseUrlGroupByWithVersion/countries";
}