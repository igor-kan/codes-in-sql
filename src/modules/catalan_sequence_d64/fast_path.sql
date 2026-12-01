CREATE INDEX IF NOT EXISTS idx_catalan_sequence_d64_runs_ok ON catalan_sequence_d64_runs(ok);
SELECT COUNT(*) AS run_count
FROM catalan_sequence_d64_runs
WHERE ok = 1;
