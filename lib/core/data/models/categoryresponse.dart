class CategoryResponse {
  final List<Category> data;

  CategoryResponse({required this.data});

  factory CategoryResponse.fromJson(Map<String, dynamic> json) {
    return CategoryResponse(
      data: (json['data'] as List<dynamic>)
          .map((e) => Category.fromJson(e))
          .toList(),
    );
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
}
