import 'package:flutter/material.dart';
import 'package:pry_consumo_api/domain/entities/character.dart';
import 'package:pry_consumo_api/domain/usescase/get_characters_usecase.dart';

class CharacterViewModels extends ChangeNotifier {
  final GetCharactersUseCase getCharactersUseCase;

  CharacterViewModels(this.getCharactersUseCase);

  //Listas

  List<Character> characters = [];
  bool loading = false;

  String? errorMessage;

  Future<void> loadCharacters() async {
    loading = true;
    notifyListeners();

    try {
      characters = await getCharactersUseCase();
    } catch (e) {
      errorMessage = "Error al cargar los personajes";
    }
    loading = false;
    notifyListeners();
  }
}
