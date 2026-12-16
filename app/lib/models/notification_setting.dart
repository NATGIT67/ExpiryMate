// Reminder setting for one group of categories. Table: notification_settings.
class NotificationSetting {
  final String key; // subscription | food | warranty | cosmetic | other
  final String title;
  final String subtitle;
  final bool enabled;
  final int daysBefore;

  const NotificationSetting({
    required this.key,
    required this.title,
    required this.subtitle,
    this.enabled = true,
    required this.daysBefore,
  });

  NotificationSetting copyWith({bool? enabled, int? daysBefore}) {
    return NotificationSetting(
      key: key,
      title: title,
      subtitle: subtitle,
      enabled: enabled ?? this.enabled,
      daysBefore: daysBefore ?? this.daysBefore,
    );
  }

  factory NotificationSetting.fromJson(Map<String, dynamic> json) {
    return NotificationSetting(
      key: (json['key'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      subtitle: (json['subtitle'] ?? '').toString(),
      enabled: json['enabled'] == true || json['enabled'] == 1,
      daysBefore: int.tryParse(json['days_before']?.toString() ?? '') ?? 3,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'key': key,
      'title': title,
      'subtitle': subtitle,
      'enabled': enabled ? 1 : 0,
      'days_before': daysBefore,
    };
  }
}
