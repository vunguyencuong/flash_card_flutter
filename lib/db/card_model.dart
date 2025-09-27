


import 'package:hive/hive.dart';
part 'card_model.g.dart';

@HiveType(typeId: 1)
class CardModel extends HiveObject{
  @HiveField(0)
  String id;

  @HiveField(1)
  String deckId;

  @HiveField(2)
  String title;

  @HiveField(3)
  String description;

  CardModel({
    required this.id,
    required this.deckId,
    required this.title,
    required this.description
  });

  factory CardModel.create({
    required String deckId,
    required String title,
    required String description
  }){
    return CardModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      deckId: deckId,
      title: title,
      description: description
    );
  }

  CardModel copyWith({
    String? id,
    String? deckId,
    String? title,
    String? description
  }){
    return CardModel(
      id: id ?? this.id,
      deckId: deckId ?? this.deckId,
      title: title ?? this.title,
      description: description ?? this.description
    );
  }
}

