import 'package:flutter/material.dart';
import '../data/models/game_model.dart';
import '../data/services/game_service.dart';

class HomeViewModel extends ChangeNotifier {
  final GameService _service = GameService();

  List<GameModel> games = [];

  bool isLoading = false;
  String error = "";

  Future<void> fetchGames() async {

    try {

      isLoading = true;
      notifyListeners();

      games = await _service.fetchGames();

    } catch (e) {

      error = e.toString();

    }

    isLoading = false;
    notifyListeners();
  }
}