import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper{
   static Database?database;

 static  Future<void> getDataBase()async{
      if(database==null){
        var dbpath=await getDatabasesPath();
        var dbname=join(dbpath,"suraj");
        database=await openDatabase(dbname,version: 1,onCreate: (db, version) {
          db.execute("CREATE TABLE student(id INTEGER PRIMARY KEY AUTOINCREMENT,name TEXT,email TEXT,image TEXT)");
        },);
      }
   }

   static Future<void> insertData(Map<String,dynamic> data)async{
      await getDataBase();
      database?.insert("student", data);
   }

   static Future<List<Map<String, dynamic>>?> viewData()async{
     await getDataBase();
     return database?.query("student");
   }

   static Future<void> deleteData(int id)async{
     await getDataBase();
    await database?.delete("student",where: "id=?",whereArgs: [id]);
   }

   static Future<void> updateData(int id,Map<String,dynamic> data)async{
     await getDataBase();
    await database?.update("student", data,where: "id=?",whereArgs: [id]);
   }
}