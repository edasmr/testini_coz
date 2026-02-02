abstract class TestEvent {}

class LoadQuestions extends TestEvent {
  final int classLevel;
  final String lessonId;

  LoadQuestions({
    required this.classLevel,
    required this.lessonId,
  });
}

class AnswerQuestion extends TestEvent {
  final int selectedIndex;

  AnswerQuestion(this.selectedIndex);
}

class NextQuestion extends TestEvent {}
