// http
import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:pry_consumo_api/data/models/character_model.dart';

class RickAndMortyDatasource {
  final String baseUrl =
      "https://rickandmortyapi.com/api/character"; //crear un metodo asincronico fetch

  Future<List<CharacterModel>> fetchCharacters(int limit, int offset) async {
    final page = (offset ~/ 20) + 1;
    final url = Uri.parse("$baseUrl?page=$page");
    final resp = await http.get(url);

    //control de errores
    if (resp.statusCode != 200) {
      throw Exception("Error al mostrar personajes");
    }

    //decodificación y mapeo de datos
    //jsonDecode
    //jsonEncode

    final data = jsonDecode(resp.body);
    final List results = data["results"];

    final personajes = await Future.wait(
      results.map((e) async {
        final personaje = Map<String, dynamic>.from(e);
        personaje["first_seen"] = await _fetchFirstEpisodeName(personaje);
        return CharacterModel.fromJson(personaje);
      }),
    );

    return personajes.take(limit).toList();
  }

  Future<String> _fetchFirstEpisodeName(Map<String, dynamic> personaje) async {
    final List episodes = personaje["episode"];

    if (episodes.isEmpty) {
      return "unknown";
    }

    final resp = await http.get(Uri.parse(episodes.first));

    if (resp.statusCode != 200) {
      return "unknown";
    }

    final data = jsonDecode(resp.body);
    return data["name"] ?? "unknown";
  }
}
