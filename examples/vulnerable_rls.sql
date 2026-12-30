-- Educational example: common RLS mistakes flagged locally by PolicyGuard.
-- Compare with examples/secure_rls.sql for remediated patterns.

-- PG001: Missing ENABLE ROW LEVEL SECURITY
create table public.projects (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null,
  title text not null
);

create table public.notes (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null,
  body text not null
);

alter table public.notes enable row level security;

-- PG003: Overly permissive USING (true) policy
create policy "notes_read_all"
  on public.notes
  for select
  using (true);

-- PG004: Missing WITH CHECK on INSERT/UPDATE
-- PG005: Unwrapped auth.uid() call
create policy "notes_write_owner"
  on public.notes
  for update
  using (auth.uid() = owner_id);
