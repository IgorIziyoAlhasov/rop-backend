# ROP backend

Shared authoritative database, authentication and API contracts for the customer app, restaurant monitor and back office.

## Local foundation (BE-0)

See [local development](docs/local-development.md) for Windows prerequisites, commands and troubleshooting. See [staff authorization](docs/staff-auth.md) for the preserved staff membership schema.

```powershell
npm ci
npm run supabase:start
npm run supabase:status
npm run test:db
npm run supabase:stop
```

No hosted Supabase account or real customer data is required. Staff identities and live monitor integration belong to BE-1.
