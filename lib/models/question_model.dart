class QuestionModel {
  final String questionText;
  final List<String> options;
  final int correctIndex;

  QuestionModel({
    required this.questionText,
    required this.options,
    required this.correctIndex,
  });

  factory QuestionModel.fromFirestore(Map<String, dynamic> json) {
    return QuestionModel(
      questionText: json['questionText'] ?? '',
      options: List<String>.from(json['options'] ?? []),
      correctIndex: json['correctIndex'] ?? 0,
    );
  }

}
