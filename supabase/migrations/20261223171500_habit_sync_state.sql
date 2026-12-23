create table if not exists public.habit_sync_state (
  sync_key text primary key,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.habit_sync_state enable row level security;

drop policy if exists "habit_sync_state_anon_all" on public.habit_sync_state;
create policy "habit_sync_state_anon_all"
  on public.habit_sync_state
  for all
  to anon, authenticated
  using (true)
  with check (true);
