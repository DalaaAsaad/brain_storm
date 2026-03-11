class ApiResponse {
  final String message;

  ApiResponse({required this.message});

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      message: json["message"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "message": message,
    };
  }
}
