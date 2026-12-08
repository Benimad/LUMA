-- Server-side limits for the "ask" Edge Function. The app's own limit
-- (3 questions a day for free users) protects the experience; this one
-- protects the AI bill: the function is callable with the publishable key,
-- so without it anyone could send unlimited questions.
--
-- Only SHA-256 hashes are stored (never a raw IP or device id), one counter
-- per bucket and day, and rows older than yesterday are deleted on the fly.

create table public.ask_usage (
  bucket text not null check (char_length(bucket) <= 80),
  day date not null default current_date,
  hits integer not null default 0,
  primary key (bucket, day)
);

create index ask_usage_day on public.ask_usage (day);

-- No client ever reads or writes this table: RLS on, no policy, no grant.
alter table public.ask_usage enable row level security;
revoke all on public.ask_usage from anon, authenticated;

-- Counts one question for every bucket and says whether all of them are
-- still within their limit. Atomic per bucket (insert … on conflict).
create function public.ask_hit(p_buckets text[], p_limits integer[])
returns boolean
language plpgsql
set search_path = ''
as $$
declare
  i integer;
  n integer;
  ok boolean := true;
begin
  if p_buckets is null or p_limits is null
     or cardinality(p_buckets) <> cardinality(p_limits)
     or cardinality(p_buckets) > 4 then
    raise exception 'ask_hit: bad arguments';
  end if;

  delete from public.ask_usage where day < current_date - 1;

  for i in 1 .. cardinality(p_buckets) loop
    insert into public.ask_usage as u (bucket, day, hits)
    values (p_buckets[i], current_date, 1)
    on conflict (bucket, day) do update set hits = u.hits + 1
    returning u.hits into n;
    if n > p_limits[i] then
      ok := false;
    end if;
  end loop;
  return ok;
end;
$$;

-- Only the Edge Function (service role) may call it.
revoke execute on function public.ask_hit(text[], integer[])
  from public, anon, authenticated;
grant execute on function public.ask_hit(text[], integer[]) to service_role;
