import 'package:flutter/material.dart';
import 'package:testini_coz/screens/test_list_page.dart';
import 'package:testini_coz/screens/test_solve_screen.dart';

import '../models/lesson_models.dart';

class LessonSelectionPage extends StatelessWidget {
  final int selectedClass;

  const LessonSelectionPage({
    super.key,
    required this.selectedClass,
  });

  List<LessonModel> _getLessons() {
    return [
      LessonModel(id: 'math', name: 'Matematik', icon: '📐'),
      LessonModel(id: 'turkish', name: 'Türkçe', icon: '📘'),
      LessonModel(id: 'science', name: 'Fen Bilimleri', icon: '🔬'),
      LessonModel(id: 'social', name: 'Sosyal Bilgiler', icon: '🌍'),
      if (selectedClass >= 7)
        LessonModel(id: 'inkilap', name: 'İnkılap', icon: '🇹🇷'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final lessons = _getLessons();

    return Scaffold(
      appBar: AppBar(
        title: Text('$selectedClass. Sınıf Dersleri'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: lessons.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1.1,
          ),
          itemBuilder: (context, index) {
            final lesson = lessons[index];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TestSolveScreen(
                      classLevel: selectedClass,
                      lessonId: lesson.id, // "math"
                    ),
                  ),
                );
              },
              child: Card(
                color: Colors.blue.shade50,
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      lesson.icon,
                      style: const TextStyle(fontSize: 40),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      lesson.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
