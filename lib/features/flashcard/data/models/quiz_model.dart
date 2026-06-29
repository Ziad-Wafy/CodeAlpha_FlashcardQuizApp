import '../../domain/entities/quiz.dart';
import 'flashcard_model.dart';

class QuizModel extends Quiz {
  const QuizModel({
    required super.id,
    required super.title,
    super.cards,
  });

  factory QuizModel.fromMap(Map<dynamic, dynamic> map) {
    return QuizModel(
      id: map['id'],
      title: map['title'],
      cards: (map['cards'] as List)
          .map((card) => FlashcardModel.fromMap(card))
          .toList(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'cards': cards.map((card) => FlashcardModel.fromEntity(card).toMap()).toList(),
    };
  }

  factory QuizModel.fromEntity(Quiz entity) {
    return QuizModel(
      id: entity.id,
      title: entity.title,
      cards: entity.cards,
    );
  }
}
