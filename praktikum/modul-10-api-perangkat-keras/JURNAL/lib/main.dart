// import 'package:camera/camera.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_praktikum/camera_page.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   List<CameraDescription> cameras;
//   try {
//     cameras = await availableCameras();
//   } on CameraException {
//     cameras = [];
//   }

//   runApp(CameraApp(cameras: cameras));
// }

// class CameraApp extends StatelessWidget {
//   const CameraApp({super.key, required this.cameras});

//   final List<CameraDescription> cameras;

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(useMaterial3: true),
//       home: CameraPage(cameras: cameras),
//     );
//   }
// }
