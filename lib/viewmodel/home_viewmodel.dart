import 'package:flutter/material.dart';
import '../data/models/game_model.dart';
import '../data/services/game_service.dart';

class HomeViewModel extends ChangeNotifier {
  final GameService _service = GameService();

  List<Game> games = [];
  bool isLoading = false;
  String? error;

  Future<void> loadGames() async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      games = await _service.fetchGames();
    } catch (e) {
      error = "Failed to load games";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
