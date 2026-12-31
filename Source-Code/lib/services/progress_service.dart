import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/models.dart';

/// Offline persistence and analytics helper for Askora practice scores.
class ProgressService {
  const ProgressService();

  static const String _recordsKey = 'askora_practice_records_v1';

  Future<List<PracticeRecord>> loadRecords() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_recordsKey);
      if (raw == null || raw.isEmpty) return [];
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(PracticeRecord.fromMap)
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> addRecord(PracticeRecord record) async {
    final existing = await loadRecords();
    final updated = [record, ...existing].take(50).toList();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _recordsKey,
        jsonEncode(updated.map((r) => r.toMap()).toList()),
      );
    } catch (_) {
      // Ignore storage errors when no platform plugin channel is active.
    }
  }

  Future<void> clearRecords() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_recordsKey);
    } catch (_) {
      // Ignore storage errors when no platform plugin channel is active.
    }
  }

  static int computeOverallAccuracy(List<PracticeRecord> records) {
    if (records.isEmpty) return 0;
    var correct = 0;
    var total = 0;
    for (final record in records) {
      correct += record.correctAnswers;
      total += record.totalQuestions;
    }
    if (total <= 0) return 0;
    return ((correct / total) * 100).round();
  }

  static List<WeeklyDayStat> buildWeeklyStats(
    List<PracticeRecord> records, {
    DateTime? now,
  }) {
    final reference = now ?? DateTime.now();
    final today = DateTime(reference.year, reference.month, reference.day);
    const weekdayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    return List.generate(7, (offset) {
      final day = today.subtract(Duration(days: 6 - offset));
      final count = records.where((record) {
        final dt = record.completedAt;
        if (dt == null) return false;
        return dt.year == day.year &&
            dt.month == day.month &&
            dt.day == day.day;
      }).length;

      return WeeklyDayStat(
        dayLabel: weekdayNames[day.weekday - 1],
        count: count,
        isToday: offset == 6,
      );
    });
  }
}
