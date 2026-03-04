class ApiService {
  static final ApiService _instance = ApiService._internal();

  ApiService._internal() {
    print("ApiService instance dibuat (Singleton aktif).");
  }

  factory ApiService() => _instance;
}