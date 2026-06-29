import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'features/flashcard/data/datasources/flashcard_local_data_source.dart';
import 'features/flashcard/data/repositories/flashcard_repository_impl.dart';
import 'features/flashcard/domain/usecases/add_card.dart';
import 'features/flashcard/domain/usecases/add_quiz.dart';
import 'features/flashcard/domain/usecases/delete_card.dart';
import 'features/flashcard/domain/usecases/update_card.dart';
import 'features/flashcard/domain/usecases/delete_quiz.dart';
import 'features/flashcard/domain/usecases/get_quizzes.dart';
import 'features/flashcard/presentation/cubits/flashcard_cubit.dart';
import 'features/flashcard/presentation/pages/quiz_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive
  await Hive.initFlutter();
  
  // Setup dependencies
  final localDataSource = FlashcardLocalDataSourceImpl();
  final repository = FlashcardRepositoryImpl(localDataSource: localDataSource);
  
  // Setup UseCases
  final getQuizzes = GetQuizzes(repository);
  final addQuiz = AddQuiz(repository);
  final deleteQuiz = DeleteQuiz(repository);
  final addCard = AddCard(repository);
  final updateCard = UpdateCard(repository);
  final deleteCard = DeleteCard(repository);
  
  runApp(MyApp(
    getQuizzes: getQuizzes,
    addQuiz: addQuiz,
    deleteQuiz: deleteQuiz,
    addCard: addCard,
    updateCard: updateCard,
    deleteCard: deleteCard,
  ));
}

class MyApp extends StatelessWidget {
  final GetQuizzes getQuizzes;
  final AddQuiz addQuiz;
  final DeleteQuiz deleteQuiz;
  final AddCard addCard;
  final UpdateCard updateCard;
  final DeleteCard deleteCard;
  
  const MyApp({
    super.key,
    required this.getQuizzes,
    required this.addQuiz,
    required this.deleteQuiz,
    required this.addCard,
    required this.updateCard,
    required this.deleteCard,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FlashcardCubit(
        getQuizzesUseCase: getQuizzes,
        addQuizUseCase: addQuiz,
        deleteQuizUseCase: deleteQuiz,
        addCardUseCase: addCard,
        updateCardUseCase: updateCard,
        deleteCardUseCase: deleteCard,
      )..loadQuizzes(),
      child: MaterialApp(
        title: 'Flashcard Quiz App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            elevation: 0,
          ),
        ),
        home: const QuizPage(),
      ),
    );
  }
}
