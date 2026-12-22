class QuizOption {
  const QuizOption({
    required this.id,
    required this.quizId,
    required this.optionText,
    required this.isCorrect,
    required this.explanation,
  });

  final String id;
  final String quizId;
  final String optionText;
  final bool isCorrect;
  final String explanation;

  Map<String, dynamic> toJson() => {
    'id': id,
    'quizId': quizId,
    'optionText': optionText,
    'isCorrect': isCorrect,
    'explanation': explanation,
  };

  factory QuizOption.fromJson(Map<String, dynamic> json) => QuizOption(
    id: json['id'] as String,
    quizId: json['quizId'] as String,
    optionText: json['optionText'] as String,
    isCorrect: json['isCorrect'] as bool,
    explanation: json['explanation'] as String,
  );
}
