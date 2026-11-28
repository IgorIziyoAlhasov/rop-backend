-- Staff memberships are provisioned by trusted administration, not clients.
create table public.rop_staff_locations (
  id text primary key,
  name text not null
);
create table public.rop_staff_memberships (
  user_id uuid not null references auth.users(id) on delete cascade,
  location_id text not null references public.rop_staff_locations(id) on delete cascade,
  role text not null check (role in ('manager', 'kitchen')),
  primary key (user_id, location_id)
);
alter table public.rop_staff_locations enable row level security;
alter table public.rop_staff_memberships enable row level security;
revoke all on public.rop_staff_locations, public.rop_staff_memberships from anon, authenticated;
grant select on public.rop_staff_locations, public.rop_staff_memberships to authenticated;
create policy staff_read_own_memberships on public.rop_staff_memberships
  for select to authenticated using (user_id = (select auth.uid()));
create policy staff_read_assigned_locations on public.rop_staff_locations
  for select to authenticated using (exists (
    select 1 from public.rop_staff_memberships m
    where m.location_id = rop_staff_locations.id and m.user_id = (select auth.uid())
  ));
