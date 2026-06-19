-- ============================================================
-- Seed Cursor Tahiti Meetup 2026
-- Run in Supabase SQL Editor after schema + migrations.
-- Edit date, venue, and admin_code before running.
-- ============================================================

-- 1. Create the event
INSERT INTO events (
  slug,
  code,
  name,
  venue,
  address,
  capacity,
  start_time,
  end_time,
  status,
  timezone,
  admin_code,
  data_retention_days,
  is_hackathon,
  seating_enabled
)
VALUES (
  'tahiti-meetup-2026',
  'TAHITI26',
  'Cursor Community Meetup — Tahiti',
  'TBD — Papeete',                    -- TODO: venue name
  'Papeete, French Polynesia',        -- TODO: full address
  65,
  '2026-07-16 04:00:00+00',           -- 18:00 Pacific/Tahiti (UTC-10) — TODO: confirm date
  '2026-07-16 08:00:00+00',           -- 22:00 Pacific/Tahiti
  'published',
  'Pacific/Tahiti',
  'TAHITI-ADMIN',                     -- TODO: change to a secure code; admin URL is /admin/TAHITI-ADMIN
  60,
  false,
  true
)
ON CONFLICT (slug) DO UPDATE SET
  name = EXCLUDED.name,
  venue = EXCLUDED.venue,
  address = EXCLUDED.address,
  capacity = EXCLUDED.capacity,
  start_time = EXCLUDED.start_time,
  end_time = EXCLUDED.end_time,
  timezone = EXCLUDED.timezone,
  status = EXCLUDED.status;

-- 2. Set as active event for the portal
INSERT INTO app_settings (key, value)
VALUES ('active_event_slug', 'tahiti-meetup-2026')
ON CONFLICT (key) DO UPDATE SET value = EXCLUDED.value, updated_at = NOW();

-- 3. Sample agenda (edit times after confirming event date)
INSERT INTO agenda_items (event_id, title, description, location, speaker, start_time, end_time, sort_order)
SELECT
  e.id,
  item.title,
  item.description,
  item.location,
  item.speaker,
  item.start_time,
  item.end_time,
  item.sort_order
FROM events e
CROSS JOIN (
  VALUES
    ('Doors Open & Networking', 'Grab a drink and meet fellow builders.', 'Main Hall', NULL::text, '2026-07-16 04:00:00+00'::timestamptz, '2026-07-16 04:30:00+00'::timestamptz, 1),
    ('Welcome & Intros', 'Overview of the evening and the Cursor community.', 'Main Stage', NULL::text, '2026-07-16 04:30:00+00'::timestamptz, '2026-07-16 04:45:00+00'::timestamptz, 2),
    ('Live Demo: Building with Cursor', 'See real workflows from local builders.', 'Main Stage', NULL::text, '2026-07-16 04:45:00+00'::timestamptz, '2026-07-16 05:15:00+00'::timestamptz, 3),
    ('Open Build & Networking', 'Hands-on time — bring your laptop and build.', 'All Tables', NULL::text, '2026-07-16 05:15:00+00'::timestamptz, '2026-07-16 07:00:00+00'::timestamptz, 4),
    ('Lightning Demos', '2-minute demos from anyone who built something.', 'Main Stage', NULL::text, '2026-07-16 07:00:00+00'::timestamptz, '2026-07-16 07:45:00+00'::timestamptz, 5),
    ('Wrap-up & What''s Next', 'Thanks, community updates, and next steps.', 'Main Stage', NULL::text, '2026-07-16 07:45:00+00'::timestamptz, '2026-07-16 08:00:00+00'::timestamptz, 6)
) AS item(title, description, location, speaker, start_time, end_time, sort_order)
WHERE e.slug = 'tahiti-meetup-2026'
  AND NOT EXISTS (
    SELECT 1 FROM agenda_items ai WHERE ai.event_id = e.id
  );

-- 4. Planned event for admin calendar (optional)
INSERT INTO planned_events (title, event_date, start_time, end_time, venue, address, notes, confirmed, city)
VALUES (
  'Cursor Community Meetup — Tahiti',
  '2026-07-15',
  '18:00',
  '22:00',
  'TBD — Papeete',
  'Papeete, French Polynesia',
  'First Cursor meetup in French Polynesia',
  false,
  'Papeete'
)
ON CONFLICT DO NOTHING;
