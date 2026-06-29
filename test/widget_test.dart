import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flashcard_quiz_app/main.dart';
import 'package:flashcard_quiz_app/features/flashcard/domain/usecases/get_quizzes.dart';
import 'package:flashcard_quiz_app/features/flashcard/domain/usecases/add_quiz.dart';
import 'package:flashcard_quiz_app/features/flashcard/domain/usecases/delete_quiz.dart';
import 'package:flashcard_quiz_app/features/flashcard/domain/usecases/add_card.dart';
import 'package:flashcard_quiz_app/features/flashcard/domain/usecases/delete_card.dart';
import 'package:flashcard_quiz_app/features/flashcard/domain/usecases/update_card.dart';

class MockGetQuizzes extends Mock implements GetQuizzes {}
class MockAddQuiz extends Mock implements AddQuiz {}
class MockDeleteQuiz extends Mock implements DeleteQuiz {}
class MockAddCard extends Mock implements AddCard {}
class MockUpdateCard extends Mock implements UpdateCard {}
class MockDeleteCard extends Mock implements DeleteCard {}

void main() {
  late MockGetQuizzes mockGetQuizzes;
  late MockAddQuiz mockAddQuiz;
  late MockDeleteQuiz mockDeleteQuiz;
  late MockAddCard mockAddCard;
  late MockUpdateCard mockUpdateCard;
  late MockDeleteCard mockDeleteCard;

  setUp(() {
    mockGetQuizzes = MockGetQuizzes();
    mockAddQuiz = MockAddQuiz();
    mockDeleteQuiz = MockDeleteQuiz();
    mockAddCard = MockAddCard();
    mockUpdateCard = MockUpdateCard();
    mockDeleteCard = MockDeleteCard();

    // Stub the initial load call
    when(() => mockGetQuizzes.call()).thenAnswer((_) async => []);
  });

  testWidgets('App smoke test - loads QuizPage and shows empty state', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp(
      getQuizzes: mockGetQuizzes,
      addQuiz: mockAddQuiz,
      deleteQuiz: mockDeleteQuiz,
      addCard: mockAddCard,
      updateCard: mockUpdateCard,
      deleteCard: mockDeleteCard,
    ));

    // The Cubit's loadQuizzes is called on creation. 
    // We need to pump to allow the async operation to complete and the UI to rebuild.
    await tester.pump();
    await tester.pumpAndSettle();

    // Verify that our app shows the correct title and empty message.
    expect(find.text('Flashcard Quizzes'), findsOneWidget);
    expect(find.text('No quizzes yet. Add one!'), findsOneWidget);
  });

  testWidgets('Tapping add button shows dialog', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp(
      getQuizzes: mockGetQuizzes,
      addQuiz: mockAddQuiz,
      deleteQuiz: mockDeleteQuiz,
      addCard: mockAddCard,
      updateCard: mockUpdateCard,
      deleteCard: mockDeleteCard,
    ));

    await tester.pumpAndSettle();

    // Find and tap the FloatingActionButton
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    // Verify dialog is shown
    expect(find.text('New Quiz'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
  });
}
