// import 'package:flutter/material.dart';

// class ItemCard extends StatelessWidget {
//   const ItemCard({super.key, required this.item});

//   final Map<String, dynamic> item;

//   @override
//   Widget build(BuildContext context) {
//     final description = item['description'] as String? ?? '';
//     return Card(
//       margin: const EdgeInsets.only(bottom: 12),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               item['title'] as String,
//               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             if (description.isNotEmpty) ...[
//               const SizedBox(height: 6),
//               Text(description, style: TextStyle(color: Colors.grey[700])),
//             ],
//             const SizedBox(height: 8),
//             Text(
//               item['createdAt'].toString(),
//               style: const TextStyle(fontSize: 12, color: Colors.grey),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
