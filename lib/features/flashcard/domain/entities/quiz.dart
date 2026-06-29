import 'package:equatable/equatable.dart';
import 'flashcard.dart';

class Quiz extends Equatable {
  final String id;
  final String title;
  final List<Flashcard> cards;

  const Quiz({
    required this.id,
    required this.title,
    this.cards = const [],
  });

  @override
  List<Object?> get props => [id, title, cards];

  Quiz copyWith({
    String? id,
    String? title,
    List<Flashcard>? cards,
  }) {
    return Quiz(
      id: id ?? this.id,
      title: title ?? this.title,
      cards: cards ?? this.cards,
    );
  }
}
