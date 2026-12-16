-- شغّل هذا الملف كاملاً في Supabase: SQL Editor > New query > Run
create table public.income (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  date date not null, cat text not null,
  amount numeric(14,2) not null check (amount > 0),
  note text, created_at timestamptz not null default now()
);
create table public.expenses (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  date date not null, cat text not null,
  amount numeric(14,2) not null check (amount > 0),
  note text, created_at timestamptz not null default now()
);
create table public.debts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  dir text not null check (dir in ('on','for')),      -- on = علينا ، for = لنا
  person text not null,
  amount numeric(14,2) not null check (amount > 0),
  due date, reason text,
  paid boolean not null default false,
  created_at timestamptz not null default now()
);
do $$ declare t text; begin
  foreach t in array array['income','expenses','debts'] loop
    execute format('alter table public.%I enable row level security', t);
    execute format('create policy "own rows" on public.%I for all to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid())', t);
    execute format('create index on public.%I (user_id)', t);
  end loop;
end $$;
