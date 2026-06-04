import 'package:pry_consumo_api/data/datasources/rickandmorty_datasource.dart';
import 'package:pry_consumo_api/domain/entities/character.dart';

class CharacterRepositoryImp {
  final RickAndMortyDatasource datasource;

  CharacterRepositoryImp(this.datasource);

  Future<List<Character>> getCharacters(int limit, int offset) async {
    return await datasource.fetchCharacters(limit, offset);
  }
}
