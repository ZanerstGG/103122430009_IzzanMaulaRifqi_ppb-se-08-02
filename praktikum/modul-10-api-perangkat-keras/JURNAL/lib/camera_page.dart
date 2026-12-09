// import 'dart:io';

// import 'package:camera/camera.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_praktikum/camera_controls.dart';
// import 'package:flutter_praktikum/photo_bottom_sheet.dart';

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
//   bool isCapturing = false;
//   XFile? capturedPhoto;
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
//     if (cameraController == null || isSwitching || isCapturing) return;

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

//   Future<void> capturePhoto() async {
//     final cameraController = controller;
//     if (cameraController == null || isSwitching || isCapturing) return;

//     setState(() => isCapturing = true);

//     try {
//       final photo = await cameraController.takePicture();
//       capturedPhoto = photo;
//     } on CameraException catch (e) {
//       showMessage('Gagal mengambil foto: ${e.description ?? e.code}');
//     }

//     if (!mounted) return;
//     setState(() => isCapturing = false);
//   }

//   void showMessage(String message) {
//     ScaffoldMessenger.of(context)
//       ..hideCurrentSnackBar()
//       ..showSnackBar(SnackBar(content: Text(message)));
//   }

//   @override
//   void dispose() {
//     controller?.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           'Modul 10',
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//       ),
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

//     final photo = capturedPhoto;

//     return Stack(
//       children: [
//         Positioned.fill(child: buildPreview(cameraController)),
//         if (photo != null)
//           Positioned(top: 16, right: 16, child: buildThumbnail(photo)),
//         Positioned(
//           left: 0,
//           right: 0,
//           bottom: 32,
//           child: CameraControls(
//             onSwitch: switchCamera,
//             onCapture: capturePhoto,
//             isSwitching: isSwitching,
//             isCapturing: isCapturing,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget buildPreview(CameraController cameraController) {
//     final size = cameraController.value.previewSize;
//     if (size == null) {
//       return Center(child: CameraPreview(cameraController));
//     }

//     return ClipRect(
//       child: FittedBox(
//         fit: BoxFit.cover,
//         child: SizedBox(
//           width: size.height,
//           height: size.width,
//           child: CameraPreview(cameraController),
//         ),
//       ),
//     );
//   }

//   Widget buildThumbnail(XFile photo) {
//     return GestureDetector(
//       key: const Key('thumbnail'),
//       onTap: () => showPhotoBottomSheet(context, photo.path),
//       child: Container(
//         decoration: BoxDecoration(
//           border: Border.all(color: Colors.white, width: 2),
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(8),
//           child: Image.file(
//             File(photo.path),
//             key: ValueKey(photo.path),
//             width: 72,
//             height: 96,
//             fit: BoxFit.cover,
//           ),
//         ),
//       ),
//     );
//   }
// }
