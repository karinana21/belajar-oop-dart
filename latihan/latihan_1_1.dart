// Simulasi pembuatan custom widget Text di Flutter
class CustomText {
  String? content;
  double? fontSize;

  // Method ini mensimulasikan proses build/render di layar
  void build() {
    print("Menampilkan teks '$content' dengan ukuran font $fontSize.");
  }
}

void main() {
  // Menggunakan komponen CustomText yang sudah dibuat
  var titleText = CustomText();
  titleText.content = "Halo Flutter";
  titleText.fontSize = 16.5;
  titleText.build();
}