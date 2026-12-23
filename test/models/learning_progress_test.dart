import 'package:flutter_test/flutter_test.dart';
import 'package:chess_coach/models/learning_progress.dart';

void main() {
  group('LearningProgress', () {
    test('starts with no unlocked or completed lessons', () {
      const progress = LearningProgress();

      expect(progress.unlockedLessonIds, isEmpty);
      expect(progress.completedLessonIds, isEmpty);
    });

    test('serializes and restores progress', () {
      const progress = LearningProgress(
        unlockedLessonIds: {'lesson_1', 'lesson_2'},
        completedLessonIds: {'lesson_1'},
      );

      final restored = LearningProgress.fromMap(progress.toMap());

      expect(restored.unlockedLessonIds, containsAll({'lesson_1', 'lesson_2'}));
      expect(restored.completedLessonIds, contains('lesson_1'));
    });

    test('merges local and cloud progress', () {
      const local = LearningProgress(
        unlockedLessonIds: {'lesson_1'},
        completedLessonIds: {'lesson_1'},
      );

      const cloud = LearningProgress(
        unlockedLessonIds: {'lesson_2'},
        completedLessonIds: {'lesson_2'},
      );

      final merged = local.merge(cloud);

      expect(merged.unlockedLessonIds, containsAll({'lesson_1', 'lesson_2'}));

      expect(merged.completedLessonIds, containsAll({'lesson_1', 'lesson_2'}));
    });
  });
}
