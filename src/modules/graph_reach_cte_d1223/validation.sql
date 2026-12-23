INSERT INTO graph_reach_cte_d1223_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM graph_reach_cte_d1223_runs
WHERE ok = 1;
