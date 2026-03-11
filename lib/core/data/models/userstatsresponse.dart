class UserStatsResponse {
  final int numberOfPuzzlesPlayed;
  final int numberOfPuzzlesSolved;
  final int numberOfPuzzlesFailedToSolve;
  final UserInfo moreInfo;

  UserStatsResponse({
    required this.numberOfPuzzlesPlayed,
    required this.numberOfPuzzlesSolved,
    required this.numberOfPuzzlesFailedToSolve,
    required this.moreInfo,
  });

  factory UserStatsResponse.fromJson(Map<String, dynamic> json) {
    return UserStatsResponse(
      numberOfPuzzlesPlayed: json["number of puzzles played"] ?? 0,
      numberOfPuzzlesSolved: json["number of puzzles solved"] ?? 0,
      numberOfPuzzlesFailedToSolve: json["number of puzzles failed to solve"] ?? 0,
      moreInfo: UserInfo.fromJson(json["more info"] ?? {}),
    );
  }
}

class UserInfo {
  final int id;
  final String name;
  final String email;
  final int overallScore;
  final String avatarUrl;

  UserInfo({
    required this.id,
    required this.name,
    required this.email,
    required this.overallScore,
    required this.avatarUrl,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json) {
    return UserInfo(
      id: json["id"] ?? 0,
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      overallScore: json["overall_score"] ?? 0,
      avatarUrl: json["avatar_url"] ?? "",
    );
  }
}
