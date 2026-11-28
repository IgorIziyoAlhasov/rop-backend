# Local development — BE-0

## Prerequisites

Windows with hardware virtualization enabled, WSL 2, Docker Desktop using Linux containers and the WSL 2 engine, Node.js 22 or newer, npm and Git.

In elevated PowerShell, check `wsl --status` and `wsl --version`. If absent, run `wsl --install`, restart if prompted, then run `wsl --update` and `wsl --set-default-version 2`.

Install Docker Desktop from https://www.docker.com/products/docker-desktop/ and start it. Verify with `docker info` and `docker run --rm hello-world`. Check `node --version`, `npm --version`, and `git --version`.

If virtualization is disabled, inspect Task Manager > Performance > CPU and enable virtualization in firmware as appropriate. If the Docker daemon is unavailable, start Docker Desktop and check the WSL 2 engine settings.

## Safety

Use synthetic data only. Do not link to a hosted Supabase project, commit credentials, or run destructive resets against non-local databases.

## Checkpoint status

Repository baseline: c5065b0, incorporating staff migration 869a423. Existing staff migration is preserved. Configuration, seeds, pgTAP and CI are supplied below; runtime validation remains pending.

## Foundation commands

From the repository root in ordinary PowerShell (Docker Desktop must be running):

```powershell
npm ci
npm run supabase:start
npm run supabase:status
npm run test:db
npm run supabase:stop
```

The pinned CLI is installed locally by npm; its installation downloads a platform binary. First startup downloads container images and may take several minutes. No Supabase login is needed.

| Service | Local address |
|---|---|
| Studio | http://127.0.0.1:54323 |
| API and Auth | http://127.0.0.1:54321 |
| PostgreSQL | 127.0.0.1:54322 |
| Local email viewer | http://127.0.0.1:54324 |

Open Studio and inspect the public tables `rop_staff_locations` and `rop_staff_memberships`. The locations table should contain Demo North and Demo South on a fresh/reset database; memberships are initially empty. Auth is enabled but staff accounts will be provisioned in BE-1.

### Destructive local reset

```powershell
npm run supabase:reset:local
npm run test:db
```

This deletes local database changes and recreates the database from migrations and synthetic seeds. Use only when local changes may be discarded. Ordinary stop/start preserves local database data.

### Troubleshooting

- Docker unavailable: start Docker Desktop and wait for its engine; check `docker info`.
- Port conflict: stop the conflicting local service or coordinate a port change in `supabase/config.toml`.
- CLI installation fails: check npm logs, network access to npm and GitHub releases, and Node version; do not install the CLI globally.
- A failed database test or startup is a failed acceptance gate; capture terminal output before changing files.
- Keep development services private to your machine; do not expose them to public networks. Never use local test keys for hosted environments.

### QA

GitHub Actions builds a disposable local database, resets it from migrations and seeds, executes pgTAP, and uploads a database test log. The migration remains unchanged. This checkpoint has not yet been validated against running Docker in the development workspace; CI and local runtime confirmation are required.
