import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:tutorial_flutter/db/card_model.dart';
import 'package:tutorial_flutter/dialog/create_new_card_dialog.dart';
import 'package:tutorial_flutter/services/database_service.dart';

class DeckScreen extends StatefulWidget {
  final String deckId;

  const DeckScreen({super.key, required this.deckId});

  @override
  State<StatefulWidget> createState() => _DeckScreenState();
}

class _DeckScreenState extends State<DeckScreen> {
  @override
  Widget build(BuildContext context) {
    final deck = DatabaseService.decksBox.get(widget.deckId);
    return Scaffold(
      backgroundColor: Color(0xff0D243D),
      appBar: AppBar(
        backgroundColor: const Color(0xff0d243d),
        elevation: 0,
        title: Text(
          deck?.name ?? 'Deck',
          style: const TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                  child: ValueListenableBuilder<Box<CardModel>>(
                    valueListenable: DatabaseService.cardsBox.listenable(),
                    builder: (context, box, _) {
                      final cards = box.values
                          .where((c) => c.deckId == widget.deckId)
                          .toList();
                      if (cards.isEmpty) {
                        return const Center(
                          child: Text(
                            'No cards found',
                            style: TextStyle(color: Colors.white),
                          ),
                        );
                      }
                      return ListView.separated(
                        padding: const EdgeInsets.all(12),
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemCount: cards.length,
                        itemBuilder: (context, index) {
                          final card = cards[index];
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  card.title,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  card.description,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black.withOpacity(0.4),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                  child: SizedBox(
                    width: double.infinity,
                    height: 72,
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final result = await showCreateCardBottomSheet(context);
                        if(result != null){
                          final newCard = CardModel.create(deckId: widget.deckId, title: result.title, description: result.description);
                          await DatabaseService.cardsBox.put(newCard.id, newCard);
                          final deck = DatabaseService.decksBox.get(widget.deckId);
                          if(deck != null){
                            deck.incrementCard();
                          }
                        }
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Add New Card'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff2E82DB),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      )

    );
  }
}
