CREATE INDEX IF NOT EXISTS idx_run_length_encode_d68_runs_ok ON run_length_encode_d68_runs(ok);
SELECT COUNT(*) AS run_count
FROM run_length_encode_d68_runs
WHERE ok = 1;
