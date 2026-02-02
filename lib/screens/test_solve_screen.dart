import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../ bloc/test_bloc.dart';
import '../ bloc/test_event.dart';
import '../ bloc/test_state.dart';
import '../models/services/question_service.dart';

class TestSolveScreen extends StatelessWidget {
  final int classLevel;
  final String lessonId;

  const TestSolveScreen({
    super.key,
    required this.classLevel,
    required this.lessonId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TestBloc(QuestionService())
        ..add(
          LoadQuestions(
            classLevel: classLevel,
            lessonId: lessonId,
          ),
        ),
      child: Scaffold(
        appBar: AppBar(title: const Text("Test Çöz")),
        body: BlocBuilder<TestBloc, TestState>(
          builder: (context, state) {
            if (state is TestLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is TestLoaded) {
              final q = state.questions[state.currentIndex];

              return Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      q.questionText,
                      style: const TextStyle(fontSize: 20),
                    ),
                    const SizedBox(height: 20),
                    ...List.generate(q.options.length, (i) {
                      Color color = Colors.grey;

                      if (state.selectedIndex != null) {
                        if (i == q.correctIndex) {
                          color = Colors.green;
                        } else if (i == state.selectedIndex) {
                          color = Colors.red;
                        }
                      }

                      return Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: color,
                          ),
                          onPressed: state.selectedIndex == null
                              ? () {
                            context
                                .read<TestBloc>()
                                .add(AnswerQuestion(i));

                            Future.delayed(
                              const Duration(seconds: 1),
                                  () => context
                                  .read<TestBloc>()
                                  .add(NextQuestion()),
                            );
                          }
                              : null,
                          child: Text(q.options[i]),
                        ),
                      );
                    }),
                  ],
                ),
              );
            }
            if (state is TestEmpty) {
              return Center(child: Text('Henüz bu ders için soru yok'));
            }
            if (state is TestFinished) {
              return Center(
                child: Text(
                  "🎉 Test Bitti\n\n"
                      "Doğru: ${state.correct}\n"
                      "Yanlış: ${state.wrong}",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 22),
                ),
              );
            }

            if (state is TestError) {
              return Center(child: Text(state.message));
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
