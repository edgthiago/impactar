-- Impactar · Controle de Vagas
-- Rode este script no SQL Editor de um projeto Supabase (novo ou dedicado).

create table if not exists public.vagas (
  id          uuid primary key default gen_random_uuid(),
  titulo      text not null,
  setor       text,
  qtd         int  not null default 1 check (qtd >= 1),
  resp        text,
  descricao   text,
  status      text not null default 'aberta' check (status in ('aberta','fechada','finalizada')),
  criada_em   timestamptz not null default now(),
  criado_por  uuid default auth.uid() references auth.users(id) on delete set null,
  historico   jsonb not null default '[]'::jsonb
);

-- Histórico de status mantido pelo banco (não depende do navegador).
create or replace function public.vagas_historico()
returns trigger language plpgsql as $$
begin
  if tg_op = 'INSERT' then
    new.historico := jsonb_build_array(jsonb_build_object('status', new.status, 'em', now()));
  elsif new.status is distinct from old.status then
    new.historico := old.historico || jsonb_build_object('status', new.status, 'em', now());
  else
    new.historico := old.historico;
  end if;
  return new;
end $$;

drop trigger if exists trg_vagas_historico on public.vagas;
create trigger trg_vagas_historico
  before insert or update on public.vagas
  for each row execute function public.vagas_historico();

-- Só usuários logados acessam.
alter table public.vagas enable row level security;

create policy "vagas_select" on public.vagas for select to authenticated using (true);
create policy "vagas_insert" on public.vagas for insert to authenticated with check (true);
create policy "vagas_update" on public.vagas for update to authenticated using (true) with check (true);
create policy "vagas_delete" on public.vagas for delete to authenticated using (true);
