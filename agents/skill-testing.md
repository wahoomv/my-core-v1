# Skill: Testing

Purpose: concise testing rules and commands for backend and frontend work.

Quick links
- Testing tasks: [docs/TASKS.md](../docs/TASKS.md)
- Conventions: [docs/CONVENTIONS.md](../docs/CONVENTIONS.md)

Essential commands
- Backend tests (PHPUnit / Pest): `make test` or `docker compose exec backend php artisan test`
- Migrate test DB (if needed): `make migrate` or `docker compose exec backend php artisan migrate --env=testing`
- Frontend typecheck: `make npm-typecheck` or `docker compose exec frontend npx tsc --noEmit`

Agent testing rules
- Always run the relevant test suite locally (via containers) before opening a PR.
- Include tests for bug fixes and new features; add factories and seeders as needed for reproducible tests.
- Keep tests deterministic: avoid external network calls; mock or stub external services.

Writing tests guidance
- Backend: use Feature tests for endpoints, Unit tests for services. Use Form Requests for validation and test them.
- Frontend: add TypeScript types and unit tests for logic-heavy hooks; ensure components render with expected state.

CI hints
- CI should run `make test` and `make npm-typecheck` on PRs; consider caching vendor/node modules between runs.
