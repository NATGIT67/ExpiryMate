import '../models/app_notification.dart';
import '../models/category.dart';
import '../models/history_record.dart';
import '../models/item.dart';
import '../models/notification_setting.dart';
import '../models/recipe.dart';
import '../models/user_profile.dart';

// Sample data for Work 1-2 (layout + navigation).
// Work 3-4 will replace these lists with SQLite (db_helper.dart) and Supabase.
class MockData {
  // "Today" is fixed so the screens look exactly like the mockup (16 Dec 2569).
  // Change to DateTime.now() when real data is connected.
  static final DateTime today = DateTime(2026, 12, 16);

  static const UserProfile currentUser = UserProfile(
    id: 'u-001',
    displayName: 'CatChill',
    email: 'catchill@email.com',
    avatarName: 'cat_avatar.png',
    role: 'admin',
  );

  // Numbers on the home dashboard (will be counted from the database).
  static const int todayCount = 4;
  static const Map<String, int> dashboardCounts = {
    'subscription': 2,
    'food': 1,
    'warranty': 1,
    'cosmetic': 0,
  };

  // Numbers on the admin overview (will be counted on the server).
  static const int adminUserCount = 128;
  static const int adminItemCount = 2341;
  static const int adminRecipeCount = 24;

  static final List<Category> categories = [
    const Category(
      id: 1,
      name: 'บริการสมาชิก',
      nameEn: 'Subscription',
      iconName: 'ic_subscription.png',
      colorValue: 0xFF7B5CFA,
      formType: 'recurring',
      defaultNotifyDays: 3,
      isBuiltIn: true,
      pageKey: 'subscription',
      subcategories: ['แอป / AI', 'ดูหนัง', 'เพลง'],
    ),
    const Category(
      id: 2,
      name: 'อาหารและวัตถุดิบ',
      nameEn: 'Food',
      iconName: 'ic_food.png',
      colorValue: 0xFF3DB874,
      formType: 'expiry',
      defaultNotifyDays: 1,
      isBuiltIn: true,
      pageKey: 'food',
      subcategories: ['ผลิตภัณฑ์นม', 'ไข่', 'เนื้อสัตว์', 'ผัก', 'ผลไม้', 'ขนมปัง'],
    ),
    const Category(
      id: 3,
      name: 'ประกันสินค้า',
      nameEn: 'Warranty',
      iconName: 'ic_warranty.png',
      colorValue: 0xFF4F8EF7,
      formType: 'warranty',
      defaultNotifyDays: 30,
      isBuiltIn: true,
      pageKey: 'warranty',
      subcategories: ['ประกันสินค้า', 'ประกันรถ', 'ประกันสุขภาพ'],
    ),
    const Category(
      id: 4,
      name: 'เครื่องสำอาง',
      nameEn: 'Cosmetics',
      iconName: 'ic_cosmetics.png',
      colorValue: 0xFFFF5C8A,
      formType: 'pao',
      defaultNotifyDays: 7,
      isBuiltIn: true,
      pageKey: 'cosmetic',
      subcategories: ['ครีม', 'เซรั่ม', 'กันแดด'],
    ),
    const Category(
      id: 5,
      name: 'อื่น ๆ',
      nameEn: 'Others',
      iconName: 'ic_other.png',
      colorValue: 0xFF7B5CFA,
      formType: 'expiry',
      defaultNotifyDays: 7,
      isBuiltIn: true,
      subcategories: ['เอกสาร', 'ยา'],
    ),
    const Category(
      id: 6,
      name: 'เกม',
      nameEn: 'Games',
      iconName: 'ic_game.png',
      colorValue: 0xFF26A69A,
      formType: 'recurring',
      defaultNotifyDays: 3,
      isBuiltIn: false,
      subcategories: ['Steam', 'Game Pass', 'PS Plus'],
    ),
  ];

  static final List<Item> items = [
    // Subscriptions
    Item(
      id: 1,
      categoryId: 1,
      subcategory: 'ดูหนัง',
      name: 'Netflix',
      logoText: 'N',
      logoColor: 0xFF111111,
      logoTextColor: 0xFFE50914,
      expiryDate: DateTime(2026, 12, 16),
      price: 199,
      billingCycle: 'monthly',
      notifyDaysBefore: 3,
      note: 'แพ็กเกจมาตรฐาน',
    ),
    Item(
      id: 2,
      categoryId: 1,
      subcategory: 'แอป / AI',
      name: 'ChatGPT Plus',
      logoText: 'AI',
      logoColor: 0xFF10A37F,
      expiryDate: DateTime(2026, 12, 20),
      price: 690,
      billingCycle: 'monthly',
    ),
    Item(
      id: 3,
      categoryId: 1,
      subcategory: 'เพลง',
      name: 'Spotify Premium',
      logoText: '♪',
      logoColor: 0xFF1DB954,
      expiryDate: DateTime(2026, 12, 31),
      price: 149,
      billingCycle: 'monthly',
    ),
    Item(
      id: 4,
      categoryId: 1,
      subcategory: 'แอป / AI',
      name: 'Canva Pro',
      logoText: 'C',
      logoColor: 0xFF7D2AE8,
      expiryDate: DateTime(2027, 3, 16),
      price: 1500,
      billingCycle: 'yearly',
    ),
    // Food
    Item(
      id: 5,
      categoryId: 2,
      subcategory: 'ผลิตภัณฑ์นม',
      name: 'นมสด',
      imageName: 'ing_milk.png',
      expiryDate: DateTime(2026, 12, 17),
      purchaseDate: DateTime(2026, 12, 5),
      quantity: 1,
      unit: 'กล่อง',
      storage: 'ตู้เย็น',
      notifyDaysBefore: 1,
    ),
    Item(
      id: 6,
      categoryId: 2,
      subcategory: 'ไข่',
      name: 'ไข่ไก่',
      imageName: 'ing_egg.png',
      expiryDate: DateTime(2026, 12, 19),
      purchaseDate: DateTime(2026, 12, 10),
      quantity: 10,
      unit: 'ฟอง',
      storage: 'ตู้เย็น',
      notifyDaysBefore: 1,
    ),
    Item(
      id: 7,
      categoryId: 2,
      subcategory: 'เนื้อสัตว์',
      name: 'หมูสับ',
      imageName: 'ing_minced_pork.png',
      expiryDate: DateTime(2026, 12, 18),
      purchaseDate: DateTime(2026, 12, 15),
      quantity: 300,
      unit: 'กรัม',
      storage: 'ช่องแช่แข็ง',
      notifyDaysBefore: 1,
    ),
    Item(
      id: 8,
      categoryId: 2,
      subcategory: 'ผัก',
      name: 'แครอท',
      imageName: 'ing_carrot.png',
      expiryDate: DateTime(2026, 12, 25),
      purchaseDate: DateTime(2026, 12, 12),
      quantity: 3,
      unit: 'หัว',
      storage: 'ตู้เย็น',
      notifyDaysBefore: 1,
    ),
    Item(
      id: 9,
      categoryId: 2,
      subcategory: 'ผัก',
      name: 'ผักกาดขาว',
      imageName: 'ing_cabbage.png',
      expiryDate: DateTime(2026, 12, 22),
      purchaseDate: DateTime(2026, 12, 12),
      quantity: 1,
      unit: 'หัว',
      storage: 'ตู้เย็น',
      notifyDaysBefore: 1,
    ),
    Item(
      id: 10,
      categoryId: 2,
      subcategory: 'ขนมปัง',
      name: 'ขนมปังโฮลวีท',
      imageName: 'ing_bread.png',
      expiryDate: DateTime(2026, 12, 20),
      purchaseDate: DateTime(2026, 12, 14),
      quantity: 1,
      unit: 'ถุง',
      storage: 'ชั้นวาง',
      notifyDaysBefore: 1,
    ),
    Item(
      id: 11,
      categoryId: 2,
      subcategory: 'ผลไม้',
      name: 'สตรอว์เบอร์รี',
      imageName: 'ing_strawberry.png',
      expiryDate: DateTime(2026, 12, 14),
      purchaseDate: DateTime(2026, 12, 9),
      quantity: 1,
      unit: 'กล่อง',
      storage: 'ตู้เย็น',
      notifyDaysBefore: 1,
    ),
    // Warranty
    Item(
      id: 12,
      categoryId: 3,
      subcategory: 'ประกันสินค้า',
      name: 'AirPods',
      imageName: 'prod_earbuds.png',
      expiryDate: DateTime(2027, 1, 20),
      purchaseDate: DateTime(2026, 1, 20),
      warrantyMonths: 12,
      shop: 'iStudio เซ็นทรัล',
      price: 8990,
      notifyDaysBefore: 30,
    ),
    Item(
      id: 13,
      categoryId: 3,
      subcategory: 'ประกันสินค้า',
      name: 'iPhone 15',
      imageName: 'prod_smartphone.png',
      expiryDate: DateTime(2027, 6, 15),
      purchaseDate: DateTime(2026, 6, 15),
      warrantyMonths: 12,
      shop: 'Apple Store',
      price: 32900,
      notifyDaysBefore: 30,
    ),
    Item(
      id: 14,
      categoryId: 3,
      subcategory: 'ประกันรถ',
      name: 'ประกันรถชั้น 1',
      imageName: 'prod_car.png',
      expiryDate: DateTime(2027, 5, 20),
      purchaseDate: DateTime(2026, 5, 20),
      warrantyMonths: 12,
      shop: 'กรมธรรม์ 1234-5678',
      price: 18500,
      autoRenew: true,
      notifyDaysBefore: 30,
    ),
    // Cosmetics
    Item(
      id: 15,
      categoryId: 4,
      subcategory: 'เซรั่ม',
      name: 'เซรั่มวิตามินซี',
      imageName: 'ing_serum.png',
      brand: 'Garnier',
      expiryDate: DateTime(2027, 1, 10),
      openedDate: DateTime(2026, 7, 10),
      paoMonths: 6,
      notifyDaysBefore: 7,
    ),
    Item(
      id: 16,
      categoryId: 4,
      subcategory: 'กันแดด',
      name: 'กันแดด SPF50',
      imageName: 'ing_sunscreen.png',
      brand: 'Biore',
      expiryDate: DateTime(2027, 4, 16),
      openedDate: DateTime(2026, 10, 16),
      paoMonths: 6,
      notifyDaysBefore: 7,
    ),
    Item(
      id: 17,
      categoryId: 4,
      subcategory: 'ครีม',
      name: 'ครีมทาหน้า',
      imageName: 'ing_cream_jar.png',
      brand: 'Cetaphil',
      expiryDate: DateTime(2026, 12, 23),
      openedDate: DateTime(2025, 12, 23),
      paoMonths: 12,
      notifyDaysBefore: 7,
    ),
    Item(
      id: 18,
      categoryId: 4,
      subcategory: 'ครีม',
      name: 'ครีมบำรุงรอบดวงตา',
      imageName: 'ing_cream_jar.png',
      brand: 'Olay',
      expiryDate: DateTime(2027, 12, 16),
      notifyDaysBefore: 7,
    ),
    // Others
    Item(
      id: 19,
      categoryId: 5,
      subcategory: 'เอกสาร',
      name: 'ใบขับขี่รถยนต์',
      imageName: 'ic_document.png',
      detail: '64012345',
      expiryDate: DateTime(2027, 1, 5),
      note: 'ต่อที่สำนักงานขนส่งพะเยา',
      notifyDaysBefore: 30,
    ),
    Item(
      id: 20,
      categoryId: 5,
      subcategory: 'เอกสาร',
      name: 'หนังสือเดินทาง',
      imageName: 'ic_document.png',
      expiryDate: DateTime(2029, 8, 12),
      notifyDaysBefore: 30,
    ),
    Item(
      id: 21,
      categoryId: 5,
      subcategory: 'ยา',
      name: 'ยาแก้แพ้',
      imageName: 'ic_medicine.png',
      expiryDate: DateTime(2026, 12, 30),
      notifyDaysBefore: 7,
    ),
    // Custom category: games
    Item(
      id: 22,
      categoryId: 6,
      subcategory: 'Game Pass',
      name: 'Xbox Game Pass Ultimate',
      imageName: 'ic_game.png',
      expiryDate: DateTime(2027, 1, 10),
      price: 499,
      billingCycle: 'monthly',
    ),
    Item(
      id: 23,
      categoryId: 6,
      subcategory: 'PS Plus',
      name: 'PlayStation Plus',
      imageName: 'ic_game.png',
      expiryDate: DateTime(2027, 2, 1),
      price: 2099,
      billingCycle: 'yearly',
    ),
  ];

  static final List<Recipe> recipes = [
    const Recipe(
      id: 1,
      name: 'ไข่เจียวหมูสับ',
      imageName: 'food_omelette_pork.jpg',
      minutes: 20,
      servings: 2,
      difficulty: 'ง่าย',
      type: 'savory',
      matchText: 'ใช้วัตถุดิบที่มีอยู่',
      ingredients: [
        RecipeIngredient(name: 'ไข่ไก่', amount: '2 ฟอง', inStock: true),
        RecipeIngredient(name: 'หมูสับ', amount: '100 กรัม', inStock: true),
        RecipeIngredient(name: 'เครื่องปรุง', amount: 'ตามชอบ'),
      ],
      steps: [
        'ตีไข่กับหมูสับและปรุงรส',
        'ตั้งกระทะ เทส่วนผสมลงไป',
        'ทอดจนสุกเหลือง พร้อมเสิร์ฟ',
      ],
    ),
    const Recipe(
      id: 2,
      name: 'ข้าวผัดหมู',
      imageName: 'food_fried_rice_pork.jpg',
      minutes: 25,
      servings: 2,
      difficulty: 'ง่าย',
      type: 'savory',
      matchText: 'ใช้วัตถุดิบที่มีบางส่วน',
      ingredients: [
        RecipeIngredient(name: 'ข้าวสวย', amount: '2 จาน'),
        RecipeIngredient(name: 'หมูสับ', amount: '150 กรัม', inStock: true),
        RecipeIngredient(name: 'ไข่ไก่', amount: '2 ฟอง', inStock: true),
        RecipeIngredient(name: 'ต้นหอม', amount: '1 ต้น'),
        RecipeIngredient(name: 'ซีอิ๊วขาว', amount: '1 ช้อนโต๊ะ'),
      ],
      steps: [
        'ผัดหมูสับกับกระเทียมจนสุก',
        'ตอกไข่ลงไป ผัดพอสุก',
        'ใส่ข้าว ปรุงรสด้วยซีอิ๊ว',
        'โรยต้นหอม พร้อมเสิร์ฟ',
      ],
    ),
    const Recipe(
      id: 3,
      name: 'ผัดผักใส่หมู',
      imageName: 'food_stir_fry_veg_pork.jpg',
      minutes: 15,
      servings: 2,
      difficulty: 'ง่าย',
      type: 'savory',
      matchText: 'ใช้วัตถุดิบที่มีอยู่',
      ingredients: [
        RecipeIngredient(name: 'แครอท', amount: '1 หัว', inStock: true),
        RecipeIngredient(name: 'ผักกาดขาว', amount: '1/2 หัว', inStock: true),
        RecipeIngredient(name: 'หมูสับ', amount: '100 กรัม', inStock: true),
        RecipeIngredient(name: 'กระเทียม', amount: '3 กลีบ'),
        RecipeIngredient(name: 'ซอสหอยนางรม', amount: '1 ช้อนโต๊ะ'),
      ],
      steps: [
        'เจียวกระเทียมให้หอม ใส่หมูสับ',
        'ใส่แครอทและผักกาดขาว',
        'ปรุงรส ผัดจนผักสุก',
      ],
    ),
    const Recipe(
      id: 4,
      name: 'เฟรนช์โทสต์',
      imageName: 'food_french_toast.jpg',
      minutes: 15,
      servings: 1,
      difficulty: 'ง่าย',
      type: 'dessert',
      matchText: 'ใช้วัตถุดิบที่มีอยู่',
      ingredients: [
        RecipeIngredient(name: 'ขนมปังโฮลวีท', amount: '2 แผ่น', inStock: true),
        RecipeIngredient(name: 'ไข่ไก่', amount: '1 ฟอง', inStock: true),
        RecipeIngredient(name: 'นมสด', amount: '50 มล.', inStock: true),
        RecipeIngredient(name: 'เนย', amount: '1 ช้อนชา'),
      ],
      steps: [
        'ตีไข่กับนม',
        'ชุบขนมปังให้ทั่ว',
        'ทอดกับเนยจนเหลืองทั้งสองด้าน',
      ],
    ),
    const Recipe(
      id: 5,
      name: 'ไข่ตุ๋น',
      imageName: 'food_steamed_egg.jpg',
      minutes: 20,
      servings: 2,
      difficulty: 'ง่าย',
      type: 'savory',
      matchText: 'ใช้วัตถุดิบที่มีอยู่',
      ingredients: [
        RecipeIngredient(name: 'ไข่ไก่', amount: '3 ฟอง', inStock: true),
        RecipeIngredient(name: 'น้ำซุป', amount: '1 ถ้วย'),
        RecipeIngredient(name: 'ต้นหอม', amount: '1 ต้น'),
      ],
      steps: [
        'ตีไข่กับน้ำซุป กรองให้เนียน',
        'นึ่งไฟอ่อน 15 นาที',
        'โรยต้นหอม พร้อมเสิร์ฟ',
      ],
    ),
  ];

  static final List<AppNotification> notifications = [
    AppNotification(
      id: 1,
      itemId: 1,
      title: 'Netflix ใกล้ถึงวันต่ออายุ',
      body: 'ในอีก 3 วัน (19 ธ.ค. 69)',
      imageName: 'ic_bell.png',
      type: 'subscription',
      createdAt: DateTime(2026, 12, 15),
    ),
    AppNotification(
      id: 2,
      itemId: 5,
      title: 'นมสดใกล้หมดอายุ',
      body: 'ในอีก 1 วัน (17 ธ.ค. 69)',
      imageName: 'ing_milk.png',
      type: 'food',
      createdAt: DateTime(2026, 12, 15),
    ),
    AppNotification(
      id: 3,
      itemId: 13,
      title: 'ประกันมือถือของคุณ',
      body: 'จะหมดอายุในอีก 30 วัน',
      imageName: 'ic_warranty.png',
      type: 'other',
      createdAt: DateTime(2026, 12, 14),
    ),
    AppNotification(
      id: 4,
      itemId: 17,
      title: 'ครีมทาหน้าใกล้หมดอายุ',
      body: 'ในอีก 7 วัน',
      imageName: 'ing_cream_jar.png',
      type: 'other',
      createdAt: DateTime(2026, 12, 13),
      isRead: true,
    ),
  ];

  static final List<HistoryRecord> history = [
    HistoryRecord(
      id: 1,
      itemName: 'ไข่ไก่ 10 ฟอง',
      imageName: 'ing_egg.png',
      categoryName: 'อาหาร',
      action: 'used',
      date: DateTime(2026, 12, 15),
    ),
    HistoryRecord(
      id: 2,
      itemName: 'สตรอว์เบอร์รี',
      imageName: 'ing_strawberry.png',
      categoryName: 'อาหาร',
      action: 'discarded',
      date: DateTime(2026, 12, 14),
    ),
    HistoryRecord(
      id: 3,
      itemName: 'Disney+ Hotstar',
      imageName: 'ic_streaming.png',
      categoryName: 'บริการสมาชิก',
      action: 'cancelled',
      date: DateTime(2026, 12, 10),
    ),
    HistoryRecord(
      id: 4,
      itemName: 'ผักกาดขาว',
      imageName: 'ing_cabbage.png',
      categoryName: 'อาหาร',
      action: 'used',
      date: DateTime(2026, 11, 28),
    ),
    HistoryRecord(
      id: 5,
      itemName: 'แอร์ห้องนอน',
      imageName: 'prod_air_conditioner.png',
      categoryName: 'ประกันสินค้า',
      action: 'warranty_expired',
      date: DateTime(2026, 11, 1),
    ),
    HistoryRecord(
      id: 6,
      itemName: 'ต้นหอม',
      imageName: 'ing_spring_onion.png',
      categoryName: 'อาหาร',
      action: 'used',
      date: DateTime(2026, 11, 20),
    ),
  ];

  static const List<NotificationSetting> notificationSettings = [
    NotificationSetting(
      key: 'subscription',
      title: 'การแจ้งเตือน Subscription',
      subtitle: 'แจ้งเตือนก่อนถึงวันต่ออายุ',
      daysBefore: 3,
    ),
    NotificationSetting(
      key: 'food',
      title: 'การแจ้งเตือนอาหาร',
      subtitle: 'แจ้งเตือนก่อนอาหารหมดอายุ',
      daysBefore: 1,
    ),
    NotificationSetting(
      key: 'warranty',
      title: 'การแจ้งเตือนประกัน',
      subtitle: 'แจ้งเตือนก่อนประกันหมดอายุ',
      daysBefore: 30,
    ),
    NotificationSetting(
      key: 'cosmetic',
      title: 'การแจ้งเตือนเครื่องสำอาง',
      subtitle: 'แจ้งเตือนก่อนเครื่องสำอางหมดอายุ',
      daysBefore: 7,
    ),
    NotificationSetting(
      key: 'other',
      title: 'การแจ้งเตือนอื่น ๆ',
      subtitle: 'เอกสาร ยา และหมวดที่สร้างเอง',
      daysBefore: 7,
    ),
  ];

  static const List<UserProfile> users = [
    UserProfile(
      id: 'u-001',
      displayName: 'CatChill',
      email: 'catchill@email.com',
      avatarName: 'cat_avatar.png',
      role: 'admin',
    ),
    UserProfile(id: 'u-002', displayName: 'Sasitorn', email: 'sasi@email.com'),
    UserProfile(id: 'u-003', displayName: 'Somchai', email: 'somchai@email.com'),
    UserProfile(
      id: 'u-004',
      displayName: 'Manee',
      email: 'manee@email.com',
      isActive: false,
    ),
    UserProfile(id: 'u-005', displayName: 'Piti', email: 'piti@email.com'),
  ];

  // ---------- small lookup helpers ----------

  static Category categoryById(int id) {
    return categories.firstWhere((c) => c.id == id, orElse: () => categories[4]);
  }

  static Category? categoryByPageKey(String key) {
    for (final Category c in categories) {
      if (c.pageKey == key) return c;
    }
    return null;
  }

  static List<Item> itemsOfCategory(int categoryId) {
    return items.where((i) => i.categoryId == categoryId).toList();
  }

  static Item? itemById(int id) {
    for (final Item i in items) {
      if (i.id == id) return i;
    }
    return null;
  }

  static Recipe? recipeById(int id) {
    for (final Recipe r in recipes) {
      if (r.id == id) return r;
    }
    return null;
  }
}
