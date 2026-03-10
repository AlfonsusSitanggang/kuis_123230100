// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:proyek_kuis/model/game.dart';
// import 'package:proyek_kuis/screen/detail_screen.dart';

// class CardGame extends StatelessWidget {
//   final Game game;
//   final Function(int) isFavorited;
//   final Function(int) onFavoriteTab;
//   const CardGame({super.key, required this.game, required this.onFavoriteTab, required this.isFavorited});

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => DetailScreen(game: game,onFavoriteTab: onFavoriteTab, isFavorited: isFavorited,)),
//         );
//       },
//       child: Container(
//         margin: const EdgeInsets.symmetric(vertical: 8),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(color: Colors.grey.shade200, width: 1),
//           boxShadow: [
//             BoxShadow(
//               color: const Color(0xFF6C63FF).withOpacity(0.08), //
//               blurRadius: 16,
//               offset: const Offset(0, 6),
//             ),
//           ],
//         ),
//         child: Column(
//           children: [
//             Container(
//               child: ClipRRect(
//                 borderRadius: const BorderRadius.only(
//                   topLeft: Radius.circular(20),
//                   topRight: Radius.circular(20),
//                 ),
//                 child: Image.network(
//                   game.image,
//                   width: double.infinity,
//                   height: 200,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 12),
//             Container(
//               decoration: BoxDecoration(),
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     game.name,
//                     style: GoogleFonts.poppins(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: const Color(0xFF2D2D3A),
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     game.description,
//                     style: GoogleFonts.poppins(
//                       fontSize: 13,
//                       color: Colors.grey.shade600,
//                       height: 1.5,
//                     ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 8),
//           ],
//         ),
//       ),
//     );
//   }
// }
