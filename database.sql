-- ============================================================
-- NoShow.AI — Private Database Schema
-- Run this ONCE in your Supabase SQL Editor
-- ============================================================

-- ── CLINICS TABLE ─────────────────────────────────────────
-- Stores one row per registered clinic
CREATE TABLE IF NOT EXISTS clinics (
  id           UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  clinic_name  TEXT NOT NULL,
  doctor_name  TEXT,
  phone        TEXT,
  email        TEXT,
  created_at   TIMESTAMPTZ DEFAULT NOW(),
  updated_at   TIMESTAMPTZ DEFAULT NOW()
);

-- ── APPOINTMENTS TABLE ────────────────────────────────────
-- Stores all appointments. Each row belongs to one clinic.
CREATE TABLE IF NOT EXISTS appointments (
  id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  clinic_id      UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  patient_name   TEXT NOT NULL,
  patient_phone  TEXT,
  doctor         TEXT,
  time           TEXT,
  date           DATE DEFAULT CURRENT_DATE,
  visit_type     TEXT DEFAULT 'Follow-up',
  distance_km    INTEGER DEFAULT 5,
  prev_noshows   INTEGER DEFAULT 0,
  fee            INTEGER DEFAULT 500,
  notes          TEXT,
  risk_score     INTEGER DEFAULT 20,
  reminder_sent  BOOLEAN DEFAULT FALSE,
  attended       BOOLEAN,
  created_at     TIMESTAMPTZ DEFAULT NOW()
);

-- ── INDEXES ──────────────────────────────────────────────
-- Fast queries by clinic + date (most common query)
CREATE INDEX IF NOT EXISTS idx_appts_clinic_date
  ON appointments(clinic_id, date);

-- ── ROW LEVEL SECURITY ───────────────────────────────────
-- This is the critical security layer.
-- It means Clinic A can NEVER read Clinic B's data.
-- Enforced at the database level — not just in the app.

ALTER TABLE clinics      ENABLE ROW LEVEL SECURITY;
ALTER TABLE appointments ENABLE ROW LEVEL SECURITY;

-- Clinic can only read/write their own profile
CREATE POLICY "clinic_own_profile" ON clinics
  FOR ALL USING (auth.uid() = id);

-- Clinic can only read appointments belonging to them
CREATE POLICY "clinic_own_appointments_select" ON appointments
  FOR SELECT USING (auth.uid() = clinic_id);

-- Clinic can only insert appointments for themselves
CREATE POLICY "clinic_own_appointments_insert" ON appointments
  FOR INSERT WITH CHECK (auth.uid() = clinic_id);

-- Clinic can only update their own appointments
CREATE POLICY "clinic_own_appointments_update" ON appointments
  FOR UPDATE USING (auth.uid() = clinic_id);

-- Clinic can only delete their own appointments
CREATE POLICY "clinic_own_appointments_delete" ON appointments
  FOR DELETE USING (auth.uid() = clinic_id);

-- ── DONE ─────────────────────────────────────────────────
-- Your database is now private, encrypted, and ready.
-- Go back to SETUP.md Step 2 to connect your app.
