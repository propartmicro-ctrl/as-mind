-- AS Mind : réglages, séances, points du jour, carnet et plan de course (une ligne par compte)
create table if not exists public.as_mind_profils (
  user_id    uuid primary key references auth.users(id) on delete cascade,
  data       jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.as_mind_profils enable row level security;
drop policy if exists "mon profil mind" on public.as_mind_profils;
create policy "mon profil mind" on public.as_mind_profils for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update, delete on public.as_mind_profils to authenticated;
-- le niveau AS accepte désormais les séances AS Mind
alter table public.as_events drop constraint if exists as_events_app_check;
alter table public.as_events add constraint as_events_app_check check (app in ('lift','run','ride','swim','multi','hybrid','mobility','cross','fuel','mind','other'));
