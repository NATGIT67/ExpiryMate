-- ExpiryMate — server database (Supabase / PostgreSQL)
-- DRAFT for Report 2 and Work 4. Not applied to any project yet.
-- Run in Supabase SQL Editor after creating the project.
-- Column names match the Flutter models' fromJson/toJson (app/lib/models).

-- 1) profiles: one row per auth user ---------------------------------------
create table public.profiles (
  id           uuid primary key references auth.users (id) on delete cascade,
  display_name text not null,
  email        text not null,
  phone        text,
  avatar_url   text,
  role         text not null default 'user' check (role in ('user', 'admin')),
  is_active    boolean not null default true,
  created_at   timestamptz not null default now()
);

-- 2) categories: 5 built-in (user_id null) + user-created --------------------
create table public.categories (
  id                  bigint generated always as identity primary key,
  user_id             uuid references public.profiles (id) on delete cascade,
  name                text not null,
  name_en             text,
  icon_name           text not null default 'ic_other.png',
  color_value         bigint not null default 4286274810, -- 0xFF7B5CFA
  form_type           text not null default 'expiry'
                      check (form_type in ('expiry', 'recurring', 'warranty', 'pao')),
  default_notify_days int not null default 3,
  is_built_in         boolean not null default false,
  page_key            text,
  created_at          timestamptz not null default now()
);

-- 3) subcategories ----------------------------------------------------------
create table public.subcategories (
  id          bigint generated always as identity primary key,
  category_id bigint not null references public.categories (id) on delete cascade,
  user_id     uuid references public.profiles (id) on delete cascade,
  name        text not null
);

-- 4) items: everything the user tracks (one table for all 4 form types) ----
create table public.items (
  id                 bigint generated always as identity primary key,
  user_id            uuid not null references public.profiles (id) on delete cascade,
  category_id        bigint not null references public.categories (id),
  subcategory        text,
  name               text not null,
  image_url          text,
  expiry_date        date not null,          -- expiry / next renewal / warranty end
  purchase_date      date,
  quantity           int,
  unit               text,
  storage            text,
  price              numeric(10, 2),
  billing_cycle      text check (billing_cycle in ('monthly', 'yearly')),
  brand              text,
  opened_date        date,
  pao_months         int,                    -- months usable after opening
  warranty_months    int,
  shop               text,
  detail             text,
  auto_renew         boolean not null default false,
  notify_days_before int not null default 3,
  note               text,
  status             text not null default 'active'
                     check (status in ('active', 'used', 'discarded', 'cancelled', 'expired')),
  created_at         timestamptz not null default now(),
  updated_at         timestamptz not null default now()
);
create index items_user_expiry_idx on public.items (user_id, expiry_date);

-- 5) history: what happened to an item at the end -------------------------
create table public.history (
  id         bigint generated always as identity primary key,
  user_id    uuid not null references public.profiles (id) on delete cascade,
  item_id    bigint references public.items (id) on delete set null,
  item_name  text not null,
  category_name text,
  action     text not null check (action in ('used', 'discarded', 'cancelled', 'warranty_expired')),
  date       date not null default current_date
);

-- 6) recipes (managed by admin) --------------------------------------------
create table public.recipes (
  id         bigint generated always as identity primary key,
  name       text not null,
  image_url  text,
  minutes    int not null default 15,
  servings   int not null default 1,
  difficulty text not null default 'ง่าย',
  type       text not null default 'savory' check (type in ('savory', 'dessert')),
  created_at timestamptz not null default now()
);

-- 7) recipe_ingredients: used to match items that are close to expiry ------
create table public.recipe_ingredients (
  id        bigint generated always as identity primary key,
  recipe_id bigint not null references public.recipes (id) on delete cascade,
  name      text not null,
  amount    text
);

-- 8) recipe_steps ------------------------------------------------------------
create table public.recipe_steps (
  id        bigint generated always as identity primary key,
  recipe_id bigint not null references public.recipes (id) on delete cascade,
  step_no   int not null,
  text      text not null
);

-- 9) notification_settings: one row per user per group ---------------------
create table public.notification_settings (
  user_id     uuid not null references public.profiles (id) on delete cascade,
  key         text not null check (key in ('subscription', 'food', 'warranty', 'cosmetic', 'other')),
  enabled     boolean not null default true,
  days_before int not null default 3,
  notify_time time not null default '08:00',
  push_enabled boolean not null default true,
  primary key (user_id, key)
);

-- 10) notifications: sent reminders (local log + FCM) -----------------------
create table public.notifications (
  id         bigint generated always as identity primary key,
  user_id    uuid not null references public.profiles (id) on delete cascade,
  item_id    bigint references public.items (id) on delete set null,
  title      text not null,
  body       text,
  type       text not null default 'other',
  is_read    boolean not null default false,
  created_at timestamptz not null default now()
);

-- 11) device_tokens: FCM token per device ------------------------------------
create table public.device_tokens (
  token      text primary key,
  user_id    uuid not null references public.profiles (id) on delete cascade,
  updated_at timestamptz not null default now()
);

-- ===== create a profile row when a user signs up (Ch7 pattern) ============
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer set search_path = ''
as $$
begin
  insert into public.profiles (id, display_name, email)
  values (
    new.id,
    coalesce(new.raw_user_meta_data ->> 'display_name', split_part(new.email, '@', 1)),
    new.email
  );
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

-- ===== Row Level Security ==================================================
create or replace function public.is_admin()
returns boolean
language sql
security definer set search_path = ''
stable
as $$
  select exists (
    select 1 from public.profiles where id = auth.uid() and role = 'admin'
  );
$$;

alter table public.profiles              enable row level security;
alter table public.categories            enable row level security;
alter table public.subcategories         enable row level security;
alter table public.items                 enable row level security;
alter table public.history               enable row level security;
alter table public.recipes               enable row level security;
alter table public.recipe_ingredients    enable row level security;
alter table public.recipe_steps          enable row level security;
alter table public.notification_settings enable row level security;
alter table public.notifications         enable row level security;
alter table public.device_tokens         enable row level security;

-- profiles: own row; admin can read and suspend everyone
create policy "profiles: read own or admin" on public.profiles
  for select using (id = auth.uid() or public.is_admin());
create policy "profiles: update own or admin" on public.profiles
  for update using (id = auth.uid() or public.is_admin());

-- categories / subcategories: built-in rows readable by all, own rows full access
create policy "categories: read built-in or own" on public.categories
  for select using (user_id is null or user_id = auth.uid());
create policy "categories: write own" on public.categories
  for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "subcategories: read built-in or own" on public.subcategories
  for select using (user_id is null or user_id = auth.uid());
create policy "subcategories: write own" on public.subcategories
  for all using (user_id = auth.uid()) with check (user_id = auth.uid());

-- user data: only the owner
create policy "items: own" on public.items
  for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "history: own" on public.history
  for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "notification_settings: own" on public.notification_settings
  for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "notifications: own" on public.notifications
  for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "device_tokens: own" on public.device_tokens
  for all using (user_id = auth.uid()) with check (user_id = auth.uid());

-- recipes: everyone signed in can read, only admin can change
create policy "recipes: read" on public.recipes
  for select using (auth.uid() is not null);
create policy "recipes: admin write" on public.recipes
  for all using (public.is_admin()) with check (public.is_admin());
create policy "recipe_ingredients: read" on public.recipe_ingredients
  for select using (auth.uid() is not null);
create policy "recipe_ingredients: admin write" on public.recipe_ingredients
  for all using (public.is_admin()) with check (public.is_admin());
create policy "recipe_steps: read" on public.recipe_steps
  for select using (auth.uid() is not null);
create policy "recipe_steps: admin write" on public.recipe_steps
  for all using (public.is_admin()) with check (public.is_admin());

-- ===== built-in categories ================================================
insert into public.categories
  (name, name_en, icon_name, color_value, form_type, default_notify_days, is_built_in, page_key)
values
  ('บริการสมาชิก', 'Subscription', 'ic_subscription.png', 4286274810, 'recurring', 3, true, 'subscription'),
  ('อาหารและวัตถุดิบ', 'Food', 'ic_food.png', 4282234996, 'expiry', 1, true, 'food'),
  ('ประกันสินค้า', 'Warranty', 'ic_warranty.png', 4283404023, 'warranty', 30, true, 'warranty'),
  ('เครื่องสำอาง', 'Cosmetics', 'ic_cosmetics.png', 4294925450, 'pao', 7, true, 'cosmetic'),
  ('อื่น ๆ', 'Others', 'ic_other.png', 4286274810, 'expiry', 7, true, null);
