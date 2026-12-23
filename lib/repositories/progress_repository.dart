import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/learning_progress.dart';

class ProgressRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String _localKey(String uid) => 'learning_progress_$uid';

  DocumentReference<Map<String, dynamic>> _cloudDocument(String uid) {
    return _db
        .collection('users')
        .doc(uid)
        .collection('progress')
        .doc('learning');
  }

  Future<LearningProgress> load(String uid) async {
    final preferences = await SharedPreferences.getInstance();

    LearningProgress local = const LearningProgress();
    final saved = preferences.getString(_localKey(uid));

    if (saved != null) {
      try {
        local = LearningProgress.fromMap(
          jsonDecode(saved) as Map<String, dynamic>,
        );
      } catch (_) {
        local = const LearningProgress();
      }
    }

    try {
      final snapshot = await _cloudDocument(uid).get();
      final cloud = LearningProgress.fromMap(snapshot.data());

      final merged = local.merge(cloud);

      await preferences.setString(_localKey(uid), jsonEncode(merged.toMap()));

      await _cloudDocument(uid).set({
        ...merged.toMap(),
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      return merged;
    } catch (_) {
      // Continue with locally cached progress when offline.
      return local;
    }
  }

  Future<void> save(String uid, LearningProgress progress) async {
    final preferences = await SharedPreferences.getInstance();

    await preferences.setString(_localKey(uid), jsonEncode(progress.toMap()));

    await _cloudDocument(uid).set({
      ...progress.toMap(),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<void> unlockLesson(String uid, String lessonId) async {
    final current = await load(uid);

    final updated = LearningProgress(
      unlockedLessonIds: {...current.unlockedLessonIds, lessonId},
      completedLessonIds: current.completedLessonIds,
    );

    await save(uid, updated);
  }

  Future<void> completeLesson(String uid, String lessonId) async {
    final current = await load(uid);

    final updated = LearningProgress(
      unlockedLessonIds: {...current.unlockedLessonIds, lessonId},
      completedLessonIds: {...current.completedLessonIds, lessonId},
    );

    await save(uid, updated);
  }
}
