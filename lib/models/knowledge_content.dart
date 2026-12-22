class KnowledgeContent {
  const KnowledgeContent({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.fact,
    required this.explanation,
    required this.image,
    required this.sourceUrl,
    required this.status,
  });

  final String id;
  final String categoryId;
  final String title;
  final String fact;
  final String explanation;
  final String image;
  final String sourceUrl;
  final String status;

  Map<String, dynamic> toJson() => {
    'id': id,
    'categoryId': categoryId,
    'title': title,
    'fact': fact,
    'explanation': explanation,
    'image': image,
    'sourceUrl': sourceUrl,
    'status': status,
  };

  factory KnowledgeContent.fromJson(Map<String, dynamic> json) =>
      KnowledgeContent(
        id: json['id'] as String,
        categoryId: json['categoryId'] as String,
        title: json['title'] as String,
        fact: json['fact'] as String,
        explanation: json['explanation'] as String,
        image: json['image'] as String,
        sourceUrl: json['sourceUrl'] as String,
        status: json['status'] as String,
      );
}
