begin;
create extension if not exists pgtap with schema extensions;
set local search_path = public, extensions, pg_catalog;
select plan(12);
select has_table('public', 'rop_staff_locations');
select has_table('public', 'rop_staff_memberships');
select has_table('auth', 'users');
select results_eq(
  $$select id from public.rop_staff_locations where id like 'demo-%' order by id$$,
  $$values ('demo-north'::text), ('demo-south'::text)$$,
  'Both deterministic synthetic locations exist');
select is((select relrowsecurity from pg_class where oid = 'public.rop_staff_locations'::regclass), true, 'Location RLS enabled');
select is((select relrowsecurity from pg_class where oid = 'public.rop_staff_memberships'::regclass), true, 'Membership RLS enabled');
select ok(has_table_privilege('authenticated', 'public.rop_staff_locations', 'SELECT'), 'Authenticated location read grant');
select ok(has_table_privilege('authenticated', 'public.rop_staff_memberships', 'SELECT'), 'Authenticated membership read grant');
select ok(not has_table_privilege('anon', 'public.rop_staff_locations', 'SELECT'), 'Anonymous location read denied');
select ok(not has_table_privilege('anon', 'public.rop_staff_memberships', 'SELECT'), 'Anonymous membership read denied');
select ok(not has_table_privilege('authenticated', 'public.rop_staff_memberships', 'INSERT'), 'Membership creation reserved for trusted administration');
select ok(not has_table_privilege('authenticated', 'public.rop_staff_locations', 'UPDATE'), 'Location updates reserved for trusted administration');
select * from finish();
rollback;
