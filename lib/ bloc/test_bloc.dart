import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/question_model.dart';
import '../models/services/question_service.dart';
import 'test_event.dart';
import 'test_state.dart';

class TestBloc extends Bloc<TestEvent, TestState> {
  final QuestionService questionService;

  List<QuestionModel> _questions = [];
  int _currentIndex = 0;
  int _correct = 0;
  int _wrong = 0;

  TestBloc(this.questionService) : super(TestLoading()) {
    on<LoadQuestions>(_onLoadQuestions);
    on<AnswerQuestion>(_onAnswerQuestion);
    on<NextQuestion>(_onNextQuestion);
  }

  Future<void> _onLoadQuestions(
    LoadQuestions event,
    Emitter<TestState> emit,
  ) async {
    emit(TestLoading());

    try {
      final questions = await questionService.getQuestions(
        classLevel: event.classLevel,
        lessonId: event.lessonId,
      );

      if (questions.isEmpty) {
        emit(TestEmpty("eda"));
        return;
      }

      _questions = questions;

      emit(
        TestLoaded(
          questions: questions,
          currentIndex: 0,
          correct: 0,
          wrong: 0,
          selectedIndex: null,
        ),
      );
    } catch (e) {
      emit(TestError('Sorular yüklenirken hata oluştu: $e'));
    }
  }

  void _onAnswerQuestion(AnswerQuestion event, Emitter<TestState> emit) {
    final correctIndex = _questions[_currentIndex].correctIndex;

    if (event.selectedIndex == correctIndex) {
      _correct++;
    } else {
      _wrong++;
    }

    emit(
      TestLoaded(
        questions: _questions,
        currentIndex: _currentIndex,
        correct: _correct,
        wrong: _wrong,
        selectedIndex: event.selectedIndex,
      ),
    );
  }

  void _onNextQuestion(NextQuestion event, Emitter<TestState> emit) {
    if (_currentIndex + 1 >= _questions.length) {
      emit(TestFinished(correct: _correct, wrong: _wrong));
    } else {
      _currentIndex++;

      emit(
        TestLoaded(
          questions: _questions,
          currentIndex: _currentIndex,
          correct: _correct,
          wrong: _wrong,
          selectedIndex: null,
        ),
      );
    }
  }
}
