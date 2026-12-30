-- Educational example: remediated RLS patterns matching PolicyGuard checks.
-- Informational template only; verify against your own application threat model.

create table public.projects (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null,
  title text not null
);

alter table public.projects enable row level security;
alter table public.projects force row level security;

create policy "projects_select_own"
  on public.projects
  for select
  to authenticated
  using ((select auth.uid()) = owner_id);

create policy "projects_insert_own"
  on public.projects
  for insert
  to authenticated
  with check ((select auth.uid()) = owner_id);

create policy "projects_update_own"
  on public.projects
  for update
  to authenticated
  using ((select auth.uid()) = owner_id)
  with check ((select auth.uid()) = owner_id);

create table public.notes (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null,
  body text not null
);

alter table public.notes enable row level security;
alter table public.notes force row level security;

create policy "notes_select_own"
  on public.notes
  for select
  to authenticated
  using ((select auth.uid()) = owner_id);

create policy "notes_update_own"
  on public.notes
  for update
  to authenticated
  using ((select auth.uid()) = owner_id)
  with check ((select auth.uid()) = owner_id);
