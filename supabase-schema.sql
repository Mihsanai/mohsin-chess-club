-- Run this in Supabase Dashboard → SQL Editor.
-- This starter schema supports authenticated users and simple 2-player room sync.
create table if not exists public.chess_rooms (
  id uuid primary key default gen_random_uuid(),
  code text not null unique,
  white_id uuid not null references auth.users(id) on delete cascade,
  black_id uuid references auth.users(id) on delete set null,
  fen text not null,
  pgn text not null default '',
  status text not null default 'waiting' check (status in ('waiting','playing','finished')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.chess_rooms enable row level security;
create policy "Signed-in users can view rooms" on public.chess_rooms
for select to authenticated using (true);
create policy "Users can create their own rooms" on public.chess_rooms
for insert to authenticated with check (auth.uid() = white_id);
create policy "Players can update their rooms" on public.chess_rooms
for update to authenticated
using (auth.uid() = white_id or auth.uid() = black_id or (black_id is null and status = 'waiting'))
with check (auth.uid() = white_id or auth.uid() = black_id);
-- Enable Realtime for the table:
alter publication supabase_realtime add table public.chess_rooms;
