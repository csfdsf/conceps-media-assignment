import '../models/game_model.dart';
import '../remote/game_remote_datasource.dart';

class GameRepository {

  final GameRemoteDataSource remote =
  GameRemoteDataSource();

  Future<List<GameModel>> fetchGames() {
    return remote.getGames();
  }
}
