-- public.rls_auto_enable() is created by the project's "auto-enable RLS"
-- option. It runs from an event trigger, so nobody needs to call it through
-- the API (/rest/v1/rpc). Advisors 0028 / 0029.
revoke execute on function public.rls_auto_enable() from public, anon, authenticated;
