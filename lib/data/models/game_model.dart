class GameModel {

  final int id;
  final String title;
  final String thumbnail;
  final String description;
  final String genre;
  final String platform;

  GameModel({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.description,
    required this.genre,
    required this.platform,
  });

  factory GameModel.fromJson(Map<String, dynamic> json) {
    return GameModel(
      id: json['id'],
      title: json['title'],
      thumbnail: json['thumbnail'],
      description: json['short_description'],
      genre: json['genre'],
      platform: json['platform'],
    );
  }
}
