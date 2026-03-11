import 'package:brain_storm/core/data/models/communityresponse.dart';

class SearchResponse {
  final String message;
  final List<Community> communities;
  final List<User> users;

  SearchResponse({
    required this.message,
    required this.communities,
    required this.users,
  });

  factory SearchResponse.fromJson(Map<String, dynamic> json) => SearchResponse(
        message: json["message"] ?? "",
        communities: json["communities"] != null
            ? List<Community>.from(json["communities"].map((x) => Community.fromJson(x)))
            : [],
        users: json["users"] != null
            ? List<User>.from(json["users"].map((x) => User.fromJson(x)))
            : [],
      );
}
class User {
  final int id;
  final String name;
  final String email;
  final int overallScore;
  final String avatarUrl;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.overallScore,
    required this.avatarUrl,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        overallScore: json["overall_score"] ?? 0,
        avatarUrl: json["avatar_url"] ?? "",
      );
}

