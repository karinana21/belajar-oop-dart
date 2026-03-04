// Parent Class
class BaseDialog {
  void show() {
    print("Menampilkan pop-up dialog di layar...");
  }
}

// Child Class mewarisi BaseDialog
class ErrorDialog extends BaseDialog {
  final String errorMessage;

  // Constructor
  ErrorDialog(this.errorMessage);

  // Method khusus milik child
  void logError() {
    print("Menyimpan log error: $errorMessage");
  }
}

void main() {
  var errorDialog = ErrorDialog("Koneksi terputus!");

  errorDialog.show();      // Method warisan dari Parent
  errorDialog.logError();  // Method milik Child
}