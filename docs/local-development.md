# Local development — BE-0

## Prerequisites

Windows with hardware virtualization enabled, WSL 2, Docker Desktop using Linux containers and the WSL 2 engine, Node.js 22 or newer, npm and Git.

In elevated PowerShell, check `wsl --status` and `wsl --version`. If absent, run `wsl --install`, restart if prompted, then run `wsl --update` and `wsl --set-default-version 2`.

Install Docker Desktop from https://www.docker.com/products/docker-desktop/ and start it. Verify with `docker info` and `docker run --rm hello-world`. Check `node --version`, `npm --version`, and `git --version`.

If virtualization is disabled, inspect Task Manager > Performance > CPU and enable virtualization in firmware as appropriate. If the Docker daemon is unavailable, start Docker Desktop and check the WSL 2 engine settings.

## Safety

Use synthetic data only. Do not link to a hosted Supabase project, commit credentials, or run destructive resets against non-local databases.

## Checkpoint status

Repository baseline: 869a423. Existing staff migration is preserved. Local runtime, CLI installation, configuration, seeds, pgTAP and CI remain pending at this prerequisite checkpoint. No runtime tests have been executed.
