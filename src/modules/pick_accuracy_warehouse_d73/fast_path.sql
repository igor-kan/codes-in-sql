CREATE INDEX IF NOT EXISTS idx_pick_accuracy_warehouse_d73_runs_ok ON pick_accuracy_warehouse_d73_runs(ok);
SELECT COUNT(*) AS run_count
FROM pick_accuracy_warehouse_d73_runs
WHERE ok = 1;
