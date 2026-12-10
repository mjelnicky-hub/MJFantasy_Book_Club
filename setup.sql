-- Book club poll: responses table (one row per person per round)
create table if not exists public.responses (
  round      text not null check (char_length(round) <= 40),
  name_key   text not null check (char_length(name_key) between 1 and 40),
  name       text not null check (char_length(name) between 1 and 40),
  days       text[] not null default '{}' check (cardinality(days) <= 62),
  updated_at timestamptz not null default now(),
  primary key (round, name_key)
);

alter table public.responses enable row level security;

create policy "anyone can read"   on public.responses for select to anon, authenticated using (true);
create policy "anyone can add"    on public.responses for insert to anon, authenticated with check (true);
create policy "anyone can update" on public.responses for update to anon, authenticated using (true) with check (true);
create policy "anyone can remove" on public.responses for delete to anon, authenticated using (true);

grant select, insert, update, delete on public.responses to anon, authenticated;

-- live updates when someone saves
alter publication supabase_realtime add table public.responses;
