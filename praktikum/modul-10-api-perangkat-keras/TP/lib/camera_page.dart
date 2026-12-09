// import 'package:camera/camera.dart';
// import 'package:flutter/material.dart';

// class CameraPage extends StatefulWidget {
//   const CameraPage({super.key, required this.cameras});

//   final List<CameraDescription> cameras;

//   @override
//   State<CameraPage> createState() => _CameraPageState();
// }

// class _CameraPageState extends State<CameraPage> {
//   CameraController? controller;
//   int cameraIndex = 0;
//   bool isSwitching = false;
//   String? errorMessage;

//   @override
//   void initState() {
//     super.initState();
//     if (widget.cameras.isNotEmpty) {
//       initCamera();
//     }
//   }

//   Future<void> initCamera() async {
//     final cameraController = CameraController(
//       widget.cameras[cameraIndex],
//       ResolutionPreset.max,
//     );
//     controller = cameraController;

//     try {
//       await cameraController.initialize();
//     } on CameraException catch (e) {
//       errorMessage = 'Kamera gagal dibuka: ${e.description ?? e.code}';
//     }

//     if (!mounted) return;
//     setState(() {});
//   }

//   int? findNextCameraIndex() {
//     final current = widget.cameras[cameraIndex].lensDirection;
//     final target = current == CameraLensDirection.front
//         ? CameraLensDirection.back
//         : CameraLensDirection.front;

//     final index = widget.cameras.indexWhere(
//       (camera) => camera.lensDirection == target,
//     );
//     if (index != -1) return index;
//     if (widget.cameras.length > 1) {
//       return (cameraIndex + 1) % widget.cameras.length;
//     }
//     return null;
//   }

//   Future<void> switchCamera() async {
//     final cameraController = controller;
//     if (cameraController == null || isSwitching) return;

//     final nextIndex = findNextCameraIndex();
//     if (nextIndex == null) {
//       showMessage('Kamera lain tidak tersedia');
//       return;
//     }

//     setState(() => isSwitching = true);

//     try {
//       await cameraController.setDescription(widget.cameras[nextIndex]);
//       cameraIndex = nextIndex;
//     } on CameraException catch (e) {
//       showMessage('Gagal mengganti kamera: ${e.description ?? e.code}');
//     }

//     if (!mounted) return;
//     setState(() => isSwitching = false);
//   }

//   void showMessage(String message) {
//     ScaffoldMessenger.of(context)
//       ..hideCurrentSnackBar()
//       ..showSnackBar(SnackBar(content: Text(message)));
//   }

//   String activeCameraLabel() {
//     switch (widget.cameras[cameraIndex].lensDirection) {
//       case CameraLensDirection.front:
//         return 'Depan';
//       case CameraLensDirection.back:
//         return 'Belakang';
//       case CameraLensDirection.external:
//         return 'Eksternal';
//     }
//   }

//   @override
//   void dispose() {
//     controller?.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Camera Preview')),
//       body: buildBody(),
//     );
//   }

//   Widget buildBody() {
//     if (widget.cameras.isEmpty) {
//       return const Center(child: Text('Tidak ada kamera yang tersedia'));
//     }

//     if (errorMessage != null) {
//       return Center(
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Text(errorMessage!, textAlign: TextAlign.center),
//         ),
//       );
//     }

//     final cameraController = controller;
//     if (cameraController == null || !cameraController.value.isInitialized) {
//       return const Center(child: CircularProgressIndicator());
//     }

//     return Column(
//       children: [
//         Expanded(
//           child: Center(
//             child: Stack(
//               alignment: Alignment.bottomCenter,
//               children: [
//                 CameraPreview(cameraController),
//                 Padding(
//                   padding: const EdgeInsets.only(bottom: 24),
//                   child: ElevatedButton.icon(
//                     onPressed: isSwitching ? null : switchCamera,
//                     icon: isSwitching
//                         ? const SizedBox(
//                             width: 18,
//                             height: 18,
//                             child: CircularProgressIndicator(strokeWidth: 2),
//                           )
//                         : const Icon(Icons.cameraswitch),
//                     label: const Text('Switch Camera'),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.white,
//                       foregroundColor: Colors.black87,
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 20,
//                         vertical: 12,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         Padding(
//           padding: const EdgeInsets.symmetric(vertical: 16),
//           child: Text(
//             'Kamera aktif: ${activeCameraLabel()}',
//             style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//           ),
//         ),
//       ],
//     );
//   }
// }
