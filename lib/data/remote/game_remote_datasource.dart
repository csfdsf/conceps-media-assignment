import 'package:dio/dio.dart';

import '../../core/network/api_client..dart';
import '../models/game_model.dart';

class GameRemoteDataSource {

  final Dio dio = ApiClient().dio;

  Future<List<GameModel>> getGames() async {

    final response = await dio.get("users?page=2");

    final List data = response.data['data'];

    return data.map((e) => GameModel.fromJson(e)).toList();
  }
}
