-- Glicovida — esquema do banco (Supabase/Postgres) com segurança por linha (RLS).
-- Rode no Supabase: SQL Editor -> New query -> cole tudo -> Run.
-- Cada usuário só acessa os próprios dados.

-- PERFIS (um por usuário)
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  name text,
  diabetes_type text,
  age int,
  weight numeric,
  height int,
  range_min int default 70,
  range_max int default 180,
  goal text,
  updated_at timestamptz default now()
);
alter table public.profiles enable row level security;
create policy "perfil_select_own" on public.profiles for select using (auth.uid() = id);
create policy "perfil_insert_own" on public.profiles for insert with check (auth.uid() = id);
create policy "perfil_update_own" on public.profiles for update using (auth.uid() = id) with check (auth.uid() = id);

-- MEDIÇÕES
create table if not exists public.readings (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  value int not null,
  measured_at timestamptz not null,
  note text,
  created_at timestamptz default now()
);
alter table public.readings enable row level security;
create policy "med_select_own" on public.readings for select using (auth.uid() = user_id);
create policy "med_insert_own" on public.readings for insert with check (auth.uid() = user_id);
create policy "med_update_own" on public.readings for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "med_delete_own" on public.readings for delete using (auth.uid() = user_id);
create index if not exists readings_user_measured_idx on public.readings (user_id, measured_at);

-- PERMISSÕES: liberar o papel do usuário logado (a RLS acima ainda restringe por linha).
grant usage on schema public to authenticated;
grant select, insert, update, delete on public.profiles to authenticated;
grant select, insert, update, delete on public.readings to authenticated;
