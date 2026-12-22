class Bookmark {
  const Bookmark({required this.id, required this.knowledgeId});

  final String id;
  final String knowledgeId;

  Map<String, dynamic> toJson() => {'id': id, 'knowledgeId': knowledgeId};

  factory Bookmark.fromJson(Map<String, dynamic> json) => Bookmark(
    id: json['id'] as String,
    knowledgeId: json['knowledgeId'] as String,
  );
}
