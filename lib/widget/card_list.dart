import 'package:flutter/material.dart';
import 'package:proyek_kuis/model/game.dart';
import 'package:proyek_kuis/widget/card_game.dart';

class CardList extends StatelessWidget {
  final List<Game> games;
  final Function(int) isFavorited;
  final Function(int) onFavoriteTab;
  const CardList({
    super.key,
    required this.games,
    required this.onFavoriteTab,
    required this.isFavorited,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      physics: const BouncingScrollPhysics(),
      itemCount: games.length,
      itemBuilder: (context, index) {
        return CardGame(
          key: key,
          game: games[index],
          onFavoriteTab: onFavoriteTab,
          isFavorited: isFavorited,
        );
      },
    );
  }
}
