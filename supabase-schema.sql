-- قاعدة بيانات أولية لمنصة إعدادات PUBG Mobile وFree Fire
create table if not exists public.games (
  id text primary key,
  name text not null
);
insert into public.games(id,name) values
 ('pubg','PUBG Mobile'),('freefire','Free Fire')
on conflict (id) do nothing;

create table if not exists public.devices (
  id text primary key,
  brand_id text not null,
  brand_name text not null,
  model_name text not null,
  screen_inches numeric,
  refresh_rate integer,
  tier integer check (tier between 1 and 3),
  created_at timestamptz not null default now()
);

create table if not exists public.sensitivity_profiles (
  id bigint generated always as identity primary key,
  game_id text not null references public.games(id),
  device_id text references public.devices(id) on delete cascade,
  style text not null default 'balanced',
  values jsonb not null,
  is_community boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.user_favorites (
  user_id uuid not null references auth.users(id) on delete cascade,
  device_id text not null references public.devices(id) on delete cascade,
  game_id text not null references public.games(id),
  created_at timestamptz not null default now(),
  primary key(user_id,device_id,game_id)
);

alter table public.games enable row level security;
alter table public.devices enable row level security;
alter table public.sensitivity_profiles enable row level security;
alter table public.user_favorites enable row level security;

-- قراءة عامة للألعاب والأجهزة والإعدادات المنشورة.
create policy "games readable by everyone" on public.games for select using (true);
create policy "devices readable by everyone" on public.devices for select using (true);
create policy "profiles readable by everyone" on public.sensitivity_profiles for select using (true);

-- المستخدم يدير مفضلاته فقط.
create policy "users manage own favorites" on public.user_favorites
for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
