## Learned User Preferences
- Prefer using the Render MCP/plugin and related Cursor skills for Render deploy and service work when they are enabled.
- Prefer using Nia (CLI or MCP) for upstream package documentation, breaking-change research, and dependency-upgrade planning when it is enabled and relevant.
- Prefer config-driven feature toggles (e.g. `siteConfig.easterEggEventSlug`) over hardcoding event slugs in scattered files.
- Historical migration files must never be edited; rebrand or schema changes should add new migrations rather than rewriting old ones.
- When implementing from a user-attached plan file, do not edit that plan file; apply changes in the codebase and use todos for tracking.

## Learned Workspace Facts
- The workspace is `Cursor-Event-Portal`, a Next.js event portal project using Supabase and environment-variable-driven setup.
- The project includes Render deployment configuration in `render.yaml`. Render cron services are commented out there until they are needed; `/api/cron/*` routes remain for when a scheduler is enabled.
- Production is deployed on Render at https://cursor-event-portal.onrender.com; example service names in `render.yaml` may not match the live service name shown in the Render dashboard. If the live site shows stale branding or outdated copy, confirm a recent successful deploy from `main` and that the URL matches the active service (older bookmarks may still use a legacy Render hostname).
- The `[eventSlug]` URL segment must match Supabase `events.slug` and the `id` values in `src/content/events.ts`; `app_settings.active_event_slug` selects the default active event when set. Renaming a slug requires coordinated database updates, `next.config.mjs` redirects for old paths, and an audit of hardcoded slug constants (including event-specific features).
- Landing hero and listing imagery under `public/cursor_china_photo/` is assigned into `src/content/header-photos.ts`, `events.ts`, and `world-events.ts` by `scripts/assign-china-photos.ts` (re-run only when that folder still contains the expected stable `china-NN.*` inputs).
- `next.config.mjs` carries the production domain allowlist under `experimental.serverActions.allowedOrigins` (separate from `images.remotePatterns`, which only includes Supabase hosts).
- The `en-CA` locale is used across 8+ admin/action files as a date-formatting trick for ISO-style YYYY-MM-DD output; changing locale affects date-parsing logic in those files.
- `buildHomeJsonLd()` in `LandingPage.tsx` constructs JSON-LD structured data from `siteConfig` and `events.ts`; any site branding change should be verified there.
- A Shanghai rebrand plan in `.cursor/plans/shanghai_china_rebrand_b5a49747.plan.md` tracks a 50+-file migration from Calgary/Canada to Shanghai/China across 16 sections with 15 todos.

## Cursor Cloud specific instructions

### Service overview
Single Next.js 16 (App Router) web service — no separate backend, workers, or databases to run locally. Supabase is an external hosted service; there is no local DB to start.

### Running in mock mode (no Supabase credentials)
Set `NEXT_PUBLIC_USE_MOCK_DATA=true` in `.env.local` to swap the real Supabase query layer for an in-memory mock (`src/lib/mock/queries.ts`, aliased in `next.config.mjs` under `turbopack.resolveAlias`). This returns sample data for all pages without any external service. The mock event slug is `shanghai-march-2026`; the attendee portal auto-authenticates as `MOCK_USERS[0]` (Alex Chen) so attendee pages like `/shanghai-march-2026/agenda` and `/competitions` render without a real check-in.

Mock mode only swaps the **read** layer. Most write paths (server actions and `/api/*` routes) call `createServiceClient()` (`src/lib/supabase/server.ts`), which **throws** without `SUPABASE_SERVICE_ROLE_KEY`, so interactive writes (attendee check-in via `/api/checkin`, Q&A posting, voting, etc.) do not work in mock mode. A handful of actions are mock-aware and do mutate the in-memory store (e.g. `updateEntry`/`deleteEntry`/`removeEntryMedia` in `src/lib/actions/competitions.ts`), so editing your own competition entry on `/competitions` is a working end-to-end write demo in mock mode. In-memory mutations reset when the dev server restarts. Some client components (e.g. `SurveyPopupAlert`) call the Supabase browser client directly and log harmless `Failed to fetch` errors in mock mode.

### Dev commands (see `package.json`)
- `npm run dev` — starts the Next.js dev server on port 3000.
- `npm run lint` — runs ESLint via flat config (`eslint.config.mjs`). The codebase has some pre-existing lint warnings.
- `npm run build` — production build.

### Native dependencies
The `sharp` npm package may require system libraries on some platforms. `canvas` was removed during the Next 16 upgrade.

### ESLint config
The repo uses ESLint 9 flat config (`eslint.config.mjs`) extending `eslint-config-next/core-web-vitals` and `eslint-config-next/typescript`. Do **not** add a legacy `.eslintrc.json` — the flat config is authoritative.

### Admin pages
Admin routes are at `/admin/<adminCode>/<section>`. The mock admin code is `MOCK-ADMIN` (see `src/lib/mock/data.ts`).
