import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'task.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  // Database reference
  static Database? _database;

  // Database
  static const String _databaseName = 'todo_database.db';
  static const int _databaseVersion = 1;
  static const String _tableName = 'tasks';

  // Get or initialize the database
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initializeDB();
    return _database!;
  }

  // Initialize
  Future<Database> _initializeDB() async {
    String databasePath = await getDatabasesPath();

    String path = join(databasePath, _databaseName);

    // Open (or create)
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _createTable,
    );
  }

  // Create
  Future<void> _createTable(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $_tableName (
        id          INTEGER PRIMARY KEY AUTOINCREMENT,
        title       TEXT    NOT NULL,
        description TEXT    NOT NULL,
        isComplete  INTEGER NOT NULL DEFAULT 0
      )
    ''');
  }

  // Insert
  Future<int> insertTask(Task task) async {
    final Database db = await database;
    return await db.insert(
      _tableName,
      task.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // READ
  Future<List<Task>> getAllTasks() async {
    final Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      _tableName,
      orderBy: 'id DESC',
    );
    // Convert
    return List.generate(maps.length, (i) => Task.fromMap(maps[i]));
  }

  // READ (FILTER)
  Future<List<Task>> getTasksByStatus(int isComplete) async {
    final Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      _tableName,
      where: 'isComplete = ?',
      whereArgs: [isComplete],
      orderBy: 'id DESC',
    );
    return List.generate(maps.length, (i) => Task.fromMap(maps[i]));
  }

  // Update
  Future<int> updateTask(Task task) async {
    final Database db = await database;
    return await db.update(
      _tableName,
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  // Remove
  Future<int> deleteTask(int id) async {
    final Database db = await database;
    return await db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Delete
  Future<int> deleteCompletedTasks() async {
    final Database db = await database;
    return await db.delete(
      _tableName,
      where: 'isComplete = ?',
      whereArgs: [1],
    );
  }

  // Close
  Future<void> closeDatabase() async {
    final Database db = await database;
    await db.close();
    _database = null;
  }
}
