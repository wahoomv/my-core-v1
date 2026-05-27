# CLAUDE.md — Agent Instructions

This file is read automatically by Claude Code at the start of every session.
Keep it accurate and up to date as the project evolves.

---

## Stack

| Layer      | Technology                          |
|------------|-------------------------------------|
| Backend    | Laravel 13 · PHP 8.4 · REST API only |
| Frontend   | React 19 · Vite · TypeScript (strict) |
| Database   | PostgreSQL 18                        |
| Cache/Queue| Redis                                |
| Runtime    | Docker (all services containerized)  |
| Auth       | Laravel Sanctum (SPA tokens)         |

---

## Project Structure

```
backend/     Laravel 13 API
frontend/    React 19 + Vite + TypeScript SPA
docker/      Nginx config, DB init scripts
docs/        Architecture, conventions, tasks
```

---

## Architecture Rules

- Laravel is API-only — no Blade views, no web routes except auth callbacks
- All API routes under `/api/v1/` prefix with versioning
- Frontend is a standalone SPA that consumes the API
- All DB access through Eloquent — no raw SQL queries
- Strict Eloquent scoping — always scope by tenant/user where applicable
- Multi-tenancy via global scopes on models, not query duplication
- RBAC using Gates and Policies — never inline permission checks

---

## API Response Format

Every API response must follow this envelope:

```json
{
  "data": {},
  "meta": {},
  "message": "string"
}
```

For errors:

```json
{
  "message": "string",
  "errors": {}
}
```

---

## PHP Conventions

- `declare(strict_types=1);` at the top of every PHP file
- PSR-12 code style enforced
- Use constructor property promotion where possible
- Use readonly properties for value objects
- Form Requests for all validation — never validate in controllers
- Services for business logic — controllers only orchestrate
- Repository pattern for complex queries
- Never edit existing migrations — always create a new one to alter

---

## TypeScript Conventions

- Strict mode enabled — no `any` type ever
- Functional components only — no class components
- Custom hooks for all shared stateful logic
- API calls via a central `api/` service layer, never inline `fetch`
- Types and interfaces in `src/types/` — never inline complex types
- `import type` for type-only imports

---

## Docker Rules

- All commands run inside containers — never on the host directly
- Use `make` commands or `docker compose exec` for everything
- Never run `php artisan` or `npm` directly on the host
- Services: `backend`, `frontend`, `nginx`, `postgres`, `redis`

---

## What NOT to Do

- No `console.log` left in committed frontend code
- No `dd()` or `dump()` left in committed backend code
- No `.env` direct edits — update `.env.example` instead
- No raw SQL — use Eloquent query builder or DB facade with bindings
- No logic in route files — use controllers
- No fat controllers — business logic belongs in Service classes
- No `any` in TypeScript
- Do not install new packages without noting them in `docs/ARCHITECTURE.md`

---

## Active Tasks

See `docs/TASKS.md` for current work in progress.

---

## Key Docs

- `docs/ARCHITECTURE.md` — stack decisions and rationale
- `docs/CONVENTIONS.md` — detailed naming and pattern rules
- `docs/TASKS.md` — active backlog and agent task queue
