# Skill: Releasing

Purpose: provide a short release checklist and safe steps for packaging and releasing changes.

Quick links
- Release-related tasks: [docs/TASKS.md](../docs/TASKS.md)
- Architecture & deploy notes: [docs/ARCHITECTURE.md](../docs/ARCHITECTURE.md)

Release checklist (agent-friendly)
1. Ensure all tests pass: `make test` and `make npm-typecheck`.
2. Run a production build of the frontend: `docker compose exec frontend npm run build`.
3. Create or verify database migrations are included and tested.
4. Bump version and tag semantically (use `vMAJOR.MINOR.PATCH`).
5. Create release notes / changelog summarizing user-facing changes and migrations.

Packaging & deployment notes
- For containerized deployment, build images with proper tags and push to the registry used by maintainers. Prefer `make` targets if present.
- Include migration order and downtime expectations in the release notes.

Rollback guidance
- Provide a clear rollback plan in the PR if migrations are non-reversible: include a rollback migration or steps to restore from backup.
