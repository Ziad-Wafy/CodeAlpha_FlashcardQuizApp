import '../entities/flashcard.dart';
import '../repositories/flashcard_repository.dart';

class UpdateCard {
  final FlashcardRepository repository;

  UpdateCard(this.repository);

  Future<void> call(String quizId, Flashcard card) async {
    return await repository.updateCard(quizId, card);
  }
}
