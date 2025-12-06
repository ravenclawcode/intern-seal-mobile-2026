class StarWars {
  final String name;
  final String height;

  StarWars({
    required this.name,
    required this.height,
  });

  factory StarWars.fromJson(Map<String, dynamic> json) {
    return StarWars(
      name: json['name'],
      height: json['height'],
    );
  }
}
