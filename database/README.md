# ExpiryMate — Database (draft for Report 2)

Status: **draft**, not applied to any Supabase project yet. Backend choice (ladder step 5) is still open; Supabase is the recommended option from the course slides.

| File | What |
|---|---|
| `supabase_schema.sql` | Server database (PostgreSQL on Supabase): 11 tables, sign-up trigger, Row Level Security, built-in categories |
| `sqlite_schema.sql` | Local database on the phone (sqflite), same as `app/lib/utils/db_helper.dart` |

## Server tables (Supabase)

| # | Table | Purpose | Main keys |
|---|---|---|---|
| 1 | profiles | User profile + role (user / admin) | id → auth.users |
| 2 | categories | 5 built-in + user-created categories, form type, default reminder days | user_id → profiles (null = built-in) |
| 3 | subcategories | Subcategories of each category | category_id → categories |
| 4 | items | Every tracked thing (subscription, food, warranty, cosmetic, document ...) | user_id, category_id |
| 5 | history | Items used up / thrown away / cancelled | user_id, item_id |
| 6 | recipes | Recipes managed by admin | — |
| 7 | recipe_ingredients | Ingredients, matched with food near expiry | recipe_id → recipes |
| 8 | recipe_steps | Cooking steps | recipe_id → recipes |
| 9 | notification_settings | Reminder on/off + days before, per group | (user_id, key) |
| 10 | notifications | Reminders already sent | user_id, item_id |
| 11 | device_tokens | FCM token of each phone | user_id |

Relationships: profiles 1—N items, categories 1—N items, categories 1—N subcategories, recipes 1—N recipe_ingredients / recipe_steps, items 1—N notifications, items 1—N history.

## Local tables (SQLite)

categories, subcategories, items, notification_settings, notifications — an offline copy so local notifications work without internet; `items.is_synced = 0` marks rows changed offline.

## Form types (one `items` table for all)

| form_type | Used by | Fields filled |
|---|---|---|
| expiry | Food, Others, documents, medicine | expiry_date, purchase_date, quantity, unit, storage |
| recurring | Subscription, custom e.g. Games | expiry_date (= next renewal), price, billing_cycle |
| warranty | Warranty / insurance | purchase_date, warranty_months, expiry_date (computed), shop, auto_renew |
| pao | Cosmetics | expiry_date (label), opened_date, pao_months; real expiry = earlier of the two |
