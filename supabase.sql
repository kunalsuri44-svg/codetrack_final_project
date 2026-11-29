-- Run this script in Supabase: SQL Editor -> New query -> Run.
create table if not exists public.tasks (
  id uuid primary key default gen_random_uuid(),
  title text not null check (char_length(title) <= 90),
  done boolean not null default false,
  created_at timestamptz not null default now()
);
create table if not exists public.notes (
  id uuid primary key default gen_random_uuid(),
  title text not null check (char_length(title) <= 70),
  body text not null check (char_length(body) <= 1000),
  created_at timestamptz not null default now()
);
-- Classroom demonstration setup only. These policies allow public access.
-- For a real multi-user product, enable Supabase Auth and restrict rows by user_id.
alter table public.tasks enable row level security;
alter table public.notes enable row level security;
create policy "Allow demo task read" on public.tasks for select using (true);
create policy "Allow demo task insert" on public.tasks for insert with check (true);
create policy "Allow demo task update" on public.tasks for update using (true) with check (true);
create policy "Allow demo task delete" on public.tasks for delete using (true);
create policy "Allow demo note read" on public.notes for select using (true);
create policy "Allow demo note insert" on public.notes for insert with check (true);
create policy "Allow demo note delete" on public.notes for delete using (true);
