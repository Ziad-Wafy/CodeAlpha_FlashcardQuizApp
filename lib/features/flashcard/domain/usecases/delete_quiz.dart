import '../repositories/flashcard_repository.dart';

class DeleteQuiz {
  final FlashcardRepository repository;

  DeleteQuiz(this.repository);

  Future<void> call(String quizId) async {
    return await repository.deleteQuiz(quizId);
  }
}
