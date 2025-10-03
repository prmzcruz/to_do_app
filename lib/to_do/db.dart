import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper{
  static  final DatabaseHelper instance = DatabaseHelper._internal();

  static Database? db;

  DatabaseHelper._internal();

  Future<Database> get databse async {
    if(db != null) return db!;
    db = await _initDb();
    return db!;
  }

  Future <Database> _initDb() async {
    String dbpath = await getDatabasesPath();
    String path = join(dbpath, "todo.db");

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async{
        await db.execute(''' CREATE TABLE todos(id INTEGER PRIMARY KEY AUTOINCREMENT,title TEXT NOT NULL, content TEXT NOT NULL)''');
      }
    );
  }

  Future<int> inserTask (String title,String content) async{
    final db = await databse;
    return await db.insert('todos', {'title':title, 'content': content});
  }

  Future<List<Map<String,dynamic>>> getTasks() async{
    final db = await databse;
    return await db.query('todos');
  }

  Future<int> deleteTask(int id) async{
    final db = await databse;
    return await db.delete('todos', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> updateTask(int id, String title, String content) async {
    final db = await databse;
    return await db.update(
      'todos',
      {
        'title': title,
        'content': content,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}