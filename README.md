# my-core-v1

Reusable project template — Laravel 13 API + React 19 + PostgreSQL 18 + Docker.

## Stack

- **Backend** Laravel 13 · PHP 8.4 · PHP-FPM
- **Frontend** React 19 · Vite · TypeScript (strict)
- **Database** PostgreSQL 18
- **Cache / Queue** Redis 7
- **Web Server** Nginx
- **Auth** Laravel Sanctum (SPA tokens)

## Quick Start

```bash
# 1. Copy environment file
cp .env.example .env

# 2. Start containers
make up

# 3. Install backend dependencies
make shell-backend
composer install
php artisan key:generate
exit

# 4. Run migrations
make migrate

# 5. Install frontend dependencies
make npm-install
```

Then open:
- API → http://localhost:8000/api/v1
- Frontend dev server → http://localhost:5173

## Common Commands

```bash
make help           # List all available commands
make up             # Start all containers
make fresh          # Migrate fresh + seed
make test           # Run PHPUnit tests
make npm-typecheck  # TypeScript type check
make shell-backend  # Shell into backend
```

## Docs

- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) — Stack decisions and rationale
- [`docs/CONVENTIONS.md`](docs/CONVENTIONS.md) — Naming and pattern rules
- [`docs/TASKS.md`](docs/TASKS.md) — Active task backlog
- [`.claude/CLAUDE.md`](.claude/CLAUDE.md) — AI agent instructions
