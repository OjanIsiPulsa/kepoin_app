class Quiz {
  const Quiz({
    required this.id,
    required this.knowledgeId,
    required this.question,
  });

  final String id;
  final String knowledgeId;
  final String question;

  Map<String, dynamic> toJson() => {
    'id': id,
    'knowledgeId': knowledgeId,
    'question': question,
  };

  factory Quiz.fromJson(Map<String, dynamic> json) => Quiz(
    id: json['id'] as String,
    knowledgeId: json['knowledgeId'] as String,
    question: json['question'] as String,
  );
}
