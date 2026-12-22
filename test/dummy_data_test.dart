import 'package:flutter_test/flutter_test.dart';
import 'package:kepoin_app/data/dummy_categories.dart';
import 'package:kepoin_app/data/dummy_contents.dart';
import 'package:kepoin_app/data/dummy_quizzes.dart';

void main() {
  test('dummy data covers every initial content with complete quizzes', () {
    expect(dummyCategories, hasLength(8));
    expect(dummyContents, hasLength(16));
    expect(dummyQuizzes, hasLength(80));
    expect(
      dummyContents.every((content) => content.status == 'verified'),
      isTrue,
    );
    expect(
      dummyContents.every(
        (content) => content.image.startsWith('assets/images/'),
      ),
      isTrue,
    );

    for (final content in dummyContents) {
      expect(
        content.explanation.trim().split(RegExp(r'\n\s*\n')),
        hasLength(3),
        reason: content.id,
      );
      final sourceUri = Uri.tryParse(content.sourceUrl);
      expect(sourceUri?.scheme, 'https', reason: content.id);
      expect(sourceUri?.host.isNotEmpty, isTrue, reason: content.id);

      final quizzes = dummyQuizzes
          .where((quiz) => quiz.knowledgeId == content.id)
          .toList();
      expect(quizzes, hasLength(5), reason: content.id);

      for (final quiz in quizzes) {
        final options = dummyQuizOptions
            .where((option) => option.quizId == quiz.id)
            .toList();
        expect(options, hasLength(4), reason: quiz.id);
        expect(
          options.where((option) => option.isCorrect),
          hasLength(1),
          reason: quiz.id,
        );
        expect(
          options.every((option) => option.explanation.isNotEmpty),
          isTrue,
        );
      }
    }
  });
}
