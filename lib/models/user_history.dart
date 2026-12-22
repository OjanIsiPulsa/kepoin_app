class UserHistory {
  const UserHistory({
    required this.id,
    required this.knowledgeId,
    required this.viewedAt,
  });

  final String id;
  final String knowledgeId;
  final DateTime viewedAt;

  Map<String, dynamic> toJson() => {
    'id': id,
    'knowledgeId': knowledgeId,
    'viewedAt': viewedAt.toIso8601String(),
  };

  factory UserHistory.fromJson(Map<String, dynamic> json) => UserHistory(
    id: json['id'] as String,
    knowledgeId: json['knowledgeId'] as String,
    viewedAt: DateTime.parse(json['viewedAt'] as String),
  );
}
