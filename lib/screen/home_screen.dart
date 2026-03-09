import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:proyek_kuis/data/gameData.dart';
import 'package:proyek_kuis/model/game.dart';
import 'package:proyek_kuis/widget/card_list.dart';

class HomeScreen extends StatefulWidget {
  final String username;
  const HomeScreen({super.key, required this.username});

  @override
  State<StatefulWidget> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends State<HomeScreen> {
  List<Game> _games = [];
  List<Game> _filteredGames = [];
  List<int> _favoritedGameIds = [];

  void _filterGame(String value) {
    List<Game> results = [];
    results = _games.where((game) {
      return game.name.toLowerCase().contains(value.toLowerCase());
    }).toList();

    setState(() {
      _filteredGames = results;
    });
  }

  void _toogleFavorite(int currentId) {
    if (_favoritedGameIds.contains(currentId)) {
      final newFavoritedGameIds = _favoritedGameIds.where((id) {
        return id != currentId;
      }).toList();

      setState(() {
        _favoritedGameIds = newFavoritedGameIds;
      });
    } else {
      final newFavoritedGameIds = _favoritedGameIds;
      newFavoritedGameIds.add(currentId);

      setState(() {
        _favoritedGameIds = newFavoritedGameIds;
      });
    }
  }

  bool _isFavorited(int id) {
    return _favoritedGameIds.contains(id);
  }

  @override
  void initState() {
    super.initState();
    _games = dummyGames;
    _filteredGames = dummyGames;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF5F5FA), Color(0xFFE8E6F0)],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(20, 50, 20, 15),
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF6C63FF),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6C63FF).withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 24,
                ),
                child: Center(
                  child: Text(
                    'Selamat Datang ${widget.username}',
                    style: GoogleFonts.poppins(
                      fontSize: 22.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: TextFormField(
                    onChanged: _filterGame,
                    decoration: InputDecoration(
                      label: Text('Pencarian', style: GoogleFonts.poppins()),
                      hintText: 'GTA 6',
                      hintStyle: GoogleFonts.poppins(
                        color: Colors.grey.shade400,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(16)),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(16)),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(16)),
                        borderSide: const BorderSide(
                          color: Color(0xFF6C63FF),
                          width: 2,
                        ),
                      ),
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Color(0xFF6C63FF),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    style: GoogleFonts.poppins(),
                    autofocus: true,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(child: Expanded(child: _buildGameList())),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGameList() {
    return CardList(
      games: _filteredGames,
      onFavoriteTab: _toogleFavorite,
      isFavorited: _isFavorited,
    );
  }
}
