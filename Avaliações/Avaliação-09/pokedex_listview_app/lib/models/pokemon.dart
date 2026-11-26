class Pokemon {
  final int id;
  final String name;
  final String imageUrl;

  const Pokemon({
    required this.id,
    required this.name,
    required this.imageUrl,
  });

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    final url = json['url'] as String? ?? '';
    final segments = url.split('/').where((s) => s.isNotEmpty).toList();
    final id = int.tryParse(segments.last) ?? 0;

    return Pokemon(
      id: id,
      name: json['name'] as String? ?? '',
      imageUrl:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png',
    );
  }
}