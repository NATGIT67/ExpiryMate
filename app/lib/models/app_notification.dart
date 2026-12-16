// A notification already sent to the user (local or FCM). Table: notifications.
class AppNotification {
  final int id;
  final int? itemId;
  final String title;
  final String body;
  final String imageName;
  final String type; // subscription | food | other
  final DateTime createdAt;
  final bool isRead;

  const AppNotification({
    required this.id,
    this.itemId,
    required this.title,
    required this.body,
    required this.imageName,
    required this.type,
    required this.createdAt,
    this.isRead = false,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    return AppNotification(
      id: _toInt(json['id']),
      itemId: json['item_id'] == null ? null : _toInt(json['item_id']),
      title: (json['title'] ?? '').toString(),
      body: (json['body'] ?? '').toString(),
      imageName: (json['image_name'] ?? 'ic_bell.png').toString(),
      type: (json['type'] ?? 'other').toString(),
      createdAt:
          DateTime.tryParse(json['created_at']?.toString() ?? '') ??
          DateTime.now(),
      isRead: json['is_read'] == true || json['is_read'] == 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'item_id': itemId,
      'title': title,
      'body': body,
      'image_name': imageName,
      'type': type,
      'created_at': createdAt.toIso8601String(),
      'is_read': isRead ? 1 : 0,
    };
  }

  static int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}
