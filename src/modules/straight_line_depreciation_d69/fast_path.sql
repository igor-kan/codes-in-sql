CREATE INDEX IF NOT EXISTS idx_straight_line_depreciation_d69_runs_ok ON straight_line_depreciation_d69_runs(ok);
SELECT COUNT(*) AS run_count
FROM straight_line_depreciation_d69_runs
WHERE ok = 1;
