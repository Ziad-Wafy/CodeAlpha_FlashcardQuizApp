import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/flashcard.dart';
import '../cubits/flashcard_cubit.dart';
import '../cubits/flashcard_state.dart';
import '../widgets/flashcard_widget.dart';

class CardsPage extends StatefulWidget {
  final String quizId;

  const CardsPage({super.key, required this.quizId});

  @override
  State<CardsPage> createState() => _CardsPageState();
}

class _CardsPageState extends State<CardsPage> {
  int _currentIndex = 0;
  bool _isFront = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: BlocBuilder<FlashcardCubit, FlashcardState>(
          builder: (context, state) {
            if (state is FlashcardLoaded) {
              final quiz = state.quizzes.firstWhere((q) => q.id == widget.quizId);
              return Text(quiz.title);
            }
            return const Text('Cards');
          },
        ),
      ),
      body: BlocBuilder<FlashcardCubit, FlashcardState>(
        builder: (context, state) {
          if (state is FlashcardLoaded) {
            final quiz = state.quizzes.firstWhere((q) => q.id == widget.quizId);
            if (quiz.cards.isEmpty) {
              return const Center(child: Text('No cards in this quiz. Add some!'));
            }

            // Boundary check
            if (_currentIndex >= quiz.cards.length) {
              _currentIndex = quiz.cards.length - 1;
            }
            if (_currentIndex < 0) _currentIndex = 0;

            final card = quiz.cards[_currentIndex];

            return Column(
              children: [
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      child: FlashcardWidget(
                        card: card,
                        isFront: _isFront,
                        onFlip: () => setState(() => _isFront = !_isFront),
                        onEdit: () => _showCardDialog(context, card: card),
                        onDelete: () {
                          context.read<FlashcardCubit>().deleteCard(widget.quizId, card.id);
                          if (_currentIndex > 0) {
                            setState(() => _currentIndex--);
                          }
                        },
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton.icon(
                        onPressed: _currentIndex > 0
                            ? () => setState(() {
                                  _currentIndex--;
                                  _isFront = true;
                                })
                            : null,
                        icon: const Icon(Icons.arrow_back),
                        label: const Text("Previous"),
                      ),
                      Text(
                        '${_currentIndex + 1} / ${quiz.cards.length}',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      ElevatedButton.icon(
                        onPressed: _currentIndex < quiz.cards.length - 1
                            ? () => setState(() {
                                  _currentIndex++;
                                  _isFront = true;
                                })
                            : null,
                        icon: const Icon(Icons.arrow_forward),
                        label: const Text("Next"),
                        iconAlignment: IconAlignment.end,
                      ),
                    ],
                  ),
                ),
              ],
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCardDialog(context),
        tooltip: 'Add Flashcard',
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showCardDialog(BuildContext context, {Flashcard? card}) {
    final questionController = TextEditingController(text: card?.question);
    final answerController = TextEditingController(text: card?.answer);
    final isEditing = card != null;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isEditing ? 'Edit Flashcard' : 'New Flashcard'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: questionController,
              decoration: const InputDecoration(hintText: 'Question', labelText: 'Question'),
              autofocus: true,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: answerController,
              decoration: const InputDecoration(hintText: 'Answer', labelText: 'Answer'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (questionController.text.isNotEmpty && answerController.text.isNotEmpty) {
                final newCard = Flashcard(
                  id: isEditing ? card!.id : const Uuid().v4(),
                  question: questionController.text,
                  answer: answerController.text,
                );
                
                if (isEditing) {
                  context.read<FlashcardCubit>().updateCard(widget.quizId, newCard);
                } else {
                  context.read<FlashcardCubit>().addCard(widget.quizId, newCard);
                }
                Navigator.pop(context);
              }
            },
            child: Text(isEditing ? 'Save' : 'Add'),
          ),
        ],
      ),
    );
  }
}
