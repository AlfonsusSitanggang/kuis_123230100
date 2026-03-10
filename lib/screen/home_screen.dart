import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:proyek_kuis/data/product_data.dart';
import 'package:proyek_kuis/model/product_model.dart';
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
  List<Product> _products = []; 
  List<Product> _filteredProducts = []; 
  List<String> _favoritedProductNames = []; 

  void _filterproduct(String value) {
    List<Product> results = []; 
    results = _products.where((product) {
      return product.name.toLowerCase().contains(value.toLowerCase());
    }).toList();

    setState(() {
      _filteredProducts = results;
    });
  }

  void _toogleFavorite(String currentName) {
    if (_favoritedProductNames.contains(currentName)) {
      // 
      final newFavoritedProductNames = _favoritedProductNames.where((name) {
        // 
        return name != currentName; 
      }).toList();

      setState(() {
        _favoritedProductNames = newFavoritedProductNames; 
      });
    } else {
      final newFavoritedProductNames = [
        ..._favoritedProductNames,
      ]; 
      newFavoritedProductNames.add(currentName); 

      setState(() {
        _favoritedProductNames = newFavoritedProductNames; 
      });
    }
  }

  bool _isFavorited(String name) {
    return _favoritedProductNames.contains(name); 
  }

  @override
  void initState() {
    super.initState();
    _products = dummyProducts; 
    _filteredProducts = dummyProducts; 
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
                    onChanged: _filterproduct,
                    decoration: InputDecoration(
                      label: Text('Pencarian', style: GoogleFonts.poppins()),
                      hintText: 'Wireless, Mechanical...',  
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
              Expanded(child: _buildGameList()), 
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGameList() {
    return CardList(
      products: _filteredProducts,  
      onFavoriteTab: _toogleFavorite,
      isFavorited: _isFavorited,
    );
  }
}
