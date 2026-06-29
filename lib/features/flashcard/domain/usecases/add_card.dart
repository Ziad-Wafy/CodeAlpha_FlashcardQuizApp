import '../entities/flashcard.dart';
import '../repositories/flashcard_repository.dart';

class AddCard {
  final FlashcardRepository repository;

  AddCard(this.repository);

  Future<void> call(String quizId, Flashcard card) async {
    return await repository.addCard(quizId, card);
  }
}
