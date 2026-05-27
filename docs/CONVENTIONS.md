# CONVENTIONS.md

Naming, structure, and pattern rules for this project.
Both humans and AI agents should follow these strictly.

---

## PHP / Laravel

### Files & Classes
- Controllers: `PascalCase`, singular noun — `UserController`
- Models: `PascalCase`, singular — `User`, `BookingSlot`
- Migrations: auto-generated snake_case timestamp prefix
- Services: `PascalCase` + `Service` suffix — `BookingService`
- Requests: `PascalCase` + `Request` suffix — `StoreBookingRequest`
- Resources: `PascalCase` + `Resource` suffix — `UserResource`
- Policies: `PascalCase` + `Policy` suffix — `BookingPolicy`

### Methods
- Controller methods: standard resourceful names — `index`, `show`, `store`, `update`, `destroy`
- Service methods: verb + noun — `createBooking`, `cancelBooking`
- Scope methods: `scope` prefix — `scopeActive`, `scopeByUser`

### Database
- Table names: snake_case, plural — `booking_slots`, `user_profiles`
- Column names: snake_case — `created_at`, `user_id`
- Foreign keys: `{table_singular}_id` — `user_id`, `booking_id`
- Pivot tables: alphabetical singular — `booking_user`
- Indexes: `{table}_{column}_index`

### API Routes
- All under `/api/v1/` prefix
- Kebab-case segments — `/api/v1/booking-slots`
- Plural resource names — `/api/v1/users`, `/api/v1/bookings`
- Nested only one level deep — `/api/v1/users/{user}/bookings`

---

## TypeScript / React

### Files & Components
- Components: `PascalCase` — `BookingCard.tsx`
- Hooks: `camelCase` with `use` prefix — `useBookingList.ts`
- Services/utils: `camelCase` — `bookingApi.ts`, `formatDate.ts`
- Types: `PascalCase`, no `I` prefix — `Booking`, `UserProfile`
- Enums: `PascalCase` — `BookingStatus`

### Folder Structure (`src/`)
```
src/
├── api/          API service layer (all fetch calls)
├── components/   Shared/reusable UI components
├── features/     Feature-scoped components, hooks, logic
├── hooks/        Global shared custom hooks
├── pages/        Route-level components
├── types/        Global TypeScript types/interfaces
└── utils/        Pure utility functions
```

### Patterns
- Every API call lives in `src/api/` — never `fetch()` inside components
- Complex types go in `src/types/` — never inline in components
- `import type` for type-only imports
- No default export for types/interfaces
- Component props defined as `interface` with `Props` suffix — `BookingCardProps`

---

## Git

### Branch Names
- `feat/short-description`
- `fix/short-description`
- `chore/short-description`
- `docs/short-description`

### Commit Messages
Conventional Commits format:
```
feat: add booking cancellation endpoint
fix: resolve pagination off-by-one in listings
chore: update PHP dependencies
docs: add API response format to CLAUDE.md
```

---

## Docker & Environment

- Never commit `.env` — only `.env.example`
- All new environment variables must be added to `.env.example`
- All commands run inside containers via `make` or `docker compose exec`
- Service names are stable: `backend`, `frontend`, `postgres`, `redis`, `nginx`
