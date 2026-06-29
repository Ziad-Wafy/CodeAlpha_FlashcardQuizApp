import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/flashcard.dart';
import '../../domain/entities/quiz.dart';
import '../../domain/usecases/add_card.dart';
import '../../domain/usecases/add_quiz.dart';
import '../../domain/usecases/delete_card.dart';
import '../../domain/usecases/update_card.dart';
import '../../domain/usecases/delete_quiz.dart';
import '../../domain/usecases/get_quizzes.dart';
import 'flashcard_state.dart';

class FlashcardCubit extends Cubit<FlashcardState> {
  final GetQuizzes getQuizzesUseCase;
  final AddQuiz addQuizUseCase;
  final DeleteQuiz deleteQuizUseCase;
  final AddCard addCardUseCase;
  final UpdateCard updateCardUseCase;
  final DeleteCard deleteCardUseCase;

  FlashcardCubit({
    required this.getQuizzesUseCase,
    required this.addQuizUseCase,
    required this.deleteQuizUseCase,
    required this.addCardUseCase,
    required this.updateCardUseCase,
    required this.deleteCardUseCase,
  }) : super(FlashcardInitial());

  Future<void> loadQuizzes() async {
    emit(FlashcardLoading());
    try {
      final quizzes = await getQuizzesUseCase();
      emit(FlashcardLoaded(quizzes));
    } catch (e) {
      emit(FlashcardError(e.toString()));
    }
  }

  Future<void> addQuiz(Quiz quiz) async {
    try {
      await addQuizUseCase(quiz);
      await loadQuizzes();
    } catch (e) {
      emit(FlashcardError(e.toString()));
    }
  }

  Future<void> deleteQuiz(String quizId) async {
    try {
      await deleteQuizUseCase(quizId);
      await loadQuizzes();
    } catch (e) {
      emit(FlashcardError(e.toString()));
    }
  }

  Future<void> addCard(String quizId, Flashcard card) async {
    try {
      await addCardUseCase(quizId, card);
      await loadQuizzes();
    } catch (e) {
      emit(FlashcardError(e.toString()));
    }
  }

  Future<void> updateCard(String quizId, Flashcard card) async {
    try {
      await updateCardUseCase(quizId, card);
      await loadQuizzes();
    } catch (e) {
      emit(FlashcardError(e.toString()));
    }
  }

  Future<void> deleteCard(String quizId, String cardId) async {
    try {
      await deleteCardUseCase(quizId, cardId);
      await loadQuizzes();
    } catch (e) {
      emit(FlashcardError(e.toString()));
    }
  }
}
