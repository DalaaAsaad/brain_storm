

class PuzzleWithSolutions {
  Puzzle puzzle;
  List<Solution> solutions;

  PuzzleWithSolutions({required this.puzzle, required this.solutions});

  factory PuzzleWithSolutions.fromJson(Map<String, dynamic> json) {
    var solutionsList = json['solutions'] as List;
    return PuzzleWithSolutions(
      puzzle: Puzzle.fromJson(json['puzzle']),
      solutions: solutionsList.map((s) => Solution.fromJson(s)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'puzzle': puzzle.toJson(),
      'solutions': solutions.map((s) => s.toJson()).toList(),
    };
  }
}

class Puzzle {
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

  Puzzle({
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

  factory Puzzle.fromJson(Map<String, dynamic> json) {
    return Puzzle(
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

class Solution {
  int id;
  int puzzleId;
  String value;

  Solution({required this.id, required this.puzzleId, required this.value});

  factory Solution.fromJson(Map<String, dynamic> json) {
    return Solution(
      id: json['id'],
      puzzleId: json['puzzle_id'],
      value: json['value'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'puzzle_id': puzzleId,
      'value': value,
    };
  }
}
