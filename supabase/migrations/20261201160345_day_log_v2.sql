-- Daily log v2 (DESIGN.md 17): several moods, discharge, sex, activity,
-- pills, tests, water, weight and basal temperature; plus the log
-- preferences on the profile. The tables are still empty (sync not built),
-- so the single `mood` column is replaced by `moods`.

alter table public.day_logs
  drop column mood,
  add column moods text[] not null default '{}',
  add column discharge text,
  add column sex text[] not null default '{}',
  add column activity text[] not null default '{}',
  add column pill text,
  add column pills text[] not null default '{}',
  add column pregnancy_test text,
  add column water smallint not null default 0 check (water between 0 and 30),
  add column weight_kg numeric(5, 1) check (weight_kg between 20 and 250),
  add column temperature_c numeric(4, 2) check (temperature_c between 33 and 43);

alter table public.profiles
  add column imperial_units boolean not null default false,
  add column log_order text[] not null default '{}',
  add column log_hidden text[] not null default '{}',
  add column custom_pills text[] not null default '{}';
