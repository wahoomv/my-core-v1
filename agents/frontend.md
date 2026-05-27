# Frontend agent guidance

Purpose: concise, actionable instructions for AI agents working on the React frontend.

Quick links
- Architecture & rationale: [docs/ARCHITECTURE.md](../docs/ARCHITECTURE.md)
- Coding conventions: [docs/CONVENTIONS.md](../docs/CONVENTIONS.md)
- Agent guardrails: [.claude/CLAUDE.md](../.claude/CLAUDE.md)

Essential commands (use containers)
- Start dev environment: `make up`.
- Shell into frontend: `docker compose exec frontend /bin/sh` or use `make` targets.
- Install deps: `npm install` (inside container) or `make npm-install`.
- Dev server: `make dev` or `docker compose exec frontend npm run dev`.
- Type check: `make npm-typecheck` or `docker compose exec frontend npx tsc --noEmit`.
- Build: `make build` or `docker compose exec frontend npm run build`.

Agent rules (frontend)
- Do not leave `console.log` in committed code.
- TypeScript strict mode is enforced — avoid `any` and use `import type` where appropriate.
- Centralize API calls through the `api/` service layer; do not inline `fetch` in components.
- Use functional components and hooks only; create custom hooks for shared stateful logic.

When opening PRs
- Include typecheck results and a short note if any required TypeScript changes affect backend contracts.
