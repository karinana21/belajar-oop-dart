// 1. Abstract Class
abstract class BaseWidget {
  void showTooltip() {
    print("Menampilkan tooltip...");
  }

  void build();
}

// 2. Abstract Interface Class
abstract interface class Clickable {
  void onClick();
}

// 3. Class turunan
class CustomButton extends BaseWidget implements Clickable {

  @override
  void build() {
    print("Merender CustomButton ke layar...");
  }

  @override
  void onClick() {
    print("Klik terdeteksi! Mengeksekusi aksi...");
  }
}

void main() {
  var button = CustomButton();

  button.showTooltip();
  button.build();
  button.onClick();
}