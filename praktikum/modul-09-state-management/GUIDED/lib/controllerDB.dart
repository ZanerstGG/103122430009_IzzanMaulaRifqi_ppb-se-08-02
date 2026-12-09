// import 'package:get/get.dart';
// import 'package:flutter_praktikum/connectionDB.dart';

// class Controllerdb extends GetxController {
//   RxBool isLoading = true.obs;
//   RxList<Map<String, dynamic>> fetchData = <Map<String, dynamic>>[].obs;

//   Future<int> insertMahasiswa(String nama, String nim) async {
//     final db = await Connectiondb.db();
//     Map<String, dynamic> data = {"nama": nama, "nim": nim};

//     return await db.insert("mahasiswa", data);
//   }

//   Future<void> getMahasiswa() async {
//     final db = await Connectiondb.db();
//     fetchData.value = await db.query("mahasiswa", orderBy: "nim");
//   }

//   Future<int> updateMahasiswa(int id, String nama, String nim) async {
//     final db = await Connectiondb.db();
//     Map<String, dynamic> data = {"nama": nama, "nim": nim};

//     return await db.update("mahasiswa", data, where: "id = ?", whereArgs: [id]);
//   }

//   Future<void> deleteMahasiswa(int id) async {
//     final db = await Connectiondb.db();
//     await db.delete("mahasiswa", where: "id = ?", whereArgs: [id]);
//   }
// }
