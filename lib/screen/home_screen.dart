import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:proyek_kuis/data/animals_data.dart';
import 'package:proyek_kuis/data/gameData.dart';
import 'package:proyek_kuis/model/animal_model.dart';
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
  List<Game> _animals = [];                    // GANTI
  List<Game> _filteredAnimals = [];            // GANTI  
  List<String> _favoritedAnimalNames = [];       // GANTI

  void _filterGame(String value) {
    List<Game> results = [];                   // GANTI
    results = _animals.where((animal) {          // GANTI
      return animal.name.toLowerCase().contains(value.toLowerCase());
    }).toList();

    setState(() {
      _filteredAnimals = results;                // GANTI
    });
  }

  void _toogleFavorite(String currentName) {     // GANTI: int → String
    if (_favoritedAnimalNames.contains(currentName)) {           // GANTI
      final newFavoritedAnimalNames = _favoritedAnimalNames.where((name) {  // GANTI
        return name != currentName;             // GANTI
      }).toList();

      setState(() {
        _favoritedAnimalNames = newFavoritedAnimalNames;         // GANTI
      });
    } else {
      final newFavoritedAnimalNames = [..._favoritedAnimalNames]; // GANTI + perbaiki bug
      newFavoritedAnimalNames.add(currentName);  // GANTI

      setState(() {
        _favoritedAnimalNames = newFavoritedAnimalNames;         // GANTI
      });
    }
  }

  bool _isFavorited(String name) {               // GANTI: int → String
    return _favoritedAnimalNames.contains(name); // GANTI
  }

  @override
  void initState() {
    super.initState();
    _animals = dummyGames;                     // GANTI
    _filteredAnimals = dummyGames;             // GANTI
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
          padding: const EdgeInsets.fromLTRB(20, 50, 20, 15),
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
                      hintText: 'Tiger, Mammal...',              // GANTI
                      hintStyle: GoogleFonts.poppins(
                        color: Colors.grey.shade400,
                      ),
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(16)),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(16)),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(16)),
                        borderSide: BorderSide(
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
              Expanded(child: _buildGameList()),                 // GANTI: Container dihapus
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGameList() {
    return CardList(
      animals: _filteredAnimals,                  // GANTI
      onFavoriteTab: _toogleFavorite,
      isFavorited: _isFavorited,
    );
  }
}