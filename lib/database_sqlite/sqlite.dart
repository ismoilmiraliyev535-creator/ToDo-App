import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:todo_app/models_bs_logic/todo.dart';

class LocalDatasource {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final path = join(await getDatabasesPath(), 'todos.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE todos (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            description TEXT,
            isCompleted INTEGER NOT NULL DEFAULT 0,
            time TEXT NOT NULL,
            priority TEXT NOT NULL DEFAULT 'medium',
            category TEXT NOT NULL DEFAULT 'general',
            isArchived INTEGER NOT NULL DEFAULT 0
          )
        ''');
      },
    );
  }

  // Qo'shish // ADD
  Future<int> addTodo(Todo todo) async {
    final db = await database;
    return await db.insert('todos', todo.toMap());
  }

  // Barchasini olish // Take ALL
  Future<List<Todo>> getTodos() async {
    final db = await database;
    final maps = await db.query(
      'todos', 
      orderBy: 'time ASC');
    return maps.map((map) => Todo.fromMap(map)).toList();
  }

  // Yangilash // Renew
  Future<void> updateTodo(Todo todo) async {
    final db = await database;
    await db.update(
      'todos',
      todo.toMap(),
      where: 'id = ?',
      whereArgs: [todo.id],
    );
  }

  // O'chirish // Delete
  Future<void> deleteTodo(int id) async {
    final db = await database;
    await db.delete(
      'todos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}