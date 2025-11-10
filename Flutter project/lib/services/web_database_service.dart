import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/grocery_item.dart';

/// Web-compatible database service using SharedPreferences
/// This replaces SQLite for web deployment compatibility
class WebDatabaseService {
  static const String _itemsKey = 'grocery_items';
  
  /// Add a new grocery item
  static Future<String> addGroceryItem(GroceryItem item) async {
    try {
      // Generate unique ID if not provided
      final id = item.id.isEmpty ? DateTime.now().millisecondsSinceEpoch.toString() : item.id;
      
      // Get existing items
      final items = await getGroceryItems(item.uid);
      
      // Create new item with ID
      final itemWithId = item.copyWith(id: id);
      
      // Add to list
      items.add(itemWithId);
      
      // Save back to storage
      await _saveItemsForUser(item.uid, items);
      
      return id;
    } catch (e) {
      throw Exception('Failed to add grocery item: $e');
    }
  }

  /// Get all grocery items for a specific user
  static Future<List<GroceryItem>> getGroceryItems(String userId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = '${_itemsKey}_$userId';
      final itemsJson = prefs.getString(key) ?? '[]';
      
      final List<dynamic> itemsList = json.decode(itemsJson);
      
      return itemsList.map((item) => GroceryItem.fromMap(Map<String, dynamic>.from(item))).toList();
    } catch (e) {
      // Return empty list if there's an error
      return [];
    }
  }

  /// Update a grocery item
  static Future<void> updateGroceryItem(GroceryItem item) async {
    try {
      final items = await getGroceryItems(item.uid);
      
      // Find and update the item
      final index = items.indexWhere((i) => i.id == item.id);
      if (index != -1) {
        items[index] = item;
        await _saveItemsForUser(item.uid, items);
      }
    } catch (e) {
      throw Exception('Failed to update grocery item: $e');
    }
  }

  /// Delete a grocery item
  static Future<void> deleteGroceryItem(String itemId, String userId) async {
    try {
      final items = await getGroceryItems(userId);
      
      // Remove the item
      items.removeWhere((item) => item.id == itemId);
      
      await _saveItemsForUser(userId, items);
    } catch (e) {
      throw Exception('Failed to delete grocery item: $e');
    }
  }

  /// Toggle the bought status of an item
  static Future<void> toggleItemBought(String itemId, String userId) async {
    try {
      final items = await getGroceryItems(userId);
      
      // Find and toggle the item
      final index = items.indexWhere((item) => item.id == itemId);
      if (index != -1) {
        final currentItem = items[index];
        items[index] = currentItem.copyWith(isBought: !currentItem.isBought);
        await _saveItemsForUser(userId, items);
      }
    } catch (e) {
      throw Exception('Failed to toggle item status: $e');
    }
  }

  /// Delete all items for a specific user
  static Future<void> deleteAllUserItems(String userId) async {
    try {
      await _saveItemsForUser(userId, []);
    } catch (e) {
      throw Exception('Failed to delete all items: $e');
    }
  }

  /// Get count of items for a user
  static Future<int> getItemCount(String userId) async {
    try {
      final items = await getGroceryItems(userId);
      return items.length;
    } catch (e) {
      return 0;
    }
  }

  /// Get count of bought items for a user
  static Future<int> getBoughtItemCount(String userId) async {
    try {
      final items = await getGroceryItems(userId);
      return items.where((item) => item.isBought).length;
    } catch (e) {
      return 0;
    }
  }

  /// Search items by title
  static Future<List<GroceryItem>> searchItems(String userId, String query) async {
    try {
      final items = await getGroceryItems(userId);
      
      if (query.isEmpty) return items;
      
      return items.where((item) => 
        item.title.toLowerCase().contains(query.toLowerCase())
      ).toList();
    } catch (e) {
      return [];
    }
  }

  /// Get database statistics
  static Future<Map<String, int>> getDatabaseStats(String userId) async {
    try {
      final totalItems = await getItemCount(userId);
      final boughtItems = await getBoughtItemCount(userId);
      
      return {
        'total': totalItems,
        'bought': boughtItems,
        'remaining': totalItems - boughtItems,
      };
    } catch (e) {
      return {
        'total': 0,
        'bought': 0,
        'remaining': 0,
      };
    }
  }

  /// Clear all data (for testing/development)
  static Future<void> clearAllData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final keys = prefs.getKeys().where((key) => key.startsWith(_itemsKey));
      
      for (final key in keys) {
        await prefs.remove(key);
      }
    } catch (e) {
      // Handle error silently for clear operation
    }
  }

  /// Private helper to save items for a user
  static Future<void> _saveItemsForUser(String userId, List<GroceryItem> items) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = '${_itemsKey}_$userId';
      
      // Sort items by creation date
      items.sort((a, b) => a.createdAt.compareTo(b.createdAt));
      
      // Convert to JSON and save
      final itemsJson = json.encode(items.map((item) => item.toMap()).toList());
      await prefs.setString(key, itemsJson);
    } catch (e) {
      throw Exception('Failed to save items: $e');
    }
  }

  /// Initialize database (no-op for web, but kept for compatibility)
  static Future<void> initialize() async {
    // No initialization needed for SharedPreferences
  }

  /// Close database (no-op for web, but kept for compatibility)
  static Future<void> closeDatabase() async {
    // No closing needed for SharedPreferences
  }
}
