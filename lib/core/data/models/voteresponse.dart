class VoteResponse {
  final String message;

  VoteResponse({required this.message});

  factory VoteResponse.fromJson(Map<String, dynamic> json) {
    return VoteResponse(
      message: json['message'] ?? '',
    );
  }
}
