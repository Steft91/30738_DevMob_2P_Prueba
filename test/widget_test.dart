import 'package:flutter_test/flutter_test.dart';
import 'package:pry_consumo_api/data/Repository/character_repository_imp.dart';
import 'package:pry_consumo_api/data/datasources/rickandmorty_datasource.dart';
import 'package:pry_consumo_api/data/models/character_model.dart';
import 'package:pry_consumo_api/domain/usescase/get_characters_usecase.dart';
import 'package:pry_consumo_api/main.dart';

class FakeRickAndMortyDatasource extends RickAndMortyDatasource {
  @override
  Future<List<CharacterModel>> fetchCharacters(int limit, int offset) async {
    return [
      CharacterModel(
        id: 1,
        name: 'Rick Sanchez',
        imageUrl: 'https://rickandmortyapi.com/api/character/avatar/1.jpeg',
        status: 'Alive',
        species: 'Human',
        locationName: 'Citadel of Ricks',
        firstSeen: 'Pilot',
      ),
    ];
  }
}

void main() {
  testWidgets('Rick and Morty app smoke test', (WidgetTester tester) async {
    final repository = CharacterRepositoryImp(FakeRickAndMortyDatasource());
    final usecase = GetCharactersUseCase(repositoryImp: repository);

    await tester.pumpWidget(MyApp(usecase: usecase));
    await tester.pump();

    expect(find.text('Rick and Morty'), findsOneWidget);
  });
}
