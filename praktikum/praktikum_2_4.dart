// 1. Abstract Class (Diturunkan dengan 'extends)
// Bisa berisi method yang memiliki body dan method abstract (tanpa body).
abstract class BaseService {
  // method biasa (bisa kangsung dipanggil oleh child)
  void logActivity(String message) {
    print("[LOG SERVICE]: $message");
  }

  // abstract method (wajid di-override)
  void fetchApiData();
}

// 2. Interface (Diimplementasikan dengaan 'implements)
// memaksa class ini HANYA sebagai kontrak, tidak boleh ada fungsi bawaan didalamya.
abstract interface class Syncable {
  void syncToLocal();
}

// 3. Implememtasi Keduanya
// Mengambil sifat dasar dari BaseService dan mematuhi kontrak dari Syncable
class UserDataService extends BaseService implements Syncable {
  @override
  void fetchApiData() {
    logActivity("Menghubungi endpoint /users...");
    print("Data penggunaa berhasil diunduh.");
  }

  @override
  void syncToLocal() {
    print("Menyimpan data pengguna ke databse SQLite lokal...");
  }
}

void main() {
  var userService = UserDataService();
  userService.fetchApiData(); // memanggil logika dari Abstract Class
  userService.syncToLocal(); // memanggil logika daari Interface
}