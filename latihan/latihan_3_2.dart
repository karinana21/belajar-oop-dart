// 1. Singleton Factory
class AppConfig {
  static final AppConfig _instance = AppConfig._internal();

  AppConfig._internal() {
    print("Config diinisialisasi.");
  }

  factory AppConfig() => _instance;
}

// 2. Model dengan Factory fromJson
class ArticleModel {
  final String title;
  final String content;

  ArticleModel({
    required this.title,
    required this.content,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      title: json['title'],
      content: json['content'],
    );
  }
}

void main() {
  // 🔹 Uji Singleton
  var config1 = AppConfig();
  var config2 = AppConfig();

  print("Apakah config 1 dan 2 identik? ${identical(config1, config2)}");

  // 🔹 Uji Factory fromJson
  Map<String, dynamic> responseAPI = {
    "title": "Belajar Dart 3",
    "content": "Materi terbaru Dart versi 3"
  };

  var article = ArticleModel.fromJson(responseAPI);
  print("Judul Artikel: ${article.title}");
}