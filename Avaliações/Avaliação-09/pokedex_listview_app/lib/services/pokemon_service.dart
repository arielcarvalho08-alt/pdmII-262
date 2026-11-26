import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/pokemon.dart';

class PokemonService {
  static const String _url = 'https://pokeapi.co/api/v2/pokemon?limit=151';

  Future<List<Pokemon>> fetchPokemons() async {
    try {
      final response = await http
          .get(Uri.parse(_url))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final Map<String, dynamic> decoded =
            jsonDecode(response.body) as Map<String, dynamic>;
        final List<dynamic> results = decoded['results'] as List<dynamic>;

        return results
            .map((item) => Pokemon.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Erro do servidor: status ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('Sem conexão com a internet.');
    } on TimeoutException {
      throw Exception('A requisição demorou mais que o esperado.');
    } on FormatException {
      throw Exception('Resposta inválida no formato JSON.');
    }
  }
}