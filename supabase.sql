-- Rode no Supabase: SQL Editor > New query > cole e clique Run.
create table if not exists public.itens (
  id text primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  t text not null check (t in ('meta','venda')),
  mes text not null,
  valor numeric(12,2) not null check (valor > 0),
  descr text default '',
  data date,
  ts bigint,
  created_at timestamptz default now()
);
alter table public.itens enable row level security;

-- Só o dono do email liberado lê e escreve, e só as próprias linhas.
create policy "dono le" on public.itens for select
  using (user_id = auth.uid() and auth.jwt()->>'email' = 'netozael@gmail.com');
create policy "dono insere" on public.itens for insert
  with check (user_id = auth.uid() and auth.jwt()->>'email' = 'netozael@gmail.com');
create policy "dono altera" on public.itens for update
  using (user_id = auth.uid() and auth.jwt()->>'email' = 'netozael@gmail.com');
create policy "dono apaga" on public.itens for delete
  using (user_id = auth.uid() and auth.jwt()->>'email' = 'netozael@gmail.com');

-- Permissões da tabela para usuários logados (as regras acima ainda limitam ao seu email).
grant select, insert, update, delete on public.itens to authenticated;
