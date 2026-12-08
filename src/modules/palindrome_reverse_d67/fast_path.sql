CREATE INDEX IF NOT EXISTS idx_palindrome_reverse_d67_runs_ok ON palindrome_reverse_d67_runs(ok);
SELECT COUNT(*) AS run_count
FROM palindrome_reverse_d67_runs
WHERE ok = 1;
