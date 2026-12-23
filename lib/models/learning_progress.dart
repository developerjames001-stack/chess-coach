class LearningProgress {
  final Set<String> unlockedLessonIds;
  final Set<String> completedLessonIds;

  const LearningProgress({
    this.unlockedLessonIds = const {},
    this.completedLessonIds = const {},
  });

  LearningProgress merge(LearningProgress other) {
    return LearningProgress(
      unlockedLessonIds: {
        ...unlockedLessonIds,
        ...completedLessonIds,
        ...other.unlockedLessonIds,
        ...other.completedLessonIds,
      },
      completedLessonIds: {...completedLessonIds, ...other.completedLessonIds},
    );
  }

  Map<String, dynamic> toMap() => {
    'unlockedLessonIds': unlockedLessonIds.toList(),
    'completedLessonIds': completedLessonIds.toList(),
  };

  factory LearningProgress.fromMap(Map<String, dynamic>? map) {
    if (map == null) return const LearningProgress();

    return LearningProgress(
      unlockedLessonIds: Set<String>.from(map['unlockedLessonIds'] ?? const []),
      completedLessonIds: Set<String>.from(
        map['completedLessonIds'] ?? const [],
      ),
    );
  }
}
