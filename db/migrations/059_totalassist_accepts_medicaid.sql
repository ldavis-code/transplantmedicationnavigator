-- TotalAssist accepts Medicaid. Migration 057 backfilled it as false.
-- Every fund at https://totalassist.org/funds/ (checked December 2026) that
-- requires insurance takes either "Health insurance (any)" or
-- "Government-insured coverage (Medicare, Medicaid, or TRICARE)".
-- Matches src/data/programs.json, so sync-program-eligibility.js will not
-- report a conflict or write the old value back.
UPDATE programs SET accepts_medicaid = true WHERE program_id = 'totalassist';
