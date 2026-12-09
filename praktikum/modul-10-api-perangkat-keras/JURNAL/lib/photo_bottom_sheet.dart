// import 'dart:io';

// import 'package:flutter/material.dart';

// Future<void> showPhotoBottomSheet(BuildContext context, String path) {
//   return showModalBottomSheet<void>(
//     context: context,
//     isScrollControlled: true,
//     backgroundColor: Colors.transparent,
//     builder: (context) => PhotoBottomSheet(path: path),
//   );
// }

// class PhotoBottomSheet extends StatelessWidget {
//   const PhotoBottomSheet({super.key, required this.path});

//   final String path;

//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;

//     return SafeArea(
//       child: Container(
//         margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//         padding: const EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(24),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.circular(16),
//               child: Image.file(
//                 File(path),
//                 key: const Key('photo-sheet-image'),
//                 width: double.infinity,
//                 height: height * 0.6,
//                 fit: BoxFit.cover,
//               ),
//             ),
//             const SizedBox(height: 8),
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('Close'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
