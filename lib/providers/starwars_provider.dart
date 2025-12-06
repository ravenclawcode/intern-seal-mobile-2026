import 'package:flutter/material.dart';
import '../models/star_wars.dart';
import '../services/starwars_service.dart';

class StarWarsProvider extends ChangeNotifier {
  final StarWarsService _service = StarWarsService();

  List<StarWars> _characters = [];
  bool _isLoading = false;

  List<StarWars> get characters => _characters;
  bool get isLoading => _isLoading;

  Future<void> fetchCharacters() async {
    _isLoading = true;
    notifyListeners();

    try {
      _characters = await _service.fetchCharacters();
    } catch (e) {
      _characters = [];
    }

    _isLoading = false;
    notifyListeners();
  }
}
