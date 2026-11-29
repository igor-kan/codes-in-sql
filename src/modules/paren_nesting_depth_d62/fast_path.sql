CREATE INDEX IF NOT EXISTS idx_paren_nesting_depth_d62_runs_ok ON paren_nesting_depth_d62_runs(ok);
SELECT COUNT(*) AS run_count
FROM paren_nesting_depth_d62_runs
WHERE ok = 1;
