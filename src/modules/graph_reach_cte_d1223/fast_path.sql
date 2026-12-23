CREATE INDEX IF NOT EXISTS idx_graph_reach_cte_d1223_runs_ok ON graph_reach_cte_d1223_runs(ok);
SELECT COUNT(*) AS run_count
FROM graph_reach_cte_d1223_runs
WHERE ok = 1;
