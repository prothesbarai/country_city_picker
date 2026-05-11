class CountryModel {
  final String iso2;
  final String iso3;
  final String country;
  final List<String> cities;

  CountryModel({
    required this.iso2,
    required this.iso3,
    required this.country,
    required this.cities,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      iso2: json['iso2'],
      iso3: json['iso3'],
      country: json['country'],
      cities: List<String>.from(json['cities']),
    );
  }
}