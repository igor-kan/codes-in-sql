CREATE INDEX IF NOT EXISTS idx_compound_interest_d68_runs_ok ON compound_interest_d68_runs(ok);
SELECT COUNT(*) AS run_count
FROM compound_interest_d68_runs
WHERE ok = 1;
