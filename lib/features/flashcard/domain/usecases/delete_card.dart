import '../repositories/flashcard_repository.dart';

class DeleteCard {
  final FlashcardRepository repository;

  DeleteCard(this.repository);

  Future<void> call(String quizId, String cardId) async {
    return await repository.deleteCard(quizId, cardId);
  }
}
