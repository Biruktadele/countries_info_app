class Country {
  final String name;
  final String population;
  final String flagUrl;
  final bool isFavorite;

  Country({
    required this.name,
    required this.population,
    required this.flagUrl,
    this.isFavorite = false,
  });
}
