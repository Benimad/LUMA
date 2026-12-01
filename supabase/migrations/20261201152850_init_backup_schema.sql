-- LUMA backup schema (local-first: the phone is the source of truth, these
-- tables are the signed-in user's backup). Every table has RLS: a user can
-- only read and write their own rows. Deleting the auth user deletes all of
-- their data (on delete cascade).

-- Profile and settings chosen in onboarding ------------------------------

create table public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  display_name text not null default '' check (char_length(display_name) <= 40),
  goal text not null default '',
  health_goals text[] not null default '{}',
  energy_mode boolean not null default false,
  cycle_length smallint not null default 28 check (cycle_length between 15 and 90),
  period_length smallint not null default 5 check (period_length between 1 and 15),
  due_date date,
  trying_feeling text not null default '',
  trying_timing text not null default '',
  trying_duration text not null default '',
  reminders_opt_in boolean not null default false,
  move_minutes smallint not null default 20,
  food_style text not null default 'Everything',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- Logged period start days ----------------------------------------------

create table public.period_starts (
  user_id uuid not null references auth.users (id) on delete cascade,
  start_date date not null,
  created_at timestamptz not null default now(),
  primary key (user_id, start_date)
);

-- One log per user and day ----------------------------------------------

create table public.day_logs (
  user_id uuid not null references auth.users (id) on delete cascade,
  day date not null,
  flow smallint not null default 0 check (flow between 0 and 3),
  mood text,
  ovulation_test text,
  symptoms text[] not null default '{}',
  note text not null default '' check (char_length(note) <= 2000),
  updated_at timestamptz not null default now(),
  primary key (user_id, day)
);

-- updated_at ---------------------------------------------------------------

create function public.set_updated_at()
returns trigger
language plpgsql
security invoker
set search_path = ''
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create trigger profiles_updated_at before update on public.profiles
  for each row execute function public.set_updated_at();
create trigger day_logs_updated_at before update on public.day_logs
  for each row execute function public.set_updated_at();

revoke execute on function public.set_updated_at() from public, anon, authenticated;

-- Access: signed-in users only, never anon -----------------------------------

alter table public.profiles enable row level security;
alter table public.period_starts enable row level security;
alter table public.day_logs enable row level security;

revoke all on public.profiles, public.period_starts, public.day_logs from anon;
grant select, insert, update, delete
  on public.profiles, public.period_starts, public.day_logs to authenticated;

-- profiles: the row id is the user id.
create policy "Own profile: read" on public.profiles for select
  to authenticated using ((select auth.uid()) = id);
create policy "Own profile: create" on public.profiles for insert
  to authenticated with check ((select auth.uid()) = id);
create policy "Own profile: update" on public.profiles for update
  to authenticated
  using ((select auth.uid()) = id)
  with check ((select auth.uid()) = id);
create policy "Own profile: delete" on public.profiles for delete
  to authenticated using ((select auth.uid()) = id);

-- period_starts
create policy "Own periods: read" on public.period_starts for select
  to authenticated using ((select auth.uid()) = user_id);
create policy "Own periods: create" on public.period_starts for insert
  to authenticated with check ((select auth.uid()) = user_id);
create policy "Own periods: update" on public.period_starts for update
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
create policy "Own periods: delete" on public.period_starts for delete
  to authenticated using ((select auth.uid()) = user_id);

-- day_logs
create policy "Own logs: read" on public.day_logs for select
  to authenticated using ((select auth.uid()) = user_id);
create policy "Own logs: create" on public.day_logs for insert
  to authenticated with check ((select auth.uid()) = user_id);
create policy "Own logs: update" on public.day_logs for update
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
create policy "Own logs: delete" on public.day_logs for delete
  to authenticated using ((select auth.uid()) = user_id);
