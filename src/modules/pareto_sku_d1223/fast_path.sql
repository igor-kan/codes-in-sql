CREATE INDEX IF NOT EXISTS idx_pareto_sku_d1223_runs_ok ON pareto_sku_d1223_runs(ok);
SELECT COUNT(*) AS run_count
FROM pareto_sku_d1223_runs
WHERE ok = 1;
