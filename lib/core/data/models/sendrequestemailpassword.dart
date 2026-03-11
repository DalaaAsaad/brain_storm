class SendResetEmailResponse {
  final String message;
  SendResetEmailResponse({required this.message});

  factory SendResetEmailResponse.fromJson(Map<String, dynamic> json) {
    return SendResetEmailResponse(message: json['message']);
  }
}
