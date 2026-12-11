-- Back Nine database setup. Paste into Supabase: SQL Editor > New query > Run.

-- Each player's finished rounds. Only the owner can see or change them.
create table if not exists public.rounds (
  id text primary key,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  played_on date,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.rounds enable row level security;
drop policy if exists "own rounds" on public.rounds;
create policy "own rounds" on public.rounds for all
  using (user_id = auth.uid()) with check (user_id = auth.uid());

-- Each player's round in progress, club distances and display name.
create table if not exists public.user_state (
  user_id uuid primary key default auth.uid() references auth.users on delete cascade,
  name text,
  current jsonb,
  clubs jsonb,
  updated_at timestamptz not null default now()
);
alter table public.user_state enable row level security;
drop policy if exists "own state" on public.user_state;
create policy "own state" on public.user_state for all
  using (user_id = auth.uid()) with check (user_id = auth.uid());

-- Green and tee pins, shared by every signed-in player: pin a green once and everyone gets it.
create table if not exists public.pins (
  course text not null,
  hole int not null check (hole between 1 and 18),
  kind text not null check (kind in ('green','tee')),
  lat double precision not null,
  lon double precision not null,
  updated_by uuid default auth.uid() references auth.users on delete set null,
  updated_at timestamptz not null default now(),
  primary key (course, hole, kind)
);
alter table public.pins enable row level security;
drop policy if exists "pins read" on public.pins;
drop policy if exists "pins write" on public.pins;
drop policy if exists "pins update" on public.pins;
create policy "pins read" on public.pins for select to authenticated using (true);
create policy "pins write" on public.pins for insert to authenticated with check (true);
create policy "pins update" on public.pins for update to authenticated using (true) with check (true);

-- Let signed-in players use the tables (row-level security above still limits rounds and state to their owner).
grant select, insert, update, delete on public.rounds to authenticated;
grant select, insert, update, delete on public.user_state to authenticated;
grant select, insert, update on public.pins to authenticated;
