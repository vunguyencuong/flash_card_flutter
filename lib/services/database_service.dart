

import 'package:hive_flutter/hive_flutter.dart';

import '../db/card_model.dart';
import '../db/deck_model.dart';

class DatabaseService{
  static const _decksBoxName = 'decks';
  static const _cardsBoxName = 'cards';
  
  static Future<void> init() async{
    await Hive.initFlutter();
    Hive.registerAdapter(DeckModelAdapter());
    Hive.registerAdapter(CardModelAdapter());
    await Hive.openBox<DeckModel>(_decksBoxName);
    await Hive.openBox<CardModel>(_cardsBoxName);
  }

  static Box<DeckModel> get decksBox => Hive.box<DeckModel>(_decksBoxName);
  static Box<CardModel> get cardsBox => Hive.box<CardModel>(_cardsBoxName);

  // Deck CRUD
  static Future<void> addDeck(DeckModel deck) async => decksBox.put(deck.id, deck);
  static List<DeckModel> getAllDecks() => decksBox.values.toList();

}