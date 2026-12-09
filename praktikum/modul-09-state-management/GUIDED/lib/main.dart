// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:flutter_praktikum/controllerDB.dart';
// import 'package:flutter_praktikum/counter.dart';

// void main() {
//   runApp(const MainApp());
// }

// class MainApp extends StatelessWidget {
//   const MainApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     Controllerdb controllerdb = Get.put(Controllerdb());

//     return GetMaterialApp(
//       home: Scaffold(
//         body: Obx(
//           () => ListView.builder(
//             itemCount: controllerdb.fetchData.length,
//             itemBuilder: (context, index) => ListTile(
//               title: Text(controllerdb.fetchData[index]['nama']),
//               subtitle: Text(controllerdb.fetchData[index]['nim']),
//               trailing: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   IconButton(
//                     onPressed: () {
//                       controllerdb.updateMahasiswa(
//                         controllerdb.fetchData[index]['id'],
//                         "Rizkyadhafin",
//                         "103112400225",
//                       );
//                       controllerdb.getMahasiswa();
//                     },
//                     icon: Icon(Icons.edit),
//                   ),
//                   IconButton(
//                     onPressed: () {
//                       controllerdb.deleteMahasiswa(
//                         controllerdb.fetchData[index]['id'],
//                       );
//                       controllerdb.getMahasiswa();
//                     },
//                     icon: Icon(Icons.delete),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//         floatingActionButton: FloatingActionButton(
//           child: Icon(Icons.add),
//           onPressed: () {
//             controllerdb.insertMahasiswa("Aflah", "10311240045");
//             controllerdb.getMahasiswa();
//           },
//         ),
//       ),
//     );
//   }
// }
