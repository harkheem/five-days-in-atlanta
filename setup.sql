-- Five Days in Atlanta: database setup
-- Paste this whole file into Supabase > SQL Editor > New query, then press Run.

create table if not exists public.picks (
  visitor    text not null check (visitor in ('mina','keem')),
  slot       text not null check (char_length(slot) <= 12),
  choice     int  not null check (choice between 0 and 9),
  updated_at timestamptz not null default now(),
  primary key (visitor, slot)
);

create table if not exists public.events (
  id         bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  visitor    text not null check (visitor in ('mina','keem')),
  kind       text not null check (kind in ('visit','pick','unpick','love')),
  slot       text check (char_length(slot) <= 12),
  choice     int  check (choice between 0 and 9)
);

alter table public.picks  enable row level security;
alter table public.events enable row level security;

-- The page reads and writes with the public key, so allow exactly what it needs.
create policy "read picks"   on public.picks  for select to anon using (true);
create policy "add picks"    on public.picks  for insert to anon with check (true);
create policy "change picks" on public.picks  for update to anon using (true) with check (true);
create policy "clear picks"  on public.picks  for delete to anon using (true);

create policy "read events"  on public.events for select to anon using (true);
create policy "add events"   on public.events for insert to anon with check (true);
-- No update or delete on events, so the history can't be edited from the page.

-- Packing checklist and notes (added later)
create table if not exists public.packing (
  visitor    text not null check (visitor in ('mina','keem')),
  item       text not null check (char_length(item) <= 24),
  updated_at timestamptz not null default now(),
  primary key (visitor, item)
);
create table if not exists public.notes (
  id         bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  visitor    text not null check (visitor in ('mina','keem')),
  body       text not null check (char_length(body) between 1 and 1000)
);
alter table public.packing enable row level security;
alter table public.notes   enable row level security;
create policy "read packing"  on public.packing for select to anon using (true);
create policy "add packing"   on public.packing for insert to anon with check (true);
create policy "clear packing" on public.packing for delete to anon using (true);
create policy "read notes"    on public.notes   for select to anon using (true);
create policy "add notes"     on public.notes   for insert to anon with check (true);
alter table public.events drop constraint if exists events_kind_check;
alter table public.events add constraint events_kind_check check (kind in ('visit','pick','unpick','love','note','pack','unpack'));
