import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:kepoin_app/models/knowledge_content.dart';
import 'package:kepoin_app/models/user_history.dart';
import 'package:kepoin_app/services/randomization_service.dart';

void main() {
  group('RandomizationService', () {
    test('only returns verified content', () {
      final service = RandomizationService(random: Random(1));
      final contents = [
        _content('k_verified', status: 'verified'),
        _content('k_draft', status: 'draft'),
      ];

      expect(
        service.pick(contents: contents, history: const [])?.id,
        'k_verified',
      );
      expect(
        service.pick(
          contents: [_content('k_draft', status: 'draft')],
          history: const [],
        ),
        isNull,
      );
    });

    test('does not repeat unread content across the initial 16 picks', () {
      final service = RandomizationService(random: Random(2));
      final contents = List.generate(
        16,
        (index) => _content(
          'k_${(index + 1).toString().padLeft(3, '0')}',
          categoryId: 'cat_${index ~/ 2}',
        ),
      );
      final history = <UserHistory>[];
      final pickedIds = <String>{};

      for (var index = 0; index < contents.length; index++) {
        final picked = service.pick(contents: contents, history: history);

        expect(picked, isNotNull);
        expect(pickedIds.add(picked!.id), isTrue);
        history.add(_history(picked.id, index));
      }

      expect(pickedIds, hasLength(16));
    });

    test('falls back to the four least recently viewed contents', () {
      final service = RandomizationService(random: Random(3));
      final contents = List.generate(
        6,
        (index) => _content(
          'k_${(index + 1).toString().padLeft(3, '0')}',
          categoryId: 'cat_sains',
        ),
      );
      final history = [
        for (var index = 0; index < contents.length; index++)
          _history(contents[index].id, index),
      ];

      final picked = service.pick(contents: contents, history: history);

      expect(['k_001', 'k_002', 'k_003', 'k_004'], contains(picked?.id));
    });

    test('excludes the current content when an alternative exists', () {
      final service = RandomizationService(random: Random(4));
      final contents = [
        _content('k_current', categoryId: 'cat_sains'),
        _content('k_alternative', categoryId: 'cat_sains'),
      ];

      final picked = service.pick(
        contents: contents,
        history: const [],
        excludeId: 'k_current',
      );

      expect(picked?.id, 'k_alternative');
    });

    test(
      'uses a read alternative when the excluded item is the only unread one',
      () {
        final service = RandomizationService(random: Random(6));
        final contents = [
          _content('k_current', categoryId: 'cat_sains'),
          _content('k_alternative', categoryId: 'cat_sains'),
        ];

        final picked = service.pick(
          contents: contents,
          history: [_history('k_alternative', 0)],
          excludeId: 'k_current',
        );

        expect(picked?.id, 'k_alternative');
      },
    );

    test('restricts candidates to the requested category', () {
      final service = RandomizationService(random: Random(5));
      final contents = [
        _content('k_sains', categoryId: 'cat_sains'),
        _content('k_biologi', categoryId: 'cat_biologi'),
      ];

      final picked = service.pick(
        contents: contents,
        history: const [],
        categoryId: 'cat_biologi',
      );

      expect(picked?.id, 'k_biologi');
    });
  });
}

KnowledgeContent _content(
  String id, {
  String categoryId = 'cat_sains',
  String status = 'verified',
}) => KnowledgeContent(
  id: id,
  categoryId: categoryId,
  title: id,
  fact: '',
  explanation: '',
  image: '',
  sourceUrl: '',
  status: status,
);

UserHistory _history(String contentId, int minute) => UserHistory(
  id: 'history_$contentId',
  knowledgeId: contentId,
  viewedAt: DateTime.utc(2026, 1, 1, 0, minute),
);
