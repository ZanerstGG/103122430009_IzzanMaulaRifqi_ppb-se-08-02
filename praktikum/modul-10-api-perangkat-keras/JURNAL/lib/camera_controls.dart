// import 'package:flutter/material.dart';

// class CameraControls extends StatelessWidget {
//   const CameraControls({
//     super.key,
//     required this.onSwitch,
//     required this.onCapture,
//     this.isSwitching = false,
//     this.isCapturing = false,
//   });

//   final VoidCallback onSwitch;
//   final VoidCallback onCapture;
//   final bool isSwitching;
//   final bool isCapturing;

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: Center(
//             child: IconButton(
//               tooltip: 'Switch Camera',
//               onPressed: isSwitching ? null : onSwitch,
//               icon: isSwitching
//                   ? const SizedBox(
//                       width: 28,
//                       height: 28,
//                       child: CircularProgressIndicator(
//                         strokeWidth: 2,
//                         color: Colors.white,
//                       ),
//                     )
//                   : const Icon(
//                       Icons.cameraswitch_outlined,
//                       color: Colors.white,
//                       size: 32,
//                     ),
//             ),
//           ),
//         ),
//         Tooltip(
//           message: 'Capture',
//           child: GestureDetector(
//             onTap: isCapturing ? null : onCapture,
//             child: Container(
//               width: 76,
//               height: 76,
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 border: Border.all(color: Colors.white, width: 4),
//               ),
//               child: isCapturing
//                   ? const CircularProgressIndicator(
//                       strokeWidth: 2,
//                       color: Colors.white,
//                     )
//                   : null,
//             ),
//           ),
//         ),
//         const Expanded(child: SizedBox()),
//       ],
//     );
//   }
// }
