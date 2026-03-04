// Mixin untuk validasi Form
mixin FormValidator {
  bool isEmailValid(String email) => email.contains("@");
  bool isPasswordStrong(String pass) => pass.length >= 8;
}

// Controller menggabungkan logika dan meminjam fitur dari Mixin
class LoginController with FormValidator {
  void submitLogin(String email, String password) {
  }
}