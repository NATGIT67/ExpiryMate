import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

// Local SQLite database (prepared for Work 3, not used by the pages yet).
// Keeps an offline copy of the user's items and the reminder settings, so
// local notifications can be scheduled without internet.
// Schema is documented in database/sqlite_schema.sql (for Report 2).
class DBHelper {
  static final DBHelper instance = DBHelper._init();
  static Database? _database;

  DBHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('expirymate.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE categories (
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL,
        name_en TEXT,
        icon_name TEXT,
        color_value INTEGER,
        form_type TEXT NOT NULL DEFAULT 'expiry',
        default_notify_days INTEGER NOT NULL DEFAULT 3,
        is_built_in INTEGER NOT NULL DEFAULT 0,
        page_key TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE subcategories (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        category_id INTEGER NOT NULL,
        name TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE items (
        id INTEGER PRIMARY KEY,
        category_id INTEGER NOT NULL,
        subcategory TEXT,
        name TEXT NOT NULL,
        image_name TEXT,
        logo_text TEXT,
        logo_color INTEGER,
        logo_text_color INTEGER,
        expiry_date TEXT NOT NULL,
        purchase_date TEXT,
        quantity INTEGER,
        unit TEXT,
        storage TEXT,
        price REAL,
        billing_cycle TEXT,
        brand TEXT,
        opened_date TEXT,
        pao_months INTEGER,
        warranty_months INTEGER,
        shop TEXT,
        detail TEXT,
        auto_renew INTEGER NOT NULL DEFAULT 0,
        notify_days_before INTEGER NOT NULL DEFAULT 3,
        note TEXT,
        status TEXT NOT NULL DEFAULT 'active',
        is_synced INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE notification_settings (
        key TEXT PRIMARY KEY,
        title TEXT,
        subtitle TEXT,
        enabled INTEGER NOT NULL DEFAULT 1,
        days_before INTEGER NOT NULL DEFAULT 3
      )
    ''');

    await db.execute('''
      CREATE TABLE notifications (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        item_id INTEGER,
        title TEXT NOT NULL,
        body TEXT,
        image_name TEXT,
        type TEXT,
        created_at TEXT NOT NULL,
        is_read INTEGER NOT NULL DEFAULT 0
      )
    ''');
  }

  // ---------- items ----------

  Future<int> insertItem(Map<String, dynamic> item) async {
    final db = await instance.database;
    return await db.insert(
      'items',
      item,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getItems() async {
    final db = await instance.database;
    return await db.query(
      'items',
      where: 'status = ?',
      whereArgs: ['active'],
      orderBy: 'expiry_date ASC',
    );
  }

  Future<List<Map<String, dynamic>>> getItemsByCategory(int categoryId) async {
    final db = await instance.database;
    return await db.query(
      'items',
      where: 'category_id = ? AND status = ?',
      whereArgs: [categoryId, 'active'],
      orderBy: 'expiry_date ASC',
    );
  }

  Future<int> updateItem(int id, Map<String, dynamic> values) async {
    final db = await instance.database;
    return await db.update('items', values, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteItem(int id) async {
    final db = await instance.database;
    return await db.delete('items', where: 'id = ?', whereArgs: [id]);
  }

  // ---------- notification settings ----------

  Future<int> saveSetting(Map<String, dynamic> setting) async {
    final db = await instance.database;
    return await db.insert(
      'notification_settings',
      setting,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getSettings() async {
    final db = await instance.database;
    return await db.query('notification_settings');
  }
}
