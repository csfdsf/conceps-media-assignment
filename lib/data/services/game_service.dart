import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/game_model.dart';

class GameService {

  Future<List<GameModel>> fetchGames() async {

    final response = await http.get(
      Uri.parse('https://www.freetogame.com/api/games'),
    );

    if (response.statusCode == 200) {

      List list = json.decode(response.body);

      return list
          .map((e) => GameModel.fromJson(e))
          .toList();

    } else {
      throw Exception('API Error');
    }
  }
}
