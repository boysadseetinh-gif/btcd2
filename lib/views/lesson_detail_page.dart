import 'package:flutter/material.dart';

import '../controllers/lesson_controller.dart';
import '../models/lesson.dart';

/// View: nội dung chi tiết một bài học.
class LessonDetailPage extends StatelessWidget {
  const LessonDetailPage({
    super.key,
    required this.controller,
    required this.lessonId,
  });

  final LessonController controller;
  final String lessonId;

  @override
  Widget build(BuildContext context) {
    final Lesson? lesson = controller.lessonById(lessonId);
    final scheme = Theme.of(context).colorScheme;
    final accent = scheme.primary;

    if (lesson == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Không tìm thấy')),
        body: Center(
          child: Text(
            'Bài học không tồn tại.',
            style: TextStyle(color: scheme.onSurfaceVariant),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(lesson.unitLabel),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    lesson.title,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                      color: scheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _Chip(icon: Icons.signal_cellular_alt, label: lesson.level),
                _Chip(
                  icon: Icons.timer_outlined,
                  label: '${lesson.durationMinutes} phút',
                ),
                const _Chip(
                  icon: Icons.menu_book_outlined,
                  label: 'Trực tuyến',
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Tóm tắt',
              style: TextStyle(
                fontSize: 13,
                letterSpacing: 1,
                fontWeight: FontWeight.w600,
                color: accent,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              lesson.summary,
              style: TextStyle(
                fontSize: 15,
                height: 1.55,
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 28),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: scheme.outlineVariant),
                color: scheme.surface,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.article_outlined, size: 20, color: accent),
                      const SizedBox(width: 8),
                      Text(
                        'Nội dung bài học',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: accent,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    lesson.content,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.65,
                      color: scheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: scheme.surfaceContainerHighest,
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: scheme.primary),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
