import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/game_model.dart';

class GameService {
  Future<List<Game>> fetchGames() async {
    final response = await http.get(
      Uri.parse('https://dummyjson.com/products'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List list = data['products'];

      return list.map((e) => Game.fromJson(e)).toList();
    } else {
      throw Exception('API Error');
    }
  }
}
