class LoginResponse {
  final String token;
  final String username;
  final String email;

  LoginResponse({
    required this.token,
    required this.username,
    required this.email,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      // newer DummyJSON versions use accessToken, older ones use token
      token: (json['accessToken'] ?? json['token']) as String,
      username: json['username'] as String,
      email: json['email'] as String,
    );
  }
}
