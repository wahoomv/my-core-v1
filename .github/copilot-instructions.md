# GitHub Copilot / AI agent instructions

Purpose: Short, GitHub-focused guidance that complements `AGENTS.md` and `.claude/CLAUDE.md`.

Key points

- Entry files: start by reading [AGENTS.md](AGENTS.md) and [.claude/CLAUDE.md](.claude/CLAUDE.md).
- Run commands inside containers only — use `make` targets or `docker compose exec`.

PR and Commit conventions

- Keep PRs small and focused: prefer one logical area per PR (backend, frontend, infra).
- Always include relevant tests and typechecks. For backend include PHPUnit tests and migrations; for frontend include TypeScript typecheck and affected components.
- If adding or changing database schema, include a new migration and a short summary in the PR description.

Safety and secrets

- Never add secrets or credentials to the repo. Do not modify `.env.example` except to update keys' descriptions.

Automation hints for maintainers

- Suggested CI checks for Pull Requests: `make test` (backend), `make npm-typecheck` (frontend), and any linters mentioned in `docs/CONVENTIONS.md`.

Where to ask

- See [docs/TASKS.md](docs/TASKS.md) for active maintainers and work items; open a draft PR or issue if unsure about a change.

Minimality rule for agents

- Link to docs; do not duplicate large sections from `docs/`. If a doc is missing or ambiguous, ask the maintainer before making large changes.
