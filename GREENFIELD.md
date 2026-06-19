# Greenfield base branch

Persistent starting point for new community portal deployments. Based on upstream [`cursorcommunityled/Cursor-Event-Portal`](https://github.com/cursorcommunityled/Cursor-Event-Portal) with city-specific content removed.

## Customize first

1. **`src/content/site.config.ts`** — set `communityNameLocal`, `city`, `country`, `siteUrl`, `lumaUrl`, `defaultTimezone`, and optional `defaultActiveEventSlug` / `easterEggEventSlug`.
2. **`src/content/events.ts`** — add landing-page event cards.
3. **Supabase** — run `supabase/schema.sql`, then migrations in `supabase/migrations/` (Calgary/SAIT seed migrations were removed on this branch).
4. **`.env.local`** — copy from `.env.example`; use `NEXT_PUBLIC_USE_MOCK_DATA=true` for local dev without Supabase.

## Mock mode

- Event slug: `tahiti-meetup-2026`
- Admin code: `MOCK-ADMIN`
- Admin URL: `/admin/MOCK-ADMIN`

See [`docs/TAHITI_EVENT_PLAN.md`](./docs/TAHITI_EVENT_PLAN.md) for the full Tahiti event setup checklist.

## Branch relationship

| Branch | Purpose |
|--------|---------|
| `main` | Fork history (Shanghai rebrand, upstream syncs) |
| `project/greenfield` | Clean upstream base for new projects |

Track upstream with `git fetch upstream` and merge or cherry-pick feature commits as needed.
