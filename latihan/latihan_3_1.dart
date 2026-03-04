// Mixin untuk format mata uang Rupiah
mixin CurrencyFormatter {
  String formatToIDR(int amount) {
    return "Rp $amount";
  }
}

// Class yang menggunakan mixin
class ProductDetailScreen with CurrencyFormatter {
  final int price;

  ProductDetailScreen(this.price);

  void showPrice() {
    print("Harga Produk: ${formatToIDR(price)}");
  }
}

void main() {
  var product = ProductDetailScreen(25000);
  product.showPrice();
}