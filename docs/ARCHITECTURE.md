# ARCHITECTURE.md

Stack decisions, rationale, and major technical choices.
Update this file when adding new dependencies or changing patterns.

---

## Stack Overview

| Concern        | Choice                  | Reason |
|----------------|-------------------------|--------|
| Backend        | Laravel 13 (PHP 8.4)    | Mature REST API framework, strong Eloquent ORM |
| Frontend       | React 19 + Vite + TS    | Server Components-ready, fast dev builds |
| Database       | PostgreSQL 18            | JSONB support, strong typing, production-grade |
| Cache / Queue  | Redis 7                  | Fast in-memory store, queue driver |
| Web Server     | Nginx (Alpine)           | Reverse proxy to PHP-FPM |
| Auth           | Laravel Sanctum          | SPA token auth, lightweight |
| Runtime        | Docker                   | Consistent environments dev → prod |

---

## Key Decisions

### API-Only Backend
Laravel serves no views. All UI is handled by the React SPA. This gives a clean separation of concerns and allows the API to be consumed by mobile clients in future.

### API Versioning
All routes prefixed with `/api/v1/`. Version bump only when breaking changes are introduced.

### Response Envelope
All responses wrapped in `{ data, meta, message }` for consistent client handling. Error responses use `{ message, errors }`.

### Eloquent Scoping Strategy
Global scopes applied at the model level for multi-tenant or user-scoped data. This avoids forgetting scope conditions on individual queries.

### RBAC via Gates & Policies
Authorization handled exclusively through Laravel Gates (simple checks) and Policies (resource-bound). No inline permission checks in controllers.

### Service Layer
Controllers are thin orchestrators. Business logic lives in `app/Services/`. This keeps controllers testable and logic reusable.

---

## Dependencies Log

Track significant packages added here with the reason.

### Backend
| Package | Reason | Added |
|---------|--------|-------|
| laravel/sanctum | SPA authentication | — |

### Frontend
| Package | Reason | Added |
|---------|--------|-------|
| react-router-dom | Client-side routing | — |
| axios | HTTP client with interceptors | — |
| @tanstack/react-query | Server state management | — |
