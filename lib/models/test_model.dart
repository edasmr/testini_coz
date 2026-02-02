class TestModel {
  final String id;
  final String title;
  final String lessonId;
  final int classLevel;

  TestModel({
    required this.id,
    required this.title,
    required this.lessonId,
    required this.classLevel,
  });

  factory TestModel.fromFirestore(Map<String, dynamic> data, String id) {
    return TestModel(
      id: id,
      title: data['title'],
      lessonId: data['lessonId'],
      classLevel: data['classLevel'],
    );
  }
}
