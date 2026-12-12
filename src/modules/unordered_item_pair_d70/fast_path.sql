CREATE INDEX IF NOT EXISTS idx_unordered_item_pair_d70_runs_ok ON unordered_item_pair_d70_runs(ok);
SELECT COUNT(*) AS run_count
FROM unordered_item_pair_d70_runs
WHERE ok = 1;
