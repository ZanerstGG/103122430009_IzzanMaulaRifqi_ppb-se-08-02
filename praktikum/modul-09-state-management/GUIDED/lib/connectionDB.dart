// import 'package:sqflite/sqflite.dart' as sql;


// class Connectiondb {
//   static Future<void> createTable(sql.Database database) async {
//     database.execute(""" CREATE TABLE mahasiswa (
//     nama TEXT,
//     nim TEXT
//     createAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
//     )
//     """);
//   }

//   static Future<sql.Database> db() async{
//     return sql.openDatabase(
//       "dataMahasiswa.db",
//       onCreate: (sql.Database database, version) async =>
//         await createTable(database),
//     );
//   }
// }