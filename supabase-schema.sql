-- Execute este SQL no Supabase > SQL Editor.
-- A tabela armazena o estado compartilhado do EscalaFlow.
create table if not exists public.app_state (
  id text primary key,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.app_state enable row level security;

drop policy if exists "authenticated users can read schedule" on public.app_state;
create policy "authenticated users can read schedule"
  on public.app_state for select to authenticated using (true);

drop policy if exists "authenticated users can create schedule" on public.app_state;
create policy "authenticated users can create schedule"
  on public.app_state for insert to authenticated with check (true);

drop policy if exists "authenticated users can update schedule" on public.app_state;
create policy "authenticated users can update schedule"
  on public.app_state for update to authenticated using (true) with check (true);

drop policy if exists "authenticated users can delete schedule" on public.app_state;
create policy "authenticated users can delete schedule"
  on public.app_state for delete to authenticated using (true);

-- Habilita eventos em tempo real para sincronizar outros navegadores conectados.
alter publication supabase_realtime add table public.app_state;
