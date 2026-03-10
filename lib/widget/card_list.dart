import 'package:flutter/material.dart';
import 'package:proyek_kuis/model/product_model.dart';
import 'package:proyek_kuis/widget/card_animal.dart';     

class CardList extends StatelessWidget {
  final List<Product> products;                             
  final Function(String) isFavorited;                    
  final Function(String) onFavoriteTab;                   
  
  const CardList({
    super.key,
    required this.products,                               
    required this.onFavoriteTab,
    required this.isFavorited,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      physics: const BouncingScrollPhysics(),
      itemCount: products.length,                           
      itemBuilder: (context, index) {
        return CardProduct(                                 
          product: products[index],                          
          onFavoriteTab: onFavoriteTab,
          isFavorited: isFavorited,
        );
      },
    );
  }
}