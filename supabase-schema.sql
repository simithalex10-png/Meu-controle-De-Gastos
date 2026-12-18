-- Atelier Financeiro: banco privado no Supabase
-- Execute este arquivo inteiro no SQL Editor do seu projeto Supabase.

create table if not exists public.finance_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{"transactions":[],"budgets":[],"goals":[],"accounts":[]}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.finance_data enable row level security;

drop policy if exists "Users can read their own finance data" on public.finance_data;
create policy "Users can read their own finance data"
on public.finance_data for select
to authenticated
using (auth.uid() = user_id);

drop policy if exists "Users can insert their own finance data" on public.finance_data;
create policy "Users can insert their own finance data"
on public.finance_data for insert
to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Users can update their own finance data" on public.finance_data;
create policy "Users can update their own finance data"
on public.finance_data for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

-- A tabela não deve ser pública. Não crie políticas para anon.
