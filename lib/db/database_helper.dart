import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    try {
      String path = join(await getDatabasesPath(), 'usuarios.db');
      return await openDatabase(
        path,
        version: 1,
        onCreate: (Database db, int version) async {
          await db.execute('''
            CREATE TABLE usuarios(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              usuario TEXT NOT NULL,
              password TEXT NOT NULL
            )
          ''');
          // Insertar usuario por defecto
          await db.insert('usuarios', {
            'usuario': 'admin',
            'password': '1234',
          });
        },
      );
    } catch (e) {
      print('Error al inicializar la base de datos: $e');
      rethrow;
    }
  }

  Future<bool> validarUsuario(String usuario, String password) async {
    try {
      final db = await database;
      final List<Map<String, dynamic>> result = await db.query(
        'usuarios',
        where: 'usuario = ? AND password = ?',
        whereArgs: [usuario, password],
      );
      return result.isNotEmpty;
    } catch (e) {
      print('Error al validar usuario: $e');
      return false;
    }
  }
}
