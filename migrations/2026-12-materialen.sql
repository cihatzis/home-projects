-- ============================================================
-- Materialen per project
-- Run dit één keer in de Supabase SQL Editor.
-- ============================================================

CREATE TABLE IF NOT EXISTS materialen (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id UUID NOT NULL REFERENCES projecten(id) ON DELETE CASCADE,
  naam TEXT NOT NULL,
  aantal NUMERIC,
  eenheid TEXT,
  winkel TEXT,
  prijs NUMERIC(10,2),          -- totaalprijs van de regel
  gekocht BOOLEAN NOT NULL DEFAULT FALSE,
  notitie TEXT,
  sort_order INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_materialen_project ON materialen(project_id, sort_order);
CREATE INDEX IF NOT EXISTS idx_materialen_gekocht ON materialen(gekocht);

-- Zelfde toegangsregels als de andere tabellen
ALTER TABLE materialen ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Allow all on materialen" ON materialen
  FOR ALL USING (true) WITH CHECK (true);

-- Realtime sync tussen telefoons
ALTER PUBLICATION supabase_realtime ADD TABLE materialen;
