// Custom Exception untuk validasi
class ValidationException implements Exception {
  final String message;
  ValidationException(this.message);

  @override
  String toString() => message;
}

class ProfileService {
  void saveProfile(String name) {
    if (name.isEmpty) {
      throw ValidationException("Nama tidak boleh kosong");
    }
  }
}

void main() {
  var service = ProfileService();

  try {
    service.saveProfile(""); // Simulasi input kosong
  } on ValidationException catch (e) {
    print("UI: Munculkan pesan error > ${e.message}");
  } finally {
    print("UI: Selesai memproses aksi simpan.");
  }
}