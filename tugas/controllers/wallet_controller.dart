// 1. Custom Exception
class InsufficientBalanceException implements Exception {
  final String message;
  InsufficientBalanceException(this.message);

  @override
  String toString() => message;
}

// 2. Mixin untuk keamanan transaksi
mixin SecurityMixin {
  void authenticateAndTransfer(int amount, int currentBalance) {
    print("Autentikasi pengguna berhasil...");

    if (currentBalance < amount) {
      throw InsufficientBalanceException(
          "Saldo tidak mencukupi untuk transfer Rp $amount");
    }

    print("Transfer sebesar Rp $amount berhasil diproses.");
  }
}

// 3. Controller Wallet
class WalletController with SecurityMixin {
  int _balance = 0; // Encapsulation (private)

  int get balance => _balance;

  void topUp(int amount) {
    _balance += amount;
    print("Top Up berhasil. Saldo sekarang: Rp $_balance");
  }
}