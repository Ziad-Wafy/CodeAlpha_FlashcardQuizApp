import '../../domain/entities/flashcard.dart';
import '../../domain/entities/quiz.dart';
import '../../domain/repositories/flashcard_repository.dart';
import '../datasources/flashcard_local_data_source.dart';
import '../models/quiz_model.dart';

class FlashcardRepositoryImpl implements FlashcardRepository {
  final FlashcardLocalDataSource localDataSource;

  FlashcardRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Quiz>> getQuizzes() async {
    return await localDataSource.getQuizzes();
  }

  @override
  Future<void> addQuiz(Quiz quiz) async {
    final quizzes = await localDataSource.getQuizzes();
    quizzes.add(QuizModel.fromEntity(quiz));
    await localDataSource.saveQuizzes(quizzes);
  }

  @override
  Future<void> deleteQuiz(String quizId) async {
    final quizzes = await localDataSource.getQuizzes();
    quizzes.removeWhere((q) => q.id == quizId);
    await localDataSource.saveQuizzes(quizzes);
  }

  @override
  Future<void> addCard(String quizId, Flashcard card) async {
    final quizzes = await localDataSource.getQuizzes();
    final index = quizzes.indexWhere((q) => q.id == quizId);
    if (index != -1) {
      final updatedCards = List<Flashcard>.from(quizzes[index].cards)..add(card);
      quizzes[index] = QuizModel.fromEntity(quizzes[index].copyWith(cards: updatedCards));
      await localDataSource.saveQuizzes(quizzes);
    }
  }

  @override
  Future<void> updateCard(String quizId, Flashcard card) async {
    final quizzes = await localDataSource.getQuizzes();
    final quizIndex = quizzes.indexWhere((q) => q.id == quizId);
    if (quizIndex != -1) {
      final cards = List<Flashcard>.from(quizzes[quizIndex].cards);
      final cardIndex = cards.indexWhere((c) => c.id == card.id);
      if (cardIndex != -1) {
        cards[cardIndex] = card;
        quizzes[quizIndex] = QuizModel.fromEntity(quizzes[quizIndex].copyWith(cards: cards));
        await localDataSource.saveQuizzes(quizzes);
      }
    }
  }

  @override
  Future<void> deleteCard(String quizId, String cardId) async {
    final quizzes = await localDataSource.getQuizzes();
    final index = quizzes.indexWhere((q) => q.id == quizId);
    if (index != -1) {
      final updatedCards = List<Flashcard>.from(quizzes[index].cards)
        ..removeWhere((c) => c.id == cardId);
      quizzes[index] = QuizModel.fromEntity(quizzes[index].copyWith(cards: updatedCards));
      await localDataSource.saveQuizzes(quizzes);
    }
  }
}
