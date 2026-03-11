class FollowResponse {
  String message;

  FollowResponse({required this.message});

  factory FollowResponse.fromJson(Map<String, dynamic> json) {
    return FollowResponse(
      message: json['message'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
    };
  }
}
