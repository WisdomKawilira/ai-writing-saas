class ContentRequest {
  final String prompt;
  final String style;
  final int wordCount;

  ContentRequest({
    required this.prompt,
    this.style = 'professional',
    this.wordCount = 500,
  });

  Map<String, dynamic> toJson() {
    return {
      'prompt': prompt,
      'style': style,
      'word_count': wordCount,
    };
  }
}

class ContentResponse {
  final String content;
  final String generatedAt;
  final int creditsUsed;
  final int contentId;

  ContentResponse({
    required this.content,
    required this.generatedAt,
    required this.creditsUsed,
    required this.contentId,
  });

  factory ContentResponse.fromJson(Map<String, dynamic> json) {
    return ContentResponse(
      content: json['content'],
      generatedAt: json['generated_at'],
      creditsUsed: json['credits_used'],
      contentId: json['content_id'],
    );
  }
}

class UserProfile {
  final String email;
  final String subscriptionTier;
  final int credits;
  final DateTime createdAt;

  UserProfile({
    required this.email,
    required this.subscriptionTier,
    required this.credits,
    required this.createdAt,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      email: json['email'],
      subscriptionTier: json['subscription_tier'],
      credits: json['credits'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
