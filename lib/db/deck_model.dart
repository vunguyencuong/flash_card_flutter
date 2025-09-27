

import 'package:hive/hive.dart';
part 'deck_model.g.dart'; // THÊM DÒNG NÀY


@HiveType(typeId: 0)
class DeckModel extends HiveObject{
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  int totalCards;

  DeckModel({
    required this.id,
    required this.name,
    required this.totalCards
  });

  factory DeckModel.create({
    required String name,
  }){
    return DeckModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      totalCards: 0
    );
  }

  DeckModel copyWith({
    String? id,
    String? name,
    int? totalCards
  }){
    return DeckModel(
      id: id ?? this.id,
      name: name ?? this.name,
      totalCards: totalCards ?? this.totalCards
    );
  }

  void updateTotalCards(int newTotal) {
    totalCards = newTotal;
    save(); // lưu thay đổi vào Hive
  }

  void incrementCard() {
    totalCards++;
    save();
  }

  void decrementCard() {
    if (totalCards > 0) {
      totalCards--;
      save();
    }
  }
}