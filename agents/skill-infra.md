# Skill: Infra

Purpose: encapsulate infrastructure and dev-environment knowledge that an AI agent may need to perform infra tasks safely.

Quick links
- Repo docs: [docs/ARCHITECTURE.md](../docs/ARCHITECTURE.md)
- Docker + nginx configs: [docker/nginx/default.conf](../docker/nginx/default.conf) and [docker-compose.yml](../docker-compose.yml)

Essential commands (run inside host where appropriate, but prefer Make targets)
- Start environment: `make up`
- Stop: `make down` or `docker compose down`
- Rebuild containers (no cache): `make build` or `docker compose build --no-cache`
- Follow logs: `make logs` or `docker compose logs -f`

Agent rules (infra)
- Always prefer `make` targets declared in the repo; if absent, use `docker compose exec` with service names.
- Never run production-affecting commands without explicit maintainer approval.
- Do not edit `docker-compose.yml` or Nginx configs without a review-sized PR and test plan.

Backups & migrations
- For DB schema changes, include migration, a rollback migration if non-trivial, and a migration plan in the PR.
- For destructive ops (drops, truncates), require a maintainer sign-off.

CI / automation hints
- Suggest CI jobs that run containerized smoke tests against a test compose profile before merging infra changes.
