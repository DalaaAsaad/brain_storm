class PuzzleResponse {
  List<AllPuzzle> data;

  PuzzleResponse({required this.data});

  factory PuzzleResponse.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List;
    List<AllPuzzle> puzzlesList =
        list.map((i) => AllPuzzle.fromJson(i)).toList();
    return PuzzleResponse(data: puzzlesList);
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.map((p) => p.toJson()).toList(),
    };
  }
}

class AllPuzzle {
  int id;
  String title;
  String question;
  bool isOptions;
  int level;
  int votesUp;
  int votesDown;
  int userId;
  int categoryId;
  String category;
  String username;
  dynamic communityId;
  String imageUrl;

  AllPuzzle({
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
    this.communityId,
    required this.imageUrl,
  });

  factory AllPuzzle.fromJson(Map<String, dynamic> json) {
    return AllPuzzle(
      id: json['id'],
      title: json['title'],
      question: json['question'],
      isOptions: json['isOptions'],
      level: json['level'],
      votesUp: json['votes_up'],
      votesDown: json['votes_down'],
      userId: json['user_id'],
      categoryId: json['category_id'],
      category: json['category'],
      username: json['username'],
      communityId: json['community_id'],
      imageUrl: json['image_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'question': question,
      'isOptions': isOptions,
      'level': level,
      'votes_up': votesUp,
      'votes_down': votesDown,
      'user_id': userId,
      'category_id': categoryId,
      'category': category,
      'username': username,
      'community_id': communityId,
      'image_url': imageUrl,
    };
  }
}
