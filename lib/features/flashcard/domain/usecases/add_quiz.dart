import '../entities/quiz.dart';
import '../repositories/flashcard_repository.dart';

class AddQuiz {
  final FlashcardRepository repository;

  AddQuiz(this.repository);

  Future<void> call(Quiz quiz) async {
    return await repository.addQuiz(quiz);
  }
}
