// What happened to an item at the end (used up, thrown away, cancelled ...).
// Table: history.
class HistoryRecord {
  final int id;
  final int? itemId;
  final String itemName;
  final String imageName;
  final String categoryName;
  final String action; // used | discarded | cancelled | warranty_expired
  final DateTime date;

  const HistoryRecord({
    required this.id,
    this.itemId,
    required this.itemName,
    required this.imageName,
    required this.categoryName,
    required this.action,
    required this.date,
  });

  factory HistoryRecord.fromJson(Map<String, dynamic> json) {
    return HistoryRecord(
      id: _toInt(json['id']),
      itemId: json['item_id'] == null ? null : _toInt(json['item_id']),
      itemName: (json['item_name'] ?? '').toString(),
      imageName: (json['image_name'] ?? '').toString(),
      categoryName: (json['category_name'] ?? '').toString(),
      action: (json['action'] ?? 'used').toString(),
      date: DateTime.tryParse(json['date']?.toString() ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'item_id': itemId,
      'item_name': itemName,
      'image_name': imageName,
      'category_name': categoryName,
      'action': action,
      'date': date.toIso8601String(),
    };
  }

  static String actionLabel(String action) {
    if (action == 'used') return 'ใช้หมด';
    if (action == 'discarded') return 'ทิ้ง';
    if (action == 'cancelled') return 'ยกเลิก';
    return 'หมดประกัน';
  }

  static int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}
