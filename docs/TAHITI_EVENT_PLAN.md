# Cursor Tahiti Event — Setup Plan

This document is your end-to-end checklist for turning this greenfield portal into the live site for your Cursor community event in Tahiti.

**Event slug (canonical):** `tahiti-meetup-2026`  
**Timezone:** `Pacific/Tahiti` (UTC−10, no daylight saving)

---

## What’s already done (quick wins)

| Item | File / location | Status |
|------|-----------------|--------|
| Community branding (Tahiti, Papeete, timezone) | `src/content/site.config.ts` | Done |
| Landing-page event card | `src/content/events.ts` | Done — update date/venue/Luma when confirmed |
| Tahiti-themed featured copy | `src/content/featured.ts` | Done |
| Footer locale text | `src/content/locales/en.json` | Done |
| Mock dev event (no Supabase needed) | `src/lib/mock/data.ts` | Done |
| Supabase seed script | `scripts/seed-tahiti-event.sql` | Done — run after DB setup |
| Portal CTA without Luma | `src/components/landing/UpcomingEvents.tsx` | Done |

---

## Phase 1 — Lock in event basics (you)

Fill these in before going live:

| Field | Placeholder | Where to update |
|-------|-------------|-----------------|
| **Event date** | TBD (e.g. July 2026) | `src/content/events.ts`, `scripts/seed-tahiti-event.sql`, mock data |
| **Venue name** | TBD | Same files + Supabase `events` row |
| **Address** | Papeete area, French Polynesia | Same |
| **Capacity** | 50–80 (adjust) | Seed script + admin |
| **Luma registration URL** | Not created yet | `site.config.ts` `lumaUrl`, `events.ts` `lumaUrl` |
| **Event format** | Meetup vs hackathon | `is_hackathon` in DB; drives hackathon UI |
| **Organizers / ambassadors** | Your profile(s) | `src/content/ambassadors.ts` |
| **Hosting partners** | Coworking space, sponsors | `src/content/partners.ts` |
| **Production URL** | e.g. `https://cursor-tahiti.onrender.com` | `.env.local`, Render, `NEXT_PUBLIC_BASE_URL` |

### Recommended event format for a first Tahiti meetup

- **3–4 hours**, evening start (e.g. 18:00–22:00 local)
- **Agenda:** doors → welcome → 1–2 talks or live Cursor demos → open build/networking → optional lightning demos
- **Portal features to enable:** agenda, Q&A, polls, check-in, post-event feedback survey
- **Optional later:** demo sign-up slots, easter-egg Cursor Credits hunt, photo gallery

---

## Phase 2 — Local development

```bash
cp .env.local.example .env.local
# Add: NEXT_PUBLIC_USE_MOCK_DATA=true

npm install
npm run dev
```

| URL | Purpose |
|-----|---------|
| `http://localhost:3000` | Landing page (Tahiti branding + event card) |
| `http://localhost:3000/tahiti-meetup-2026` | Attendee portal (mock) |
| `http://localhost:3000/admin/MOCK-ADMIN` | Admin dashboard (mock) |

---

## Phase 3 — Supabase & production

### 3.1 Database

1. Create a [Supabase](https://supabase.com) project.
2. Run `supabase/schema.sql` in the SQL Editor.
3. Run migrations in `supabase/migrations/` **in filename order**.
4. Run `scripts/seed-tahiti-event.sql` (edit date/venue first).
5. Set active event in `app_settings`:

```sql
INSERT INTO app_settings (key, value)
VALUES ('active_event_slug', 'tahiti-meetup-2026')
ON CONFLICT (key) DO UPDATE SET value = EXCLUDED.value;
```

### 3.2 Environment variables

```bash
NEXT_PUBLIC_SUPABASE_URL=...
NEXT_PUBLIC_SUPABASE_ANON_KEY=...
SUPABASE_SERVICE_ROLE_KEY=...
RESEND_API_KEY=...          # magic-link emails
NEXT_PUBLIC_BASE_URL=https://your-domain.com
NEXT_PUBLIC_USE_MOCK_DATA=   # unset or false in production
```

### 3.3 Admin access

- Note the `admin_code` from the seeded event (or generate via `generate_admin_code()`).
- Admin URL: `/admin/<admin_code>`
- Add organizer emails to `src/lib/auth/admin-allowlist.ts` for static admin access.

### 3.4 Deploy

See `DEPLOYMENT.md` and `render.yaml`. Push to GitHub → connect Render → set env vars → deploy.

---

## Phase 4 — Pre-event (2–4 weeks before)

### Registration (Luma)

- [ ] Create Luma event under [Cursor Community calendar](https://lu.ma/cursorcommunity)
- [ ] Set capacity, date, venue, description (French + English if bilingual audience)
- [ ] Paste Luma URL into `site.config.ts` and `events.ts`
- [ ] Import registrations: Admin → Registrations → Import (or manual check-in)

### Portal content

- [ ] **Agenda** — Admin → Agenda (or edit seed SQL before import)
- [ ] **Resources** — WiFi, venue map, Cursor install links
- [ ] **Slide deck** — Upload PDF in Admin → Slides (syncs to display mode)
- [ ] **Survey** — Post-event feedback form in Admin → Surveys
- [ ] **Announcements** — Draft welcome + housekeeping messages

### Landing page polish

- [ ] Add your photo(s) to `src/content/ambassadors.ts`
- [ ] Add venue/coworking logo to `src/content/partners.ts`
- [ ] Replace header grid photos in `src/content/header-photos.ts` with Tahiti event shots (after you have them)
- [ ] Optional: French locale in `src/content/locales/fr.json`

### Staff & ops

- [ ] Recruit 1–2 volunteers for check-in (`/staff/<slug>/checkin`)
- [ ] Print QR codes for check-in and table networking (Admin → Networking)
- [ ] Test magic-link login flow with a real email (Resend)
- [ ] Run through full attendee journey on a phone

---

## Phase 5 — Event day

| Time | Action |
|------|--------|
| T−60 min | Set event status to `active` in admin; test display screen `/tahiti-meetup-2026/display` |
| Doors open | Staff check-in; attendees complete optional intake for networking |
| During | Live announcements, Q&A moderation, polls |
| Demos (optional) | Open demo sign-up window in admin if using competition slots |
| End | Trigger feedback survey popup; thank-you announcement |

### Display mode

- Projector URL: `/<event-slug>/display` — shows agenda timer, announcements, slide sync

---

## Phase 6 — Post-event

- [ ] Upload photos (Admin or `npm run bulk-upload-photos`)
- [ ] Mark event `completed` in admin
- [ ] Move event card to `status: 'past'` in `events.ts`; add recap photos
- [ ] Export analytics & survey responses (Admin → Export)
- [ ] Share recap on X / LinkedIn; link Luma recap if available
- [ ] Intake data auto-deletes per `data_retention_days` (default 60) — see `DATA_RETENTION.md`

---

## Feature matrix — what to turn on

| Feature | Meetup | Hackathon | Admin path |
|---------|--------|-----------|------------|
| Agenda | ✅ | ✅ | Agenda |
| Q&A | ✅ | ✅ | Q&A |
| Polls | ✅ | ✅ | Polls |
| Check-in | ✅ | ✅ | Check-in |
| Speed networking | Optional | ✅ | Networking |
| Demo competitions | Optional | ✅ | Competitions / Demos |
| Hackathon teams | — | ✅ | Hackathon |
| Easter egg credits | Fun extra | Fun extra | Data → Credits |
| Photo gallery | Post-event | Post-event | Photos |

---

## Open questions for you

Answer these and we can wire the next batch of changes:

1. **Exact date and time?** (needed for agenda, Luma, and seed SQL)
2. **Venue name and address?**
3. **Meetup or hackathon?**
4. **Your name, photo, and social links** for the ambassadors section?
5. **Luma URL** once the event page is live?
6. **Production domain** preference?

---

## File reference

```
src/content/site.config.ts     # Community name, city, timezone, active slug
src/content/events.ts          # Landing-page event cards
src/content/ambassadors.ts     # Organizer profiles
src/content/partners.ts        # Sponsor / venue logos
src/content/featured.ts        # Hero featured blurb
src/content/header-photos.ts   # Bento grid on homepage
src/lib/mock/data.ts           # Local dev without Supabase
scripts/seed-tahiti-event.sql  # Production DB seed
```
