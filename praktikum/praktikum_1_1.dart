//Simulasi pembuatan custom widget di flutter
class PrimaryButton {
  String? text;
  String? color;

  //Method ini mensimulasikan proses build/render di layar
  void render() {
    print("Merender tombol bertuliaskan '$text' dengan warna $color.");
  }
}

void main() {
  // Menggunakan komponen yang sudah dibuat
  var loginBtn = PrimaryButton();
  loginBtn.text = "Login";
  loginBtn.color = "Biru";
  loginBtn.render();
}