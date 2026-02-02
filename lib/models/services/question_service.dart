import 'package:cloud_firestore/cloud_firestore.dart';

import '../question_model.dart';

class QuestionService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<QuestionModel>> getQuestions({
    required int classLevel,
    required String lessonId,
  }) async {
    final snapshot = await _firestore
        .collection('questions')
        .where('classLevel', isEqualTo: classLevel)
        .where('lessonId', isEqualTo: lessonId)
        .get();

    return snapshot.docs
        .map((doc) => QuestionModel.fromFirestore(doc.data()))
        .toList();
  }
}
