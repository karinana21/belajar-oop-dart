class ProductCard {
  final String productName;
  final double price;

  // Const constructor dengan required
  const ProductCard({
    required this.productName,
    required this.price,
  });

  void build() {
    print("Membangun Card: $productName (Rp $price)");
  }
}

void main() {
  // Membuat 2 objek yang sama persis menggunakan const
  const card1 =
      ProductCard(productName: "Mouse Wireless", price: 150000.0);

  const card2 =
      ProductCard(productName: "Mouse Wireless", price: 150000.0);

  card1.build();

  // Membuktikan efisiensi memori
  print("Card 1 dan Card 2 di memori yang sama? ${identical(card1, card2)}");
}