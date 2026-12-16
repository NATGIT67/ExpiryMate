-- ExpiryMate — local database on the phone (SQLite, package sqflite)
-- Same tables as onCreate in app/lib/utils/db_helper.dart (version 1).
-- Purpose: offline copy of the user's items + reminder settings, so local
-- notifications can be scheduled without internet (Work 3).
-- Dates are TEXT in ISO-8601, booleans are INTEGER 0/1.

CREATE TABLE categories (
  id INTEGER PRIMARY KEY,                 -- same id as the server
  name TEXT NOT NULL,
  name_en TEXT,
  icon_name TEXT,
  color_value INTEGER,
  form_type TEXT NOT NULL DEFAULT 'expiry', -- expiry | recurring | warranty | pao
  default_notify_days INTEGER NOT NULL DEFAULT 3,
  is_built_in INTEGER NOT NULL DEFAULT 0,
  page_key TEXT
);

CREATE TABLE subcategories (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  category_id INTEGER NOT NULL,
  name TEXT NOT NULL
);

CREATE TABLE items (
  id INTEGER PRIMARY KEY,                 -- same id as the server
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
  is_synced INTEGER NOT NULL DEFAULT 0    -- 0 = changed offline, send to server later
);

CREATE TABLE notification_settings (
  key TEXT PRIMARY KEY,                   -- subscription | food | warranty | cosmetic | other
  title TEXT,
  subtitle TEXT,
  enabled INTEGER NOT NULL DEFAULT 1,
  days_before INTEGER NOT NULL DEFAULT 3
);

CREATE TABLE notifications (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  item_id INTEGER,
  title TEXT NOT NULL,
  body TEXT,
  image_name TEXT,
  type TEXT,
  created_at TEXT NOT NULL,
  is_read INTEGER NOT NULL DEFAULT 0
);
