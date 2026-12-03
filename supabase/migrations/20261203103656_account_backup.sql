-- Account backup (DESIGN.md 32). LUMA stays local-first: the phone is the
-- source of truth and this is the signed-in user's copy, one row per user.
-- The row holds a snapshot of the app's saved data (the same keys the phone
-- stores), so new app fields are backed up without a schema change.

create table public.backups (
  user_id uuid primary key references auth.users (id) on delete cascade,
  data jsonb not null,
  -- The snapshot format, so a future app can migrate old backups.
  format smallint not null default 1,
  app_version text not null default '' check (char_length(app_version) <= 20),
  updated_at timestamptz not null default now(),
  -- A year of daily logs is well under 1 MB; refuse runaway payloads.
  constraint backups_data_size check (octet_length(data::text) <= 2000000)
);

create trigger backups_updated_at before update on public.backups
  for each row execute function public.set_updated_at();

alter table public.backups enable row level security;

revoke all on public.backups from anon;
grant select, insert, update, delete on public.backups to authenticated;

create policy "Own backup: read" on public.backups for select
  to authenticated using ((select auth.uid()) = user_id);
create policy "Own backup: create" on public.backups for insert
  to authenticated with check ((select auth.uid()) = user_id);
create policy "Own backup: update" on public.backups for update
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
create policy "Own backup: delete" on public.backups for delete
  to authenticated using ((select auth.uid()) = user_id);

-- In-app account deletion (App Store guideline 5.1.1(v)). Deleting the auth
-- user cascades to the backup and every other table of the user. It only
-- ever deletes the caller: the id comes from the verified JWT.
create function public.delete_my_account()
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  uid uuid := (select auth.uid());
begin
  if uid is null then
    raise exception 'Not signed in' using errcode = '28000';
  end if;
  delete from auth.users where id = uid;
end;
$$;

revoke execute on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;
