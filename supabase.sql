-- SMT Defect Lab: per-user case sync. Run once in Supabase SQL editor.
create table if not exists public.cases (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  id text not null,
  data jsonb not null,
  u bigint not null default 0,
  deleted boolean not null default false,
  primary key (user_id, id)
);
alter table public.cases enable row level security;
create policy "own rows" on public.cases for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update, delete on public.cases to authenticated;
