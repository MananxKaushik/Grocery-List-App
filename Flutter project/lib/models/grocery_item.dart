/// Model class for grocery items stored locally in SQLite
class GroceryItem {
  final String id;
  final String title;
  final bool isBought;
  final String uid; // User ID for ownership
  final DateTime createdAt;

  const GroceryItem({
    required this.id,
    required this.title,
    required this.isBought,
    required this.uid,
    required this.createdAt,
  });

  /// Create GroceryItem from SQLite map
  factory GroceryItem.fromMap(Map<String, dynamic> map) {
    return GroceryItem(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      isBought: (map['isBought'] ?? 0) == 1,
      uid: map['uid'] ?? '',
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  /// Convert GroceryItem to SQLite map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'isBought': isBought ? 1 : 0,
      'uid': uid,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Create a copy of this item with updated fields
  GroceryItem copyWith({
    String? id,
    String? title,
    bool? isBought,
    String? uid,
    DateTime? createdAt,
  }) {
    return GroceryItem(
      id: id ?? this.id,
      title: title ?? this.title,
      isBought: isBought ?? this.isBought,
      uid: uid ?? this.uid,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'GroceryItem(id: $id, title: $title, isBought: $isBought, uid: $uid, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GroceryItem &&
        other.id == id &&
        other.title == title &&
        other.isBought == isBought &&
        other.uid == uid &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        isBought.hashCode ^
        uid.hashCode ^
        createdAt.hashCode;
  }
}
