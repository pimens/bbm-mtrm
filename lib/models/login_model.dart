class LoginModel {
  final String token;
  final String username;
  final String message;

  LoginModel({
    required this.token,
    required this.username,
    required this.message,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      token: json['token'] ?? '',
      username: json['username'] ?? '',
      message: json['message'] ?? '',
    );
  }
}
