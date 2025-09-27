import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:tutorial_flutter/db/deck_model.dart';
import 'package:tutorial_flutter/model/card_item.dart';
import 'package:tutorial_flutter/services/database_service.dart';

import '../dialog/create_new_deck_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<StatefulWidget> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final searchController = TextEditingController();

  final items = <CardDeckItem>[
    CardDeckItem(title: 'Animal', totalCards: 20),
    CardDeckItem(title: 'Fruit', totalCards: 15),
    CardDeckItem(title: 'Vegetable', totalCards: 10),
    CardDeckItem(title: 'Country', totalCards: 25),
    CardDeckItem(title: 'City', totalCards: 30),
    CardDeckItem(title: 'Car', totalCards: 12),
    CardDeckItem(title: 'Flower', totalCards: 18),
    CardDeckItem(title: 'Bird', totalCards: 22),
    CardDeckItem(title: 'Fish', totalCards: 14),
    CardDeckItem(title: 'Insect', totalCards: 16),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: Container(color: const Color(0xFF0D243D))),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: 80,
                  left: 16,
                  right: 16,
                  bottom: 24,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/menu.svg',
                      width: 28,
                      height: 28,
                    ),
                    Text(
                      'Cards'.toUpperCase(),
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SvgPicture.asset(
                      'assets/icons/settings.svg',
                      width: 28,
                      height: 28,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: searchController,
                          cursorColor: Colors.black,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                          decoration: InputDecoration(
                            hintText: "Search deck",
                            hintStyle: TextStyle(
                              fontSize: 14,
                              color: const Color(0xff0d243d).withOpacity(0.4),
                            ),
                            border: InputBorder.none,
                            isDense: true,
                            // giam padding vertical mac dinh
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 12,
                            ),
                          ),
                        ),
                      ),
                      SvgPicture.asset(
                        'assets/icons/icon_search.svg',
                        width: 24,
                        height: 24,
                      ),
                      const SizedBox(width: 12),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                  child: ValueListenableBuilder<Box<DeckModel>>(
                    valueListenable: DatabaseService.decksBox.listenable(),
                    builder: (context, box, _) {
                      final decks = box.values.toList()
                        ..sort((a, b) => b.id.compareTo(a.id));
                      if (decks.isEmpty) {
                        return const Center(
                          child: Text('No decks yet', style: TextStyle(
                              color: Colors.white)),
                        );
                      }
                      return ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: decks.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final deck = decks[index];
                          return InkWell(
                            onTap: () {
                              // Navigate to deck details or editing screen
                              context.pushNamed('deck',pathParameters: {'id': deck.id});
                            },
                            child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 32, vertical: 14),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(deck.name,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                        )),
                                    const SizedBox(height: 4),
                                    Text('Total: ${deck.totalCards}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.black.withOpacity(0.4),
                                          fontWeight: FontWeight.bold,
                                        )),
                                  ],
                                )
                            )
                          );
                        },
                      );
                    },
                  )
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
                        final result = await showCreateDeckBottomSheet(context);
                        if (result != null && result.isNotEmpty) {
                          await DatabaseService.addDeck(DeckModel.create(
                              name: result));
                        }
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Add New Deck'),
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
          ),
        ],
      ),
    );
  }
}
