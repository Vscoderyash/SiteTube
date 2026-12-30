-- SiteTube database setup and safe repeatable migration.
-- Run in the Supabase SQL editor. This creates the table if needed and adds
-- missing columns without dropping existing rows or columns.

create table if not exists public.sitetube_websites (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  url text not null,
  name text not null,
  description text not null default '',
  category text not null default 'Unsorted',
  favorite boolean not null default false,
  views integer not null default 0 check (views >= 0),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.sitetube_websites
  add column if not exists user_id uuid references auth.users(id) on delete cascade,
  add column if not exists url text,
  add column if not exists name text,
  add column if not exists description text not null default '',
  add column if not exists category text not null default 'Unsorted',
  add column if not exists favorite boolean not null default false,
  add column if not exists views integer not null default 0,
  add column if not exists created_at timestamptz not null default now(),
  add column if not exists updated_at timestamptz not null default now();

create index if not exists sitetube_websites_created_at_idx
  on public.sitetube_websites (created_at desc);
create index if not exists sitetube_websites_user_id_idx
  on public.sitetube_websites (user_id);
create index if not exists sitetube_websites_name_idx
  on public.sitetube_websites (lower(name));

alter table public.sitetube_websites enable row level security;

drop policy if exists "SiteTube sites are searchable by signed-in users" on public.sitetube_websites;
create policy "SiteTube sites are searchable by signed-in users"
  on public.sitetube_websites for select to authenticated using (true);

drop policy if exists "Users add their own SiteTube sites" on public.sitetube_websites;
create policy "Users add their own SiteTube sites"
  on public.sitetube_websites for insert to authenticated with check (auth.uid() = user_id);

drop policy if exists "Users edit their own SiteTube sites" on public.sitetube_websites;
create policy "Users edit their own SiteTube sites"
  on public.sitetube_websites for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Users delete their own SiteTube sites" on public.sitetube_websites;
create policy "Users delete their own SiteTube sites"
  on public.sitetube_websites for delete to authenticated using (auth.uid() = user_id);

grant select, insert, update, delete on public.sitetube_websites to authenticated;
