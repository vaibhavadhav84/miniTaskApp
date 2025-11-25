import 'dart:async';
import 'package:mini_task_app/models/task.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class TaskDB {
  static final TaskDB _instance = TaskDB._internal();
  factory TaskDB() => _instance;
  TaskDB._internal();

  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, 'mini_tasks.db');
    // bumped version to 2 to allow migration to add new columns
    return await openDatabase(
      path,
      version: 2,
      onCreate: _onCreateDB,
      onUpgrade: _onUpgrade,
    );
  }

  // Create DB schema for new installs (includes remoteId + needsSync)
  Future _onCreateDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE tasks(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        remoteId TEXT,
        title TEXT NOT NULL,
        description TEXT,
        dueDate TEXT,
        priority INTEGER NOT NULL,
        isCompleted INTEGER NOT NULL,
        needsSync INTEGER NOT NULL DEFAULT 0
      )
    ''');
  }

  // Migration from version 1 -> 2: add remoteId and needsSync columns
  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // Add remoteId column (nullable)
      await db.execute('ALTER TABLE tasks ADD COLUMN remoteId TEXT;');
      // Add needsSync column with default 0 so existing rows are not null
      await db.execute(
        'ALTER TABLE tasks ADD COLUMN needsSync INTEGER NOT NULL DEFAULT 0;',
      );
    }
  }

  Future<Task> insertTask(Task task) async {
    final db = await database;
    final id = await db.insert('tasks', task.toMap());
    return task.copyWith(id: id);
  }

  Future<int> updateTask(Task task) async {
    final db = await database;
    return await db.update(
      'tasks',
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  Future<int> deleteTask(int id) async {
    final db = await database;
    return await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Task>> getAllTasks() async {
    final db = await database;
    final maps = await db.query(
      'tasks',
      orderBy: 'dueDate IS NULL, dueDate ASC',
    );
    return maps.map((taskMap) => Task.fromMap(taskMap)).toList();
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}
