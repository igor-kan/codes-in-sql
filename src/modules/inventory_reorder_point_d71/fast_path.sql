CREATE INDEX IF NOT EXISTS idx_inventory_reorder_point_d71_runs_ok ON inventory_reorder_point_d71_runs(ok);
SELECT COUNT(*) AS run_count
FROM inventory_reorder_point_d71_runs
WHERE ok = 1;
