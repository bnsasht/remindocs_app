class LoginModel {
  final String email;
  final String password;

  LoginModel({
    required this.email,
    required this.password,
  });

  bool authenticate() {
    if (email.contains('@') && email.contains('.') && password.length >= 8) {
      return true;
    }
    return false;
  }
}