class CommunityResponse {
  final List<Community> communities;

  CommunityResponse({required this.communities});

  factory CommunityResponse.fromJson(Map<String, dynamic> json) {
    final list = json['communities'] as List<dynamic>? ?? [];
    return CommunityResponse(
      communities: list.map((e) => Community.fromJson(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'communities': communities.map((e) => e.toJson()).toList(),
    };
  }
}

class Community {
  final int id;
  final String nanoid;
  final String name;
  final int adminId;
  final String adminName;
  final String description;
  final int size;
  final List<Member> members;
  final List<Category> categories;

  Community({
    required this.id,
    required this.nanoid,
    required this.name,
    required this.adminId,
    required this.adminName,
    required this.description,
    required this.size,
    required this.members,
    required this.categories,
  });

  factory Community.fromJson(Map<String, dynamic> json) {
    return Community(
      id: json['id'],
      nanoid: json['nanoid'],
      name: json['name'],
      adminId: json['admin_id'],
      adminName: json['admin_name'],
      description: json['description'],
      size: json['size'],
      members: (json['members'] as List<dynamic>? ?? [])
          .map((e) => Member.fromJson(e))
          .toList(),
      categories: (json['categories'] as List<dynamic>? ?? [])
          .map((e) => Category.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nanoid': nanoid,
      'name': name,
      'admin_id': adminId,
      'admin_name': adminName,
      'description': description,
      'size': size,
      'members': members.map((e) => e.toJson()).toList(),
      'categories': categories.map((e) => e.toJson()).toList(),
    };
  }
}

class Member {
  final int id;
  final String name;
  final String email;
  final int overallScore;
  final String avatarUrl;

  Member({
    required this.id,
    required this.name,
    required this.email,
    required this.overallScore,
    required this.avatarUrl,
  });

  factory Member.fromJson(Map<String, dynamic> json) {
    return Member(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      overallScore: json['overall_score'],
      avatarUrl: json['avatar_url'],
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

class Category {
  final int id;
  final String name;
  final String avatarUrl;

  Category({
    required this.id,
    required this.name,
    required this.avatarUrl,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'],
      avatarUrl: json['avatar_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'avatar_url': avatarUrl,
    };
  }
}
