-- Общий список подарков для himikmetan-wq.github.io/podarki
create table if not exists public.gift_lists (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.gift_lists enable row level security;
drop policy if exists "gifts read" on public.gift_lists;
drop policy if exists "gifts insert" on public.gift_lists;
drop policy if exists "gifts update" on public.gift_lists;
create policy "gifts read"   on public.gift_lists for select to anon, authenticated using (true);
create policy "gifts insert" on public.gift_lists for insert to anon, authenticated with check (id = 'ny2027');
create policy "gifts update" on public.gift_lists for update to anon, authenticated using (id = 'ny2027') with check (id = 'ny2027');
grant select, insert, update on public.gift_lists to anon, authenticated;
