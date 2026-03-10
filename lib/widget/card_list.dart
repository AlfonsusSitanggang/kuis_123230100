import 'package:flutter/material.dart';
import 'package:proyek_kuis/model/animal_model.dart';    // Model Animal
import 'package:proyek_kuis/model/game.dart';
import 'package:proyek_kuis/widget/card_animal.dart';     // Import CardAnimal (BARU)

class CardList extends StatelessWidget {
  final List<Game> animals;                             // GANTI: Game → Animal
  final Function(String) isFavorited;                     // GANTI: int → String
  final Function(String) onFavoriteTab;                   // GANTI: int → String
  
  const CardList({
    super.key,
    required this.animals,                                // GANTI: games → animals
    required this.onFavoriteTab,
    required this.isFavorited,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      physics: const BouncingScrollPhysics(),
      itemCount: animals.length,                           // GANTI: games.length
      itemBuilder: (context, index) {
        return CardAnimal(                                 // PASTIKAN: CardAnimal bukan CardGame
          animal: animals[index],                          // PASTIKAN: parameter 'animal' bukan 'game'
          onFavoriteTab: onFavoriteTab,
          isFavorited: isFavorited,
        );
      },
    );
  }
}