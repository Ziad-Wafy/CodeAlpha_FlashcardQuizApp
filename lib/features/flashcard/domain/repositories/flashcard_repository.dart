import '../entities/quiz.dart';
import '../entities/flashcard.dart';

abstract class FlashcardRepository {
  Future<List<Quiz>> getQuizzes();
  Future<void> addQuiz(Quiz quiz);
  Future<void> deleteQuiz(String quizId);
  Future<void> addCard(String quizId, Flashcard card);
  Future<void> updateCard(String quizId, Flashcard card);
  Future<void> deleteCard(String quizId, String cardId);
}
