import 'package:hive_flutter/hive_flutter.dart';
import '../models/quiz_model.dart';

abstract class FlashcardLocalDataSource {
  Future<List<QuizModel>> getQuizzes();
  Future<void> saveQuizzes(List<QuizModel> quizzes);
}

class FlashcardLocalDataSourceImpl implements FlashcardLocalDataSource {
  static const String _boxName = 'quizzes_box';

  @override
  Future<List<QuizModel>> getQuizzes() async {
    final box = await Hive.openBox(_boxName);
    final List<dynamic> rawQuizzes = box.get('quizzes', defaultValue: []);
    return rawQuizzes.map((q) => QuizModel.fromMap(q)).toList();
  }

  @override
  Future<void> saveQuizzes(List<QuizModel> quizzes) async {
    final box = await Hive.openBox(_boxName);
    await box.put('quizzes', quizzes.map((q) => q.toMap()).toList());
  }
}
