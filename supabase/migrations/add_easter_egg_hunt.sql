-- ─── Easter Egg Hunt ─────────────────────────────────────────────────────────
-- Run this in the Supabase SQL editor.
-- Three digital Easter eggs can be hidden in the portal, each worth a Cursor credit.
-- Seed eggs per event after creating the event row (see docs).

-- ── 1. Easter Egg Hunts Table ─────────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS easter_egg_hunts (
  egg_id        TEXT        NOT NULL,
  event_id      UUID        NOT NULL REFERENCES events(id) ON DELETE CASCADE,
  label         TEXT        NOT NULL,
  credit_code   TEXT,                            -- filled in later by admin
  claimed_by    UUID,                            -- user_id of first claimer
  claimed_at    TIMESTAMPTZ,
  PRIMARY KEY (egg_id, event_id)
);

ALTER TABLE easter_egg_hunts ENABLE ROW LEVEL SECURITY;

-- Anyone can read (to check claim status via server actions)
CREATE POLICY "Easter eggs readable by all"
  ON easter_egg_hunts FOR SELECT USING (true);

-- Only service role can update (claims are handled by server actions using service client)
-- (No anon/authenticated UPDATE policy — we use the service client in server actions)
