class CreateCommunityResponse {
  final String message;
  final CreateCommunity createCommunity;

  CreateCommunityResponse({required this.message, required this.createCommunity});

  factory CreateCommunityResponse.fromJson(Map<String, dynamic> json) {
    return CreateCommunityResponse(
      message: json['message'],
      createCommunity: CreateCommunity.fromJson(json['community']),
    );
  }
}

class CreateCommunity {
  final int id;
  final String nanoid;
  final String name;
  final String description;
  final bool isPrivate;
  final bool joiningRequiresAdminApproval;
  final bool puzzlesRequireAdminApproval;
  final bool onlyAdminCanPost;
  final int adminId;
  final int size;
  final DateTime createdAt;
  final DateTime updatedAt;

  CreateCommunity({
    required this.id,
    required this.nanoid,
    required this.name,
    required this.description,
    required this.isPrivate,
    required this.joiningRequiresAdminApproval,
    required this.puzzlesRequireAdminApproval,
    required this.onlyAdminCanPost,
    required this.adminId,
    required this.size,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CreateCommunity.fromJson(Map<String, dynamic> json) {
    return CreateCommunity(
      id: json['id'],
      nanoid: json['nanoid'],
      name: json['name'],
      description: json['description'],
      isPrivate: json['private'],
      joiningRequiresAdminApproval: json['joining_requires_admin_approval'],
      puzzlesRequireAdminApproval: json['puzzles_require_admin_approval'],
      onlyAdminCanPost: json['only_admin_can_post'],
      adminId: json['admin_id'],
      size: json['size'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}
