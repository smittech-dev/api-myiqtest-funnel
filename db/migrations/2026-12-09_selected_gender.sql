-- The gender a visitor picks on the /explore-iq landing page, stored with the
-- quiz it led to. Drives the funnel theme (male = blue, female = pink, NULL =
-- the default coral) and the admin Quiz list's Gender filter.
--
-- Separate from the existing `gender` column, which is the Personal Detail
-- answer: that one also allows 'other' and can be changed later.
--
-- Run this BEFORE deploying the code that uses it, unless the server runs with
-- DB_SYNCHRONIZE=true (TypeORM then adds the same column on boot).
--
-- Additive and nullable: existing rows read as "not selected", and the old
-- build keeps working against the new schema.
--
--   psql -U <user> -d <database> -f db/migrations/2026-12-09_selected_gender.sql

BEGIN;

ALTER TABLE customer_quiz_results
  ADD COLUMN IF NOT EXISTS selected_gender varchar(10);

-- The admin list filters on it.
CREATE INDEX IF NOT EXISTS idx_customer_quiz_results_selected_gender
  ON customer_quiz_results (selected_gender);

COMMIT;
