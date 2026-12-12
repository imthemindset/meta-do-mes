-- Pomar do Nicolas: uma linha de jogo por conta (cada família só vê a sua).
-- Rode uma vez no Supabase: SQL Editor > New query > cole e clique Run.
create table if not exists public.jogo (
  user_id uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  dados jsonb not null,
  atualizado bigint default 0,
  updated_at timestamptz default now()
);
alter table public.jogo enable row level security;

drop policy if exists "jogo le" on public.jogo;
drop policy if exists "jogo insere" on public.jogo;
drop policy if exists "jogo altera" on public.jogo;
drop policy if exists "jogo apaga" on public.jogo;
create policy "jogo le" on public.jogo for select using (user_id = auth.uid());
create policy "jogo insere" on public.jogo for insert with check (user_id = auth.uid());
create policy "jogo altera" on public.jogo for update using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "jogo apaga" on public.jogo for delete using (user_id = auth.uid());

grant select, insert, update, delete on public.jogo to authenticated;
