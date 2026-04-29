create extension if not exists pgcrypto;

create table if not exists scanner_settings (
  id integer primary key,
  scanner_code text not null,
  settings jsonb not null,
  is_default_profile boolean not null default true,
  updated_at timestamptz default now()
);

create table if not exists scanner_state (
  id integer primary key,
  scanner_code text not null,
  pair text not null,
  state text not null,
  direction text,
  bias text,
  session text,
  entry numeric,
  stop numeric,
  target numeric,
  rr numeric,
  progress_percent integer,
  summary text,
  key_levels jsonb,
  checklist jsonb,
  reasoning text,
  last_scan_time timestamptz,
  raw_payload jsonb,
  updated_at timestamptz default now()
);

create table if not exists trade_ideas (
  id uuid primary key default gen_random_uuid(),
  scanner_code text not null,
  pair text not null,
  state text not null,
  direction text,
  bias text,
  session text,
  entry numeric,
  stop numeric,
  target numeric,
  rr numeric,
  progress_percent integer,
  summary text,
  checklist jsonb,
  status text not null,
  fingerprint text unique,
  outcome_price numeric,
  scan_time timestamptz not null,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

create table if not exists scanner_runs (
  id uuid primary key default gen_random_uuid(),
  scanner_code text not null,
  pair text not null,
  state text not null,
  progress_percent integer,
  summary text,
  scan_time timestamptz not null,
  created_at timestamptz default now()
);

create table if not exists learning_scan_journal (
  id uuid primary key default gen_random_uuid(),
  scanner_code text not null,
  pair text not null,
  scan_time timestamptz not null,
  trigger text,
  state text,
  session text,
  bias text,
  direction text,
  progress_percent integer,
  current_price numeric,
  summary text,
  hub_can_scan boolean,
  hub_status text,
  setup_snapshot jsonb,
  market_snapshot jsonb,
  settings_snapshot jsonb,
  created_at timestamptz default now()
);

create table if not exists learning_trade_journal (
  id uuid primary key default gen_random_uuid(),
  trade_idea_id uuid unique,
  scanner_code text not null,
  fingerprint text unique,
  pair text not null,
  status text,
  result text,
  direction text,
  session text,
  entry numeric,
  stop numeric,
  target numeric,
  rr numeric,
  risk numeric,
  idea_time timestamptz,
  trigger_time timestamptz,
  result_time timestamptz,
  outcome_price numeric,
  time_to_trigger_minutes integer,
  time_to_result_minutes integer,
  max_favourable_r numeric,
  max_adverse_r numeric,
  rr_tests jsonb,
  strategy_score integer,
  setup_snapshot jsonb,
  market_snapshot jsonb,
  settings_snapshot jsonb,
  learning_tags jsonb,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

create table if not exists learning_insights (
  id integer primary key,
  scanner_code text not null,
  insights jsonb not null,
  updated_at timestamptz default now()
);

create index if not exists trade_ideas_scan_time_idx on trade_ideas (scan_time desc);
create index if not exists trade_ideas_status_idx on trade_ideas (status);
create index if not exists scanner_runs_scan_time_idx on scanner_runs (scan_time desc);
create index if not exists learning_scan_journal_scan_time_idx on learning_scan_journal (scan_time desc);
create index if not exists learning_trade_journal_idea_time_idx on learning_trade_journal (idea_time desc);
create index if not exists learning_trade_journal_result_idx on learning_trade_journal (result);

alter table scanner_settings enable row level security;
alter table scanner_state enable row level security;
alter table trade_ideas enable row level security;
alter table scanner_runs enable row level security;
alter table learning_scan_journal enable row level security;
alter table learning_trade_journal enable row level security;
alter table learning_insights enable row level security;

do $$
begin
  if not exists (select 1 from pg_policies where schemaname = 'public' and tablename = 'scanner_settings' and policyname = 'Public read scanner_settings') then
    create policy "Public read scanner_settings" on scanner_settings for select using (true);
  end if;
  if not exists (select 1 from pg_policies where schemaname = 'public' and tablename = 'scanner_state' and policyname = 'Public read scanner_state') then
    create policy "Public read scanner_state" on scanner_state for select using (true);
  end if;
  if not exists (select 1 from pg_policies where schemaname = 'public' and tablename = 'trade_ideas' and policyname = 'Public read trade_ideas') then
    create policy "Public read trade_ideas" on trade_ideas for select using (true);
  end if;
  if not exists (select 1 from pg_policies where schemaname = 'public' and tablename = 'scanner_runs' and policyname = 'Public read scanner_runs') then
    create policy "Public read scanner_runs" on scanner_runs for select using (true);
  end if;
  if not exists (select 1 from pg_policies where schemaname = 'public' and tablename = 'learning_scan_journal' and policyname = 'Public read learning_scan_journal') then
    create policy "Public read learning_scan_journal" on learning_scan_journal for select using (true);
  end if;
  if not exists (select 1 from pg_policies where schemaname = 'public' and tablename = 'learning_trade_journal' and policyname = 'Public read learning_trade_journal') then
    create policy "Public read learning_trade_journal" on learning_trade_journal for select using (true);
  end if;
  if not exists (select 1 from pg_policies where schemaname = 'public' and tablename = 'learning_insights' and policyname = 'Public read learning_insights') then
    create policy "Public read learning_insights" on learning_insights for select using (true);
  end if;
end $$;
