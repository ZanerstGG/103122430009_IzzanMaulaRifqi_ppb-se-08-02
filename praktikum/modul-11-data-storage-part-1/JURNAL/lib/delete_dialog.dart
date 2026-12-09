// import 'package:flutter/material.dart';

// Future<bool> showDeleteDialog(BuildContext context) async {
//   final result = await showDialog<bool>(
//     context: context,
//     builder: (context) => AlertDialog(
//       title: const Text('Hapus Data'),
//       content: const Text('Apakah kamu yakin ingin menghapus data ini?'),
//       actions: [
//         TextButton(
//           onPressed: () => Navigator.of(context).pop(false),
//           child: const Text('Batal'),
//         ),
//         FilledButton(
//           style: FilledButton.styleFrom(backgroundColor: Colors.red),
//           onPressed: () => Navigator.of(context).pop(true),
//           child: const Text('Hapus'),
//         ),
//       ],
//     ),
//   );
//   return result ?? false;
// }
