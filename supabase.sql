-- Rhythm: one private row per signed-in person.
create table if not exists public.rhythm_state (
  user_id uuid primary key references auth.users (id) on delete cascade,
  display_name text not null default '',
  state jsonb not null default '{}'::jsonb,
  backup jsonb,
  updated_at timestamptz not null default now()
);

alter table public.rhythm_state enable row level security;

create policy "read own rhythm"
  on public.rhythm_state for select
  using (auth.uid() = user_id);

create policy "insert own rhythm"
  on public.rhythm_state for insert
  with check (auth.uid() = user_id);

create policy "update own rhythm"
  on public.rhythm_state for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create policy "delete own rhythm"
  on public.rhythm_state for delete
  using (auth.uid() = user_id);
