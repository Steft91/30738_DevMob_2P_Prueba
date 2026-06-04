//define q accion va a realizar la app

//import 'package:flutter/material.dart';
import 'package:pry_consumo_api/domain/entities/character.dart';
import 'package:pry_consumo_api/data/Repository/character_repository_imp.dart';

class GetCharactersUseCase {
  //inyeccion de dependencia/instanciacion
  final CharacterRepositoryImp repositoryImp;

  GetCharactersUseCase({required this.repositoryImp});

  //Future

  Future<List<Character>> call() {
    return repositoryImp.getCharacters(30, 0);
  }
}
