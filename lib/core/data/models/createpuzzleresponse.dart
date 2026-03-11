class CreatePuzzleRespnse {
  final String message;
  final CreatePuzzle createPuzzle;
  final List<Solution> solutions;

  CreatePuzzleRespnse({
    required this.message,
    required this.createPuzzle,
    required this.solutions,
  });

  factory CreatePuzzleRespnse.fromJson(Map<String, dynamic> json) {
    return CreatePuzzleRespnse(
      message: json['message'],
      createPuzzle: CreatePuzzle.fromJson(json['puzzle']),
      solutions:
          (json['solutions'] as List).map((e) => Solution.fromJson(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'message': message,
        'puzzle': createPuzzle.toJson(),
        'solutions': solutions.map((e) => e.toJson()).toList(),
      };
}

class CreatePuzzle {
  final int id;
  final String title;
  final String question;
  final bool isOptions;
  final int level;
  final int? votesUp;
  final int? votesDown;
  final int userId;
  final int categoryId;
  final String category;
  final String username;
  final int? communityId;
  final String imageUrl;

  CreatePuzzle({
    required this.id,
    required this.title,
    required this.question,
    required this.isOptions,
    required this.level,
    this.votesUp,
    this.votesDown,
    required this.userId,
    required this.categoryId,
    required this.category,
    required this.username,
    this.communityId,
    required this.imageUrl,
  });

  factory CreatePuzzle.fromJson(Map<String, dynamic> json) {
    return CreatePuzzle(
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

  Map<String, dynamic> toJson() => {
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

class Solution {
  final int id;
  final int puzzleId;
  final String value;

  Solution({
    required this.id,
    required this.puzzleId,
    required this.value,
  });

  factory Solution.fromJson(Map<String, dynamic> json) {
    return Solution(
      id: json['id'],
      puzzleId: json['puzzle_id'],
      value: json['value'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'puzzle_id': puzzleId,
        'value': value,
      };
}
