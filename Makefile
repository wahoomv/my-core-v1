.PHONY: help up down restart build logs \
        shell-backend shell-frontend shell-postgres \
        migrate seed fresh test \
        npm-install npm-dev npm-build npm-typecheck \
        artisan tinker queue-work

# Default target
help:
	@echo ""
	@echo "  Available commands:"
	@echo ""
	@echo "  Docker"
	@echo "    make up              Start all containers"
	@echo "    make down            Stop all containers"
	@echo "    make restart         Restart all containers"
	@echo "    make build           Rebuild images (no cache)"
	@echo "    make logs            Tail all container logs"
	@echo ""
	@echo "  Shells"
	@echo "    make shell-backend   Shell into backend container"
	@echo "    make shell-frontend  Shell into frontend container"
	@echo "    make shell-postgres  psql into postgres container"
	@echo ""
	@echo "  Laravel"
	@echo "    make migrate         Run pending migrations"
	@echo "    make seed            Run database seeders"
	@echo "    make fresh           Fresh migrate + seed"
	@echo "    make test            Run PHPUnit tests"
	@echo "    make tinker          Open Laravel Tinker"
	@echo "    make queue-work      Start queue worker"
	@echo ""
	@echo "  Frontend"
	@echo "    make npm-install     Install npm packages"
	@echo "    make npm-dev         Start Vite dev server"
	@echo "    make npm-build       Production build"
	@echo "    make npm-typecheck   Run TypeScript type check"
	@echo ""

# ─── Docker ────────────────────────────────────────────────────────────────
up:
	docker compose up -d

down:
	docker compose down

restart:
	docker compose restart

build:
	docker compose build --no-cache

logs:
	docker compose logs -f

# ─── Shells ────────────────────────────────────────────────────────────────
shell-backend:
	docker compose exec backend bash

shell-frontend:
	docker compose exec frontend sh

shell-postgres:
	docker compose exec postgres psql -U $${DB_USERNAME} -d $${DB_DATABASE}

# ─── Laravel ───────────────────────────────────────────────────────────────
migrate:
	docker compose exec backend php artisan migrate

seed:
	docker compose exec backend php artisan db:seed

fresh:
	docker compose exec backend php artisan migrate:fresh --seed

test:
	docker compose exec backend php artisan test

tinker:
	docker compose exec backend php artisan tinker

queue-work:
	docker compose exec backend php artisan queue:work --tries=3

artisan:
	docker compose exec backend php artisan $(filter-out $@,$(MAKECMDGOALS))

# ─── Frontend ──────────────────────────────────────────────────────────────
npm-install:
	docker compose exec frontend npm install

npm-dev:
	docker compose exec frontend npm run dev

npm-build:
	docker compose exec frontend npm run build

npm-typecheck:
	docker compose exec frontend npx tsc --noEmit

# Catch-all to allow: make artisan route:list
%:
	@:
