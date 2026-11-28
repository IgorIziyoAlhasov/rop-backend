-- Synthetic local fixtures only. Staff identities are introduced in BE-1.
insert into public.rop_staff_locations (id, name) values
  ('demo-north', 'Demo North'),
  ('demo-south', 'Demo South')
on conflict (id) do update set name = excluded.name;
