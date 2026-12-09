// import 'package:flutter/material.dart';

// class ItemCard extends StatelessWidget {
//   const ItemCard({
//     super.key,
//     required this.item,
//     required this.onEdit,
//     required this.onDelete,
//   });

//   final Map<String, dynamic> item;
//   final VoidCallback onEdit;
//   final VoidCallback onDelete;

//   @override
//   Widget build(BuildContext context) {
//     final description = item['description'] as String? ?? '';
//     return Card(
//       margin: const EdgeInsets.only(bottom: 12),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.fromLTRB(16, 8, 8, 16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Expanded(
//                   child: Text(
//                     item['title'] as String,
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//                 IconButton(
//                   tooltip: 'Edit',
//                   onPressed: onEdit,
//                   icon: const Icon(Icons.edit, color: Colors.blue),
//                 ),
//                 IconButton(
//                   tooltip: 'Delete',
//                   onPressed: onDelete,
//                   icon: const Icon(Icons.delete, color: Colors.red),
//                 ),
//               ],
//             ),
//             if (description.isNotEmpty) ...[
//               Text(description, style: TextStyle(color: Colors.grey[700])),
//               const SizedBox(height: 8),
//             ],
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
