import '../models/question_model.dart';

abstract class TestState {}

class TestLoading extends TestState {}

class TestLoaded extends TestState {
  final List<QuestionModel> questions;
  final int currentIndex;
  final int correct;
  final int wrong;
  final int? selectedIndex;

  TestLoaded({
    required this.questions,
    required this.currentIndex,
    required this.correct,
    required this.wrong,
    required this.selectedIndex,
  });
}

class TestFinished extends TestState {
  final int correct;
  final int wrong;

  TestFinished({
    required this.correct,
    required this.wrong,
  });
}

class TestError extends TestState {
  final String message;

  TestError(this.message);
}
class TestEmpty extends TestState {
  final String message;

  TestEmpty(this.message);
}
