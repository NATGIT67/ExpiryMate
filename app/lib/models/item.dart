// One tracked thing (subscription, food, warranty, cosmetic, document ...).
// All form types share one table `items`; fields that a form does not use stay null.
class Item {
  final int id;
  final int categoryId;
  final String? subcategory;
  final String name;
  final String? imageName; // asset file or photo path
  final String? logoText; // letter logo when there is no image (Netflix = N)
  final int? logoColor;
  final int? logoTextColor;
  final DateTime expiryDate; // expiry / next renewal / warranty end
  final DateTime? purchaseDate;
  final int? quantity;
  final String? unit;
  final String? storage;
  final double? price;
  final String? billingCycle; // monthly | yearly
  final String? brand;
  final DateTime? openedDate;
  final int? paoMonths; // months usable after opening
  final int? warrantyMonths;
  final String? shop; // shop or policy number
  final String? detail; // document number etc.
  final bool autoRenew;
  final int notifyDaysBefore;
  final String? note;
  final String status; // active | used | discarded | cancelled

  const Item({
    required this.id,
    required this.categoryId,
    this.subcategory,
    required this.name,
    this.imageName,
    this.logoText,
    this.logoColor,
    this.logoTextColor,
    required this.expiryDate,
    this.purchaseDate,
    this.quantity,
    this.unit,
    this.storage,
    this.price,
    this.billingCycle,
    this.brand,
    this.openedDate,
    this.paoMonths,
    this.warrantyMonths,
    this.shop,
    this.detail,
    this.autoRenew = false,
    this.notifyDaysBefore = 3,
    this.note,
    this.status = 'active',
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: _toInt(json['id']),
      categoryId: _toInt(json['category_id']),
      subcategory: json['subcategory']?.toString(),
      name: (json['name'] ?? '').toString(),
      imageName: json['image_name']?.toString(),
      logoText: json['logo_text']?.toString(),
      logoColor: _toIntOrNull(json['logo_color']),
      logoTextColor: _toIntOrNull(json['logo_text_color']),
      expiryDate: _toDate(json['expiry_date']) ?? DateTime.now(),
      purchaseDate: _toDate(json['purchase_date']),
      quantity: _toIntOrNull(json['quantity']),
      unit: json['unit']?.toString(),
      storage: json['storage']?.toString(),
      price: json['price'] == null ? null : _toDouble(json['price']),
      billingCycle: json['billing_cycle']?.toString(),
      brand: json['brand']?.toString(),
      openedDate: _toDate(json['opened_date']),
      paoMonths: _toIntOrNull(json['pao_months']),
      warrantyMonths: _toIntOrNull(json['warranty_months']),
      shop: json['shop']?.toString(),
      detail: json['detail']?.toString(),
      // SQLite keeps booleans as 0/1, Supabase as true/false.
      autoRenew: json['auto_renew'] == true || json['auto_renew'] == 1,
      notifyDaysBefore: _toInt(json['notify_days_before']),
      note: json['note']?.toString(),
      status: (json['status'] ?? 'active').toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category_id': categoryId,
      'subcategory': subcategory,
      'name': name,
      'image_name': imageName,
      'logo_text': logoText,
      'logo_color': logoColor,
      'logo_text_color': logoTextColor,
      'expiry_date': expiryDate.toIso8601String(),
      'purchase_date': purchaseDate?.toIso8601String(),
      'quantity': quantity,
      'unit': unit,
      'storage': storage,
      'price': price,
      'billing_cycle': billingCycle,
      'brand': brand,
      'opened_date': openedDate?.toIso8601String(),
      'pao_months': paoMonths,
      'warranty_months': warrantyMonths,
      'shop': shop,
      'detail': detail,
      'auto_renew': autoRenew ? 1 : 0,
      'notify_days_before': notifyDaysBefore,
      'note': note,
      'status': status,
    };
  }

  static double _toDouble(dynamic value) {
    if (value is num) return value.toDouble();
    if (value == null) return 0.0;
    return double.tryParse(value.toString().replaceAll(',', '')) ?? 0.0;
  }

  static int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static int? _toIntOrNull(dynamic value) {
    if (value == null) return null;
    return _toInt(value);
  }

  static DateTime? _toDate(dynamic value) {
    if (value == null) return null;
    return DateTime.tryParse(value.toString());
  }
}
