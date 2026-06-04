import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pry_consumo_api/domain/usescase/get_characters_usecase.dart';
import 'package:pry_consumo_api/data/Repository/character_repository_imp.dart';
import 'package:pry_consumo_api/data/datasources/rickandmorty_datasource.dart';
import 'package:pry_consumo_api/presentation/viewmodels/character_viewmodels.dart';
import 'package:pry_consumo_api/presentation/routes/app_routes.dart';

void main() {
  //inyeccion de dependencias
  final datasource = RickAndMortyDatasource();
  final repository = CharacterRepositoryImp(datasource);
  final usecase = GetCharactersUseCase(repositoryImp: repository);

  runApp(MyApp(usecase: usecase));
}

class MyApp extends StatelessWidget {
  //inyeccion de dependencia
  final GetCharactersUseCase usecase;
  const MyApp({required this.usecase, super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CharacterViewModels(usecase)),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Rick and Morty App",
        initialRoute: "/",
        routes: AppRoutes.routes,
        theme: ThemeData(
          colorSchemeSeed: const Color.fromARGB(255, 87, 141, 173),
        ),
      ),
    );
  }
}
