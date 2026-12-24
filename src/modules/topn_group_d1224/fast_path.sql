CREATE INDEX IF NOT EXISTS idx_topn_group_d1224_runs_ok ON topn_group_d1224_runs(ok);
SELECT COUNT(*) AS run_count
FROM topn_group_d1224_runs
WHERE ok = 1;
