// One category (built-in or user-created). Table: categories + subcategories.
class Category {
  final int id;
  final String name;
  final String nameEn;
  final String iconName; // file in assets/images, e.g. ic_food.png
  final int colorValue; // ARGB, e.g. 0xFF7B5CFA
  final String formType; // expiry | recurring | warranty | pao
  final int defaultNotifyDays;
  final bool isBuiltIn;
  final String? pageKey; // subscription | food | warranty | cosmetic (own list page)
  final List<String> subcategories;

  const Category({
    required this.id,
    required this.name,
    required this.nameEn,
    required this.iconName,
    required this.colorValue,
    required this.formType,
    required this.defaultNotifyDays,
    required this.isBuiltIn,
    this.pageKey,
    this.subcategories = const [],
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    final dynamic subs = json['subcategories'];
    return Category(
      id: _toInt(json['id']),
      name: (json['name'] ?? '').toString(),
      nameEn: (json['name_en'] ?? '').toString(),
      iconName: (json['icon_name'] ?? 'ic_other.png').toString(),
      colorValue: _toInt(json['color_value']),
      formType: (json['form_type'] ?? 'expiry').toString(),
      defaultNotifyDays: _toInt(json['default_notify_days']),
      isBuiltIn: json['is_built_in'] == true || json['is_built_in'] == 1,
      pageKey: json['page_key']?.toString(),
      subcategories: subs is List ? subs.map((e) => e.toString()).toList() : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'name_en': nameEn,
      'icon_name': iconName,
      'color_value': colorValue,
      'form_type': formType,
      'default_notify_days': defaultNotifyDays,
      'is_built_in': isBuiltIn,
      'page_key': pageKey,
      'subcategories': subcategories,
    };
  }

  static String formTypeLabel(String formType) {
    if (formType == 'recurring') return 'ต่ออายุวนรอบ';
    if (formType == 'warranty') return 'รับประกัน';
    if (formType == 'pao') return 'หลังเปิดใช้';
    return 'วันหมดอายุครั้งเดียว';
  }

  static int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}
