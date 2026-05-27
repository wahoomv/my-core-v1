# Backend agent guidance

Purpose: concise, actionable instructions for AI agents working on the Laravel backend.

Quick links
- Architecture rules: [docs/ARCHITECTURE.md](../docs/ARCHITECTURE.md)
- Coding conventions: [docs/CONVENTIONS.md](../docs/CONVENTIONS.md)
- Agent guardrails: [.claude/CLAUDE.md](../.claude/CLAUDE.md)

Essential commands (always use containers)
- Start dev environment: `make up` or `docker compose up -d`.
- Shell into backend: `make shell-backend` then run commands inside container.
- Install PHP deps: `composer install` (run inside backend container).
- Run migrations: `make migrate`.
- Fresh DB + seed: `make fresh`.
- Run tests: `make test`.

Agent rules (backend)
- Never run `php artisan` on the host; use `docker compose exec backend php artisan ...`.
- Do not alter existing migrations; create a new migration to change schema.
- Follow PSR-12 and `declare(strict_types=1);` at top of PHP files.
- Keep controllers thin: move business logic into Services; use Form Requests for validation.
- Link to `docs/CONVENTIONS.md` for naming and architectural patterns rather than copying them.

When opening PRs
- Limit backend changes to a focused scope; separate infra or frontend changes into separate PRs.
- Include migration files, tests, and any required seeder changes.
