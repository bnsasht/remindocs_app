class SignupModel {
  final String name;
  final String email;
  final String password;

  SignupModel({
    required this.name,
    required this.email,
    required this.password,
  });

  bool register() {
    if (name.isNotEmpty &&
        email.contains('@') &&
        email.contains('.') &&
        password.length >= 8) {
      return true;
    }
    return false;
  }
}