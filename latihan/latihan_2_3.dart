// Parent Class
class PaymentMethod {
  void processPayment() {
    print("Memproses pembayaran...");
  }
}

// Child Class 1
class EWallet extends PaymentMethod {
  @override
  void processPayment() {
    print("Memproses pembayaran menggunakan E-Wallet (QRIS)...");
  }
}

// Child Class 2
class BankTransfer extends PaymentMethod {
  @override
  void processPayment() {
    print("Memproses pembayaran menggunakan Virtual Account Bank...");
  }
}

void main() {
  // Polimorfisme
  PaymentMethod payment1 = EWallet();
  PaymentMethod payment2 = BankTransfer();

  payment1.processPayment();
  payment2.processPayment();
}