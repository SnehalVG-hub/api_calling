class ProfileModel {
  final String fullName;
  final String email;
  final String username;

  ProfileModel({
    required this.fullName,
    required this.email,
    required this.username,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      fullName: '${json['firstName']} ${json['lastName']}',
      email: json['email'],
      username: json['username'],
    );
  }
}
