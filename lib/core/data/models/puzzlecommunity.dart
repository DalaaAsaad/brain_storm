class PuzzleCommunity {
  final int id;
  final String title;
  final String question;
  final bool isOptions;
  final int level;
  final int votesUp;
  final int votesDown;
  final int userId;
  final int categoryId;
  final String category;
  final String username;
  final int communityId;
  final String imageUrl;

  PuzzleCommunity({
    required this.id,
    required this.title,
    required this.question,
    required this.isOptions,
    required this.level,
    required this.votesUp,
    required this.votesDown,
    required this.userId,
    required this.categoryId,
    required this.category,
    required this.username,
    required this.communityId,
    required this.imageUrl,
  });

  factory PuzzleCommunity.fromJson(Map<String, dynamic> json) {
    return PuzzleCommunity(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      question: json['question'] ?? '',
      isOptions: json['isOptions'] ?? false,
      level: json['level'] ?? 0,
      votesUp: json['votes_up'] ?? 0,
      votesDown: json['votes_down'] ?? 0,
      userId: json['user_id'] ?? 0,
      categoryId: json['category_id'] ?? 0,
      category: json['category'] ?? '',
      username: json['username'] ?? '',
      communityId: json['community_id'] ?? 0,
      imageUrl: json['image_url'] ?? '',
    );
  }
}
