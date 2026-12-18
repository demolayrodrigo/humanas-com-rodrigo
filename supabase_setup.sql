-- ============================================================================
-- HUMANAS COM RODRIGO — SQL do Ranking Mensal (Supabase / PostgreSQL)
-- Execute este script uma única vez em: Supabase -> SQL Editor -> New Query
-- ============================================================================

create table if not exists public.desafio_tentativas (
  id uuid primary key default gen_random_uuid(),
  round_id text not null,
  student_name text not null,
  student_email text not null,
  student_class text not null,
  attempt_number integer not null default 1,
  counts_for_ranking boolean not null default false,
  score integer not null check (score >= 0 and score <= 15),
  total_questions integer not null default 15,
  duration_seconds integer not null check (duration_seconds >= 0),
  started_at timestamptz not null,
  finished_at timestamptz not null,
  tab_switches integer not null default 0,
  away_seconds integer not null default 0,
  integrity_status text not null default 'LIMPA',
  created_at timestamptz not null default now()
);

-- Índice único parcial: garante no banco de dados que APENAS A 1ª TENTATIVA
-- de cada e-mail em cada rodada mensal (round_id) possa contar para o ranking.
create unique index if not exists idx_unique_official_attempt
  on public.desafio_tentativas (round_id, lower(student_email))
  where counts_for_ranking = true;

-- Índice para consulta rápida do Ranking dos Melhores do Mês
create index if not exists idx_ranking_mensal
  on public.desafio_tentativas (round_id, counts_for_ranking, score desc, duration_seconds asc);

-- Habilita Row Level Security (RLS)
alter table public.desafio_tentativas enable row level security;

-- Política de leitura pública do ranking
drop policy if exists "Leitura publica do ranking" on public.desafio_tentativas;
create policy "Leitura publica do ranking"
  on public.desafio_tentativas
  for select
  using (true);

-- Política de inserção controlada para novos envios da Arena
drop policy if exists "Envio de tentativas da Arena" on public.desafio_tentativas;
create policy "Envio de tentativas da Arena"
  on public.desafio_tentativas
  for insert
  with check (
    length(trim(student_name)) >= 3
    and position('@' in student_email) > 1
    and score >= 0
    and score <= total_questions
  );
