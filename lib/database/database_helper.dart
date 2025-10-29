import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static DatabaseHelper? _instance;
  DatabaseHelper._internal();
  static DatabaseHelper get instance =>
      _instance ??= DatabaseHelper._internal();

  Database? _db;
  Database get db => _db!;

  static const int _dbVersion = 2;
  static const String _dbName = 'database.db';

  Future<void> init() async {
    final path = join(await getDatabasesPath(), _dbName);

    _db = await openDatabase(
      path,
      version: _dbVersion,
      onCreate: (db, version) async {
        print('Creando base de datos v$version...');
        await _createTablesV1(db);
        await _createTablesV2(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        print('Actualizando base de datos de v$oldVersion a v$newVersion...');
        if (oldVersion < 2) {
          await _createTablesV2(db);
        }
        // Aquí puedes agregar más migraciones futuras:
        // if (oldVersion < 3) await _createTablesV3(db);
      },
    );
  }

  Future<void> _createTablesV1(Database db) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name VAARCHAR(255)
      )
    ''');
    print('✅ Tabla users creada');
  }

  Future<void> _createTablesV2(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS computadoras (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        tipo VAARCHAR(100),
        marca VAARCHAR(50),
        cpu VAARCHAR(50),
        ram VAARCHAR(50),
        hdd VAARCHAR(50)
      )
    ''');
    print('✅ Tabla computadoras creada');
  }
}
