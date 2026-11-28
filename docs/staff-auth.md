# Staff authorization

Supabase Auth is the intended identity provider. Memberships are scoped to one location and role. Authenticated users read only their own memberships and assigned locations. No client writes are granted. Apply this migration to an isolated Supabase project before integrating live authentication. The monitor demo currently uses synthetic identities and has no live backend connection. Order RLS will be added with the authoritative order schema migration; this migration does not modify Project 1 data.
