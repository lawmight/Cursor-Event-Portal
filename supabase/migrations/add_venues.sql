-- ── Venues — physical locations reused across multiple events ─────────────────

CREATE TABLE IF NOT EXISTS venues (
  id         UUID        PRIMARY KEY DEFAULT uuid_generate_v4(),
  name       TEXT        NOT NULL UNIQUE,
  address    TEXT,
  city       TEXT,
  sort_order INTEGER     NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_venues_sort ON venues(sort_order);
