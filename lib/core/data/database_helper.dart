import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  DatabaseHelper._();

  static final DatabaseHelper instance = DatabaseHelper._();

  static Database? _database;

  static const String _dbName = 'fashion_shop.db';
  static const int _dbVersion = 1;

  // Table names
  static const String tableCart = 'cart';
  static const String tableFavorites = 'favorites';
  static const String tableUsers = 'users';

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);

    return openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableCart (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        product_id TEXT NOT NULL,
        name TEXT NOT NULL,
        image_url TEXT NOT NULL,
        price REAL NOT NULL,
        discount_price REAL,
        quantity INTEGER NOT NULL DEFAULT 1,
        created_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE $tableFavorites (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        product_id TEXT NOT NULL UNIQUE,
        name TEXT NOT NULL,
        image_url TEXT NOT NULL,
        price REAL NOT NULL,
        discount_price REAL,
        category TEXT NOT NULL,
        rating REAL NOT NULL DEFAULT 0,
        added_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE $tableUsers (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        email TEXT NOT NULL UNIQUE,
        password_hash TEXT NOT NULL,
        display_name TEXT,
        phone TEXT,
        avatar_url TEXT,
        created_at TEXT NOT NULL
      )
    ''');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Handle migrations here
  }

  // --- Cart operations ---

  Future<int> insertCartItem(Map<String, dynamic> item) async {
    final db = await database;
    return db.insert(
      tableCart,
      item,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getCartItems() async {
    final db = await database;
    return db.query(tableCart, orderBy: 'created_at DESC');
  }

  Future<int> updateCartItemQuantity(int id, int quantity) async {
    final db = await database;
    return db.update(
      tableCart,
      {'quantity': quantity},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteCartItem(int id) async {
    final db = await database;
    return db.delete(tableCart, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> clearCart() async {
    final db = await database;
    return db.delete(tableCart);
  }

  // --- Favorites operations ---

  Future<int> insertFavorite(Map<String, dynamic> item) async {
    final db = await database;
    return db.insert(
      tableFavorites,
      item,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getFavorites() async {
    final db = await database;
    return db.query(tableFavorites, orderBy: 'added_at DESC');
  }

  Future<bool> isFavorite(String productId) async {
    final db = await database;
    final result = await db.query(
      tableFavorites,
      where: 'product_id = ?',
      whereArgs: [productId],
    );
    return result.isNotEmpty;
  }

  Future<int> deleteFavorite(String productId) async {
    final db = await database;
    return db.delete(
      tableFavorites,
      where: 'product_id = ?',
      whereArgs: [productId],
    );
  }

  Future<int> clearFavorites() async {
    final db = await database;
    return db.delete(tableFavorites);
  }

  // --- User operations ---

  Future<int> insertUser(Map<String, dynamic> user) async {
    final db = await database;
    return db.insert(
      tableUsers,
      user,
      conflictAlgorithm: ConflictAlgorithm.fail,
    );
  }

  Future<Map<String, dynamic>?> getUserByEmail(String email) async {
    final db = await database;
    final result = await db.query(
      tableUsers,
      where: 'email = ?',
      whereArgs: [email],
    );
    return result.isNotEmpty ? result.first : null;
  }

  Future<int> updateUser(int id, Map<String, dynamic> data) async {
    final db = await database;
    return db.update(tableUsers, data, where: 'id = ?', whereArgs: [id]);
  }

  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}
