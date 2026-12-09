// import 'package:path/path.dart';
// import 'package:sqflite/sqflite.dart' as sql;

// class SQLHelper {
//   static const String databaseName = 'jurnal_modul11.db';

//   static Future<sql.Database> db() async {
//     final databasePath = await sql.getDatabasesPath();
//     return sql.openDatabase(
//       join(databasePath, databaseName),
//       version: 1,
//       onCreate: (sql.Database database, int version) async {
//         await createTable(database);
//       },
//     );
//   }

//   static Future<void> createTable(sql.Database database) async {
//     await database.execute('''
//       CREATE TABLE items(
//         id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
//         title TEXT NOT NULL,
//         description TEXT,
//         createdAt TIMESTAMP NOT NULL DEFAULT (datetime('now', 'localtime'))
//       )
//     ''');
//   }

//   static Future<int> addItem(String title, String? description) async {
//     final database = await SQLHelper.db();
//     final data = {'title': title, 'description': description};
//     return database.insert(
//       'items',
//       data,
//       conflictAlgorithm: sql.ConflictAlgorithm.replace,
//     );
//   }

//   static Future<List<Map<String, dynamic>>> readItem() async {
//     final database = await SQLHelper.db();
//     return database.query('items', orderBy: 'id DESC');
//   }

//   static Future<int> updateItem(
//     int id,
//     String title,
//     String? description,
//   ) async {
//     final database = await SQLHelper.db();
//     final data = {
//       'title': title,
//       'description': description,
//       'createdAt': DateTime.now().toString(),
//     };
//     return database.update('items', data, where: 'id = ?', whereArgs: [id]);
//   }

//   static Future<int> deleteItem(int id) async {
//     final database = await SQLHelper.db();
//     return database.delete('items', where: 'id = ?', whereArgs: [id]);
//   }
// }
