import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/grocery_item.dart';

/// SQLite database service for grocery items
class DatabaseService {
  static Database? _database;
  static const String _tableName = 'grocery_items';
  
  /// Get database instance (singleton pattern)
  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  /// Initialize database
  static Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'grocery_list.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDatabase,
    );
  }

  /// Create database tables
  static Future<void> _createDatabase(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $_tableName (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        isBought INTEGER NOT NULL DEFAULT 0,
        uid TEXT NOT NULL,
        createdAt TEXT NOT NULL
      )
    ''');
  }

  /// Add a new grocery item
  static Future<String> addGroceryItem(GroceryItem item) async {
    final db = await database;
    
    // Generate unique ID if not provided
    final id = item.id.isEmpty ? DateTime.now().millisecondsSinceEpoch.toString() : item.id;
    
    final itemWithId = item.copyWith(id: id);
    
    await db.insert(
      _tableName,
      itemWithId.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    
    return id;
  }

  /// Get all grocery items for a specific user
  static Future<List<GroceryItem>> getGroceryItems(String userId) async {
    final db = await database;
    
    final List<Map<String, dynamic>> maps = await db.query(
      _tableName,
      where: 'uid = ?',
      whereArgs: [userId],
      orderBy: 'createdAt ASC',
    );

    return List.generate(maps.length, (i) {
      return GroceryItem.fromMap(maps[i]);
    });
  }

  /// Update a grocery item
  static Future<void> updateGroceryItem(GroceryItem item) async {
    final db = await database;
    
    await db.update(
      _tableName,
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  /// Delete a grocery item
  static Future<void> deleteGroceryItem(String itemId) async {
    final db = await database;
    
    await db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: [itemId],
    );
  }

  /// Toggle the bought status of an item
  static Future<void> toggleItemBought(String itemId) async {
    final db = await database;
    
    // First get the current item
    final List<Map<String, dynamic>> maps = await db.query(
      _tableName,
      where: 'id = ?',
      whereArgs: [itemId],
      limit: 1,
    );
    
    if (maps.isNotEmpty) {
      final currentItem = GroceryItem.fromMap(maps.first);
      final updatedItem = currentItem.copyWith(isBought: !currentItem.isBought);
      await updateGroceryItem(updatedItem);
    }
  }

  /// Delete all items for a specific user
  static Future<void> deleteAllUserItems(String userId) async {
    final db = await database;
    
    await db.delete(
      _tableName,
      where: 'uid = ?',
      whereArgs: [userId],
    );
  }

  /// Get count of items for a user
  static Future<int> getItemCount(String userId) async {
    final db = await database;
    
    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM $_tableName WHERE uid = ?',
      [userId],
    );
    
    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// Get count of bought items for a user
  static Future<int> getBoughtItemCount(String userId) async {
    final db = await database;
    
    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM $_tableName WHERE uid = ? AND isBought = 1',
      [userId],
    );
    
    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// Search items by title
  static Future<List<GroceryItem>> searchItems(String userId, String query) async {
    final db = await database;
    
    final List<Map<String, dynamic>> maps = await db.query(
      _tableName,
      where: 'uid = ? AND title LIKE ?',
      whereArgs: [userId, '%$query%'],
      orderBy: 'createdAt ASC',
    );

    return List.generate(maps.length, (i) {
      return GroceryItem.fromMap(maps[i]);
    });
  }

  /// Close database connection
  static Future<void> closeDatabase() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }

  /// Delete database (for testing/development)
  static Future<void> deleteDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'grocery_list.db');
    
    await closeDatabase();
    await databaseFactory.deleteDatabase(path);
  }

  /// Get database statistics
  static Future<Map<String, int>> getDatabaseStats(String userId) async {
    final totalItems = await getItemCount(userId);
    final boughtItems = await getBoughtItemCount(userId);
    
    return {
      'total': totalItems,
      'bought': boughtItems,
      'remaining': totalItems - boughtItems,
    };
  }
}
