import '../entities/quiz.dart';
import '../repositories/flashcard_repository.dart';

class GetQuizzes {
  final FlashcardRepository repository;

  GetQuizzes(this.repository);

  Future<List<Quiz>> call() async {
    return await repository.getQuizzes();
  }
}
