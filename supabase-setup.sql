-- English Gamifight – run once in Supabase: SQL Editor → New query → paste → Run
-- Uses its own tables (en_*), so it can share a project with the German app.

create table if not exists public.en_players (
  id uuid primary key references auth.users(id) on delete cascade,
  name text not null default 'Player',
  xp integer not null default 0,
  level integer not null default 1,
  streak integer not null default 0,
  learned integer not null default 0,
  mastered integer not null default 0,
  week_xp integer not null default 0,
  week integer not null default 0,
  updated_at timestamptz not null default now()
);

create table if not exists public.en_progress (
  id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.en_players  enable row level security;
alter table public.en_progress enable row level security;

-- Leaderboard: every signed-in player can read names and scores; each player writes only their own row.
drop policy if exists "en_players read"   on public.en_players;
drop policy if exists "en_players insert" on public.en_players;
drop policy if exists "en_players update" on public.en_players;
drop policy if exists "en_players delete" on public.en_players;
create policy "en_players read"   on public.en_players for select to authenticated using (true);
create policy "en_players insert" on public.en_players for insert to authenticated with check (auth.uid() = id);
create policy "en_players update" on public.en_players for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);
create policy "en_players delete" on public.en_players for delete to authenticated using (auth.uid() = id);

-- Progress: private – only the owner can read or write it.
drop policy if exists "en_progress own" on public.en_progress;
create policy "en_progress own" on public.en_progress for all to authenticated
  using (auth.uid() = id) with check (auth.uid() = id);
