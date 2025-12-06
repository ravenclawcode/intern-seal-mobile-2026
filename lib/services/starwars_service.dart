import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/star_wars.dart';

class StarWarsService {
  Future<List<StarWars>> fetchCharacters() async {
    final url = Uri.parse('https://swapi.dev/api/people/');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List results = data['results'];

      return results.map((e) => StarWars.fromJson(e)).toList();
    } else {
      throw Exception('Gagal mengambil data');
    }
  }
}
