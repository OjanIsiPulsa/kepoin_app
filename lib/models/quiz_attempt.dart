class QuizAttempt {
  const QuizAttempt({
    required this.id,
    required this.quizId,
    required this.score,
    required this.answeredAt,
  });

  final String id;
  final String quizId;
  final int score;
  final DateTime answeredAt;

  Map<String, dynamic> toJson() => {
    'id': id,
    'quizId': quizId,
    'score': score,
    'answeredAt': answeredAt.toIso8601String(),
  };

  factory QuizAttempt.fromJson(Map<String, dynamic> json) => QuizAttempt(
    id: json['id'] as String,
    quizId: json['quizId'] as String,
    score: json['score'] as int,
    answeredAt: DateTime.parse(json['answeredAt'] as String),
  );
}
