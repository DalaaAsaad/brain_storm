class User {
  final int id;
  final String nanoid;
  final String name;
  final int overallScore;
  final int avatarId;
  final String email;
  final String? emailVerifiedAt;
  final int isAdmin;
  final int isActivated;
  final String createdAt;
  final String updatedAt;

  User({
    required this.id,
    required this.nanoid,
    required this.name,
    required this.overallScore,
    required this.avatarId,
    required this.email,
    this.emailVerifiedAt,
    required this.isAdmin,
    required this.isActivated,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["id"] ?? 0,
      nanoid: json["nanoid"] ?? "",
      name: json["name"] ?? "",
      overallScore: json["overall_score"] ?? 0,
      avatarId: json["avatar_id"] ?? 0,
      email: json["email"] ?? "",
      emailVerifiedAt: json["email_verified_at"],
      isAdmin: json["isadmin"] ?? 0,
      isActivated: json["is_activated"] ?? 0,
      createdAt: json["created_at"] ?? "",
      updatedAt: json["updated_at"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "nanoid": nanoid,
      "name": name,
      "overall_score": overallScore,
      "avatar_id": avatarId,
      "email": email,
      "email_verified_at": emailVerifiedAt,
      "isadmin": isAdmin,
      "is_activated": isActivated,
      "created_at": createdAt,
      "updated_at": updatedAt,
    };
  }
}
