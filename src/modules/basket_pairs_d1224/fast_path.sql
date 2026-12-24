CREATE INDEX IF NOT EXISTS idx_basket_pairs_d1224_runs_ok ON basket_pairs_d1224_runs(ok);
SELECT COUNT(*) AS run_count
FROM basket_pairs_d1224_runs
WHERE ok = 1;
