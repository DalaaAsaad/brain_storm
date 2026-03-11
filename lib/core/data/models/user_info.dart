class UserResponse {
  final String message;
  final User user;

  UserResponse({
    required this.message,
    required this.user,
  });

  factory UserResponse.fromJson(Map<String, dynamic> json) {
    return UserResponse(
      message: json['message'] ?? '',
      user: User.fromJson(json['user'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'user': user.toJson(),
    };
  }
}

class User {
  final int id;
  final String name;
  final String email;
  final double? overallScore;
  final String avatarUrl;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.overallScore,
    required this.avatarUrl,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      overallScore: (json['overall_score'] != null)
          ? (json['overall_score'] as num).toDouble()
          : null,
      avatarUrl: json['avatar_url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'overall_score': overallScore,
      'avatar_url': avatarUrl,
    };
  }
}